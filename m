From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: revert breaking upstream change
Date: Mon, 10 Nov 2025 10:26:07 +0000
Message-ID: <460292.c3510709174@nixpkgs.nixlore.dev>
In-Reply-To: <460292@nixpkgs.nixlore.dev>
References: <460292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460292#issuecomment-3510709174
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460292 --skip-package-regex dwarf-fortress.*`
Commit: `22db7a73e4b4145220408222869031df11c5b768`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- frozen-bubble
- frozen-bubble.devdoc
- odamex
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perlPackages.SDL (perl540Packages.SDL)
- perlPackages.SDL.devdoc (perl540Packages.SDL.devdoc)
- soundtracker
- vessel

  :white_check_mark: 181 packages built:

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
- armagetronad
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
- egoboo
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
- gravit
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
- inspectrum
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
- lmms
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
- openlierox
- opentx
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
- soi
- sparrow3d
- sparrow3d.dev
- stardust
- synaesthesia
- t4kcommon
- tecnoballz
- teetertorture
- tiny8086
- tinyemu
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
- zatackax
- zaz
- zod
- zsnes
- zsnes2

---

Error logs: `x86_64-linux`

odamex
<pre>   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
[ 35%] Building CXX object server/CMakeFiles/odasrv.dir/__/common/i_net.cpp.o
/build/odamex-src-0.9.5/common/i_net.cpp:96:10: fatal error: miniwget.h: No such file or directory
   96 | #include &quot;miniwget.h&quot;
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [server/CMakeFiles/odasrv.dir/build.make:471: server/CMakeFiles/odasrv.dir/__/common/i_net.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:276: server/CMakeFiles/odasrv.dir/all] Error 2
In file included from /build/odamex-src-0.9.5/odalaunch/src/query_thread.cpp:32:
/build/odamex-src-0.9.5/odalaunch/src/oda_defs.h:83:20: warning: &#x27;def_masterlist&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
   83 | static const char* def_masterlist[] =
      |                    ^~~~~~~~~~~~~~
[ 36%] Linking CXX executable odalaunch
[ 36%] Built target odalaunch
make: *** [Makefile:156: all] Error 2</pre>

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
Files=58, Tests=3146, 147 wallclock secs ( 0.29 usr  0.12 sys + 74.51 cusr  6.49 csys = 81.41 CPU)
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
Files=58, Tests=3146, 147 wallclock secs ( 0.28 usr  0.12 sys + 74.52 cusr  6.49 csys = 81.41 CPU)
Result: FAIL
Failed 54/58 test programs. 1/3146 subtests failed.</pre>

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
