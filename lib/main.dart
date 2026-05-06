import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  bool _launched = false; // prevents popup repeating

  // 🎨 Dynamic color logic
  Color getColor() {
    if (_counter == 0) return Colors.red;
    if (_counter <= 50) return Colors.orange;
    return Colors.green;
  }

  // 🚀 Launch popup (Bonus)
  void showLaunchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("🚀 LIFTOFF!"),
        content: const Text("Launch Successful!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void checkLaunch() {
    if (_counter == 100 && !_launched) {
      _launched = true;
      showLaunchDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rocket Launch Controller')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🔢 Display
          Center(
            child: Text(
              _counter == 100 ? "🚀 LIFTOFF!" : '$_counter',
              style: TextStyle(fontSize: 50.0, color: getColor()),
            ),
          ),

          // 🎚️ Slider
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
                _launched = false;
                checkLaunch();
              });
            },
          ),

          const SizedBox(height: 20),

          // 🔘 Buttons Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Ignite (+1)
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_counter < 100) _counter++;
                    checkLaunch();
                  });
                },
                child: const Text("Ignite 🔥"),
              ),

              // Decrement (-1)
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_counter > 0) _counter--;
                    _launched = false;
                  });
                },
                child: const Text("Decrement ⬇️"),
              ),

              // Reset
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _counter = 0;
                    _launched = false;
                  });
                },
                child: const Text("Reset 🛑"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}