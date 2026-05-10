From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: migrate fetchPnpmDeps from fetcherVersion = 2 to fetcherVersion = 3 (part 4)
Date: Sun, 10 May 2026 13:58:52 +0000
Message-ID: <514075.c4415465359@nixpkgs.nixlore.dev>
In-Reply-To: <514075@nixpkgs.nixlore.dev>
References: <514075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514075#issuecomment-4415465359
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514075`
Commit: `6ab6ef542f403711636d11faf4b6819fcfbb04a2`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- kdePackages.audiotube
- kdePackages.audiotube.debug
- kdePackages.audiotube.dev
- kdePackages.audiotube.devtools
- minitube

  :white_check_mark: 164 packages built:

- adl
- ani-cli
- auto-editor
- bilibili-tui
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- castero
- castero.dist
- catt
- catt.dist
- celluloid
- cine
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- hydrus
- hydrus.doc
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jellyfin-tui
- jellytui
- jftui
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- mkchromecast
- mkchromecast.dist
- monophony
- monophony.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- pipeline
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-ejs.dist
- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-ejs.dist
- python314Packages.yt-dlp-light
- python314Packages.yt-dlp-light.dist
- python314Packages.yt-dlp.dist
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- scdl
- scdl.dist
- sharedown
- shira
- shira.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotdl
- spotdl.dist
- stremio-linux-shell
- subtitleedit
- svelte-language-server
- svp
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tests.config-nix-unit
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- typespec
- varia
- vesktop
- vidcutter
- vidcutter.dist
- video-downloader
- voicevox
- vrcvideocacher
- woodpecker-server
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music
- zipline

---

Error logs: `x86_64-linux`

kdePackages.audiotube
<pre>[3/139] Copying audiotube qml sources into build dir
[4/139] Populating .qmlls.ini file at /build/audiotube-26.04.1/build/.qt/.qmlls.build.ini
[5/139] Automatic MOC for target ytm
[6/139] Generating mo...
[7/139] Building CXX object src/CMakeFiles/ytm.dir/ytm_autogen/mocs_compilation.cpp.o
[8/139] Building CXX object src/CMakeFiles/ytm.dir/ytmusic.cpp.o
FAILED: [code=1] src/CMakeFiles/ytm.dir/ytmusic.cpp.o
/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DQT_NO_CAST_FROM_ASCII -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_CAST_TO_ASCII -DQT_NO_FOREACH -DQT_NO_KEYWORDS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_NO_URL_CAST_FROM_STRING -DQT_STRICT_ITERATORS -DQT_USE_QSTRINGBUILDER -DRANDALL_WAS_HERE -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -I/build/audiotube-26.04.1/build/src -I/build/audiotube-26.04.1/src -I/build/audiotube-26.04.1/build/src/ytm_autogen/include -isystem /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include -fno-operator-names -Wall -Wextra -Wcast-align -Wchar-subscripts -Wformat-security -Wno-long-long -Wpointer-arith -Wundef -Wnon-virtual-dtor -Woverloaded-virtual -Werror=return-type -Werror=init-self -Werror=undef -Wvla -Wdate-time -Wsuggest-override -Wlogical-op -pedantic -Wzero-as-null-pointer-constant -Wmissing-include-dirs -fdiagnostics-color=always -fexceptions -O3 -DNDEBUG -std=gnu++20 -fvisibility=hidden -fvisibility-inlines-hidden -MD -MT src/CMakeFiles/ytm.dir/ytmusic.cpp.o -MF src/CMakeFiles/ytm.dir/ytmusic.cpp.o.d -o src/CMakeFiles/ytm.dir/ytmusic.cpp.o -c /build/audiotube-26.04.1/src/ytmusic.cpp
In file included from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/detail/common.h:12,
                 from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/attr.h:13,
                 from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/detail/class.h:12,
                 from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:12,
                 from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/embed.h:12,
                 from /build/audiotube-26.04.1/src/ytmusic.cpp:10:
/nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/conduit/wrap_include_python_h.h:44:10: fatal error: Python.h: No such file or directory
   44 | #include &lt;Python.h&gt;
      |          ^~~~~~~~~~
compilation terminated.
[9/139] Automatic MOC for target qtdbusextended
ninja: build stopped: subcommand failed.</pre>

minitube
<pre>                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qpointingdevice.h:9,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qeventpoint.h:9,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qevent.h:20,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qtextlayout.h:7,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/QtGui:6,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets/QtWidgets:3,
                 from src/downloadmanager.h:24,
                 from src/downloadmanager.cpp:21:
/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~</pre>
