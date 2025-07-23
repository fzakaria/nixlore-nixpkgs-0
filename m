From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmpdclient: 2.22 -> 2.23; enable tests
Date: Wed, 23 Jul 2025 01:04:16 +0000
Message-ID: <427605.c3105284808@nixpkgs.nixlore.dev>
In-Reply-To: <427605@nixpkgs.nixlore.dev>
References: <427605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427605#issuecomment-3105284808
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427605 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16458368076

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mpd-touch-screen-gui

  :white_check_mark: 25 packages built:

- ario
- ashuffle
- clerk
- libmpdclient
- mpc
- mpd
- mpd-notification
- mpd-small
- mpd-small.doc
- mpd.doc
- mpd.man
- mpdas
- mpdcron
- mpdscribble
- mympd
- ncmpc
- ncmpc.doc
- ncmpcpp
- polybarFull
- sfwbar
- vimpc
- waybar
- yambar
- yambar.man
- ympd

---

Error logs: `x86_64-linux`

mpd-touch-screen-gui
<pre>g++ -DPACKAGE_NAME=\"mpd-touch-screen-gui\" -DPACKAGE_TARNAME=\"mpd-touch-screen-gui\" -DPACKAGE_VERSION=\"0.0.1\" -DPACKAGE_STRING=\"mpd-touch-screen-gui\ 0.0.1\" -DPACKAGE_BUGREPORT=\"muesli4@gmail.com\" -DPACKAGE_URL=\"\" -DPACKAGE=\"mpd-touch-screen-gui\" -DVERSION=\"0.0.1\" -DHAVE_BOOST=/\*\*/ -DHAVE_BOOST_FILESYSTEM=/\*\*/ -DHAVE_BOOST_SYSTEM=/\*\*/ -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_SYS_EVENTFD_H=1 -DHAVE_UNISTD_H=1 -DHAVE_POLL_H=1 -DHAVE_PTHREAD_PRIO_INHERIT=1 -DHAVE_PTHREAD=1 -I.  -DPKGDATA="\"/nix/store/bbc3xi4q2vd20ixilf9gypsikk5zcyal-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui\""  -DICONDIR='"/nix/store/bbc3xi4q2vd20ixilf9gypsikk5zcyal-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui/icons/"'  -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/9nr0qp49vd81xy0cari1zvfsfbj6cj09-SDL2_image-2.8.8/include/SDL2 -std=c++17 -std=gnu++17 -Wall -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/103cq41i1hmmca97ifvgiidghp2cg198-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/9nr0qp49vd81xy0cari1zvfsfbj6cj09-SDL2_image-2.8.8/include/SDL2 -I/nix/store/xc7v567zy03h8n35ar8h6qj699faycx2-libwtk-sdl2-unstable-2023-02-28-dev/include/libwtk-sdl2 -I/nix/store/00wpribhq640b6lv72cs1a67w0bn6knw-libmpdclient-2.23/include -I/nix/store/63kddd5sjii3qlp7ajagvhg72ch2pd51-icu4c-76.1-dev/include -I/nix/store/izvix4kjb9klc2051k0n3w3bg9jqx69k-libconfig-1.8/include -pthread -std=c++17 -std=gnu++17 -Wall -g -O2 -c -o mpd_touch_screen_gui-dynamic_image_data.o `test -f 'dynamic_image_data.cpp' || echo './'`dynamic_image_data.cpp
g++ -DPACKAGE_NAME=\"mpd-touch-screen-gui\" -DPACKAGE_TARNAME=\"mpd-touch-screen-gui\" -DPACKAGE_VERSION=\"0.0.1\" -DPACKAGE_STRING=\"mpd-touch-screen-gui\ 0.0.1\" -DPACKAGE_BUGREPORT=\"muesli4@gmail.com\" -DPACKAGE_URL=\"\" -DPACKAGE=\"mpd-touch-screen-gui\" -DVERSION=\"0.0.1\" -DHAVE_BOOST=/\*\*/ -DHAVE_BOOST_FILESYSTEM=/\*\*/ -DHAVE_BOOST_SYSTEM=/\*\*/ -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_SYS_EVENTFD_H=1 -DHAVE_UNISTD_H=1 -DHAVE_POLL_H=1 -DHAVE_PTHREAD_PRIO_INHERIT=1 -DHAVE_PTHREAD=1 -I.  -DPKGDATA="\"/nix/store/bbc3xi4q2vd20ixilf9gypsikk5zcyal-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui\""  -DICONDIR='"/nix/store/bbc3xi4q2vd20ixilf9gypsikk5zcyal-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui/icons/"'  -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/9nr0qp49vd81xy0cari1zvfsfbj6cj09-SDL2_image-2.8.8/include/SDL2 -std=c++17 -std=gnu++17 -Wall -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/103cq41i1hmmca97ifvgiidghp2cg198-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/9nr0qp49vd81xy0cari1zvfsfbj6cj09-SDL2_image-2.8.8/include/SDL2 -I/nix/store/xc7v567zy03h8n35ar8h6qj699faycx2-libwtk-sdl2-unstable-2023-02-28-dev/include/libwtk-sdl2 -I/nix/store/00wpribhq640b6lv72cs1a67w0bn6knw-libmpdclient-2.23/include -I/nix/store/63kddd5sjii3qlp7ajagvhg72ch2pd51-icu4c-76.1-dev/include -I/nix/store/izvix4kjb9klc2051k0n3w3bg9jqx69k-libconfig-1.8/include -pthread -std=c++17 -std=gnu++17 -Wall -g -O2 -c -o mpd_touch_screen_gui-event_loop.o `test -f 'event_loop.cpp' || echo './'`event_loop.cpp
In file included from event_loop.hpp:19,
                 from event_loop.cpp:6:
