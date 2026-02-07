From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.10.7 -> 3.10.9
Date: Sat, 07 Feb 2026 10:14:07 +0000
Message-ID: <484614.c3864096008@nixpkgs.nixlore.dev>
In-Reply-To: <484614@nixpkgs.nixlore.dev>
References: <484614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484614#issuecomment-3864096008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484614`
Commit: `7924b05a7c98ad3b4f73a22da18c9ebfa4d18682`

---
### `x86_64-linux`

  :x: 34 packages failed to build:

- bitwarden-desktop
- cosmic-settings-daemon
- discourseAllPlugins
- fluffychat-web
- fluffychat-web.pubcache
- flutterPackages-source.beta (flutterPackages-source.v3_41)
- flutterPackages-source.v3_38 (flutterPackages-source.stable)
- flutterPackages-source.v3_35
- kazumi
- kazumi.debug
- kazumi.pubcache
- mangayomi
- mangayomi.debug
- mangayomi.pubcache
- oneanime
- oneanime.debug
- oneanime.pubcache
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- python314Packages.flet-cli
- python314Packages.flet-cli.dist
- python314Packages.flet-desktop
- python314Packages.flet-desktop.dist
- python314Packages.flet-web
- python314Packages.flet-web.dist
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- wox

  :white_check_mark: 158 packages built:

- adw-gtk3
- ags
- alisthelper
- alisthelper.debug
- alisthelper.pubcache
- badgemagic-app
- badgemagic-app.debug
- badgemagic-app.pubcache
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- chatmcp
- chatmcp.debug
- chatmcp.pubcache
- cwtch-ui
- cwtch-ui.debug
- cwtch-ui.pubcache
- dart
- dart-sass
- dart-sass.pubcache
- discourse
- domine
- domine.pubcache
- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- feishin
- finamp
- finamp.debug
- finamp.pubcache
- firmware-updater
- firmware-updater.debug
- firmware-updater.pubcache
- fladder
- fladder.pubcache
- flclash
- flclash.debug
- flclash.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- fluffychat
- fluffychat.debug
- fluffychat.pubcache
- flutter (flutter338, flutterPackages-bin.stable, flutterPackages-bin.v3_38, flutterPackages.stable, flutterPackages.v3_38)
- flutter329 (flutterPackages-bin.v3_29, flutterPackages.v3_29)
- flutter332 (flutterPackages-bin.v3_32, flutterPackages.v3_32)
- flutter335 (flutterPackages-bin.v3_35, flutterPackages.v3_35)
- flutter341 (flutterPackages-bin.beta, flutterPackages-bin.v3_41, flutterPackages.beta, flutterPackages.v3_41)
- flutterPackages-source.v3_32
- fvm
- fvm.pubcache
- gitlab
- gitlab-ee
- gopeed
- gopeed.debug
- gopeed.pubcache
- homer
- hover
- hyprpanel
- interstellar
- interstellar.debug
- interstellar.pubcache
- intiface-central
- intiface-central.debug
- intiface-central.pubcache
- jekyll
- jellyflix
- jellyflix.debug
- jellyflix.pubcache
- jsonnet
- jsonnet.doc
- libretrack
- libretrack.debug
- libretrack.pubcache
- localsend
- localsend.debug
- localsend.pubcache
- mealie
- mealie.dist
- melos
- melos.pubcache
- mhabit
- mhabit.debug
- mhabit.pubcache
- musicpod
- musicpod.debug
- musicpod.pubcache
- onyx
- onyx.debug
- onyx.pubcache
- pied
- pied.debug
- pied.pubcache
- piliplus
- piliplus.debug
- piliplus.pubcache
- plant-it-frontend
- plant-it-frontend.pubcache
- plezy
- plezy.debug
- plezy.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- proxypin
- proxypin.debug
- proxypin.pubcache
- quarto
- quartoMinimal
- quickgui
- quickgui.debug
- quickgui.pubcache
- r2modman
- recon
- recon.debug
- recon.pubcache
- redisinsight
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- saber
- saber.debug
- saber.pubcache
- server-box
- server-box.debug
- server-box.pubcache
- shopware-cli
- sideswap
- sideswap.debug
- sideswap.pubcache
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- sly
- sly.debug
- sly.pubcache
- tts-mod-vault
- tts-mod-vault.debug
- tts-mod-vault.pubcache
- tuliprox
- unsure
- unsure.pubcache
- vaultwarden-webvault
- venera
- venera.debug
- venera.pubcache
- voicevox
- vscode-runner
- vscode-runner.pubcache
- windsend
- windsend.debug
- windsend.pubcache
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `x86_64-linux`

