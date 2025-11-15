
void main() {
  print("--- Starting Dart Language Feature Demonstration ---");

  DartLanguageTests tester = DartLanguageTests();
  tester.demonstrateArithmeticOperators(); 
  tester.demonstrateRelationalOperators(); 
  tester.demonstrateTypeTestOperators();
  tester.demonstrateBitwiseOperators(); 
  tester.demonstrateAssignmentOperators(); 
  tester.demonstrateLogicalOperators(); 
  tester.demonstrateUnaryOperators(); 
  tester.demonstrateNumberProperties(); 
  tester.demonstrateNumberMethods();

  print("\n--- Demonstration Complete ---");
}

class DartLanguageTests {
  /// Demonstrates: +, -, -expr, *, /, ~/, %
  void demonstrateArithmeticOperators() {
    print("\n## 1. Arithmetic Operators ##");
    int a = 20;
    int b = 10;
    print("Initial values: a = $a, b = $b");

    print("a + b = ${a + b}");
    print("a - b = ${a - b}");
    print("-(a - b) = ${-(a - b)}");
    print("a * b = ${a * b}");
    print("a / b = ${a / b}");
    print("a ~/ b = ${a ~/ b}");
    print("a % b = ${a % b}");
  }

  /// Demonstrates: >, <, >=, <=, ==, !=
  void demonstrateRelationalOperators() {
    print("\n## 2. Relational Operators ##");
    int a = 10;
    int b = 5;
    print("Initial values: a = $a, b = $b");

    print("a > b: ${a > b}");
    print("a < b: ${a < b}");
    print("a >= b: ${a >= b}");
    print("a <= b: ${a <= b}");
    print("a == b: ${a == b}");
    print("a != b: ${a != b}");
  }

  /// Demonstrates: as, is, is!
  void demonstrateTypeTestOperators() {
    print("\n## 3. Type Test Operators ##");
    Object myVariable = "Hello Dart";
    print("Initial variable: myVariable = 'Hello Dart'");

    print("myVariable is String: ${myVariable is String}");
    print("myVariable is int: ${myVariable is int}");

    print("myVariable is! int: ${myVariable is! int}");
    print("myVariable is! String: ${myVariable is! String}");

    if (myVariable is String) {
      String s = myVariable as String;
      print("'as' cast successful: ${s.toUpperCase()}");
    }

    Animal myPet = Dog();
    print("\nmyPet is a Dog: ${myPet is Dog}");
    print("myPet is an Animal: ${myPet is Animal}");
    print("myPet is a Cat: ${myPet is Cat}");

    (myPet as Dog).bark();
  }

  /// Demonstrates: &, |, ^, ~, <<, >>
  void demonstrateBitwiseOperators() {
    print("\n## 4. Bitwise Operators ##");
    int a = 60;
    int b = 13;
    print("Initial values: a = $a (0011 1100), b = $b (0000 1101)");

    print("a & b (AND): ${a & b}");
    print("a | b (OR): ${a | b}");
    print("a ^ b (XOR): ${a ^ b}");
    print("~a (NOT/Complement): ${~a}");
    print("a << 2 (Left Shift): ${a << 2}");
    print("a >> 2 (Right Shift): ${a >> 2}");
  }

  /// Demonstrates: =, +=, -=, *=, /=, ~/=, %=, <<=, >>=, &=, ^=, |=
  void demonstrateAssignmentOperators() {
    print("\n## 5. Assignment Operators ##");
    int a = 10;
    print("Initial a = $a");

    a = 20;
    print("After a = 20: $a");

    a += 5;
    print("After a += 5: $a");

    a -= 3;
    print("After a -= 3: $a");

    a *= 2;
    print("After a *= 2: $a");

    double b = a.toDouble();
    b /= 4;
    print("Initial b = ${a.toDouble()}. After b /= 4: $b");

    a ~/= 7;
    print("After a ~/= 7: $a");

    a %= 5;
    print("After a %= 5: $a");

    a = 60;
    print("\nReset a = $a (for bitwise assignment)");
    a <<= 2;
    print("After a <<= 2: $a");

    a >>= 4;
    print("After a >>= 4: $a");

    a &= 13;
    print("After a &= 13: $a");

    a ^= 9;
    print("After a ^= 9: $a");

    a |= 3;
    print("After a |= 3: $a");
  }

  /// Demonstrates: &&, ||, !
  void demonstrateLogicalOperators() {
    print("\n## 6. Logical Operators ##");
    bool a = true;
    bool b = false;
    print("Initial values: a = $a, b = $b");

    print("a && b (Logical AND): ${a && b}");
    print("a || b (Logical OR): ${a || b}");
    print("!a (Logical NOT): ${!a}");
  }

  /// Demonstrates: ++ (prefix/postfix), -- (prefix/postfix)
  void demonstrateUnaryOperators() {
    print("\n## 7. Unary Operators (Increment/Decrement) ##");
    int a = 5;
    print("Initial a = $a");

    print("++a (prefix increment): ${++a}");
    print("a is now: $a");

    print("a++ (postfix increment): ${a++}");
    print("a is now: $a");

    print("--a (prefix decrement): ${--a}");
    print("a is now: $a");

    print("a-- (postfix decrement): ${a--}");
    print("a is now: $a");
  }

  /// Demonstrates: hashCode, isFinite, isInfinite, isNaN, isNegative, sign, isEven, isOdd
  void demonstrateNumberProperties() {
    print("\n## 8. Number Properties ##");
    int a = 10;
    int e = -5;
    double b = 20.5;
    double c = 1.0 / 0.0;
    double d = 0.0 / 0.0;
    print(
        "Initial values: a=$a, e=$e, b=$b, c=$c, d=$d");

    print("a.hashCode: ${a.hashCode}");
    print("b.isFinite: ${b.isFinite}");
    print("c.isInfinite: ${c.isInfinite}");
    print("d.isNaN: ${d.isNaN}");
    print("e.isNegative: ${e.isNegative}");
    print("a.isNegative: ${a.isNegative}");
    print("a.sign: ${a.sign}");
    print("e.sign: ${e.sign}");
    print("a.isEven: ${a.isEven}");
    print("a.isOdd: ${a.isOdd}");
    print("e.isOdd: ${e.isOdd}");
  }

  /// Demonstrates: abs, ceil, floor, compareTo, remainder, round, toDouble, toInt, toString, truncate
  void demonstrateNumberMethods() {
    print("\n## 9. Number Methods ##");
    double a = -10.6;
    double c = 10.2;
    int d = 15;
    print("Initial values: a = $a, c = $c, d = $d");

    print("a.abs(): ${a.abs()}");
    print("c.ceil(): ${c.ceil()}");
    print("c.floor(): ${c.floor()}");
    print("d.compareTo(15): ${d.compareTo(15)}");
    print("d.compareTo(10): ${d.compareTo(10)}");
    print("d.compareTo(20): ${d.compareTo(20)}");
    print("d.remainder(4): ${d.remainder(4)}");
    print("c.round(): ${c.round()}");
    print("a.round(): ${a.round()}");
    print("d.toDouble(): ${d.toDouble()}");
    print("c.toInt(): ${c.toInt()}");
    print("d.toString(): '${d.toString()}'");
    print("c.truncate(): ${c.truncate()}");
  }
}

class Animal {
  void eat() {
    print("Animal is eating.");
  }
}

class Dog extends Animal {
  void bark() {
    print("Woof!");
  }
}

class Cat extends Animal {
  void meow() {
    print("Meow!");
  }
}