mpd_control.hpp:19:61: note: '#pragma message: Compiling with eventfd polling support.'
   19 | #pragma message ( "Compiling with eventfd polling support." )
      |                                                             ^
event_loop.cpp: In member function 'quit_action event_loop::run(const program_config&)':
event_loop.cpp:380: warning: ignoring return value of 'int system(const char*)' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  380 |                     system(cfg.dim_idle_timer.dim_command.c_str());
event_loop.cpp:400: warning: ignoring return value of 'int system(const char*)' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  400 |                                 system(cfg.dim_idle_timer.undim_command.c_str());
g++ -DPACKAGE_NAME=\"mpd-touch-screen-gui\" -DPACKAGE_TARNAME=\"mpd-touch-screen-gui\" -DPACKAGE_VERSION=\"0.0.1\" -DPACKAGE_STRING=\"mpd-touch-screen-gui\ 0.0.1\" -DPACKAGE_BUGREPORT=\"muesli4@gmail.com\" -DPACKAGE_URL=\"\" -DPACKAGE=\"mpd-touch-screen-gui\" -DVERSION=\"0.0.1\" -DHAVE_BOOST=/\*\*/ -DHAVE_BOOST_FILESYSTEM=/\*\*/ -DHAVE_BOOST_SYSTEM=/\*\*/ -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_SYS_EVENTFD_H=1 -DHAVE_UNISTD_H=1 -DHAVE_POLL_H=1 -DHAVE_PTHREAD_PRIO_INHERIT=1 -DHAVE_PTHREAD=1 -I.  -DPKGDATA="\"/nix/store/bbc3xi4q2vd20ixilf9gypsikk5zcyal-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui\""  -DICONDIR='"/nix/store/bbc3xi4q2vd20ixilf9gypsikk5zcyal-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui/icons/"'  -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/9nr0qp49vd81xy0cari1zvfsfbj6cj09-SDL2_image-2.8.8/include/SDL2 -std=c++17 -std=gnu++17 -Wall -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include -I/nix/store/74b82szjmsc844lnx2jx516ih9fgb92x-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/103cq41i1hmmca97ifvgiidghp2cg198-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/9nr0qp49vd81xy0cari1zvfsfbj6cj09-SDL2_image-2.8.8/include/SDL2 -I/nix/store/xc7v567zy03h8n35ar8h6qj699faycx2-libwtk-sdl2-unstable-2023-02-28-dev/include/libwtk-sdl2 -I/nix/store/00wpribhq640b6lv72cs1a67w0bn6knw-libmpdclient-2.23/include -I/nix/store/63kddd5sjii3qlp7ajagvhg72ch2pd51-icu4c-76.1-dev/include -I/nix/store/izvix4kjb9klc2051k0n3w3bg9jqx69k-libconfig-1.8/include -pthread -std=c++17 -std=gnu++17 -Wall -g -O2 -c -o mpd_touch_screen_gui-filesystem_cover_provider.o `test -f 'filesystem_cover_provider.cpp' || echo './'`filesystem_cover_provider.cpp
filesystem_cover_provider.cpp: In function 'std::string absolute_cover_path(std::string_view, std::string_view)':
filesystem_cover_provider.cpp:26:21: error: 'all_of' is not a member of 'std'
   26 |             && std::all_of(std::next(super_dir.begin(), 3), super_dir.end(), ::isdigit)
      |                     ^~~~~~
make[1]: *** [Makefile:610: mpd_touch_screen_gui-filesystem_cover_provider.o] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:436: all-recursive] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mpd-touch-screen-gui

  :white_check_mark: 25 packages built:

