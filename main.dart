class Persona {

  String nombre;
  int edad;
  String ciudad;
  double altura;


  Persona(this.nombre, this.edad, this.ciudad, this.altura);


  Persona.desdeJson(Map<String, dynamic> datosJson)
      : nombre = datosJson['nombre'],
        edad = datosJson['edad'],
        ciudad = datosJson['ciudad'],
        altura = datosJson['altura'];


  void mostrarInformacion() {
    print("La persona se llama $nombre, tiene $edad años, vive en $ciudad y mide $altura metros.");
  }


  void saludar() {
    print("Hola, mi nombre es $nombre.");
  }


  void cambiarCiudad(String nuevaCiudad) {
    ciudad = nuevaCiudad;
    print("$nombre ahora vive en $ciudad.");
  }


  void decirEdad() => print("Tengo $edad años.");


  void crecer(int unavueltalsol) => edad += unavueltalsol;
}



void main() {


  Persona persona1 = Persona("Wilmer", 31, "Cartacho", 1.80);

  persona1.mostrarInformacion();
  persona1.saludar();
  persona1.decirEdad();

  persona1.cambiarCiudad("Medallor");
  persona1.crecer(2);

  print("Después de 2 años:");
  persona1.mostrarInformacion();


  print("\n Inventando persona desde JSON ");


  Map<String, dynamic> datosPersona = {
    "nombre": "Laura ( esas son malas ) ",
    "edad": 30,
    "ciudad": "La nevera",
    "altura": 1.65
  };


  Persona persona2 = Persona.desdeJson(datosPersona);

  persona2.mostrarInformacion();
}
