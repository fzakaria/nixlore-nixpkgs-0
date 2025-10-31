From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: 1.2.68 -> 1.2.70
Date: Fri, 31 Oct 2025 13:16:33 +0000
Message-ID: <457112.c3473050789@nixpkgs.nixlore.dev>
In-Reply-To: <457112@nixpkgs.nixlore.dev>
References: <457112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457112#issuecomment-3473050789
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457112`
Commit: `c2623e72340e21d1b3c89d71a6c499e66b728a37`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- armagetronad
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-fortress-packages.dwarf-fortress_0_47_05
- egoboo
- frozen-bubble
- frozen-bubble.devdoc
- gravit
- inspectrum
- lmms
- odamex
- openlierox
- opentx
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perlPackages.SDL (perl540Packages.SDL)
- perlPackages.SDL.devdoc (perl540Packages.SDL.devdoc)
- sdl-jstest
- soi
- soundtracker
- tinyemu
- vessel
- warmux

  :white_check_mark: 171 packages built:

- SDL (SDL_compat)
- SDL_Pango
- SDL_gfx
- SDL_image
- SDL_image.dev
- SDL_mixer
- SDL_mixer.dev
- SDL_net
- SDL_sound
- SDL_stretch
- SDL_ttf
- agg
- airstrike
- andyetitmoves
- asap
- asap.dev
- asc
- atari800
- ataripp
- azimuth
- ballerburg
- barrage
- blackvoxel
- bloodspilot-client
- bottles
- btanks
- caprice32
- cgterm
- cheesecutter
- chickenPackages_5.chickenEggs.sdl-base
- crrcsim
- curseofwar-sdl
- cuyo
- desmume
- dgen-sdl
- directfb
- dosbox
- fim
- fish-fillets-ng
- freedroid
- freedroidrpg
- freewheeling
- fuse-emulator
- gav
- gl117
- globulation2
- gltron
- gmu
- gnss-sdr
- gnu-smalltalk
- gnujump
- gnuradio
- gnuradioMinimal
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- goattracker
- goattracker-stereo
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- grafx2
- grafx2.man
- hase
- haskellPackages.SDL
- haskellPackages.SDL-gfx
- haskellPackages.SDL-gfx.data
- haskellPackages.SDL-gfx.doc
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- haskellPackages.SDL-mixer
- haskellPackages.SDL-mixer.data
- haskellPackages.SDL-mixer.doc
- haskellPackages.SDL-mpeg
- haskellPackages.SDL-mpeg.data
- haskellPackages.SDL-mpeg.doc
- haskellPackages.SDL-ttf
- haskellPackages.SDL-ttf.data
- haskellPackages.SDL-ttf.doc
- haskellPackages.SDL.data
- haskellPackages.SDL.doc
- haskellPackages.elerea-sdl
- haskellPackages.elerea-sdl.doc
- hex-a-hop
- hheretic
- hhexen
- hivelytracker
- hyperrogue
- jack_oscrolloscope
- katawa-shoujo
- keen4
- kobodeluxe
- lbreakout2
- libagar
- libagar.devdoc
- libagar_test
- libnsfb
- liquidwar
- lutris
- lutris-free
- matrix-brandy
- meritous
- meterbridge
- mjpegtoolsFull
- mjpegtoolsFull.lib
- netsurf-browser
- nexuiz
- njam
- onscripter
- open-watcom-v2
- open-watcom-v2-unwrapped
- openboard
- openxcom
- perl538Packages.AlienSDL
- perl538Packages.AlienSDL.devdoc
- perlPackages.AlienSDL (perl540Packages.AlienSDL)
- perlPackages.AlienSDL.devdoc (perl540Packages.AlienSDL.devdoc)
- plib
- pokerth
- pokerth-server
- powermanga
- pterm
- qodem
- qradiolink
- quakespasm
- quantumminigolf
- rili
- rott
- rott-shareware
- rrootage
- scorched3d
- sfxr
- sfxr-qt
- simgear
- simutrans_binaries
- smpeg
- smpeg.dev
- sparrow3d
- sparrow3d.dev
- stardust
- synaesthesia
- t4kcommon
- tecnoballz
- teetertorture
- tiny8086
- titanion
- torus-trooper
- trunk-recorder
- tumiki-fighters
- tuxtype
- uhexen2
- ultimatestunts
- unscii
- unscii.extra
- urbanterror
- vice
- vix
- vp
- vp.man
- xpilot-ng
- xwax
- zandronum
- zandronum-server
- zaz
- zod
- zsnes
- zsnes2

---

Error logs: `x86_64-linux`

armagetronad
<pre>ar cr libtron.a tron/libtron_a-gAIBase.o tron/libtron_a-gAICharacter.o tron/libtron_a-gArena.o tron/libtron_a-gArmagetron.o tron/libtron_a-gCamera.o tron/libtron_a-gCycle.o tron/libtron_a-gCycleMovement.o tron/libtron_a-gExplosion.o tron/libtron_a-gGame.o tron/libtron_a-gHud.o tron/libtron_a-gLanguageMenu.o tron/libtron_a-gLogo.o tron/libtron_a-gMenus.o tron/libtron_a-gParser.o tron/libtron_a-gParticles.o tron/libtron_a-gSensor.o tron/libtron_a-gServerBrowser.o tron/libtron_a-gSparks.o tron/libtron_a-gSpawn.o tron/libtron_a-gStuff.o tron/libtron_a-gTeam.o tron/libtron_a-gWall.o tron/libtron_a-gWinZone.o tron/libtron_a-gFriends.o tron/libtron_a-gServerFavorites.o
ar cr libenginecore.a engine/libenginecore_a-eGameObject.o engine/libenginecore_a-eGrid.o
g++ -DHAVE_CONFIG_H -I. -I..   -iquote . -iquote ..  -I/nix/store/06hbq5gafw5990vgz9ybax0kl65ksjgf-libxml2-2.15.0-dev/include/libxml2 -I/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT   -iquote ./tools  -iquote ./render -iquote ./ui     -iquote ./network -iquote ./engine  -O2 -std=c++11 -Wno-long-long -I/nix/store/1hkdki45cpkpkmszjm3mafac1igj6qyf-libpng-apng-1.6.50-dev/include/libpng16 -c -o engine/libengine_a-eSound.o `test -f &#x27;engine/eSound.cpp&#x27; || echo &#x27;./&#x27;`engine/eSound.cpp
ranlib libenginecore.a
g++ -DHAVE_CONFIG_H -I. -I..   -iquote . -iquote ..  -I/nix/store/06hbq5gafw5990vgz9ybax0kl65ksjgf-libxml2-2.15.0-dev/include/libxml2 -I/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT   -iquote ./tools  -iquote ./render -iquote ./ui     -iquote ./network -iquote ./engine  -O2 -std=c++11 -Wno-long-long -I/nix/store/1hkdki45cpkpkmszjm3mafac1igj6qyf-libpng-apng-1.6.50-dev/include/libpng16 -c -o engine/libengine_a-eTeam.o `test -f &#x27;engine/eTeam.cpp&#x27; || echo &#x27;./&#x27;`engine/eTeam.cpp
ranlib libtron.a
g++ -DHAVE_CONFIG_H -I. -I..   -iquote . -iquote ..  -I/nix/store/06hbq5gafw5990vgz9ybax0kl65ksjgf-libxml2-2.15.0-dev/include/libxml2 -I/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT   -iquote ./tools  -iquote ./render -iquote ./ui     -iquote ./network -iquote ./engine  -O2 -std=c++11 -Wno-long-long -I/nix/store/1hkdki45cpkpkmszjm3mafac1igj6qyf-libpng-apng-1.6.50-dev/include/libpng16 -c -o engine/libengine_a-eTimer.o `test -f &#x27;engine/eTimer.cpp&#x27; || echo &#x27;./&#x27;`engine/eTimer.cpp
g++ -DHAVE_CONFIG_H -I. -I..   -iquote . -iquote ..  -I/nix/store/06hbq5gafw5990vgz9ybax0kl65ksjgf-libxml2-2.15.0-dev/include/libxml2 -I/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT   -iquote ./tools  -iquote ./render -iquote ./ui     -iquote ./network -iquote ./engine  -O2 -std=c++11 -Wno-long-long -I/nix/store/1hkdki45cpkpkmszjm3mafac1igj6qyf-libpng-apng-1.6.50-dev/include/libpng16 -c -o engine/libengine_a-eVoter.o `test -f &#x27;engine/eVoter.cpp&#x27; || echo &#x27;./&#x27;`engine/eVoter.cpp
engine/eCamera.cpp: In member function &#x27;void eCamera::Render()&#x27;:
engine/eCamera.cpp:1415:9: error: &#x27;gluLookAt&#x27; was not declared in this scope
 1415 |         gluLookAt(0,
      |         ^~~~~~~~~
make[3]: *** [Makefile:1439: engine/libengine_a-eCamera.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory &#x27;/build/source/src&#x27;
make[2]: *** [Makefile:2813: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:660: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:496: all] Error 2</pre>

egoboo
<pre>egoboo_config.h: In function &#x27;load_module&#x27;:
egoboo_config.h:68:24: note: format string is defined here
   68 | #    define SLASH_STR &quot;/&quot;
In function &#x27;sprintf&#x27;,
    inlined from &#x27;load_all_objects&#x27; at game.c:4009:13,
    inlined from &#x27;load_module&#x27; at game.c:4338:16:
/nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/bits/stdio2.h:30:10: note: &#x27;__builtin___sprintf_chk&#x27; output between 10 and 265 bytes into a destination of size 256
   30 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   31 |                                   __glibc_objsize (__s), __fmt,
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   32 |                                   __va_arg_pack ());
      |                                   ~~~~~~~~~~~~~~~~~
gcc -Os -Wall -I. -I../enet/include -I.. -I/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/xz6w3rzh8i1bf0g6ssndjz91pmllc4wa-SDL_ttf-2.0.11-unstable-2024-04-23/include/SDL -I/nix/store/ns94x8ks1qyy2mr4qdbyj4xcdf0xc1wp-SDL_compat-1.2.70/include/SDL -I/nix/store/aj0pch2nvy19gxh4wyqkygz8nd1k3aq6-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/xdydqnn1apc0ppb8kfw2qklxi109dqfx-SDL_image-1.2.12-unstable-2025-06-15-dev/include/SDL -I/nix/store/xz6w3rzh8i1bf0g6ssndjz91pmllc4wa-SDL_ttf-2.0.11-unstable-2024-04-23/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT   -c -o gltexture.o gltexture.c
gltexture.c: In function &#x27;GLtexture_Convert&#x27;:
gltexture.c:324:13: error: implicit declaration of function &#x27;gluBuild2DMipmaps&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  324 |             gluBuild2DMipmaps( tx_target, GL_RGB, image-&gt;w, image-&gt;h, GL_BGR_EXT, GL_UNSIGNED_BYTE, image-&gt;pixels );    //With mipmapping
      |             ^~~~~~~~~~~~~~~~~
make: *** [&lt;builtin&gt;: gltexture.o] Error 1
make: Leaving directory &#x27;/build/egoboo-2.7.3/source/game&#x27;</pre>

gravit
<pre>src/console.c: In function &#x27;conInput&#x27;:
src/console.c:261:19: warning: variable &#x27;l&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  261 |             int i,l;
      |                   ^
src/command.c: In function &#x27;cmdSpawn&#x27;:
src/command.c:494:35: warning: variable &#x27;pd2&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  494 |                 particleDetail_t *pd2;
      |                                   ^~~
src/console.c: In function &#x27;conAdd&#x27;:
src/console.c:87:5: warning: &#x27;__builtin_strncpy&#x27; output may be truncated copying 254 bytes from a string of length 1023 [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation8;;]
   87 |     strncpy(con[cpos].s, s, CONSOLE_LENGTH-1);
      |     ^
src/command.c: In function &#x27;cmdFontFile&#x27;:
src/command.c:973:5: warning: &#x27;__builtin_strncpy&#x27; specified bound 255 equals destination size [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation8;;]
  973 |     strncpy(video.fontFile, arg, MAX_FONT_LENGTH);
      |     ^
src/command.c: In function &#x27;cmdPopupText&#x27;:
src/command.c:1262:5: warning: &#x27;__builtin_strncpy&#x27; specified bound 255 equals destination size [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation8;;]
 1262 |     strncpy(view.popupTextMessage, argptr[1], 255);
      |     ^</pre>

inspectrum
<pre>unpacking source archive /nix/store/q7y0nvrj8vbn8sdhs0if34l2jklbcxrv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/share/doc/inspectrum -DCMAKE_INSTALL_INFODIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/560yhkm7yzrx0xkaiq0ckcgvai08blhx-inspectrum-0.3.1
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

lmms
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/bjpbcr1hlqp0xxcz465a0idbh6mw9jwz-lmms-carla-export.patch
patching file plugins/carlabase/carla.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/share/doc/lmms -DCMAKE_INSTALL_INFODIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3afdm00q9yxm0hr98r5jajcgd2lqcyx7-lmms-1.2.2 -DWANT_QT5=ON
CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

odamex
<pre>/build/odamex-src-0.9.5/odalaunch/src/lst_servers.cpp:505:22: warning: comparison of integer expressions of different signedness: &#x27;wxUint64&#x27; {aka &#x27;long long unsigned int&#x27;} and &#x27;wxInt32&#x27; {aka &#x27;int&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  505 |         else if(Ping &lt; PQPlayable)
      |                 ~~~~~^~~~~~~~~~~~
/build/odamex-src-0.9.5/odalaunch/src/lst_servers.cpp:510:22: warning: comparison of integer expressions of different signedness: &#x27;wxUint64&#x27; {aka &#x27;long long unsigned int&#x27;} and &#x27;wxInt32&#x27; {aka &#x27;int&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  510 |         else if(Ping &lt; PQLaggy)
      |                 ~~~~~^~~~~~~~~
In file included from /build/odamex-src-0.9.5/odalaunch/src/lst_servers.cpp:31:
/build/odamex-src-0.9.5/odalaunch/src/oda_defs.h: At global scope:
/build/odamex-src-0.9.5/odalaunch/src/oda_defs.h:83:20: warning: &#x27;def_masterlist&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
   83 | static const char* def_masterlist[] =
      |                    ^~~~~~~~~~~~~~
[ 35%] Building CXX object odalaunch/CMakeFiles/odalaunch.dir/src/query_thread.cpp.o
[ 35%] Building CXX object odalaunch/CMakeFiles/odalaunch.dir/src/str_utils.cpp.o
In file included from /build/odamex-src-0.9.5/odalaunch/src/query_thread.cpp:32:
/build/odamex-src-0.9.5/odalaunch/src/oda_defs.h:83:20: warning: &#x27;def_masterlist&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
   83 | static const char* def_masterlist[] =
      |                    ^~~~~~~~~~~~~~
[ 36%] Linking CXX executable odalaunch
[ 36%] Built target odalaunch
make: *** [Makefile:156: all] Error 2</pre>

openlierox
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:3 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

opentx
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:15 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

perl538Packages.SDL
<pre>t/sdlx_sprite_animated.t      (Wstat: 139 (Signal: SEGV, dumped core) Tests: 20 Failed: 0)
  Non-zero wait status: 139
  Parse errors: No plan found in TAP output
t/sdlx_surface.t              (Wstat: 139 (Signal: SEGV, dumped core) Tests: 0 Failed: 0)
  Non-zero wait status: 139
  Parse errors: No plan found in TAP output
t/sdlx_text.t                 (Wstat: 139 (Signal: SEGV, dumped core) Tests: 13 Failed: 0)
  Non-zero wait status: 139
t/sdlx_validate.t             (Wstat: 139 (Signal: SEGV, dumped core) Tests: 9 Failed: 0)
  Non-zero wait status: 139
  Parse errors: No plan found in TAP output
t/smpeg.t                     (Wstat: 139 (Signal: SEGV, dumped core) Tests: 0 Failed: 0)
  Non-zero wait status: 139
t/ttf.t                       (Wstat: 139 (Signal: SEGV, dumped core) Tests: 65 Failed: 0)
  Non-zero wait status: 139
t/ttf_font.t                  (Wstat: 139 (Signal: SEGV, dumped core) Tests: 6 Failed: 0)
  Non-zero wait status: 139
Files=58, Tests=3146, 148 wallclock secs ( 0.31 usr  0.11 sys + 74.92 cusr  6.90 csys = 82.24 CPU)
Result: FAIL
Failed 54/58 test programs. 1/3146 subtests failed.</pre>

perlPackages.SDL
<pre>t/sdlx_sprite_animated.t      (Wstat: 139 (Signal: SEGV, dumped core) Tests: 20 Failed: 0)
  Non-zero wait status: 139
  Parse errors: No plan found in TAP output
t/sdlx_surface.t              (Wstat: 139 (Signal: SEGV, dumped core) Tests: 0 Failed: 0)
  Non-zero wait status: 139
  Parse errors: No plan found in TAP output
t/sdlx_text.t                 (Wstat: 139 (Signal: SEGV, dumped core) Tests: 13 Failed: 0)
  Non-zero wait status: 139
t/sdlx_validate.t             (Wstat: 139 (Signal: SEGV, dumped core) Tests: 9 Failed: 0)
  Non-zero wait status: 139
  Parse errors: No plan found in TAP output
t/smpeg.t                     (Wstat: 139 (Signal: SEGV, dumped core) Tests: 0 Failed: 0)
  Non-zero wait status: 139
t/ttf.t                       (Wstat: 139 (Signal: SEGV, dumped core) Tests: 65 Failed: 0)
  Non-zero wait status: 139
t/ttf_font.t                  (Wstat: 139 (Signal: SEGV, dumped core) Tests: 6 Failed: 0)
  Non-zero wait status: 139
Files=58, Tests=3146, 147 wallclock secs ( 0.29 usr  0.11 sys + 74.56 cusr  6.41 csys = 81.37 CPU)
Result: FAIL
Failed 54/58 test programs. 1/3146 subtests failed.</pre>

sdl-jstest
<pre>unpacking source archive /nix/store/vk58jxsh43v3cyymrciwwcprplvyb9bq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/share/doc/sdl-jstest -DCMAKE_INSTALL_INFODIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/include -DCMAKE_INSTALL_SBINDIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/grcq26m0x7ajall9cahawzp02l9z3zqf-sdl-jstest-2018-06-15
CMake Error at CMakeLists.txt:17 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

soi
<pre>   37 | template&lt;&gt; struct ei_unpacket_traits&lt;__m128d&gt; { typedef double type; enum {size=2}; };
      |                                             ^
/nix/store/zjv3vh88v50sgz52ccl40w9q8aj80gm3-eigen-2.0.17/include/eigen2/Eigen/src/Core/arch/SSE/PacketMath.h:38:45: warning: ignoring attributes on template argument &#x27;__m128i&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wignored-attributes-Wignored-attributes8;;]
   38 | template&lt;&gt; struct ei_unpacket_traits&lt;__m128i&gt; { typedef int    type; enum {size=4}; };
      |                                             ^
/nix/store/zjv3vh88v50sgz52ccl40w9q8aj80gm3-eigen-2.0.17/include/eigen2/Eigen/src/Core/arch/SSE/PacketMath.h:265:36: warning: ignoring attributes on template argument &#x27;__m128&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wignored-attributes-Wignored-attributes8;;]
  265 | struct ei_palign_impl&lt;Offset,__m128&gt;
      |                                    ^
/nix/store/zjv3vh88v50sgz52ccl40w9q8aj80gm3-eigen-2.0.17/include/eigen2/Eigen/src/Core/arch/SSE/PacketMath.h:288:37: warning: ignoring attributes on template argument &#x27;__m128i&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wignored-attributes-Wignored-attributes8;;]
  288 | struct ei_palign_impl&lt;Offset,__m128i&gt;
      |                                     ^
/nix/store/zjv3vh88v50sgz52ccl40w9q8aj80gm3-eigen-2.0.17/include/eigen2/Eigen/src/Core/arch/SSE/PacketMath.h:311:37: warning: ignoring attributes on template argument &#x27;__m128d&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wignored-attributes-Wignored-attributes8;;]
  311 | struct ei_palign_impl&lt;Offset,__m128d&gt;
      |                                     ^
/build/Spheres of Influence-0.1.2-Source/src/facet.cpp: In destructor &#x27;virtual Facet::~Facet()&#x27;:
/build/Spheres of Influence-0.1.2-Source/src/facet.cpp:42:9: warning: deleting object of abstract class type &#x27;IDrawable&#x27; which has non-virtual destructor will cause undefined behavior [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wdelete-non-virtual-dtor-Wdelete-non-virtual-dtor8;;]
   42 |         delete drawables[i];
      |         ^~~~~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/soi.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

soundtracker
<pre>configure.ac:63: warning: macro &#x27;AM_PATH_XML2&#x27; not found in library
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/0vbv3qlfrn930grhv1wc9a9xmwflmjca-autoconf-2.72/bin/autoconf --force
configure.ac:8: warning: &#x27;AM_CONFIG_HEADER&#x27;: this macro is obsolete.
configure.ac:8: You should use the &#x27;AC_CONFIG_HEADERS&#x27; macro instead.
aclocal.m4:1369: AM_CONFIG_HEADER is expanded from...
configure.ac:8: the top level
configure.ac:132: warning: The macro &#x27;AC_HEADER_STDC&#x27; is obsolete.
configure.ac:132: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.ac:132: the top level
configure.ac:336: warning: AC_OUTPUT should be used without arguments.
configure.ac:336: You should run autoupdate.
configure.ac:63: error: possibly undefined macro: AM_PATH_XML2
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0vbv3qlfrn930grhv1wc9a9xmwflmjca-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>

tinyemu
<pre>/nix/store/b65dj8iryqd1bss2qlg5ipxqndngcl9n-curl-8.16.0-dev/include/curl/multi.h:423:23: error: expected identifier or &#x27;(&#x27; before &#x27;)&#x27; token
  423 | CURL_EXTERN CURLMcode curl_multi_setopt(CURLM *multi_handle,
      |                       ^~~~~~~~~~~~~~~~~
fs_wget.c: In function &#x27;decrypt_file&#x27;:
fs_wget.c:382:17: warning: &#x27;AES_cbc_encrypt&#x27; is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  382 |                 AES_cbc_encrypt(s-&gt;dec_buf, s-&gt;dec_buf, len,
      |                 ^~~~~~~~~~~~~~~
In file included from fs_wget.h:32,
                 from fs_wget.c:37:
/nix/store/4vm27ldxmphlgyj3vf1h7dlgvj5hvj0w-openssl-3.6.0-dev/include/openssl/aes.h:66:6: note: declared here
   66 | void AES_cbc_encrypt(const unsigned char *in, unsigned char *out,
      |      ^~~~~~~~~~~~~~~
fs_wget.c: In function &#x27;decrypt_file_flush&#x27;:
fs_wget.c:412:5: warning: &#x27;AES_cbc_encrypt&#x27; is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  412 |     AES_cbc_encrypt(s-&gt;dec_buf, s-&gt;dec_buf, len,
      |     ^~~~~~~~~~~~~~~
/nix/store/4vm27ldxmphlgyj3vf1h7dlgvj5hvj0w-openssl-3.6.0-dev/include/openssl/aes.h:66:6: note: declared here
   66 | void AES_cbc_encrypt(const unsigned char *in, unsigned char *out,
      |      ^~~~~~~~~~~~~~~
make: *** [Makefile:129: fs_wget.o] Error 1</pre>

warmux
<pre>lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
build/m4/libcurl.m4:38: LIBCURL_CHECK_CONFIG is expanded from...
configure.ac:312: the top level
configure.ac:329: warning: The macro &#x27;AC_HELP_STRING&#x27; is obsolete.
configure.ac:329: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:329: the top level
configure.ac:406: warning: The macro &#x27;AC_HEADER_STDC&#x27; is obsolete.
configure.ac:406: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.ac:406: the top level
configure.ac:440: warning: &#x27;AM_CONFIG_HEADER&#x27;: this macro is obsolete.
configure.ac:440: You should use the &#x27;AC_CONFIG_HEADERS&#x27; macro instead.
aclocal.m4:984: AM_CONFIG_HEADER is expanded from...
configure.ac:440: the top level
configure.ac:25: error: possibly undefined macro: AM_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.</pre>
