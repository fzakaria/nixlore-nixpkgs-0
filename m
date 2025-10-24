From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre (march)
Date: Fri, 24 Oct 2025 19:33:31 +0000
Message-ID: <452283.c3444643476@nixpkgs.nixlore.dev>
In-Reply-To: <452283@nixpkgs.nixlore.dev>
References: <452283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452283#issuecomment-3444643476
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/311237802

This is reproduced by Hydra CI, and by me on an x86_64 machine.
My log (unmodified dm0q4g8apavcijf21shr9v3hy2srh22q-calibre-8.12.0.drv) is different, though:
```
Using udevCheckHook
Running phase: qmakePrePhase
@nix { "action": "setPhase", "phase": "qmakePrePhase" }
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/310r0kva5qjgcm3k55nq8lng5ccd8rac-calibre-8.12.0.tar.xz
source root is calibre-8.12.0
setting SOURCE_DATE_EPOCH to timestamp 1759332607 of file "calibre-8.12.0/update-on-ox"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/f8s3hfx2g9vp1b00gvix1ra4wxsldr98-0001-only-plugin-update.patch
patching file src/calibre/gui2/update.py
applying patch /nix/store/pw6ahmbigy2n0p0y0a7faswy2bv9g20y-0007-Hardening-Qt-code.patch
patching file setup/build.py
Hunk #2 succeeded at 737 (offset 3 lines).
applying patch /nix/store/myrf47p5l5hmwphi1x61g3555bj8806v-dont_build_unrar_plugin.patch
patching file src/calibre/ebooks/metadata/archive.py
Hunk #1 succeeded at 100 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }

*
* Running build
*

Building 30 extensions
Compiling 40 files...
g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibili>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("defau>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("defau>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("defau>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("defau>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("defau>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("defau>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("defau>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("defau>


~ 
❯ nix log /nix/store/dm0q4g8apavcijf21shr9v3hy2srh22q-calibre-8.12.0.drv --log-format raw | cat
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/dm0q4g8apavcijf21shr9v3hy2srh22q-calibre-8.12.0.drv^*'
Using udevCheckHook
Running phase: qmakePrePhase
@nix { "action": "setPhase", "phase": "qmakePrePhase" }
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/310r0kva5qjgcm3k55nq8lng5ccd8rac-calibre-8.12.0.tar.xz
source root is calibre-8.12.0
setting SOURCE_DATE_EPOCH to timestamp 1759332607 of file "calibre-8.12.0/update-on-ox"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/f8s3hfx2g9vp1b00gvix1ra4wxsldr98-0001-only-plugin-update.patch
patching file src/calibre/gui2/update.py
applying patch /nix/store/pw6ahmbigy2n0p0y0a7faswy2bv9g20y-0007-Hardening-Qt-code.patch
patching file setup/build.py
Hunk #2 succeeded at 737 (offset 3 lines).
applying patch /nix/store/myrf47p5l5hmwphi1x61g3555bj8806v-dont_build_unrar_plugin.patch
patching file src/calibre/ebooks/metadata/archive.py
Hunk #1 succeeded at 100 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }

*
* Running build
*

Building 30 extensions
Compiling 40 files...
g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++11 -I/nix/store/xq4i20npazkir15s432fspki6hbxy9lz-hunspell-1.7.2-dev/include/hunspell -c /build/calibre-8.12.0/src/calibre/utils/spell/hunspell_wrapper.cpp -o /build/calibre-8.12.0/build/objects/hunspell/hunspell_wrapper.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -std=c99 -c /build/calibre-8.12.0/src/calibre/utils/hyphenation/hyphen.c -o /build/calibre-8.12.0/build/objects/hyphen/hyphen.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -std=c99 -I/nix/store/ffd05fd1mkprx1phcw603rvcnk75jb2m-ffmpeg-7.1.1-dev/include -c /build/calibre-8.12.0/src/calibre/utils/ffmpeg.c -o /build/calibre-8.12.0/build/objects/ffmpeg/ffmpeg.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -I/nix/store/rhxz2qkzi83k3jsinhk0gkffjk2kg1l8-uchardet-0.0.8-dev/include/uchardet -c /build/calibre-8.12.0/src/calibre/ebooks/uchardet.c -o /build/calibre-8.12.0/build/objects/uchardet/uchardet.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -std=c99 -c /build/calibre-8.12.0/src/unicode_names/unicode_names.c -o /build/calibre-8.12.0/build/objects/unicode_names/unicode_names.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/utils/speedup.c -o /build/calibre-8.12.0/build/objects/speedup/speedup.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/utils/certgen.c -o /build/calibre-8.12.0/build/objects/certgen/certgen.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/gui2/tweak_book/editor/syntax/html.c -o /build/calibre-8.12.0/build/objects/html_syntax_highlighter/html.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/tinycss/tokenizer.c -o /build/calibre-8.12.0/build/objects/tokenizer/tokenizer.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/gui2/tweak_book/diff/_patiencediff_c.c -o /build/calibre-8.12.0/build/objects/_patiencediff_c/_patiencediff_c.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/utils/icu.c -o /build/calibre-8.12.0/build/objects/icu/icu.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/utils/matcher.c -o /build/calibre-8.12.0/build/objects/matcher/matcher.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/library/sqlite_custom.c -o /build/calibre-8.12.0/build/objects/sqlite_custom/sqlite_custom.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -c /build/calibre-8.12.0/src/calibre/db/sqlite_extension.cpp -o /build/calibre-8.12.0/build/objects/sqlite_extension/sqlite_extension.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -I/build/calibre-8.12.0/src/calibre/utils/lzx -c /build/calibre-8.12.0/src/calibre/utils/lzx/lzxmodule.c -o /build/calibre-8.12.0/build/objects/lzx/lzxmodule.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -I/build/calibre-8.12.0/src/calibre/utils/lzx -c /build/calibre-8.12.0/src/calibre/utils/lzx/lzxd.c -o /build/calibre-8.12.0/build/objects/lzx/lzxd.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -I/build/calibre-8.12.0/src/calibre/utils/lzx -c /build/calibre-8.12.0/src/calibre/utils/lzx/lzxc.c -o /build/calibre-8.12.0/build/objects/lzx/lzxc.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -I/build/calibre-8.12.0/src/calibre/utils/lzx -c /build/calibre-8.12.0/src/calibre/utils/lzx/compressor.c -o /build/calibre-8.12.0/build/objects/lzx/compressor.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -I/build/calibre-8.12.0/src/calibre/utils/lzx -c /build/calibre-8.12.0/src/calibre/utils/lzx/lzc.c -o /build/calibre-8.12.0/build/objects/lzx/lzc.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -I/nix/store/104x1y8lq59bnmh71vcvym57grcdzc9b-freetype-2.13.3-dev/include/freetype2 -c /build/calibre-8.12.0/src/calibre/utils/fonts/freetype.cpp -o /build/calibre-8.12.0/build/objects/freetype/freetype.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -I/build/calibre-8.12.0/src/calibre/utils/msdes -c /build/calibre-8.12.0/src/calibre/utils/msdes/des.c -o /build/calibre-8.12.0/build/objects/msdes/des.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -I/build/calibre-8.12.0/src/calibre/utils/msdes -c /build/calibre-8.12.0/src/calibre/utils/msdes/msdesmodule.c -o /build/calibre-8.12.0/build/objects/msdes/msdesmodule.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/ebooks/compression/palmdoc.c -o /build/calibre-8.12.0/build/objects/cPalmdoc/palmdoc.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/ebooks/djvu/bzzdecoder.c -o /build/calibre-8.12.0/build/objects/bzzdec/bzzdecoder.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/doc.cpp -o /build/calibre-8.12.0/build/objects/podofo/doc.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/outline.cpp -o /build/calibre-8.12.0/build/objects/podofo/outline.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/outlines.cpp -o /build/calibre-8.12.0/build/objects/podofo/outlines.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/images.cpp -o /build/calibre-8.12.0/build/objects/podofo/images.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/impose.cpp -o /build/calibre-8.12.0/build/objects/podofo/impose.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/utils.cpp -o /build/calibre-8.12.0/build/objects/podofo/utils.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/output.cpp -o /build/calibre-8.12.0/build/objects/podofo/output.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/podofo.cpp -o /build/calibre-8.12.0/build/objects/podofo/podofo.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include/podofo -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -c /build/calibre-8.12.0/src/calibre/utils/podofo/fonts.cpp -o /build/calibre-8.12.0/build/objects/podofo/fonts.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++17 -I/nix/store/5z36lrf98xrwam8zhyj4f9r6w8m5ibdi-onnxruntime-1.22.2-dev/include/onnxruntime -I/nix/store/0i8ssirb4bbbfrr6v4i921273k6i18hv-espeak-ng-1.52.0.1-unstable-2025-09-09/include -c /build/calibre-8.12.0/src/calibre/utils/tts/piper.cpp -o /build/calibre-8.12.0/build/objects/piper/piper.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++11 -c /build/calibre-8.12.0/src/calibre/srv/html_as_json.cpp -o /build/calibre-8.12.0/build/objects/html_as_json/html_as_json.o

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject*' -std=c++14 -I/build/calibre-8.12.0/src/perfect-hashing -c /build/calibre-8.12.0/src/calibre/srv/fast_css_transform.cpp -o /build/calibre-8.12.0/build/objects/fast_css_transform/fast_css_transform.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/ebooks/html_entities.c -o /build/calibre-8.12.0/build/objects/fast_html_entities/html_entities.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/devices/libusb/libusb.c -o /build/calibre-8.12.0/build/objects/libusb/libusb.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/devices/mtp/unix/devices.c -o /build/calibre-8.12.0/build/objects/libmtp/devices.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 '-DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject*' -c /build/calibre-8.12.0/src/calibre/devices/mtp/unix/libmtp.c -o /build/calibre-8.12.0/build/objects/libmtp/libmtp.o

Linking 26 files...
g++ /build/calibre-8.12.0/build/objects/hunspell/hunspell_wrapper.o -o /build/calibre-8.12.0/src/calibre/plugins/hunspell.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -L/nix/store/nn514v415svjy855qip3b1m7vf241frb-hunspell-1.7.2/lib -lhunspell-1.7

gcc /build/calibre-8.12.0/build/objects/hyphen/hyphen.o -o /build/calibre-8.12.0/src/calibre/plugins/hyphen.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -lhyphen

gcc /build/calibre-8.12.0/build/objects/ffmpeg/ffmpeg.o -o /build/calibre-8.12.0/src/calibre/plugins/ffmpeg.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -L/nix/store/8dp4klblj660a9qv51903zzczv27k4l9-ffmpeg-7.1.1-lib/lib -lswresample -lavcodec -lavformat -lavutil

gcc /build/calibre-8.12.0/build/objects/uchardet/uchardet.o -o /build/calibre-8.12.0/src/calibre/plugins/uchardet.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -L/nix/store/gq1b2w82qcsa478nr4dxc0nvhv8i3nb0-uchardet-0.0.8/lib -luchardet

gcc /build/calibre-8.12.0/build/objects/unicode_names/unicode_names.o -o /build/calibre-8.12.0/src/calibre/plugins/unicode_names.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

gcc /build/calibre-8.12.0/build/objects/speedup/speedup.o -o /build/calibre-8.12.0/src/calibre/plugins/speedup.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -lm

gcc /build/calibre-8.12.0/build/objects/certgen/certgen.o -o /build/calibre-8.12.0/src/calibre/plugins/certgen.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -lcrypto

gcc /build/calibre-8.12.0/build/objects/html_syntax_highlighter/html.o -o /build/calibre-8.12.0/src/calibre/plugins/html_syntax_highlighter.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

gcc /build/calibre-8.12.0/build/objects/tokenizer/tokenizer.o -o /build/calibre-8.12.0/src/calibre/plugins/tokenizer.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

gcc /build/calibre-8.12.0/build/objects/_patiencediff_c/_patiencediff_c.o -o /build/calibre-8.12.0/src/calibre/plugins/_patiencediff_c.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

gcc /build/calibre-8.12.0/build/objects/icu/icu.o -o /build/calibre-8.12.0/src/calibre/plugins/icu.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -licudata -licui18n -licuuc -licuio

gcc /build/calibre-8.12.0/build/objects/matcher/matcher.o -o /build/calibre-8.12.0/src/calibre/plugins/matcher.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -licudata -licui18n -licuuc -licuio

gcc /build/calibre-8.12.0/build/objects/sqlite_custom/sqlite_custom.o -o /build/calibre-8.12.0/src/calibre/plugins/sqlite_custom.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

g++ /build/calibre-8.12.0/build/objects/sqlite_extension/sqlite_extension.o -o /build/calibre-8.12.0/src/calibre/plugins/sqlite_extension.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -licudata -licui18n -licuuc -licuio -lstemmer

gcc /build/calibre-8.12.0/build/objects/lzx/compressor.o /build/calibre-8.12.0/build/objects/lzx/lzc.o /build/calibre-8.12.0/build/objects/lzx/lzxc.o /build/calibre-8.12.0/build/objects/lzx/lzxd.o /build/calibre-8.12.0/build/objects/lzx/lzxmodule.o -o /build/calibre-8.12.0/src/calibre/plugins/lzx.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

g++ /build/calibre-8.12.0/build/objects/freetype/freetype.o -o /build/calibre-8.12.0/src/calibre/plugins/freetype.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -L/nix/store/psvw7vs0h8kfggxjxlscsv8hl9189768-freetype-2.13.3/lib -lfreetype

gcc /build/calibre-8.12.0/build/objects/msdes/des.o /build/calibre-8.12.0/build/objects/msdes/msdesmodule.o -o /build/calibre-8.12.0/src/calibre/plugins/msdes.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

gcc /build/calibre-8.12.0/build/objects/cPalmdoc/palmdoc.o -o /build/calibre-8.12.0/src/calibre/plugins/cPalmdoc.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

gcc /build/calibre-8.12.0/build/objects/bzzdec/bzzdecoder.o -o /build/calibre-8.12.0/src/calibre/plugins/bzzdec.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

g++ /build/calibre-8.12.0/build/objects/podofo/doc.o /build/calibre-8.12.0/build/objects/podofo/fonts.o /build/calibre-8.12.0/build/objects/podofo/images.o /build/calibre-8.12.0/build/objects/podofo/impose.o /build/calibre-8.12.0/build/objects/podofo/outline.o /build/calibre-8.12.0/build/objects/podofo/outlines.o /build/calibre-8.12.0/build/objects/podofo/output.o /build/calibre-8.12.0/build/objects/podofo/podofo.o /build/calibre-8.12.0/build/objects/podofo/utils.o -o /build/calibre-8.12.0/src/calibre/plugins/podofo.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -L/nix/store/vzj9jcqs3v0gm9clxb7yi3l0xnz6cy26-podofo-0.10.5/lib -lpodofo

g++ /build/calibre-8.12.0/build/objects/piper/piper.o -o /build/calibre-8.12.0/src/calibre/plugins/piper.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -L/nix/store/0i8ssirb4bbbfrr6v4i921273k6i18hv-espeak-ng-1.52.0.1-unstable-2025-09-09/lib -L/nix/store/axn9km0fzkhw2n2fgcv3qy44sr1zpn36-onnxruntime-1.22.2/lib -lespeak-ng -lonnxruntime

g++ /build/calibre-8.12.0/build/objects/html_as_json/html_as_json.o -o /build/calibre-8.12.0/src/calibre/plugins/html_as_json.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

g++ /build/calibre-8.12.0/build/objects/fast_css_transform/fast_css_transform.o -o /build/calibre-8.12.0/src/calibre/plugins/fast_css_transform.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

gcc /build/calibre-8.12.0/build/objects/fast_html_entities/html_entities.o -o /build/calibre-8.12.0/src/calibre/plugins/fast_html_entities.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic

gcc /build/calibre-8.12.0/build/objects/libusb/libusb.o -o /build/calibre-8.12.0/src/calibre/plugins/libusb.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -lusb-1.0

gcc /build/calibre-8.12.0/build/objects/libmtp/devices.o /build/calibre-8.12.0/build/objects/libmtp/libmtp.o -o /build/calibre-8.12.0/src/calibre/plugins/libmtp.so -Wall -shared -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib -lpython3.13 -Xlinker -export-dynamic -lmtp

SIPing 4 files...
/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python -m sipbuild.tools.build --verbose --no-make --qmake /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake
Querying qmake about your Qt installation...
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -query
These bindings will be built: rcc_backend.
Generating the rcc_backend bindings...
Generating the .pro file for the rcc_backend module...
Generating the top-level .pro file...
Generating the Makefiles...
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -recursive rcc_backend.pro
Info: creating stash file /build/calibre-8.12.0/build/pyqt/rcc_backend/build/.qmake.stash
Reading /build/calibre-8.12.0/build/pyqt/rcc_backend/build/rcc_backend/rcc_backend.pro
The project has been built.

/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python -m sipbuild.tools.build --verbose --no-make --qmake /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake
Querying qmake about your Qt installation...
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -query
These bindings will be built: pictureflow.
Generating the pictureflow bindings...
Generating the .pro file for the pictureflow module...
Generating the top-level .pro file...
Generating the Makefiles...
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -recursive pictureflow.pro
Info: creating stash file /build/calibre-8.12.0/build/pyqt/pictureflow/build/.qmake.stash
Reading /build/calibre-8.12.0/build/pyqt/pictureflow/build/pictureflow/pictureflow.pro
The project has been built.

/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python -m sipbuild.tools.build --verbose --no-make --qmake /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake
Querying qmake about your Qt installation...
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -query
These bindings will be built: progress_indicator.
Generating the progress_indicator bindings...
Generating the .pro file for the progress_indicator module...
Generating the top-level .pro file...
Generating the Makefiles...
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -recursive progress_indicator.pro
Info: creating stash file /build/calibre-8.12.0/build/pyqt/progress_indicator/build/.qmake.stash
Reading /build/calibre-8.12.0/build/pyqt/progress_indicator/build/progress_indicator/progress_indicator.pro
The project has been built.

/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python -m sipbuild.tools.build --verbose --no-make --qmake /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake
Querying qmake about your Qt installation...
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -query
These bindings will be built: imageops.
Generating the imageops bindings...
Generating the .pro file for the imageops module...
Generating the top-level .pro file...
Generating the Makefiles...
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -recursive imageops.pro
Info: creating stash file /build/calibre-8.12.0/build/pyqt/imageops/build/.qmake.stash
Reading /build/calibre-8.12.0/build/pyqt/imageops/build/imageops/imageops.pro
The project has been built.


####### Building rcc_backend extension #######
cd rcc_backend/ && ( test -e Makefile || /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -o Makefile /build/calibre-8.12.0/build/pyqt/rcc_backend/build/rcc_backend/rcc_backend.pro ) && make -f Makefile 
make[1]: Entering directory '/build/calibre-8.12.0/build/pyqt/rcc_backend/build/rcc_backend'
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/rcc -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o siprcc_backendcmodule.o siprcc_backendcmodule.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/rcc -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o siprcc_backendRCCResourceLibrary.o siprcc_backendRCCResourceLibrary.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/rcc -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o rcc.o ../../../../../src/calibre/utils/rcc/rcc.cpp
rm -f librcc_backend.so
g++ -Wl,--version-script=rcc_backend.exp -Wl,-O1 -Wl,-rpath,/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib -shared -o librcc_backend.so siprcc_backendcmodule.o siprcc_backendRCCResourceLibrary.o rcc.o  /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Core.so -lpthread    
cp -f librcc_backend.so rcc_backend.cpython-313-x86_64-linux-gnu.so
make[1]: Leaving directory '/build/calibre-8.12.0/build/pyqt/rcc_backend/build/rcc_backend'

####### Building pictureflow extension #######
cd pictureflow/ && ( test -e Makefile || /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -o Makefile /build/calibre-8.12.0/build/pyqt/pictureflow/build/pictureflow/pictureflow.pro ) && make -f Makefile 
make[1]: Entering directory '/build/calibre-8.12.0/build/pyqt/pictureflow/build/pictureflow'
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o sippictureflowcmodule.o sippictureflowcmodule.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o sippictureflowPictureFlow.o sippictureflowPictureFlow.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o sippictureflowFlowImages.o sippictureflowFlowImages.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o pictureflow.o ../../../../../src/calibre/gui2/pictureflow/pictureflow.cpp
g++ -pipe -O2 -fno-exceptions -Wall -Wextra -dM -E -o moc_predefs.h /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/features/data/dummy.cpp
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/moc -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/calibre-8.12.0/build/pyqt/pictureflow/build/pictureflow/moc_predefs.h -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -I/build/calibre-8.12.0/build/pyqt/pictureflow/build/pictureflow -I/build/calibre-8.12.0/build/pyqt/pictureflow/build/pictureflow -I/build/calibre-8.12.0/build/pyqt/pictureflow/build -I/build/calibre-8.12.0/src/calibre/gui2/pictureflow -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I/nix/store/1fjc9wjx9y47fzkjdjpjwcqcx45q2dyl-libxml2-2.15.0-dev/include -I/nix/store/12dym0l2sb5qj98nk8q47cim5iav3z4n-libxslt-1.1.43-dev/include -I/nix/store/4vm27ldxmphlgyj3vf1h7dlgvj5hvj0w-openssl-3.6.0-dev/include -I/nix/store/9hpipw45rkdfd37nzsi644c0s4gd3bbn-sqlite-3.50.4-dev/include -I/nix/store/hwqbid7b85dfdvyj0ckgi2c6a4ir653q-zlib-1.3.1-dev/include -I/nix/store/zxd9sjrf10s65hfxrb08027bajplg5ks-libglvnd-1.7.0-dev/include -I/nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include -I/nix/store/izaxd55idp7vqyxsw8kci0y4d12zbc7h-harfbuzz-12.1.0-dev/include -I/nix/store/xpwg3r0dcmn431h2ms1j0zq66ag3qsb7-graphite2-1.3.14-dev/include -I/nix/store/jawdm8mqgnadv7daprh2315asb7lgyr7-icu4c-76.1-dev/include -I/nix/store/mfnqd0l258v2vdyxynbw2dq129z7sad3-libjpeg-turbo-3.1.2-dev/include -I/nix/store/1hkdki45cpkpkmszjm3mafac1igj6qyf-libpng-apng-1.6.50-dev/include -I/nix/store/7f7jxszkvdpwp3y6py3mfhmm8nsh72zl-pcre2-10.46-dev/include -I/nix/store/v12k3k3nbhhqmwcvzbsljr135wbrwnsr-zstd-1.5.7-dev/include -I/nix/store/gcszgyxbhhiyj2fv0linzhrs6nmcpd0k-libb2-0.98.1/include -I/nix/store/w1l39gkqm6h5rphi113r4jkqk8hd7d7x-md4c-0.5.2-dev/include -I/nix/store/rskzdih66z6x4sw8sji3n37jl84gh8fw-double-conversion-3.3.1/include -I/nix/store/bd8bk81ncid8f2c5hg257dcwgjg66897-libproxy-0.5.11-dev/include -I/nix/store/n90ph158nyi3m13ckawyall5sxylmmgd-dbus-1.14.10-dev/include -I/nix/store/dhbbj5vc315ryrbq8vakb9sr4c8cb7jb-expat-2.7.3-dev/include -I/nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/include -I/nix/store/z0hijbjl01x3xwqwmabddhj7l9nm7zy5-libffi-3.5.2-dev/include -I/nix/store/m5zldis61kjiylqpxf7jaxs0jsmfq6j4-gettext-0.25.1/include -I/nix/store/lbf3iacxyxkspzaq63shy7pb7lnqabw0-glibc-iconv-2.40/include -I/nix/store/ci8l1pnw5j8iz0bkkxzj70ycchqkp3dr-unixODBC-2.3.12/include -I/nix/store/ivc4nz7212q3jx326pr07gx5smjw5h5g-mariadb-connector-odbc-3.2.6/include -I/nix/store/31x2j1zsjl2cyq6vx9bvfc1y5169ql21-systemd-258-dev/include -I/nix/store/9yplk973zq742fxf39gh4s39c2p9nn3w-util-linux-2.41.2-dev/include -I/nix/store/98g8c0wb6kfp72qwq02mwydr2s5zq336-mtdev-1.1.7/include -I/nix/store/kh5x469fyqyjfpf48czwz2zhams5wg3w-lksctp-tools-1.0.21/include -I/nix/store/diz6m0dq130nhc958a785hv7yfla840h-libselinux-3.8.1-dev/include -I/nix/store/zgx0hlipp23mmb52jfan976d7kjc5aln-libsepol-3.8.1-dev/include -I/nix/store/0cbbh42c3bgbryibp9h9aj3ljssia0b3-lttng-ust-2.14.0-dev/include -I/nix/store/c02bl1qb1zbwidysz74yg9cicysgjak5-liburcu-0.15.3-dev/include -I/nix/store/1k1r8n4drci4380pmpa1i8ds6lbrrwzl-libthai-0.1.29-dev/include -I/nix/store/qy6wc8j2pnsi5hp7h8xrjy85a6fzs47d-libdrm-2.4.126-dev/include -I/nix/store/1i90vxb1qizk37bjarnw8i2747hyzi87-mesa-libgbm-25.1.0/include -I/nix/store/vyh9zfyw9wr0zhgyi0v27gdfbkvswfsp-libdatrie-2019-12-20-dev/include -I/nix/store/fsbwpgmwyxaaam789r85qqqxqqh7agy1-systemd-minimal-libs-258-dev/include -I/nix/store/ip8lx91f7w540zinadr4zk32xi1hq5ky-fontconfig-2.17.1-dev/include -I/nix/store/104x1y8lq59bnmh71vcvym57grcdzc9b-freetype-2.13.3-dev/include -I/nix/store/i20l7xn2a2yxdalwc2c8yp29dia5v2j7-bzip2-1.0.8-dev/include -I/nix/store/r5dnrkpnds4xi52cdwakbjvvx049cj3x-brotli-1.1.0-dev/include -I/nix/store/20q72vi8wdb7j6p9sdnpi32477j6nv2z-libx11-1.8.12-dev/include -I/nix/store/nml7jra2yzxg133ssim80aj39f4668gc-xorgproto-2024.1/include -I/nix/store/swamricxmcsgbc1lpmm5wrn40v206z2k-libxcomposite-0.4.6-dev/include -I/nix/store/mq0lwzxs972sldhnplpdqa35638kdba8-libxfixes-6.0.2-dev/include -I/nix/store/c70mx04ih0h6lnyqji8hgh7q1hgwcg59-libxext-1.3.6-dev/include -I/nix/store/psd6a1kxjs4xyrqxy623s2948k0y5ash-libxau-1.0.12-dev/include -I/nix/store/x4srm2fvqr2rnh4pc7sy43y4b0lgxc3h-libxi-1.8.2-dev/include -I/nix/store/xgc6bxmjmsw5qd8yfr22cqc8x215j8cs-libxrender-0.9.12-dev/include -I/nix/store/27czksni7m3kji791lvfdl40n99f71q8-libxcb-1.17.0-dev/include -I/nix/store/anzq0yqha04vzs47v32nisyqf9dqak9j-libxkbcommon-1.11.0-dev/include -I/nix/store/3a0jl8bl3rphxg11vkybhvfdmyych2r6-libxcb-util-0.4.1-dev/include -I/nix/store/16cv4b2yhxbybksvbn9a4a0i4wjkks5g-libxcb-image-0.4.1-dev/include -I/nix/store/mjj4638gwg2w5fli4a3qamgam9ykp259-libxcb-keysyms-0.4.1-dev/include -I/nix/store/5800nal7ppwafblfhzcr9dr6507jylf4-libxcb-render-util-0.3.10-dev/include -I/nix/store/lm7zhswyrln1krx9rs0nsix4g17dwkx1-libxcb-wm-0.4.2-dev/include -I/nix/store/bzbl8b8rmn71m69rjmiw7vbynl23n4yq-libxdmcp-1.1.5-dev/include -I/nix/store/c6ccfpn6zzjmdna716shx99q7wnb0qzz-libxtst-1.2.5/include -I/nix/store/iild11xl0bzj8g9rwr4gifrnk7bgj3y2-libxcb-cursor-0.1.6-dev/include -I/nix/store/i977dcix3zc1r4k0sb6s35576ghachlv-libepoxy-1.5.10-dev/include -I/nix/store/rlmk68cdnpi4z13wf4q5y05xq66j502f-cups-2.4.14-dev/include -I/nix/store/00qkznrigrh3axfkx2zlb9dxbf3p976m-gmp-with-cxx-6.3.0-dev/include -I/nix/store/465lj8xn3vp4xfand16iqlwx1kqgc4id-wayland-1.24.0-dev/include -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include -I/nix/store/yymvayky8kkrhd3hback947v1x2fgafx-gtk+3-3.24.49-dev/include -I/nix/store/fxkq0ghfhxh81d2r6hy5mn7r8ng3rgw1-at-spi2-core-2.56.2-dev/include -I/nix/store/qzl1rm9n79k7019r0mm5cxvgy5h28lfi-cairo-1.18.4-dev/include -I/nix/store/zx88hmmi1an1gfyrfbzm4ga77qii30d5-pixman-0.46.4/include -I/nix/store/l9x5qbzawkmsm1z7k0cd754hni84lynx-fribidi-1.0.16-dev/include -I/nix/store/1czky7inzmyir9421d8aybahp51lf2ds-gdk-pixbuf-2.42.12-dev/include -I/nix/store/ks8qbv15kvqsixbhs1vwy0nnh17y5fga-libtiff-4.7.1-dev/include -I/nix/store/03iq7iqv9avzxhxpf791n0asqg11rj3a-gsettings-desktop-schemas-48.0/include -I/nix/store/zqma24cl2d96xbgqd97jkphnc9x1w5la-libice-1.1.2-dev/include -I/nix/store/vb5a0cp9npq3935fblc25abd5dw4zijv-libsm-1.2.6-dev/include -I/nix/store/b4pcdy9zqngjk0c6ylj1l488wqcpadba-libxcursor-1.2.3-dev/include -I/nix/store/whqdf3pw9mkrbldxg53jx0ci123v9n03-libxdamage-1.1.6-dev/include -I/nix/store/5rp02cimdx9nb8ar67i2ykjgx2h3zxaz-libxrandr-1.5.4-dev/include -I/nix/store/8xd82yxllimranyhgx3372c16iydxgsa-pango-1.56.4-dev/include -I/nix/store/y2kz6kw58c3hdya6h7xx308v3vj2p023-libxft-2.3.9-dev/include -I/nix/store/vwh7p3pd2aimkw1973hafzvrb85wal9v-wayland-protocols-1.45/include -I/nix/store/27hzlciba186v64g6c50p0kgdc7rdw84-libxinerama-1.1.5-dev/include -I/nix/store/klw4y0cc4npl0kxgjgvn9bx9p3fy97nd-librsvg-2.61.1-dev/include -I/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/include -I/nix/store/3qn06sz2gx4grrppgwm2wcjr8lnm5m4m-abseil-cpp-20250814.1/include -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include -I/nix/store/0i8ssirb4bbbfrr6v4i921273k6i18hv-espeak-ng-1.52.0.1-unstable-2025-09-09/include -I/nix/store/ffd05fd1mkprx1phcw603rvcnk75jb2m-ffmpeg-7.1.1-dev/include -I/nix/store/xq4i20npazkir15s432fspki6hbxy9lz-hunspell-1.7.2-dev/include -I/nix/store/h9240fq9d5ycqsqrsrssxdpkppm78q69-hyphen-2.8.8/include -I/nix/store/0v9bx5qgq6kya51h85marj9a5mcis129-imagemagick-7.1.2-7-dev/include -I/nix/store/b65dj8iryqd1bss2qlg5ipxqndngcl9n-curl-8.16.0-dev/include -I/nix/store/jskkvr36pxdasygya2v681fx2dkpnc3w-krb5-1.22.1-dev/include -I/nix/store/710f10kd7vppa8wd3lxrvj51gz7v1nk1-nghttp2-1.67.1-dev/include -I/nix/store/qviyg73dvs1cf4f0ggafprwvwi192bs9-nghttp3-1.12.0-dev/include -I/nix/store/nff0nifv0g3pg4djn86rfniz1sp022r7-ngtcp2-1.15.1-dev/include -I/nix/store/6h9ffn5nwcilirkgva4hb99rnhmjxnqf-libidn2-2.3.8-dev/include -I/nix/store/xshi6pdd825v5pzg3h94sxdxa8ap3liq-libpsl-0.21.5-dev/include -I/nix/store/3171192n3540d42bc380cv00vzn6hyhs-libssh2-1.11.1-dev/include -I/nix/store/6vxqzmlq8acapwzssss59lxnzs0mkdz5-lcms2-2.17-dev/include -I/nix/store/vxvpdfl4k0gqh3nhmx8w9pz04c60p1ls-libxt-1.3.1-dev/include -I/nix/store/0vdhbsw15wcllh9q0jvhyzgn8asmavfi-libwebp-1.6.0/include -I/nix/store/108ma555wa88kyc933lpsmhnaymiygax-fftw-double-3.3.10-dev/include -I/nix/store/bm7g2vzfs7yymhvwhcn7iri1975ncqdg-libmtp-1.1.22-dev/include -I/nix/store/cf1am3nmfdq0qkqxwiknkx2hcwv6jjmh-libusb-1.0.29-dev/include -I/nix/store/m83sm3bi3p0x53mgiw5cql8hh17fa2d8-libstemmer-2.2.0/include -I/nix/store/rhxz2qkzi83k3jsinhk0gkffjk2kg1l8-uchardet-0.0.8-dev/include -I/nix/store/5z36lrf98xrwam8zhyj4f9r6w8m5ibdi-onnxruntime-1.22.2-dev/include -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -I/nix/store/8k7wsrfszf92vw771z0jqrl4khk84xlc-poppler-utils-25.07.0-dev/include -I/nix/store/dk92mvprl2x1d5gqbwa5g3ja0kvn99k5-openjpeg-2.5.2-dev/include -I/nix/store/v788nilz3a8r0vlrzb7ia715qx7h1vjp-nss-3.112.2-dev/include -I/nix/store/vvqg8aykcmcd7kf99yn902k0s3wqsjwl-nspr-4.37-dev/include -I/nix/store/0p46ymm9bizgirlnl8a4v0105d8zn9rw-qtlanguageserver-6.10.0/include -I/nix/store/cnmx3qxzizqk4zl0z0x43jmbfnq3k4ci-qtshadertools-6.10.0/include -I/nix/store/h987nkqyalnmrlp9k33hzcdc9vdalz9j-qtsvg-6.10.0/include -I/nix/store/rz0lc8irp5knfzwakm86p3ifkflr1w1i-qtdeclarative-6.10.0/include -I/nix/store/pkr8v6abdl7y49jw2z2i0w95zzdbsqar-qtwayland-6.10.0/include -I/nix/store/kynxvx79i5h7jfwd12v07k0mbcfdgvd9-python3-3.13.8-env/include -I/nix/store/8a8dp5sp63669faffr7nq4ywnlkxijcl-python3.13-torch-2.8.0-dev/include -I/nix/store/hy054p9792zipja99wbjik86ysr4dqs4-python3.13-pybind11-3.0.1/include -I/nix/store/g8clqb6n3y12d7xllbbql4jx1d7vjv48-speech-dispatcher-0.12.1/include -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0 -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/backward -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/include -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/include-fixed -I/nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include ../../../../../src/calibre/gui2/pictureflow/pictureflow.h -o moc_pictureflow.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/pictureflow -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o moc_pictureflow.o moc_pictureflow.cpp
rm -f libpictureflow.so
g++ -Wl,--version-script=pictureflow.exp -Wl,-O1 -Wl,-rpath,/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib -Wl,-rpath-link,/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib -shared -o libpictureflow.so sippictureflowcmodule.o sippictureflowPictureFlow.o sippictureflowFlowImages.o pictureflow.o moc_pictureflow.o  /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Widgets.so -lQt6Gui /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Gui.so -lQt6Core /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Core.so -lpthread -lGLX -lOpenGL    
cp -f libpictureflow.so pictureflow.cpython-313-x86_64-linux-gnu.so
make[1]: Leaving directory '/build/calibre-8.12.0/build/pyqt/pictureflow/build/pictureflow'

####### Building progress_indicator extension #######
cd progress_indicator/ && ( test -e Makefile || /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -o Makefile /build/calibre-8.12.0/build/pyqt/progress_indicator/build/progress_indicator/progress_indicator.pro ) && make -f Makefile 
make[1]: Entering directory '/build/calibre-8.12.0/build/pyqt/progress_indicator/build/progress_indicator'
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o sipprogress_indicatorcmodule.o sipprogress_indicatorcmodule.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o sipprogress_indicatorQProgressIndicator.o sipprogress_indicatorQProgressIndicator.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o sipprogress_indicatorSpinAnimator.o sipprogress_indicatorSpinAnimator.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o sipprogress_indicatorCalibreStyle.o sipprogress_indicatorCalibreStyle.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o CalibreStyle.o ../../../../../src/calibre/gui2/progress_indicator/CalibreStyle.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o QProgressIndicator.o ../../../../../src/calibre/gui2/progress_indicator/QProgressIndicator.cpp
g++ -pipe -O2 -fno-exceptions -Wall -Wextra -dM -E -o moc_predefs.h /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/features/data/dummy.cpp
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/moc -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/calibre-8.12.0/build/pyqt/progress_indicator/build/progress_indicator/moc_predefs.h -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -I/build/calibre-8.12.0/build/pyqt/progress_indicator/build/progress_indicator -I/build/calibre-8.12.0/build/pyqt/progress_indicator/build/progress_indicator -I/build/calibre-8.12.0/build/pyqt/progress_indicator/build -I/build/calibre-8.12.0/src/calibre/gui2/progress_indicator -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I/nix/store/1fjc9wjx9y47fzkjdjpjwcqcx45q2dyl-libxml2-2.15.0-dev/include -I/nix/store/12dym0l2sb5qj98nk8q47cim5iav3z4n-libxslt-1.1.43-dev/include -I/nix/store/4vm27ldxmphlgyj3vf1h7dlgvj5hvj0w-openssl-3.6.0-dev/include -I/nix/store/9hpipw45rkdfd37nzsi644c0s4gd3bbn-sqlite-3.50.4-dev/include -I/nix/store/hwqbid7b85dfdvyj0ckgi2c6a4ir653q-zlib-1.3.1-dev/include -I/nix/store/zxd9sjrf10s65hfxrb08027bajplg5ks-libglvnd-1.7.0-dev/include -I/nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include -I/nix/store/izaxd55idp7vqyxsw8kci0y4d12zbc7h-harfbuzz-12.1.0-dev/include -I/nix/store/xpwg3r0dcmn431h2ms1j0zq66ag3qsb7-graphite2-1.3.14-dev/include -I/nix/store/jawdm8mqgnadv7daprh2315asb7lgyr7-icu4c-76.1-dev/include -I/nix/store/mfnqd0l258v2vdyxynbw2dq129z7sad3-libjpeg-turbo-3.1.2-dev/include -I/nix/store/1hkdki45cpkpkmszjm3mafac1igj6qyf-libpng-apng-1.6.50-dev/include -I/nix/store/7f7jxszkvdpwp3y6py3mfhmm8nsh72zl-pcre2-10.46-dev/include -I/nix/store/v12k3k3nbhhqmwcvzbsljr135wbrwnsr-zstd-1.5.7-dev/include -I/nix/store/gcszgyxbhhiyj2fv0linzhrs6nmcpd0k-libb2-0.98.1/include -I/nix/store/w1l39gkqm6h5rphi113r4jkqk8hd7d7x-md4c-0.5.2-dev/include -I/nix/store/rskzdih66z6x4sw8sji3n37jl84gh8fw-double-conversion-3.3.1/include -I/nix/store/bd8bk81ncid8f2c5hg257dcwgjg66897-libproxy-0.5.11-dev/include -I/nix/store/n90ph158nyi3m13ckawyall5sxylmmgd-dbus-1.14.10-dev/include -I/nix/store/dhbbj5vc315ryrbq8vakb9sr4c8cb7jb-expat-2.7.3-dev/include -I/nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/include -I/nix/store/z0hijbjl01x3xwqwmabddhj7l9nm7zy5-libffi-3.5.2-dev/include -I/nix/store/m5zldis61kjiylqpxf7jaxs0jsmfq6j4-gettext-0.25.1/include -I/nix/store/lbf3iacxyxkspzaq63shy7pb7lnqabw0-glibc-iconv-2.40/include -I/nix/store/ci8l1pnw5j8iz0bkkxzj70ycchqkp3dr-unixODBC-2.3.12/include -I/nix/store/ivc4nz7212q3jx326pr07gx5smjw5h5g-mariadb-connector-odbc-3.2.6/include -I/nix/store/31x2j1zsjl2cyq6vx9bvfc1y5169ql21-systemd-258-dev/include -I/nix/store/9yplk973zq742fxf39gh4s39c2p9nn3w-util-linux-2.41.2-dev/include -I/nix/store/98g8c0wb6kfp72qwq02mwydr2s5zq336-mtdev-1.1.7/include -I/nix/store/kh5x469fyqyjfpf48czwz2zhams5wg3w-lksctp-tools-1.0.21/include -I/nix/store/diz6m0dq130nhc958a785hv7yfla840h-libselinux-3.8.1-dev/include -I/nix/store/zgx0hlipp23mmb52jfan976d7kjc5aln-libsepol-3.8.1-dev/include -I/nix/store/0cbbh42c3bgbryibp9h9aj3ljssia0b3-lttng-ust-2.14.0-dev/include -I/nix/store/c02bl1qb1zbwidysz74yg9cicysgjak5-liburcu-0.15.3-dev/include -I/nix/store/1k1r8n4drci4380pmpa1i8ds6lbrrwzl-libthai-0.1.29-dev/include -I/nix/store/qy6wc8j2pnsi5hp7h8xrjy85a6fzs47d-libdrm-2.4.126-dev/include -I/nix/store/1i90vxb1qizk37bjarnw8i2747hyzi87-mesa-libgbm-25.1.0/include -I/nix/store/vyh9zfyw9wr0zhgyi0v27gdfbkvswfsp-libdatrie-2019-12-20-dev/include -I/nix/store/fsbwpgmwyxaaam789r85qqqxqqh7agy1-systemd-minimal-libs-258-dev/include -I/nix/store/ip8lx91f7w540zinadr4zk32xi1hq5ky-fontconfig-2.17.1-dev/include -I/nix/store/104x1y8lq59bnmh71vcvym57grcdzc9b-freetype-2.13.3-dev/include -I/nix/store/i20l7xn2a2yxdalwc2c8yp29dia5v2j7-bzip2-1.0.8-dev/include -I/nix/store/r5dnrkpnds4xi52cdwakbjvvx049cj3x-brotli-1.1.0-dev/include -I/nix/store/20q72vi8wdb7j6p9sdnpi32477j6nv2z-libx11-1.8.12-dev/include -I/nix/store/nml7jra2yzxg133ssim80aj39f4668gc-xorgproto-2024.1/include -I/nix/store/swamricxmcsgbc1lpmm5wrn40v206z2k-libxcomposite-0.4.6-dev/include -I/nix/store/mq0lwzxs972sldhnplpdqa35638kdba8-libxfixes-6.0.2-dev/include -I/nix/store/c70mx04ih0h6lnyqji8hgh7q1hgwcg59-libxext-1.3.6-dev/include -I/nix/store/psd6a1kxjs4xyrqxy623s2948k0y5ash-libxau-1.0.12-dev/include -I/nix/store/x4srm2fvqr2rnh4pc7sy43y4b0lgxc3h-libxi-1.8.2-dev/include -I/nix/store/xgc6bxmjmsw5qd8yfr22cqc8x215j8cs-libxrender-0.9.12-dev/include -I/nix/store/27czksni7m3kji791lvfdl40n99f71q8-libxcb-1.17.0-dev/include -I/nix/store/anzq0yqha04vzs47v32nisyqf9dqak9j-libxkbcommon-1.11.0-dev/include -I/nix/store/3a0jl8bl3rphxg11vkybhvfdmyych2r6-libxcb-util-0.4.1-dev/include -I/nix/store/16cv4b2yhxbybksvbn9a4a0i4wjkks5g-libxcb-image-0.4.1-dev/include -I/nix/store/mjj4638gwg2w5fli4a3qamgam9ykp259-libxcb-keysyms-0.4.1-dev/include -I/nix/store/5800nal7ppwafblfhzcr9dr6507jylf4-libxcb-render-util-0.3.10-dev/include -I/nix/store/lm7zhswyrln1krx9rs0nsix4g17dwkx1-libxcb-wm-0.4.2-dev/include -I/nix/store/bzbl8b8rmn71m69rjmiw7vbynl23n4yq-libxdmcp-1.1.5-dev/include -I/nix/store/c6ccfpn6zzjmdna716shx99q7wnb0qzz-libxtst-1.2.5/include -I/nix/store/iild11xl0bzj8g9rwr4gifrnk7bgj3y2-libxcb-cursor-0.1.6-dev/include -I/nix/store/i977dcix3zc1r4k0sb6s35576ghachlv-libepoxy-1.5.10-dev/include -I/nix/store/rlmk68cdnpi4z13wf4q5y05xq66j502f-cups-2.4.14-dev/include -I/nix/store/00qkznrigrh3axfkx2zlb9dxbf3p976m-gmp-with-cxx-6.3.0-dev/include -I/nix/store/465lj8xn3vp4xfand16iqlwx1kqgc4id-wayland-1.24.0-dev/include -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include -I/nix/store/yymvayky8kkrhd3hback947v1x2fgafx-gtk+3-3.24.49-dev/include -I/nix/store/fxkq0ghfhxh81d2r6hy5mn7r8ng3rgw1-at-spi2-core-2.56.2-dev/include -I/nix/store/qzl1rm9n79k7019r0mm5cxvgy5h28lfi-cairo-1.18.4-dev/include -I/nix/store/zx88hmmi1an1gfyrfbzm4ga77qii30d5-pixman-0.46.4/include -I/nix/store/l9x5qbzawkmsm1z7k0cd754hni84lynx-fribidi-1.0.16-dev/include -I/nix/store/1czky7inzmyir9421d8aybahp51lf2ds-gdk-pixbuf-2.42.12-dev/include -I/nix/store/ks8qbv15kvqsixbhs1vwy0nnh17y5fga-libtiff-4.7.1-dev/include -I/nix/store/03iq7iqv9avzxhxpf791n0asqg11rj3a-gsettings-desktop-schemas-48.0/include -I/nix/store/zqma24cl2d96xbgqd97jkphnc9x1w5la-libice-1.1.2-dev/include -I/nix/store/vb5a0cp9npq3935fblc25abd5dw4zijv-libsm-1.2.6-dev/include -I/nix/store/b4pcdy9zqngjk0c6ylj1l488wqcpadba-libxcursor-1.2.3-dev/include -I/nix/store/whqdf3pw9mkrbldxg53jx0ci123v9n03-libxdamage-1.1.6-dev/include -I/nix/store/5rp02cimdx9nb8ar67i2ykjgx2h3zxaz-libxrandr-1.5.4-dev/include -I/nix/store/8xd82yxllimranyhgx3372c16iydxgsa-pango-1.56.4-dev/include -I/nix/store/y2kz6kw58c3hdya6h7xx308v3vj2p023-libxft-2.3.9-dev/include -I/nix/store/vwh7p3pd2aimkw1973hafzvrb85wal9v-wayland-protocols-1.45/include -I/nix/store/27hzlciba186v64g6c50p0kgdc7rdw84-libxinerama-1.1.5-dev/include -I/nix/store/klw4y0cc4npl0kxgjgvn9bx9p3fy97nd-librsvg-2.61.1-dev/include -I/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/include -I/nix/store/3qn06sz2gx4grrppgwm2wcjr8lnm5m4m-abseil-cpp-20250814.1/include -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include -I/nix/store/0i8ssirb4bbbfrr6v4i921273k6i18hv-espeak-ng-1.52.0.1-unstable-2025-09-09/include -I/nix/store/ffd05fd1mkprx1phcw603rvcnk75jb2m-ffmpeg-7.1.1-dev/include -I/nix/store/xq4i20npazkir15s432fspki6hbxy9lz-hunspell-1.7.2-dev/include -I/nix/store/h9240fq9d5ycqsqrsrssxdpkppm78q69-hyphen-2.8.8/include -I/nix/store/0v9bx5qgq6kya51h85marj9a5mcis129-imagemagick-7.1.2-7-dev/include -I/nix/store/b65dj8iryqd1bss2qlg5ipxqndngcl9n-curl-8.16.0-dev/include -I/nix/store/jskkvr36pxdasygya2v681fx2dkpnc3w-krb5-1.22.1-dev/include -I/nix/store/710f10kd7vppa8wd3lxrvj51gz7v1nk1-nghttp2-1.67.1-dev/include -I/nix/store/qviyg73dvs1cf4f0ggafprwvwi192bs9-nghttp3-1.12.0-dev/include -I/nix/store/nff0nifv0g3pg4djn86rfniz1sp022r7-ngtcp2-1.15.1-dev/include -I/nix/store/6h9ffn5nwcilirkgva4hb99rnhmjxnqf-libidn2-2.3.8-dev/include -I/nix/store/xshi6pdd825v5pzg3h94sxdxa8ap3liq-libpsl-0.21.5-dev/include -I/nix/store/3171192n3540d42bc380cv00vzn6hyhs-libssh2-1.11.1-dev/include -I/nix/store/6vxqzmlq8acapwzssss59lxnzs0mkdz5-lcms2-2.17-dev/include -I/nix/store/vxvpdfl4k0gqh3nhmx8w9pz04c60p1ls-libxt-1.3.1-dev/include -I/nix/store/0vdhbsw15wcllh9q0jvhyzgn8asmavfi-libwebp-1.6.0/include -I/nix/store/108ma555wa88kyc933lpsmhnaymiygax-fftw-double-3.3.10-dev/include -I/nix/store/bm7g2vzfs7yymhvwhcn7iri1975ncqdg-libmtp-1.1.22-dev/include -I/nix/store/cf1am3nmfdq0qkqxwiknkx2hcwv6jjmh-libusb-1.0.29-dev/include -I/nix/store/m83sm3bi3p0x53mgiw5cql8hh17fa2d8-libstemmer-2.2.0/include -I/nix/store/rhxz2qkzi83k3jsinhk0gkffjk2kg1l8-uchardet-0.0.8-dev/include -I/nix/store/5z36lrf98xrwam8zhyj4f9r6w8m5ibdi-onnxruntime-1.22.2-dev/include -I/nix/store/kc343imljm26kcxvl2hmraylxsxcddb4-podofo-0.10.5-dev/include -I/nix/store/8k7wsrfszf92vw771z0jqrl4khk84xlc-poppler-utils-25.07.0-dev/include -I/nix/store/dk92mvprl2x1d5gqbwa5g3ja0kvn99k5-openjpeg-2.5.2-dev/include -I/nix/store/v788nilz3a8r0vlrzb7ia715qx7h1vjp-nss-3.112.2-dev/include -I/nix/store/vvqg8aykcmcd7kf99yn902k0s3wqsjwl-nspr-4.37-dev/include -I/nix/store/0p46ymm9bizgirlnl8a4v0105d8zn9rw-qtlanguageserver-6.10.0/include -I/nix/store/cnmx3qxzizqk4zl0z0x43jmbfnq3k4ci-qtshadertools-6.10.0/include -I/nix/store/h987nkqyalnmrlp9k33hzcdc9vdalz9j-qtsvg-6.10.0/include -I/nix/store/rz0lc8irp5knfzwakm86p3ifkflr1w1i-qtdeclarative-6.10.0/include -I/nix/store/pkr8v6abdl7y49jw2z2i0w95zzdbsqar-qtwayland-6.10.0/include -I/nix/store/kynxvx79i5h7jfwd12v07k0mbcfdgvd9-python3-3.13.8-env/include -I/nix/store/8a8dp5sp63669faffr7nq4ywnlkxijcl-python3.13-torch-2.8.0-dev/include -I/nix/store/hy054p9792zipja99wbjik86ysr4dqs4-python3.13-pybind11-3.0.1/include -I/nix/store/g8clqb6n3y12d7xllbbql4jx1d7vjv48-speech-dispatcher-0.12.1/include -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0 -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/backward -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/include -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include -I/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0/include-fixed -I/nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include ../../../../../src/calibre/gui2/progress_indicator/QProgressIndicator.h -o moc_QProgressIndicator.cpp
g++ -c -pipe -O2 -fno-exceptions -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_EXCEPTIONS -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/gui2/progress_indicator -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o moc_QProgressIndicator.o moc_QProgressIndicator.cpp
rm -f libprogress_indicator.so
g++ -Wl,--version-script=progress_indicator.exp -Wl,-O1 -Wl,-rpath,/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib -Wl,-rpath-link,/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib -shared -o libprogress_indicator.so sipprogress_indicatorcmodule.o sipprogress_indicatorQProgressIndicator.o sipprogress_indicatorSpinAnimator.o sipprogress_indicatorCalibreStyle.o CalibreStyle.o QProgressIndicator.o moc_QProgressIndicator.o  /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Widgets.so -lQt6Gui /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Gui.so -lQt6Core /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Core.so -lpthread -lGLX -lOpenGL    
cp -f libprogress_indicator.so progress_indicator.cpython-313-x86_64-linux-gnu.so
make[1]: Leaving directory '/build/calibre-8.12.0/build/pyqt/progress_indicator/build/progress_indicator'

####### Building imageops extension #######
cd imageops/ && ( test -e Makefile || /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmake -o Makefile /build/calibre-8.12.0/build/pyqt/imageops/build/imageops/imageops.pro ) && make -f Makefile 
make[1]: Entering directory '/build/calibre-8.12.0/build/pyqt/imageops/build/imageops'
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/imageops -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o sipimageopscmodule.o sipimageopscmodule.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/imageops -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o imageops.o ../../../../../src/calibre/utils/imageops/imageops.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/imageops -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o ordered_dither.o ../../../../../src/calibre/utils/imageops/ordered_dither.cpp
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -I. -I.. -I../../../../../src/calibre/utils/imageops -I/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/include/python3.13 -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtWidgets -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtGui -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/include/QtCore -I. -I/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/mkspecs/linux-g++ -o quantize.o ../../../../../src/calibre/utils/imageops/quantize.cpp
rm -f libimageops.so
g++ -Wl,--version-script=imageops.exp -Wl,-O1 -Wl,-rpath,/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib -Wl,-rpath-link,/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib -shared -o libimageops.so sipimageopscmodule.o imageops.o ordered_dither.o quantize.o  /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Widgets.so -lQt6Gui /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Gui.so -lQt6Core /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/libQt6Core.so -lpthread -lGLX -lOpenGL    
cp -f libimageops.so imageops.cpython-313-x86_64-linux-gnu.so
make[1]: Leaving directory '/build/calibre-8.12.0/build/pyqt/imageops/build/imageops'

####### Building headless QPA plugin #######
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Configuring done (8.9s)
CMake Error at CMakeLists.txt:8 (target_link_libraries):
  Target "headless" links to:

    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



-- Generating done (0.1s)
CMake Generate step failed.  Build files cannot be regenerated correctly.
Error while executing: cmake -S /build/calibre-8.12.0/src/calibre/headless

Traceback (most recent call last):
  File "/build/calibre-8.12.0/setup.py", line 131, in <module>
    sys.exit(main())
             ~~~~^^
  File "/build/calibre-8.12.0/setup.py", line 116, in main
    command.run_all(opts)
    ~~~~~~~~~~~~~~~^^^^^^
  File "/build/calibre-8.12.0/setup/__init__.py", line 250, in run_all
    self.run_cmd(self, opts)
    ~~~~~~~~~~~~^^^^^^^^^^^^
  File "/build/calibre-8.12.0/setup/__init__.py", line 240, in run_cmd
    self.run_cmd(scmd, opts)
    ~~~~~~~~~~~~^^^^^^^^^^^^
  File "/build/calibre-8.12.0/setup/__init__.py", line 244, in run_cmd
    cmd.run(opts)
    ~~~~~~~^^^^^^
  File "/build/calibre-8.12.0/setup/build.py", line 512, in run
    self.build_headless()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/build/calibre-8.12.0/setup/build.py", line 664, in build_headless
    self.check_call(cmd + ['-S', os.path.dirname(sources[0])])
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/calibre-8.12.0/setup/build.py", line 623, in check_call
    subprocess.check_call(*args, **kwargs)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['cmake', '-S', '/build/calibre-8.12.0/src/calibre/headless']' returned non-zero exit status 1.
```
