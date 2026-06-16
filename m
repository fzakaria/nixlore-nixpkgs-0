From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crash report
Date: Tue, 16 Jun 2026 15:04:30 +0000
Message-ID: <532348.c4720236900@nixpkgs.nixlore.dev>
In-Reply-To: <532348@nixpkgs.nixlore.dev>
References: <532348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532348#issuecomment-4720236900
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works from the command line with theses warnings (Nix package binary)
Warning: Unknown input_id: -1 for input: surfacemap_x
(...)
Warning: Unknown input_id: -1 for input: surfacemap_x                  Warning: Unknown input_id: -1 for input: surfacemap_x
(...)
set device 'Wayland Pointer' to mode: disabled

(test-sphere-v3.scm:719313): scriptfu-WARNING **: 13:01:19.332: Typelib file for namespace 'Gimp' (any version) not found
scriptfu-Message: 13:01:19.332: Error while loading /nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/test-sphere-v3/test-sphere-v3.scm:

Error: eval: unbound variable: (/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/test-sphere-v3/test-sphere-v3.scm : 189)  script-fu-register-filter

(test-sphere-v3.scm:719313): scriptfu-WARNING **: 13:01:19.332: No procedures defined in /nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/test-sphere-v3/test-sphere-v3.scm
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/spyro-plus/spyro-plus.py", line 19, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^                                    File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/python-eval/python-eval.py", line 20, in <module>
    gi.require_version('Babl', '0.1')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Babl not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/python-console/python-console.py", line 20, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/palette-to-gradient/palette-to-gradient.py", line 17, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")           ValueError: Namespace Gimp not available                               gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/palette-sort/palette-sort.py", line 28, in <module>
    gi.require_version('Babl', '0.1')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Babl not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/palette-offset/palette-offset.py", line 17, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/palette-export-as-kpl/palette-export-as-kpl.py", line 20, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/histogram-export/histogram-export.py", line 43, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/gradients-save-as-css/gradients-save-as-css.py", line 26, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/foggify/foggify.py", line 18, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/file-openraster/file-openraster.py", line 17, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/plug-ins/colorxhtml/colorxhtml.py", line 25, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF

(gjs:719844): Gjs-CRITICAL **: 13:01:23.110: JS ERROR: Error: Requiring Gimp, version 3.0: Typelib file for namespace 'Gimp', version '3.0' not found
@/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/extensions/org.gimp.extension.goat-exercises/goat-exercise-gjs.js:26:14

(gjs:719844): Gjs-CRITICAL **: 13:01:23.110: Script /nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/extensions/org.gimp.extension.goat-exercises/goat-exercise-gjs.js threw an exception
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF
Traceback (most recent call last):
  File "/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/gimp/3.0/extensions/org.gimp.extension.goat-exercises/goat-exercise-py3.py", line 17, in <module>
    gi.require_version('Gimp', '3.0')
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/hhxik3g4fm0dnngvvpv958g3nwskffnh-python3-3.13.13-env/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gimp not available
gimp: LibGimpBase-AVERTISSEMENT: gimp: gimp_wire_read(): unexpected EOF

(script-fu:719882): scriptfu-WARNING **: 13:01:23.373: Typelib file for namespace 'Gimp' (any version) not found
scriptfu-Message: 13:01:23.373: Erreur lors du chargement de /nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/share/gimp/3.0/scripts/add-bevel.scm :

Error: eval: unbound variable: (/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/share/gimp/3.0/scripts/add-bevel.scm : 210)  script-fu-register-filter
