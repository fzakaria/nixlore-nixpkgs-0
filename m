From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: fix find expression in preInstall, move libdenort.so to its own output
Date: Mon, 17 Aug 2026 11:05:25 +0000
Message-ID: <548804.c5315214759@nixpkgs.nixlore.dev>
In-Reply-To: <548804@nixpkgs.nixlore.dev>
References: <548804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548804#issuecomment-5315214759
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548804`
Commit: `8564bda760ed03fb33911c811a3f2966197b8657`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- auto-editor
- minitube
- shira

  :white_check_mark: 131 packages built:

- ani-cli
- bluebubbles
- castero
- catt
- celluloid
- cine
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- curseradio
- delfin
- deno
- dmlive
- dra-cla
- era
- ff2mpv
- ff2mpv-go
- gallery-dl
- gleam
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- hydrus
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- kopuz
- linux-wallpaperengine
- liquidsoap
- lollypop
- losange
- mealie
- memento
- mkchromecast
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- music-assistant
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- previewqt
- python313Packages.beets-ytimport
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.mpv
- python313Packages.tubeup
- python313Packages.yark
- python313Packages.yt-dlp
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.mpv
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- qimgv
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- qtgreet
- quarto
- quartoMinimal
- radiance-vj
- radio-cli
- radioboat
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- scdl
- sharedown
- simple-live-app
- somafm-cli
- spotdl
- stremio-linux-shell
- subtitleedit
- svp
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-fuzzy
- vimPlugins.ddc-source-around
- vimPlugins.ddc-source-file
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- vrcvideocacher
- windmill
- wtwitch
- yewtube
- youtube-tui
- yt-dlp
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

Error logs: `x86_64-linux`

auto-editor
<pre>/build/nimcache/@mav.nim.c:1428:36: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1428 |                 if (!!(((*codec_p0).sample_fmts == ((enum AVSampleFormat*) NIM_NIL)))) goto LA7_;
      |                                    ^
/build/nimcache/@mav.nim.c:1429:57: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1429 |                 (*encoderCtx_1).sample_fmt = (*codec_p0).sample_fmts[((NI)0)];
      |                                                         ^
/build/nimcache/@mav.nim.c: In function &#x27;addStream__ni_u3080&#x27;:
/build/nimcache/@mav.nim.c:1844:49: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1844 |                 (*ctx_1).sample_fmt = (*codec_1).sample_fmts[((NI)0)];
      |                                                 ^
CC: analyze/blackdetect.nim
CC: vendor/tinyre/tinyre.nim
CC: analyze/subtitle.nim
CC: edit.nim
CC: vendor/libp2p/constants.nim
CC: nimcrypto/cpufeatures.nim
Error: execution of an external compiler program &#x27;gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -msse4.2 -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6gy6k7wbhrswdzy7kw0cwnf00lljnjqq-nim-unwrapped-2.2.10/nim/lib -I/build/source/src -o /build/nimcache/@mav.nim.c.o /build/nimcache/@mav.nim.c&#x27; failed with exit code: 1

build phase failed</pre>

minitube
<pre>                 from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/qpointingdevice.h:9,
                 from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/qeventpoint.h:9,
                 from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/qevent.h:20,
                 from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/qtextlayout.h:7,
                 from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/QtGui:6,
                 from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtWidgets/QtWidgets:3,
                 from src/ytregions.h:24,
                 from src/ytregions.cpp:21:
/nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~</pre>

shira
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built shiradl-1.8.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/shiradl-1.8.5...OK
Repacking wheel as ./shiradl-1.8.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for shiradl-1.8.5-py3-none-any.whl
  - ytmusicapi==1.12.1 not satisfied by version 1.12.2</pre>

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- mpc-qt
- music-assistant

  :x: 7 packages failed to build:

- auto-editor
- hydrus
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- shira
- switchfin

  :white_check_mark: 78 packages built:

- ani-cli
- catt
- cliamp
- cplay-ng
- curseradio
- deno
- dmlive
- dra-cla
- era
- ff2mpv
- ff2mpv-go
- gallery-dl
- gleam
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- invidtui
- jellyfin-tui
- jellytui
- jftui
- kodiPackages.sendtokodi
- mealie
- mkchromecast
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pinchflat
- pipe-viewer
- python313Packages.beets-ytimport
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- python313Packages.yt-dlp
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- quarto
- quartoMinimal
- radio-cli
- radioboat
- rstudio
- rstudioWrapper
- scdl
- somafm-cli
- spotdl
- subtitleedit
- szurubooru.server
- tomato-c
- video-downloader
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-fuzzy
- vimPlugins.ddc-source-around
- vimPlugins.ddc-source-file
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- wtwitch
- yewtube
- youtube-tui
- yt-dlp
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

Error logs: `aarch64-darwin`

auto-editor
<pre>CC: av.nim
CC: media.nim
CC: cmds/completion.nim
CC: posix_utils.nim
CC: std/sysrand.nim
CC: random.nim
/nix/var/nix/b/0ddx6gpryq4qqxqb6d9hmwybfn/nimcache/@mav.nim.c:1534:23: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1534 |                 if (!!(((*codec_p0).sample_fmts == ((enum AVSampleFormat*) NIM_NIL)))) goto LA7_;
      |                         ~~~~~~~~~~~ ^
/nix/var/nix/b/0ddx6gpryq4qqxqb6d9hmwybfn/nimcache/@mav.nim.c:1535:44: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1535 |                 (*encoderCtx_1).sample_fmt = (*codec_p0).sample_fmts[((NI)0)];
      |                                              ~~~~~~~~~~~ ^
/nix/var/nix/b/0ddx6gpryq4qqxqb6d9hmwybfn/nimcache/@mav.nim.c:1950:36: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1950 |                 (*ctx_1).sample_fmt = (*codec_1).sample_fmts[((NI)0)];
      |                                       ~~~~~~~~~~ ^
3 errors generated.
Error: execution of an external compiler program &#x27;clang -c -w -ferror-limit=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -O3   -I/nix/store/fqlfm5f5yvwwnz2q70jda0jqvyrcxwsm-nim-unwrapped-2.2.10/nim/lib -I/nix/var/nix/b/0ddx6gpryq4qqxqb6d9hmwybfn/source/src -o /nix/var/nix/b/0ddx6gpryq4qqxqb6d9hmwybfn/nimcache/@mav.nim.c.o /nix/var/nix/b/0ddx6gpryq4qqxqb6d9hmwybfn/nimcache/@mav.nim.c&#x27; failed with exit code: 1

build phase failed</pre>

python313Packages.mpv
<pre>FAILED tests/test_mpv.py::TestStreams::test_custom_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_bytes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_context - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_forward - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_log_handler - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_event_overflow - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_negative - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_positive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_async_command - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_loadfile_with_subtitles - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_instance_method_property_observer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_unobserve_property_runtime_error - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
================= 40 failed, 4 passed, 3 deselected in 26.39s ==================</pre>

python314Packages.mpv
<pre>FAILED tests/test_mpv.py::TestStreams::test_custom_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_bytes - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_play_context - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_python_stream_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_exception - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestStreams::test_stream_open_forward - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_log_handler - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_event_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_event_overflow - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_negative - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_positive - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_property_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::TestLifecycle::test_wait_for_shutdown - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_async_command - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::CommandTests::test_loadfile_with_subtitles - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_instance_method_property_observer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_unobserve_property_runtime_error - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
================= 40 failed, 4 passed, 3 deselected in 27.43s ==================</pre>

shira
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built shiradl-1.8.5-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/7j0mpb3p0ja6clwrhxjvzfap51/source/dist /nix/var/nix/b/7j0mpb3p0ja6clwrhxjvzfap51/source
Unpacking to: unpacked/shiradl-1.8.5...OK
Repacking wheel as ./shiradl-1.8.5-py3-none-any.whl...OK
/nix/var/nix/b/7j0mpb3p0ja6clwrhxjvzfap51/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for shiradl-1.8.5-py3-none-any.whl
  - ytmusicapi==1.12.1 not satisfied by version 1.12.2</pre>

switchfin
<pre>[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
1 warning generated.
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[100%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
/nix/var/nix/b/3qb0n90nvhpdsyq5dv4pbqyw35/source/app/src/view/video_view.cpp:892:14: warning: lambda capture &#x27;this&#x27; is not used [-Wunused-lambda-capture]
  892 |             [this, chaps](int selected) {
      |              ^~~~~
1 warning generated.
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1251: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:258: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