- ario
- ashuffle
- clerk
- libmpdclient
- mpc
- mpd
- mpd-notification
- mpd-small
- mpd-small.doc
- mpd.doc
- mpd.man
- mpdas
- mpdcron
- mpdscribble
- mympd
- ncmpc
- ncmpc.doc
- ncmpcpp
- polybarFull
- sfwbar
- vimpc
- waybar
- yambar
- yambar.man
- ympd

---

Error logs: `aarch64-linux`

mpd-touch-screen-gui
<pre>g++ -DPACKAGE_NAME=\"mpd-touch-screen-gui\" -DPACKAGE_TARNAME=\"mpd-touch-screen-gui\" -DPACKAGE_VERSION=\"0.0.1\" -DPACKAGE_STRING=\"mpd-touch-screen-gui\ 0.0.1\" -DPACKAGE_BUGREPORT=\"muesli4@gmail.com\" -DPACKAGE_URL=\"\" -DPACKAGE=\"mpd-touch-screen-gui\" -DVERSION=\"0.0.1\" -DHAVE_BOOST=/\*\*/ -DHAVE_BOOST_FILESYSTEM=/\*\*/ -DHAVE_BOOST_SYSTEM=/\*\*/ -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_SYS_EVENTFD_H=1 -DHAVE_UNISTD_H=1 -DHAVE_POLL_H=1 -DHAVE_PTHREAD_PRIO_INHERIT=1 -DHAVE_PTHREAD=1 -I.  -DPKGDATA="\"/nix/store/yq6cvhjmkpdawdw0hg260yda7xgm8hkz-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui\""  -DICONDIR='"/nix/store/yq6cvhjmkpdawdw0hg260yda7xgm8hkz-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui/icons/"'  -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/ilinvjr8cxv5fbrk62zzxqlp6qaj02bh-SDL2_image-2.8.8/include/SDL2 -std=c++17 -std=gnu++17 -Wall -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/n6mhlgrra6pm9wkgm6vd22cz55g075wq-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/ilinvjr8cxv5fbrk62zzxqlp6qaj02bh-SDL2_image-2.8.8/include/SDL2 -I/nix/store/cw6kwwc93as99m5vm134nqil9g93qni7-libwtk-sdl2-unstable-2023-02-28-dev/include/libwtk-sdl2 -I/nix/store/c3g3bxwkfiqbg43hdj6v76hfvfxphw9g-libmpdclient-2.23/include -I/nix/store/2apmcbx6556f4cwq2c6i1n18kqwlwi50-icu4c-76.1-dev/include -I/nix/store/k9iwirgfxjr43256d7zax1cf6q3kgm3v-libconfig-1.8/include -pthread -std=c++17 -std=gnu++17 -Wall -g -O2 -c -o mpd_touch_screen_gui-dynamic_image_data.o `test -f 'dynamic_image_data.cpp' || echo './'`dynamic_image_data.cpp
g++ -DPACKAGE_NAME=\"mpd-touch-screen-gui\" -DPACKAGE_TARNAME=\"mpd-touch-screen-gui\" -DPACKAGE_VERSION=\"0.0.1\" -DPACKAGE_STRING=\"mpd-touch-screen-gui\ 0.0.1\" -DPACKAGE_BUGREPORT=\"muesli4@gmail.com\" -DPACKAGE_URL=\"\" -DPACKAGE=\"mpd-touch-screen-gui\" -DVERSION=\"0.0.1\" -DHAVE_BOOST=/\*\*/ -DHAVE_BOOST_FILESYSTEM=/\*\*/ -DHAVE_BOOST_SYSTEM=/\*\*/ -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_SYS_EVENTFD_H=1 -DHAVE_UNISTD_H=1 -DHAVE_POLL_H=1 -DHAVE_PTHREAD_PRIO_INHERIT=1 -DHAVE_PTHREAD=1 -I.  -DPKGDATA="\"/nix/store/yq6cvhjmkpdawdw0hg260yda7xgm8hkz-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui\""  -DICONDIR='"/nix/store/yq6cvhjmkpdawdw0hg260yda7xgm8hkz-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui/icons/"'  -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/ilinvjr8cxv5fbrk62zzxqlp6qaj02bh-SDL2_image-2.8.8/include/SDL2 -std=c++17 -std=gnu++17 -Wall -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/n6mhlgrra6pm9wkgm6vd22cz55g075wq-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/ilinvjr8cxv5fbrk62zzxqlp6qaj02bh-SDL2_image-2.8.8/include/SDL2 -I/nix/store/cw6kwwc93as99m5vm134nqil9g93qni7-libwtk-sdl2-unstable-2023-02-28-dev/include/libwtk-sdl2 -I/nix/store/c3g3bxwkfiqbg43hdj6v76hfvfxphw9g-libmpdclient-2.23/include -I/nix/store/2apmcbx6556f4cwq2c6i1n18kqwlwi50-icu4c-76.1-dev/include -I/nix/store/k9iwirgfxjr43256d7zax1cf6q3kgm3v-libconfig-1.8/include -pthread -std=c++17 -std=gnu++17 -Wall -g -O2 -c -o mpd_touch_screen_gui-event_loop.o `test -f 'event_loop.cpp' || echo './'`event_loop.cpp
In file included from event_loop.hpp:19,
                 from event_loop.cpp:6:
