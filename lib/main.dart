import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
  }

  class MyApp extends StatelessWidget {
    const MyApp({super.key});

      @override
        Widget build(BuildContext context) {
            return MaterialApp(
                  title: 'YKS Odak',
                        debugShowCheckedModeBanner: false,
                              theme: ThemeData.dark(),
                                    home: const OdakEkrani(),
                                        );
                                          }
                                          }

                                          class OdakEkrani extends StatefulWidget {
                                            const OdakEkrani({super.key});

                                              @override
                                                State<OdakEkrani> createState() => _OdakEkraniState();
                                                }

                                                class _OdakEkraniState extends State<OdakEkrani> {
                                                  int saniye = 0;
                                                    bool calisiyor = false;
                                                      bool mola = false;
                                                        int molaSaniye = 0;

                                                          void _baslat() {
                                                              setState(() {
                                                                    calisiyor = true;
                                                                          mola = false;
                                                                              });
                                                                                  Future.doWhile(() async {
                                                                                        await Future.delayed(const Duration(seconds: 1));
                                                                                              if (!mounted || !calisiyor) return false;
                                                                                                    setState(() {
                                                                                                            saniye++;
                                                                                                                  });
                                                                                                                        return calisiyor;
                                                                                                                            });
                                                                                                                              }

                                                                                                                                void _durdur() {
                                                                                                                                    setState(() {
                                                                                                                                          calisiyor = false;
                                                                                                                                                mola = true;
                                                                                                                                                    });
                                                                                                                                                        Future.doWhile(() async {
                                                                                                                                                              await Future.delayed(const Duration(seconds: 1));
                                                                                                                                                                    if (!mounted || !mola) return false;
                                                                                                                                                                          setState(() {
                                                                                                                                                                                  molaSaniye++;
                                                                                                                                                                                        });
                                                                                                                                                                                              return mola;
                                                                                                                                                                                                  });
                                                                                                                                                                                                    }

                                                                                                                                                                                                      void _sifirla() {
                                                                                                                                                                                                          setState(() {
                                                                                                                                                                                                                calisiyor = false;
                                                                                                                                                                                                                      mola = false;
                                                                                                                                                                                                                            saniye = 0;
                                                                                                                                                                                                                                  molaSaniye = 0;
                                                                                                                                                                                                                                      });
                                                                                                                                                                                                                                        }

                                                                                                                                                                                                                                          String _format(int s) {
                                                                                                                                                                                                                                              int d = s ~/ 60;
                                                                                                                                                                                                                                                  int sn = s % 60;
                                                                                                                                                                                                                                                      return "${d.toString().padLeft(2, '0')}:${sn.toString().padLeft(2, '0')}";
                                                                                                                                                                                                                                                        }

                                                                                                                                                                                                                                                          @override
                                                                                                                                                                                                                                                            Widget build(BuildContext context) {
                                                                                                                                                                                                                                                                return Scaffold(
                                                                                                                                                                                                                                                                      appBar: AppBar(title: const Text('Odak Takip')),
                                                                                                                                                                                                                                                                            body: Center(
                                                                                                                                                                                                                                                                                    child: Column(
                                                                                                                                                                                                                                                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                                                                                                                                                                                                                                                                        children: [
                                                                                                                                                                                                                                                                                                                    Text(_format(saniye), style: const TextStyle(fontSize: 60)),
                                                                                                                                                                                                                                                                                                                                if (mola) Text("Mola: ${_format(molaSaniye)}", style: const TextStyle(fontSize: 20, color: Colors.orange)),
                                                                                                                                                                                                                                                                                                                                            const SizedBox(height: 30),
                                                                                                                                                                                                                                                                                                                                                        Row(
                                                                                                                                                                                                                                                                                                                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                                                                                                                                                                                                                                                                                                                                    children: [
                                                                                                                                                                                                                                                                                                                                                                                                    ElevatedButton(onPressed: _durdur, child: const Text('Durdur')),
                                                                                                                                                                                                                                                                                                                                                                                                                    const SizedBox(width: 10),
                                                                                                                                                                                                                                                                                                                                                                                                                                    ElevatedButton(onPressed: _baslat, child: const Text('Başlat')),
                                                                                                                                                                                                                                                                                                                                                                                                                                                    const SizedBox(width: 10),
                                                                                                                                                                                                                                                                                                                                                                                                                                                                    ElevatedButton(onPressed: _sifirla, child: const Text('Sıfırla')),
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ],
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              )
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        ],
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                ),
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      ),
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          );
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            }
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            }