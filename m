From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] SDL_image: 1.2.12-unstable-2025-04-27 -> 1.2.12-unstable-2025-11-06
Date: Sat, 08 Nov 2025 18:26:08 +0000
Message-ID: <459818.c3506779341@nixpkgs.nixlore.dev>
In-Reply-To: <459818@nixpkgs.nixlore.dev>
References: <459818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459818#issuecomment-3506779341
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459818`
Commit: [`7b13700690a4b5544c825763e1b2f6af3f24ceb7`](https://github.com/NixOS/nixpkgs/commit/7b13700690a4b5544c825763e1b2f6af3f24ceb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b13700690a4b5544c825763e1b2f6af3f24ceb7..pull/459818/head))
Merge: [`e2d455b8b9da6af9bb222e8d39ce4fe4a775205b`](https://github.com/NixOS/nixpkgs/commit/e2d455b8b9da6af9bb222e8d39ce4fe4a775205b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19196397328

---
### `x86_64-linux`

  :x: 1 package failed to build:

- guile-sdl

  :white_check_mark: 63 packages built:

- SDL_image
- SDL_image.dev
- airstrike
- andyetitmoves
- armagetronad
- asc
- bloodspilot-client
- btanks
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-fortress-packages.dwarf-fortress_0_47_05
- egoboo
- fish-fillets-ng
- freedink
- freedroid
- freedroidrpg
- frozen-bubble
- frozen-bubble.devdoc
- gav
- globulation2
- gmu
- gnujump
- grafx2
- grafx2.man
- gravit
- hase
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- hivelytracker
- kobodeluxe
- liquidwar
- meritous
- meterbridge
- njam
- onscripter-en
- openlierox
- openxcom
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perlPackages.SDL (perl540Packages.SDL)
- perlPackages.SDL.devdoc (perl540Packages.SDL.devdoc)
- sparrow3d
- sparrow3d.dev
- t4kcommon
- tecnoballz
- teetertorture
- tennix
- tuxtype
- ultimatestunts
- unscii
- unscii.extra
- vectoroids
- vice
- vp
- vp.man
- vpWithSixel
- vpWithSixel.man
- warmux
- xpilot-ng
- xsw
- zaz
- zgv
- zod

---

Error logs: `x86_64-linux`

guile-sdl
<pre>      |                             ^
misc.c:51:13: note: each undeclared identifier is reported only once for each function it appears in
   51 |       PUSH (SDL_SYSWM_X11 == info.subsystem ? SYM (x11) : SCM_BOOL_F);
      |             ^~~~~~~~~~~~~
misc.c:45:29: note: in definition of macro &#x27;PUSH&#x27;
   45 | #define PUSH(x)  rv = CONS (x, rv)
      |                             ^
misc.c:51:34: error: &#x27;SDL_SysWMinfo&#x27; has no member named &#x27;subsystem&#x27;
   51 |       PUSH (SDL_SYSWM_X11 == info.subsystem ? SYM (x11) : SCM_BOOL_F);
      |                                  ^
misc.c:45:29: note: in definition of macro &#x27;PUSH&#x27;
   45 | #define PUSH(x)  rv = CONS (x, rv)
      |                             ^
make[3]: *** [Makefile:685: misc.lo] Error 1
make[3]: Leaving directory &#x27;/build/guile-sdl-0.6.1/src&#x27;
make[2]: *** [Makefile:721: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/guile-sdl-0.6.1/src&#x27;
make[1]: *** [Makefile:509: all] Error 2
make[1]: Leaving directory &#x27;/build/guile-sdl-0.6.1/src&#x27;
make: *** [Makefile:416: all-recursive] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- guile-sdl

  :white_check_mark: 59 packages built:

- SDL_image
- SDL_image.dev
- airstrike
- armagetronad
- asc
- bloodspilot-client
- btanks
- egoboo
- fish-fillets-ng
- freedink
- freedroid
- freedroidrpg
- frozen-bubble
- frozen-bubble.devdoc
- gav
- globulation2
- gmu
- gnujump
- grafx2
- grafx2.man
- hase
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- hivelytracker
- kobodeluxe
- liquidwar
- meritous
- meterbridge
- njam
- onscripter-en
- openlierox
- openxcom
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perlPackages.SDL (perl540Packages.SDL)
- perlPackages.SDL.devdoc (perl540Packages.SDL.devdoc)
- sparrow3d
- sparrow3d.dev
- t4kcommon
- tecnoballz
- teetertorture
- tennix
- tuxtype
- ultimatestunts
- unscii
- unscii.extra
- vectoroids
- vice
- vp
- vp.man
- vpWithSixel
- vpWithSixel.man
- warmux
- xpilot-ng
- xsw
- zaz
- zgv
- zod

---

Error logs: `aarch64-linux`

guile-sdl
<pre>      |                             ^
misc.c:51:13: note: each undeclared identifier is reported only once for each function it appears in
   51 |       PUSH (SDL_SYSWM_X11 == info.subsystem ? SYM (x11) : SCM_BOOL_F);
      |             ^~~~~~~~~~~~~
misc.c:45:29: note: in definition of macro &#x27;PUSH&#x27;
   45 | #define PUSH(x)  rv = CONS (x, rv)
      |                             ^
misc.c:51:34: error: &#x27;SDL_SysWMinfo&#x27; has no member named &#x27;subsystem&#x27;
   51 |       PUSH (SDL_SYSWM_X11 == info.subsystem ? SYM (x11) : SCM_BOOL_F);
      |                                  ^
misc.c:45:29: note: in definition of macro &#x27;PUSH&#x27;
   45 | #define PUSH(x)  rv = CONS (x, rv)
      |                             ^
make[3]: *** [Makefile:685: misc.lo] Error 1
make[3]: Leaving directory &#x27;/build/guile-sdl-0.6.1/src&#x27;
make[2]: *** [Makefile:721: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/guile-sdl-0.6.1/src&#x27;
make[1]: *** [Makefile:509: all] Error 2
make[1]: Leaving directory &#x27;/build/guile-sdl-0.6.1/src&#x27;
make: *** [Makefile:416: all-recursive] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- btanks
- egoboo
- gmu
- grafx2
- grafx2.man

  :white_check_mark: 13 packages built:

- SDL_image
- SDL_image.dev
- frozen-bubble
- frozen-bubble.devdoc
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perlPackages.SDL (perl540Packages.SDL)
- perlPackages.SDL.devdoc (perl540Packages.SDL.devdoc)
- unscii
- unscii.extra

---

Error logs: `x86_64-darwin`

btanks
<pre>applying patch /nix/store/cp440cmn44jpb3pl6knzs4ks4q7v817l-python3.patch
patching file engine/sl08/sl08.py
applying patch /nix/store/3bflr4bpls8jpqbq2b5in7aw8fi2ja8a-scons.patch
patching file SConstruct
Hunk #4 succeeded at 177 (offset 3 lines).
Hunk #5 succeeded at 205 (offset 3 lines).
Hunk #6 succeeded at 246 (offset 3 lines).
patching file mrt/SConscript
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
scons build flags: -j3 prefix=/nix/store/s9cpash59x2n1n05qni604lpkknz930x-btanks-0.9.8083
scons: Reading SConscript files ...
/nix/build/nix-build-btanks-0.9.8083.drv-6630-1181228938/btanks-0.9.8083/SConstruct:275: SyntaxWarning: invalid escape sequence &#x27;\*&#x27;
  install_targets.append(env.Command(resources_dir + &#x27;/resources.dat&#x27;, &#x27;#/data&#x27;, &#x27;zip -q -0 -r  $TARGET * -x \*.svn\* -x \*.wav&#x27;, chdir=&#x27;data&#x27;))
Checking for XML_ParserCreate(NULL) in C library expat... yes
Checking for zlibVersion() in C library z... yes
Checking for SDL_Init(0) in C++ library SDL... no</pre>

egoboo
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8fsq6zykzgf89pdk4g0wvahnkhxjgc2q-egoboo-2.7.3.tar.gz
source root is egoboo-2.7.3
setting SOURCE_DATE_EPOCH to timestamp 1242826092 of file &quot;egoboo-2.7.3/setup.txt&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Entering directory &#x27;/nix/build/nix-build-egoboo-2.7.3.drv-6630-1181228939/egoboo-2.7.3/source/enet&#x27;
gcc -Os -Iinclude   -c -o host.o host.c
make: gcc: No such file or directory
make: *** [&lt;builtin&gt;: host.o] Error 127
make: Leaving directory &#x27;/nix/build/nix-build-egoboo-2.7.3.drv-6630-1181228939/egoboo-2.7.3/source/enet&#x27;</pre>

gmu
<pre>Target device: unknown
Enabled features:

Decoders:
mpg123 enabled
Vorbis enabled
FLAC enabled
Speex enabled

Frontends:
SDL_gfx support disabled
Web frontend enabled
Log frontend enabled
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/z579h10v6kcww1fi14is8hq0r6pb9kcd-bash-5.2p37/bin/bash PREFIX=\$\(out\)
Building decoders/mpg123.so from src/decoders/mpg123.c
ld: unknown option: -export-dynamic
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:204: decoders/mpg123.so] Error 1</pre>

grafx2
<pre>/nix/store/z579h10v6kcww1fi14is8hq0r6pb9kcd-bash-5.2p37/bin/bash: line 1: which: command not found
/nix/store/z579h10v6kcww1fi14is8hq0r6pb9kcd-bash-5.2p37/bin/bash: line 1: which: command not found
/nix/store/z579h10v6kcww1fi14is8hq0r6pb9kcd-bash-5.2p37/bin/bash: line 1: which: command not found
/nix/store/z579h10v6kcww1fi14is8hq0r6pb9kcd-bash-5.2p37/bin/bash: line 1: which: command not found
Building dependencies for input.c
input.c:1650:26: error: function-like macro &#x27;SDL_VERSION_ATLEAST&#x27; is not defined
 1650 | #if defined(USE_SDL2) &amp;&amp; SDL_VERSION_ATLEAST(2, 0, 4)
      |                          ^
input.c:1661:26: error: function-like macro &#x27;SDL_VERSION_ATLEAST&#x27; is not defined
 1661 | #if defined(USE_SDL2) &amp;&amp; SDL_VERSION_ATLEAST(2, 0, 4)
      |                          ^
2 errors generated.
if [ -d ../3rdparty ] ; then make -C ../3rdparty 6502 ; fi
if [ -f ../3rdparty/6502/sources/6502.c ] ; then cp ../3rdparty/6502/sources/6502.c 6502.c ; fi
if [ -f ../3rdparty/6502/API/emulation/CPU/6502.h ] ; then cp ../3rdparty/6502/API/emulation/CPU/6502.h 6502.h ; fi
if [ -d ../3rdparty ] ; then make -C ../3rdparty recoil ; fi
if [ -f ../3rdparty/recoil-/recoil.c ] ; then cp ../3rdparty/recoil-/recoil.c recoil.c ; fi
if [ -f ../3rdparty/recoil-/recoil.h ] ; then cp ../3rdparty/recoil-/recoil.h recoil.h ; fi
make: *** No rule to make target &#x27;SDL.h&#x27;, needed by &#x27;../obj/macosx-sdl/main.o&#x27;.  Stop.
make: Leaving directory &#x27;/nix/build/nix-build-grafx2-2.8.3091.drv-6630-1181228941/grafx2/src&#x27;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- btanks
- egoboo
- gmu
- grafx2
- grafx2.man

  :white_check_mark: 13 packages built:

- SDL_image
- SDL_image.dev
- frozen-bubble
- frozen-bubble.devdoc
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perlPackages.SDL (perl540Packages.SDL)
- perlPackages.SDL.devdoc (perl540Packages.SDL.devdoc)
- unscii
- unscii.extra

---

Error logs: `aarch64-darwin`

btanks
<pre>patching file engine/sl08/sl08.py
applying patch /nix/store/3bflr4bpls8jpqbq2b5in7aw8fi2ja8a-scons.patch
patching file SConstruct
Hunk #4 succeeded at 177 (offset 3 lines).
Hunk #5 succeeded at 205 (offset 3 lines).
Hunk #6 succeeded at 246 (offset 3 lines).
patching file mrt/SConscript
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
scons build flags: -j3 prefix=/nix/store/8awggk63mp2zfdn1yzjxcdgzymf9pg0x-btanks-0.9.8083
scons: Reading SConscript files ...
/nix/build/nix-build-btanks-0.9.8083.drv-5932-4288176425/btanks-0.9.8083/SConstruct:275: SyntaxWarning: invalid escape sequence &#x27;\*&#x27;
  install_targets.append(env.Command(resources_dir + &#x27;/resources.dat&#x27;, &#x27;#/data&#x27;, &#x27;zip -q -0 -r  $TARGET * -x \*.svn\* -x \*.wav&#x27;, chdir=&#x27;data&#x27;))
Checking for XML_ParserCreate(NULL) in C library expat... yes
Checking for zlibVersion() in C library z... yes</pre>

egoboo
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8fsq6zykzgf89pdk4g0wvahnkhxjgc2q-egoboo-2.7.3.tar.gz
source root is egoboo-2.7.3
setting SOURCE_DATE_EPOCH to timestamp 1242826092 of file &quot;egoboo-2.7.3/setup.txt&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Entering directory &#x27;/nix/build/nix-build-egoboo-2.7.3.drv-5932-4288176426/egoboo-2.7.3/source/enet&#x27;
gcc -Os -Iinclude   -c -o host.o host.c
make: gcc: No such file or directory
make: *** [&lt;builtin&gt;: host.o] Error 127
make: Leaving directory &#x27;/nix/build/nix-build-egoboo-2.7.3.drv-5932-4288176426/egoboo-2.7.3/source/enet&#x27;</pre>

gmu
<pre>Target device: unknown
Enabled features:

Decoders:
mpg123 enabled
Vorbis enabled
FLAC enabled
Speex enabled

Frontends:
SDL_gfx support disabled
Web frontend enabled
Log frontend enabled
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/5sq6n9cpwp3jlf8jvfa7apd4wh8wm4a5-bash-5.2p37/bin/bash PREFIX=\$\(out\)
Building decoders/mpg123.so from src/decoders/mpg123.c
ld: unknown option: -export-dynamic
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:204: decoders/mpg123.so] Error 1</pre>

grafx2
<pre>/nix/store/5sq6n9cpwp3jlf8jvfa7apd4wh8wm4a5-bash-5.2p37/bin/bash: line 1: which: command not found
/nix/store/5sq6n9cpwp3jlf8jvfa7apd4wh8wm4a5-bash-5.2p37/bin/bash: line 1: which: command not found
/nix/store/5sq6n9cpwp3jlf8jvfa7apd4wh8wm4a5-bash-5.2p37/bin/bash: line 1: which: command not found
/nix/store/5sq6n9cpwp3jlf8jvfa7apd4wh8wm4a5-bash-5.2p37/bin/bash: line 1: which: command not found
Building dependencies for input.c
input.c:1650:26: error: function-like macro &#x27;SDL_VERSION_ATLEAST&#x27; is not defined
 1650 | #if defined(USE_SDL2) &amp;&amp; SDL_VERSION_ATLEAST(2, 0, 4)
      |                          ^
input.c:1661:26: error: function-like macro &#x27;SDL_VERSION_ATLEAST&#x27; is not defined
 1661 | #if defined(USE_SDL2) &amp;&amp; SDL_VERSION_ATLEAST(2, 0, 4)
      |                          ^
2 errors generated.
if [ -d ../3rdparty ] ; then make -C ../3rdparty 6502 ; fi
if [ -f ../3rdparty/6502/sources/6502.c ] ; then cp ../3rdparty/6502/sources/6502.c 6502.c ; fi
if [ -f ../3rdparty/6502/API/emulation/CPU/6502.h ] ; then cp ../3rdparty/6502/API/emulation/CPU/6502.h 6502.h ; fi
if [ -d ../3rdparty ] ; then make -C ../3rdparty recoil ; fi
if [ -f ../3rdparty/recoil-/recoil.c ] ; then cp ../3rdparty/recoil-/recoil.c recoil.c ; fi
if [ -f ../3rdparty/recoil-/recoil.h ] ; then cp ../3rdparty/recoil-/recoil.h recoil.h ; fi
make: *** No rule to make target &#x27;SDL.h&#x27;, needed by &#x27;../obj/macosx-sdl/main.o&#x27;.  Stop.
make: Leaving directory &#x27;/nix/build/nix-build-grafx2-2.8.3091.drv-5932-4288176428/grafx2/src&#x27;</pre>
