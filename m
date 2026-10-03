From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: 1.2.76 -> 1.2.78
Date: Sat, 03 Oct 2026 20:37:20 +0000
Message-ID: <569657.c5973259379@nixpkgs.nixlore.dev>
In-Reply-To: <569657@nixpkgs.nixlore.dev>
References: <569657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569657#issuecomment-5973259379
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569657`
Commit: `e609f636ecd7826c298fd5217c7c5e4f3cbd183d`

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- directfb
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gr-dect2
- haskellPackages.bindings-directfb
- haskellPackages.bindings-directfb.doc
- qradiolink
- trunk-recorder
- vessel

  :white_check_mark: 162 packages built:

- SDL (sdl12-compat)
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
- ballerburg
- barrage
- blackvoxel
- bloodspilot-client
- bottles
- caprice32
- cgterm
- cheesecutter
- chickenPackages_5.chickenEggs.sdl-base
- crrcsim
- curseofwar-sdl
- cuyo
- desmume
- dgen-sdl
- din
- dosbox
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-fortress-packages.dwarf-fortress_0_47_05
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
- gnu-smalltalk
- gnujump
- gnuradioMinimal
- gnuradioMinimal.man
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
- keen4
- kobodeluxe
- lbreakout2
- libagar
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
- njam
- onscripter
- open-watcom-v2
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- open-watcom-v2-unwrapped
- openboard
- openlierox
- opentx
- openxcom
- perlPackages.AlienSDL (perl5Packages.AlienSDL)
- perlPackages.AlienSDL.devdoc (perl5Packages.AlienSDL.devdoc)
- plib
- pokerth
- pokerth-server
- powermanga
- pterm
- qodem
- quakespasm
- quantumminigolf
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
- speed-dreams
- stardust
- synaesthesia
- t4kcommon
- tecnoballz
- teetertorture
- tiny8086
- tinyemu
- titanion
- torcs-without-data
- torus-trooper
- tumiki-fighters
- tuxtype
- uhexen2
- ultimatestunts
- unscii
- unscii.extra
- urbanterror
- vice
- vix
- xpilot-ng
- xwax
- zandronum
- zandronum-server
- zatackax
- zaz
- zod
- zsnes

---

Error logs: `x86_64-linux`

directfb
<pre>/nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/stl_tree.h:1406:40: error: no match for call to &#x27;(const DirectFB::TaskManager) (DirectFB::Task* const&amp;, DirectFB::Task* const&amp;)&#x27;
 1406 |           return _M_impl._M_key_compare(__k1, __k2);
      |                  ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
In file included from TaskManager.cpp:58:
  • there is 1 candidate
    ../../src/core/TaskManager.h:86:7:
       86 | class TaskManager
          |       ^~~~~~~~~~~
    • candidate 1: &#x27;bool DirectFB::TaskManager::operator()(DirectFB::Task*, DirectFB::Task*)&#x27; (near match)
      ../../src/core/TaskManager.h:124:11:
        124 |      bool operator()( Task *t1, Task *t2 )
            |           ^~~~~~~~
      • passing &#x27;const DirectFB::TaskManager*&#x27; as &#x27;this&#x27; argument discards qualifiers
make[3]: *** [Makefile:904: TaskManager.lo] Error 1
make[3]: Leaving directory &#x27;/build/source/src/core&#x27;
make[2]: *** [Makefile:801: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:709: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:577: all] Error 2</pre>