mpd_control.hpp:19:61: note: '#pragma message: Compiling with eventfd polling support.'
   19 | #pragma message ( "Compiling with eventfd polling support." )
      |                                                             ^
event_loop.cpp: In member function 'quit_action event_loop::run(const program_config&)':
event_loop.cpp:380: warning: ignoring return value of 'int system(const char*)' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  380 |                     system(cfg.dim_idle_timer.dim_command.c_str());
event_loop.cpp:400: warning: ignoring return value of 'int system(const char*)' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  400 |                                 system(cfg.dim_idle_timer.undim_command.c_str());
g++ -DPACKAGE_NAME=\"mpd-touch-screen-gui\" -DPACKAGE_TARNAME=\"mpd-touch-screen-gui\" -DPACKAGE_VERSION=\"0.0.1\" -DPACKAGE_STRING=\"mpd-touch-screen-gui\ 0.0.1\" -DPACKAGE_BUGREPORT=\"muesli4@gmail.com\" -DPACKAGE_URL=\"\" -DPACKAGE=\"mpd-touch-screen-gui\" -DVERSION=\"0.0.1\" -DHAVE_BOOST=/\*\*/ -DHAVE_BOOST_FILESYSTEM=/\*\*/ -DHAVE_BOOST_SYSTEM=/\*\*/ -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_SYS_EVENTFD_H=1 -DHAVE_UNISTD_H=1 -DHAVE_POLL_H=1 -DHAVE_PTHREAD_PRIO_INHERIT=1 -DHAVE_PTHREAD=1 -I.  -DPKGDATA="\"/nix/store/yq6cvhjmkpdawdw0hg260yda7xgm8hkz-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui\""  -DICONDIR='"/nix/store/yq6cvhjmkpdawdw0hg260yda7xgm8hkz-mpd-touch-screen-gui-unstable-2022-12-30/share/mpd-touch-screen-gui/icons/"'  -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/ilinvjr8cxv5fbrk62zzxqlp6qaj02bh-SDL2_image-2.8.8/include/SDL2 -std=c++17 -std=gnu++17 -Wall -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include -I/nix/store/ab1gk1iw4r6yqs542njgqbfr923h962f-sdl2-compat-2.32.56-dev/include/SDL2 -I/nix/store/n6mhlgrra6pm9wkgm6vd22cz55g075wq-SDL2_ttf-2.24.0/include/SDL2 -I/nix/store/ilinvjr8cxv5fbrk62zzxqlp6qaj02bh-SDL2_image-2.8.8/include/SDL2 -I/nix/store/cw6kwwc93as99m5vm134nqil9g93qni7-libwtk-sdl2-unstable-2023-02-28-dev/include/libwtk-sdl2 -I/nix/store/c3g3bxwkfiqbg43hdj6v76hfvfxphw9g-libmpdclient-2.23/include -I/nix/store/2apmcbx6556f4cwq2c6i1n18kqwlwi50-icu4c-76.1-dev/include -I/nix/store/k9iwirgfxjr43256d7zax1cf6q3kgm3v-libconfig-1.8/include -pthread -std=c++17 -std=gnu++17 -Wall -g -O2 -c -o mpd_touch_screen_gui-filesystem_cover_provider.o `test -f 'filesystem_cover_provider.cpp' || echo './'`filesystem_cover_provider.cpp
filesystem_cover_provider.cpp: In function 'std::string absolute_cover_path(std::string_view, std::string_view)':
filesystem_cover_provider.cpp:26:21: error: 'all_of' is not a member of 'std'
   26 |             && std::all_of(std::next(super_dir.begin(), 3), super_dir.end(), ::isdigit)
      |                     ^~~~~~
make[1]: *** [Makefile:610: mpd_touch_screen_gui-filesystem_cover_provider.o] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:436: all-recursive] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- ario
- ashuffle
- libmpdclient
- mpc
- mpd
- mpd-small
- mpd-small.doc
- mpd.doc
- mpd.man
- mpdas
- mpdcron
- mpdscribble
- ncmpcpp
- vimpc
- ympd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- ario
- ashuffle
- libmpdclient
- mpc
- mpd
- mpd-small
- mpd-small.doc
- mpd.doc
- mpd.man
- mpdas
- mpdcron
- mpdscribble
- ncmpcpp
- vimpc
- ympd
