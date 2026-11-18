From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_gfx: 1.0.4 -> 1.1.0
Date: Wed, 18 Nov 2026 19:55:09 +0000
Message-ID: <588995.c6989852952@nixpkgs.nixlore.dev>
In-Reply-To: <588995@nixpkgs.nixlore.dev>
References: <588995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588995#issuecomment-6989852952
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588995`
Commit: `8b63a7e73c0f3bb969970082d549eda657fd4479`

---
### `x86_64-linux`

  ❌ 21 packages failed to build:

- haskellPackages.sdl2-gfx
- haskellPackages.spade
- idrisPackages.pacman
- idrisPackages.sdl2
- jimtcl
- openocd
- openocd-adi
- openocd-rp2040
- python313Packages.pysdl2
- python313Packages.pytmx
- python314Packages.pysdl2
- python314Packages.pytmx
- python314Packages.vulkan
- haskellPackages.grid-proto
- python313Packages.vulkan
- freedink
- tuxpaint
- upscaler
- cfclient
- tinygo
- go-away

  ✅ 6 packages built:

- SDL2_gfx
- mepo
- hail
- tennix
- ultrastardx
- freeciv_sdl2

---

Error logs: `x86_64-linux`

haskellPackages.sdl2-gfx
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.9rdAV29iuU/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.9rdAV29iuU/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/p36sp56zkwbyqms3cqwp5v0s3ndzsx48-sdl2-gfx-0.3.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/id5cvl3w50ay2gz0qma0g5bi7pq24z8w-sdl2-gfx-0.3.0.0-doc/share/doc/sdl2-gfx-0.3.0.0 --with-gcc=gcc --package-db=/build/tmp.9rdAV29iuU/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/adz753psjvfr4j597fprrh4p0cvjylx9-ncurses-6.6/lib --extra-lib-dirs=/nix/store/zy879gpqy4w1yyzf1q0cbfkpa9fvs7xf-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/pccp92fz19awp8wl8ni89wb4pzc47r8x-elfutils-0.195/lib --extra-lib-dirs=/nix/store/f10r84amd0qjc5dp5k4abrmp8f4wx584-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i835y8b4g9rkw94jiswhbc4hwi9dknna-numactl-2.0.18/lib --extra-include-dirs=/nix/store/ic5iwhjpv8dbzjqrr41lfigqpni33mgj-SDL2_gfx-1.1.0-dev/include --extra-lib-dirs=/nix/store/npbs47447wlvh09cva83xn30v6my4cwg-SDL2_gfx-1.1.0/lib --extra-include-dirs=/nix/store/z3399f2pldx9iyvhyys4y70navh5n640-sdl2-compat-2.32.74-dev/include --extra-lib-dirs=/nix/store/z3399f2pldx9iyvhyys4y70navh5n640-sdl2-compat-2.32.74-dev/lib --extra-lib-dirs=/nix/store/k9svd6yg57nmxj0409lz8v07h0kr0jp0-sdl2-compat-2.32.74/lib
Using Parsec parser
Warning: sdl2-gfx.cabal:58:3: The field &quot;autogen-modules&quot; is available only
since the Cabal specification version 2.0. This field will be ignored.
Configuring sdl2-gfx-0.3.0.0...
Dependency sdl2 &gt;=2.0.3: using version 2.32.74
Error: [Cabal-7123]
The pkg-config package &#x27;SDL2_gfx&#x27; version &gt;=1.0.1 is required but it could not be found.
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:2175:28 in Cabal-3.12.1.0-b8a7:Distribution.Simple.Configure
</pre>

idrisPackages.sdl2
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in .
./src/gen-config: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Entering directory `./src&#x27;
Package SDL2_gfx was not found in the pkg-config search path.
Perhaps you should add the directory containing `SDL2_gfx.pc&#x27;
to the PKG_CONFIG_PATH environment variable
No package &#x27;SDL2_gfx&#x27; found
make: *** [Makefile:9: Graphics/Config.idr] Error 1

Can&#x27;t find import Graphics/Config</pre>

jimtcl
<pre>Enabling line editing
Checking for inline support...yes
Enabling references
Enabling taint support
Building shared library
Extension oo...enabled
Extension tree...enabled
Extension pack...enabled
Extension binary...enabled
Checking for sqlite3 ...3.54.0
Extension sqlite3...enabled
Checking for readline ...8.3
Extension readline...enabled
Extension jsonencode...enabled
Extension json...enabled
Checking for SDL2_gfx ...not found
Checking for SDL_gfx ...not found
Extension sdl...
Error: dependencies not met
Try: &#x27;configure --help&#x27; for options</pre>

python313Packages.pysdl2
<pre>sdl2/test/video_test.py .................s...s...s....................ss [ 96%]
..ss......sssss...ss..ssssssss                                           [ 99%]
sdl2/test/vulkan_test.py ssssss                                          [100%]

=================================== FAILURES ===================================
___________________ TestRotoZoom.test_rotateSurface90Degrees ___________________

self = &lt;sdl2.test.sdlgfx_test.TestRotoZoom object at 0x7fffae101050&gt;
test_surf = &lt;sdl2.surface.LP_SDL_Surface object at 0x7fffafd542d0&gt;

    def test_rotateSurface90Degrees(self, test_surf):
        rotsf = sdlgfx.rotateSurface90Degrees(test_surf, 1)
&gt;       assert isinstance(rotsf.contents, surface.SDL_Surface)
                          ^^^^^^^^^^^^^^
E       ValueError: NULL pointer access

sdl2/test/sdlgfx_test.py:263: ValueError
=========================== short test summary info ============================
FAILED sdl2/test/sdlgfx_test.py::TestRotoZoom::test_rotateSurface90Degrees - ValueError: NULL pointer access
===== 1 failed, 771 passed, 324 skipped, 3 deselected, 3 xpassed in 39.22s =====</pre>

python314Packages.pysdl2
<pre>sdl2/test/video_test.py .................s...s...s....................ss [ 96%]
..ss......sssss...ss..ssssssss                                           [ 99%]
sdl2/test/vulkan_test.py ssssss                                          [100%]

=================================== FAILURES ===================================
___________________ TestRotoZoom.test_rotateSurface90Degrees ___________________

self = &lt;sdl2.test.sdlgfx_test.TestRotoZoom object at 0x7fffadcfd350&gt;
test_surf = &lt;ctypes.LP_SDL_Surface object at 0x7fffae1b7ed0&gt;

    def test_rotateSurface90Degrees(self, test_surf):
        rotsf = sdlgfx.rotateSurface90Degrees(test_surf, 1)
&gt;       assert isinstance(rotsf.contents, surface.SDL_Surface)
                          ^^^^^^^^^^^^^^
E       ValueError: NULL pointer access

sdl2/test/sdlgfx_test.py:263: ValueError
=========================== short test summary info ============================
FAILED sdl2/test/sdlgfx_test.py::TestRotoZoom::test_rotateSurface90Degrees - ValueError: NULL pointer access
===== 1 failed, 771 passed, 324 skipped, 3 deselected, 3 xpassed in 40.13s =====</pre>

freedink
<pre>checking whether wcsstr is declared without a macro... yes
checking whether wcstok is declared without a macro... yes
checking whether wcswidth is declared without a macro... yes
checking for stdint.h... (cached) yes
checking for SDL.h... no
configure: WARNING: Could not find necessary SDL libs headers
checking for SDL2_rotozoom.h... no
configure: WARNING: Could not find necessary SDL libs headers
checking for SDL_framerate.h... no
configure: WARNING: Could not find necessary SDL libs headers
checking for SDL_image.h... no
configure: WARNING: Could not find necessary SDL libs headers

Errors and warnings recap:
* You need to install the SDL libraries:
No package &#x27;SDL2_gfx&#x27; found

There are errors - stopping. Please check the reports above.
If dependencies (such as SDL_gfx) are missing,
please check BUILD for distro package names.</pre>

tuxpaint
<pre>	-o tuxpaint obj/tuxpaint.o obj/i18n.o obj/im.o obj/cursor.o obj/pixels.o obj/rgblinear.o obj/playsound.o obj/fonts.o obj/parse.o obj/fill.o obj/progressbar.o obj/dirwalk.o obj/get_fname.o obj/onscreen_keyboard.o obj/gifenc.o obj/sounds.o obj/postscript_print.o \
	-L/nix/store/k9svd6yg57nmxj0409lz8v07h0kr0jp0-sdl2-compat-2.32.74/lib -lSDL2 -L/nix/store/k9svd6yg57nmxj0409lz8v07h0kr0jp0-sdl2-compat-2.32.74/lib -L/nix/store/g8bqnngg4d9idcl86018zpfmiiwrqm6g-SDL2_image-2.8.12/lib -lSDL2_image -lSDL2 -L/nix/store/k9svd6yg57nmxj0409lz8v07h0kr0jp0-sdl2-compat-2.32.74/lib -L/nix/store/4mc3cfk1jcl9pcmy76hd6lw3bhab7p21-SDL2_ttf-2.24.0/lib -lSDL2_ttf -lSDL2 -L/nix/store/kp68n1q6r8lzpf5mxjmfasn3zq2pql4x-zlib-1.3.2/lib -lz -L/nix/store/d7pn11xv3qyfdfx33fgwvcqlnxhlnhpj-libpng-apng-1.6.59/lib -lpng16 -L/nix/store/k9svd6yg57nmxj0409lz8v07h0kr0jp0-sdl2-compat-2.32.74/lib -L/nix/store/glf9dgldf4i3sh9c63ncg4wsnk2b6i5p-SDL2_mixer-2.8.2/lib -lSDL2_mixer -lSDL2 -L/nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib -L/nix/store/qz6h0r7f1jwa8dv10jz6n7wjwk9s4v9k-pango-1.58.2/lib -L/nix/store/l4cxxsx2zpmwm275wck1pmcl4g98dsy2-harfbuzz-14.5.1/lib -L/nix/store/vfavbab3fzavsp2gmczf32vxsiqfnbrd-sdl2-pango-2.1.5/lib -lSDL2_Pango -lpango-1.0 -lgobject-2.0 -lglib-2.0 -lharfbuzz -L/nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib -L/nix/store/qz6h0r7f1jwa8dv10jz6n7wjwk9s4v9k-pango-1.58.2/lib -L/nix/store/l4cxxsx2zpmwm275wck1pmcl4g98dsy2-harfbuzz-14.5.1/lib -lpango-1.0 -lgobject-2.0 -lglib-2.0 -lharfbuzz -L/nix/store/rbppbs3qnv7as8wnz7mn5h4wx0wjq4yn-fontconfig-2.18.3-lib/lib -L/nix/store/92ymwd3gpjn4gf4gs9rhddmy3wi4zsb4-freetype-2.14.3/lib -L/nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib -L/nix/store/qz6h0r7f1jwa8dv10jz6n7wjwk9s4v9k-pango-1.58.2/lib -L/nix/store/l4cxxsx2zpmwm275wck1pmcl4g98dsy2-harfbuzz-14.5.1/lib -lpangoft2-1.0 -lpango-1.0 -lgobject-2.0 -lglib-2.0 -lharfbuzz -lfontconfig -lfreetype -L/nix/store/r020s04y8608q03ayybg2kssia1jc9z2-cairo-1.18.6/lib -L/nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib -L/nix/store/hbr878lpbvawd9f1gy5jbz6la1rnlhr1-librsvg-2.63.0/lib -L/nix/store/bgrrk1crwbmc7phgzkipmrzc9x257i88-gdk-pixbuf-2.44.8/lib -lrsvg-2 -lgio-2.0 -lgdk_pixbuf-2.0 -lgobject-2.0 -lglib-2.0 -lcairo -lpaper -L/nix/store/6v9lkf7a07n9v3yva5mw6nhjzbv0d9k0-fribidi-1.0.18/lib -lfribidi -L/nix/store/wa7a9r7b6asfir8r8wdp7wbzx3dj8qhm-libxml2-2.15.4/lib -lxml2 -limagequant -lm
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: obj/tuxpaint.o: in function `blit_brush&#x27;:
/build/tuxpaint-0.9.35/src/tuxpaint.c:7466:(.text+0x5d5c): undefined reference to `rotozoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /build/tuxpaint-0.9.35/src/tuxpaint.c:7472:(.text+0x5e82): undefined reference to `rotozoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: obj/tuxpaint.o: in function `update_stamp_xor&#x27;:
/build/tuxpaint-0.9.35/src/tuxpaint.c:19895:(.text+0x1206c): undefined reference to `rotozoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: obj/tuxpaint.o: in function `stamp_draw&#x27;:
/build/tuxpaint-0.9.35/src/tuxpaint.c:7999:(.text+0x17939): undefined reference to `rotozoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: obj/tuxpaint.o: in function `magic_rotate_scale&#x27;:
/build/tuxpaint-0.9.35/src/tuxpaint.c:22613:(.text+0x451a): undefined reference to `rotozoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: obj/onscreen_keyboard.o: in function `osk_create&#x27;:
/build/tuxpaint-0.9.35/src/onscreen_keyboard.c:165:(.text+0x1f9c): undefined reference to `zoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /build/tuxpaint-0.9.35/src/onscreen_keyboard.c:166:(.text+0x1fba): undefined reference to `zoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /build/tuxpaint-0.9.35/src/onscreen_keyboard.c:167:(.text+0x1fdc): undefined reference to `zoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /build/tuxpaint-0.9.35/src/onscreen_keyboard.c:168:(.text+0x1ffe): undefined reference to `zoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /build/tuxpaint-0.9.35/src/onscreen_keyboard.c:169:(.text+0x201d): undefined reference to `zoomSurface&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: obj/onscreen_keyboard.o:/build/tuxpaint-0.9.35/src/onscreen_keyboard.c:170: more undefined references to `zoomSurface&#x27; follow
collect2: error: ld returned 1 exit status
make: *** [Makefile:1256: tuxpaint] Error 1</pre>
