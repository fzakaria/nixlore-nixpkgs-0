From: "mansaliacom" <mansaliacom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.10.2
Date: Tue, 27 Oct 2026 17:15:02 +0000
Message-ID: <535812.c6448538714@nixpkgs.nixlore.dev>
In-Reply-To: <535812@nixpkgs.nixlore.dev>
References: <535812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535812#issuecomment-6448538714
X-GitHub-Login: mansaliacom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this PR against nixos-unstable (3ec636362e1816bc2f0888fa0fa2c69f1bc9e504) fails with the following log:
```
structuredAttrs is enabled
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/k8pjzxwfhl2nysbq84rfgkagvvm8mzn5-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tr/tr.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/build/source/libmemscan /build/source
/build/source
/build/source/mono_collector /build/source
/build/source
Updating 'i18n/ts/it_IT.qm'...
    Generated 28 translation(s) (13 finished and 15 unfinished)
    Ignored 643 untranslated source text(s)
Updating 'i18n/ts/zh_CN.qm'...
    Generated 653 translation(s) (653 finished and 0 unfinished)
    Ignored 18 untranslated source text(s)
buildPhase completed in 1 minutes 59 seconds
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: qtOwnPathsHook
@nix { "action": "setPhase", "phase": "qtOwnPathsHook" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
wrapping Qt applications in /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/bin /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/sbin /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/libexec /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/Applications
shrinking RPATHs of ELF executables and libraries in /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2
shrinking /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/lib/pince/libpince/libmemscan/libmemscan.so
shrinking /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/lib/pince/libpince/libmono_collector/mono_collector_x64.so
shrinking /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/lib/pince/libpince/libmono_collector/mono_collector_x86.so
checking for references to /build/ in /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2...
patching script interpreter paths in /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2
/nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/lib/pince/PINCE.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/80ldkrb0cmbqgn9aaarzzfxv144vjh53-python3-3.14.8-env/bin/python3"
stripping (with command strip and flags -S -p) in /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/lib /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/bin
Rewriting #!/usr/bin/env bash to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
Rewriting #!/bin/sh to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
Rewriting #!/nix/store/80ldkrb0cmbqgn9aaarzzfxv144vjh53-python3-3.14.8-env/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/lib/pince/PINCE.py'...
<stdin>: In function ‘main’:
<stdin>:62:6: error: #error makeCWrapper: Unknown argument --chdir "$out/lib/pince" --prefix QT_PLUGIN_PATH : /nix/store/raxghyjk99311x0smqaw2rilndqsskd7-qtbase-6.12.0-only-plugins-qml/lib/qt-6/plugins --prefix QT_PLUGIN_PATH : /nix/store/h7wxgv3wpq6vm4367px3jdg7k4dhf1hz-qtbase-6.12.0/lib/qt-6/plugins --prefix QT_PLUGIN_PATH : /nix/store/nyx96wpisw31igf30jxzrs8sbdi9drh1-qtsvg-6.12.0/lib/qt-6/plugins --prefix QT_PLUGIN_PATH : /nix/store/0jnxd2cwya279hyr7hmklbpdb0298lg1-qtdeclarative-6.12.0/lib/qt-6/plugins --prefix NIXPKGS_QT6_QML_IMPORT_PATH : /nix/store/0jnxd2cwya279hyr7hmklbpdb0298lg1-qtdeclarative-6.12.0/lib/qt-6/qml --prefix QT_PLUGIN_PATH : /nix/store/f00cz224s786izwk6sm0n01fy7j0rhzk-qtwayland-6.12.0/lib/qt-6/plugins --prefix NIXPKGS_QT6_QML_IMPORT_PATH : /nix/store/f00cz224s786izwk6sm0n01fy7j0rhzk-qtwayland-6.12.0/lib/qt-6/qml --prefix XDG_DATA_DIRS : /nix/store/clf4mxykqswz64k91c4vnyb5q5612zc9-pince-0.10.2/share
<stdin>:63:6: error: #error makeCWrapper: Unknown argument --prefix LD_LIBRARY_PATH : "/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib:/nix/store/r6azrvmzvvmcx9k74crac9kpqirnr9qf-gtk+3-3.24.52/lib:/nix/store/zi5k2rbmisnlh97g2hbrshqrj4fsjfir-gdb-17.2/lib"
<stdin>:64:6: error: #error makeCWrapper: Unknown argument --prefix GI_TYPELIB_PATH : "/nix/store/r6azrvmzvvmcx9k74crac9kpqirnr9qf-gtk+3-3.24.52/lib/girepository-1.0:/nix/store/gxl09ffg0qp3css2akwcwcy482cz0j49-gobject-introspection-wrapped-1.86.0/lib/girepository-1.0"
<stdin>:65:6: error: #error makeCWrapper: Unknown argument --set PYTHONPATH "$out/lib/pince"
<stdin>:66:6: error: #error makeCWrapper: Unknown argument --prefix PATH : "/nix/store/80ldkrb0cmbqgn9aaarzzfxv144vjh53-python3-3.14.8-env/bin"
```
