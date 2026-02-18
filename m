From: "DARKPHOENIX-kof13" <DARKPHOENIX-kof13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PACKAGENAME: BUG TITLE
Date: Wed, 18 Feb 2026 16:56:37 +0000
Message-ID: <491812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491812
X-GitHub-Login: DARKPHOENIX-kof13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Actualmente me encuentro atrapado en un ciclo con el siguiente error: "Your Fightcade installation is broken or incomplete. Please re-download and re-install Fightcade". He intentado solucionar esto por mi cuenta pero no e podido  solucionar el problema

https://github.com/user-attachments/assets/5b38f996-cef7-4f09-a557-204dee1bd686

Duplicate of #

### Steps to reproduce

Programa "Fantasma": Fightcade no aparece en la sección de "Desinstalar un programa" del Panel de Control ni en la Configuración de aplicaciones de Windows, por lo que no puedo realizar una eliminación limpia del sistema.

Fallo tras reinstalación: Aunque borro la carpeta manualmente y descargo el instalador oficial de la web, el mensaje de advertencia vuelve a aparecer inmediatamente al ejecutar el programa.

Conflicto de archivos: Sospecho que mi antivirus o los permisos de Windows están bloqueando o eliminando archivos esenciales como el ejecutable del emulador, lo que provoca que la instalación se considere "incompleta".

### Expected behaviour

El programa debería ejecutarse correctamente tras una instalación limpia desde el sitio oficial. Asimismo, debería figurar en la lista de "Aplicaciones instaladas" de Windows para permitir una gestión o desinstalación estándar del software.

### Screenshots

https://github.com/user-attachments/assets/a002eb9f-3922-476f-8039-2df6c99b6458

### Relevant log output
```console
El sistema muestra de forma persistente una ventana de alerta con el siguiente registro:

"WARNING: Your Fightcade installation is broken or incomplete. Please re-download and re-install Fightcade".

Nota técnica: El error persiste incluso tras eliminar manualmente la carpeta y reinstalar en rutas fuera de C:\Program Files para evitar bloqueos de permisos.

Archivos ausentes: Se sospecha que el ejecutable fc2-emulator.exe está siendo eliminado o bloqueado por el antivirus, impidiendo que la instalación se complete satisfactoriamente.
```
### Additional context

Saber si existe alguna forma de limpiar los registros de Fightcade que Windows no detecta.

Confirmar cuál es la carpeta de instalación más segura para evitar que el sistema marque la instalación como "dañada" (actualmente intento evitar Archivos de Programa).

Asistencia para verificar si me faltan los archivos de autodescarga (JSON) que completan la instalación.

### System metadata

Sistema Operativo: Windows 10 / Windows 11 (Indica cuál usas).

Arquitectura: 64 bits.

Versión de Fightcade: Fightcade 2 (Versión más reciente de la web oficial).

Ruta de Instalación: (Ejemplo: C:\Fightcade o Escritorio\Fightcade).

Antivirus en uso: Windows Defender / Otro (Especificar si tienes uno diferente).

Estado de los archivos JSON: Presentes/Ausentes en la carpeta external-utils.

### Notify maintainers

---Solicito a los mantenedores o al equipo de soporte técnico su ayuda para:

Verificar si existe un conflicto conocido con las últimas actualizaciones de seguridad de Windows que impida que el programa se registre correctamente.

Confirmar la integridad de los archivos necesarios para la autodescarga (JSON) en la carpeta external-utils.

Proporcionar un método de limpieza profunda de registros para instalaciones "fantasmas" que no aparecen en el Panel de Control.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491812