bitwarden-desktop
<pre>   Compiling interprocess v2.2.1
   Compiling arboard v3.6.1
   Compiling zbus_polkit v5.0.0
   Compiling matchers v0.2.0
   Compiling dirs v6.0.0
   Compiling tracing-log v0.2.0
   Compiling chacha20poly1305 v0.10.1
   Compiling homedir v0.3.6
   Compiling sharded-slab v0.1.7
   Compiling sysinfo v0.37.2
   Compiling memsec v0.7.0
   Compiling linux-keyutils v0.2.4
   Compiling thread_local v1.1.9
   Compiling zeroizing-alloc v0.1.0
   Compiling nu-ansi-term v0.50.1
   Compiling base64 v0.22.1
   Compiling oo7 v0.5.0
   Compiling tracing-subscriber v0.3.20
Read from remote host willard: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

cosmic-settings-daemon
<pre>   Compiling notify v8.2.0
   Compiling foreign-types v0.3.2
   Compiling i18n-config v0.4.8
   Compiling resvg v0.42.0
   Compiling find-crate v0.6.3
   Compiling iced_graphics v0.14.0-dev (https://github.com/pop-os/libcosmic#e5681220)
   Compiling dirs v6.0.0
   Compiling atomicwrites v0.4.2 (https://github.com/jackpot51/rust-atomicwrites#043ab485)
   Compiling idna_adapter v1.2.1
   Compiling fluent-syntax v0.12.0
   Compiling intl-memoizer v0.5.3
   Compiling form_urlencoded v1.2.2
   Compiling cosmic-settings-daemon v0.1.0 (https://github.com/pop-os/dbus-settings-bindings#3b869843)
   Compiling intl_pluralrules v7.0.2
   Compiling fluent-langneg v0.13.0
   Compiling kurbo v0.10.4
   Compiling tokio-util v0.7.16
   Compiling ron v0.11.0
Read from remote host gottlob: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

kazumi
<pre>[ +205 ms] -- Checking for module &#x27;webkit2gtk-4.1&#x27;
[ +188 ms] --   Found webkit2gtk-4.1, version 2.50.4
[+3144 ms] -- Checking for module &#x27;libsoup-3.0&#x27;
[  +44 ms] --   Found libsoup-3.0, version 3.6.5
[ +279 ms] -- Checking for module &#x27;alsa&#x27;
[ +127 ms] --   Found alsa, version 1.2.15.1
[ +238 ms] asound
[  +24 ms] -- Detected architecture: x86_64
[  +16 ms] -- Checking for module &#x27;epoxy&#x27;
[  +50 ms] --   Found epoxy, version 1.5.10
[ +230 ms] -- create libmpv install directory /build/source/build/linux/x64/release/mpv
[  +24 ms] -- Checking for module &#x27;ayatana-appindicator3-0.1&#x27;
[ +245 ms] --   Found ayatana-appindicator3-0.1, version 0.5.92
[+1119 ms] -- Configuring done (23.2s)
[+1154 ms] -- Generating done (1.2s)
[   +3 ms] -- Build files have been written to: /build/source/build/linux/x64/release
[  +37 ms] executing: ninja -C /build/source/build/linux/x64/release install
[  +55 ms] ninja: Entering directory `/build/source/build/linux/x64/release&#x27;
Read from remote host willard: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

mangayomi
<pre>[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package &#x27;libass&#x27;, required by &#x27;mpv&#x27;, not found
[  +52 ms] -- Checking for module &#x27;epoxy&#x27;
[  +55 ms] --   Found epoxy, version 1.5.10
[  +88 ms] -- Checking for module &#x27;alsa&#x27;
[  +62 ms] --   Found alsa, version 1.2.15.1
[ +112 ms] -- ALSA found: asound
[  +23 ms] -- Configuring done (7.4s)
[ +453 ms] -- Generating done (0.5s)
[        ] -- Build files have been written to: /build/source/build/linux/x64/release
[  +99 ms] executing: ninja -C /build/source/build/linux/x64/release install
[  +29 ms] ninja: Entering directory `/build/source/build/linux/x64/release&#x27;
[ +642 ms] [1/47] Building C object plugins/flutter_qjs/CMakeFiles/quickjs.dir/__/cxx/quickjs/cutils.c.o
[ +419 ms] [2/47] Building C object plugins/flutter_qjs/CMakeFiles/quickjs.dir/__/cxx/quickjs/libregexp.c.o
[ +475 ms] [3/47] Building C object plugins/flutter_qjs/CMakeFiles/quickjs.dir/__/cxx/quickjs/libunicode.c.o
[ +268 ms] [4/47] Building C object plugins/flutter_qjs/CMakeFiles/quickjs.dir/__/cxx/quickjs/dtoa.c.o
[+47474 ms] [5/47] Building C object plugins/flutter_qjs/CMakeFiles/quickjs.dir/__/cxx/quickjs/quickjs.c.o
[  +55 ms] [6/47] Linking C static library plugins/flutter_qjs/libquickjs.a
Read from remote host gottlob: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

oneanime
<pre>[   +1 ms] -- Checking for module &#x27;gtk+-3.0&#x27;
[  +94 ms] --   Found gtk+-3.0, version 3.24.51
[ +773 ms] -- Checking for module &#x27;glib-2.0&#x27;
[  +46 ms] --   Found glib-2.0, version 2.86.3
[  +61 ms] -- Checking for module &#x27;gio-2.0&#x27;
[  +24 ms] --   Found gio-2.0, version 2.86.3
[ +119 ms] -- Checking for module &#x27;alsa&#x27;
[  +54 ms] --   Found alsa, version 1.2.15.1
[ +140 ms] asound
[   +4 ms] -- Detected architecture: x86_64
[   +7 ms] -- Checking for module &#x27;epoxy&#x27;
[  +55 ms] --   Found epoxy, version 1.5.10
[ +154 ms] -- create libmpv install directory /build/source/build/linux/x64/release/mpv
[  +11 ms] -- Configuring done (8.0s)
[ +150 ms] -- Generating done (0.1s)
[        ] -- Build files have been written to: /build/source/build/linux/x64/release
[  +18 ms] executing: ninja -C /build/source/build/linux/x64/release install
[  +19 ms] ninja: Entering directory `/build/source/build/linux/x64/release&#x27;
Read from remote host gottlob: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

rstudio
<pre>[ 41%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RRoutines.cpp.o
[ 41%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RSexp.cpp.o
[ 41%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/LoggingTests.cpp.o
[ 41%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RSourceManager.cpp.o
[ 42%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/MiscellaneousTests.cpp.o
[ 42%] Linking CXX executable rpostback
[ 42%] Built target rpostback
[ 42%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/StringUtilsTests.cpp.o
[ 42%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/VersionTests.cpp.o
[ 42%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/Win32FileLockTests.cpp.o
[ 42%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/ZlibUtilTests.cpp.o
[ 42%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RUtil.cpp.o
[ 42%] Linking CXX executable rstudio-shared-core-tests
[ 42%] Built target rstudio-shared-core-tests
[ 42%] Building CXX object src/cpp/r/CMakeFiles/rstudio-r.dir/RVersion.cpp.o
[ 42%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/collection/MruListTests.cpp.o
[ 43%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/http/ChunkParserTests.cpp.o
[ 43%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core-tests.dir/http/NoProxyRulesTests.cpp.o
Read from remote host gottlob: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

rstudio-server
<pre>  330 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/074p1j77fjfk52951r6x3l4kq2i62p67-boost-1.87.0-dev/include/boost/asio/detail/impl/scheduler.ipp:330:3: warning: potential null pointer dereference [-Wnull-dereference]
  330 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In member function &#x27;void boost::asio::detail::scheduler::compensating_work_started()&#x27;,
    inlined from &#x27;boost::asio::detail::epoll_reactor::perform_io_cleanup_on_block_exit::~perform_io_cleanup_on_block_exit()&#x27; at /nix/store/074p1j77fjfk52951r6x3l4kq2i62p67-boost-1.87.0-dev/include/boost/asio/detail/impl/epoll_reactor.ipp:761:53,
    inlined from &#x27;boost::asio::detail::operation* boost::asio::detail::epoll_reactor::descriptor_state::perform_io(uint32_t)&#x27; at /nix/store/074p1j77fjfk52951r6x3l4kq2i62p67-boost-1.87.0-dev/include/boost/asio/detail/impl/epoll_reactor.ipp:813:1,
    inlined from &#x27;static void boost::asio::detail::epoll_reactor::descriptor_state::do_complete(void*, boost::asio::detail::operation*, const boost::system::error_code&amp;, std::size_t)&#x27; at /nix/store/074p1j77fjfk52951r6x3l4kq2i62p67-boost-1.87.0-dev/include/boost/asio/detail/impl/epoll_reactor.ipp:823:52,
    inlined from &#x27;static void boost::asio::detail::epoll_reactor::descriptor_state::do_complete(void*, boost::asio::detail::operation*, const boost::system::error_code&amp;, std::size_t)&#x27; at /nix/store/074p1j77fjfk52951r6x3l4kq2i62p67-boost-1.87.0-dev/include/boost/asio/detail/impl/epoll_reactor.ipp:815:6:
/nix/store/074p1j77fjfk52951r6x3l4kq2i62p67-boost-1.87.0-dev/include/boost/asio/detail/impl/scheduler.ipp:330:45: warning: potential null pointer dereference [-Wnull-dereference]
  330 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/074p1j77fjfk52951r6x3l4kq2i62p67-boost-1.87.0-dev/include/boost/asio/detail/impl/scheduler.ipp:330:3: warning: potential null pointer dereference [-Wnull-dereference]
  330 |   ++static_cast&lt;thread_info*&gt;(this_thread)-&gt;private_outstanding_work;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 13%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core.dir/OneShotCommand.cpp.o
[ 13%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core.dir/PerformanceTimer.cpp.o
Read from remote host willard: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>
