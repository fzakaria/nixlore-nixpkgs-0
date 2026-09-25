From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix WebGPU on Linux by making Vulkan available
Date: Fri, 25 Sep 2026 20:02:36 +0000
Message-ID: <566891.c5838758812@nixpkgs.nixlore.dev>
In-Reply-To: <566891@nixpkgs.nixlore.dev>
References: <566891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566891#issuecomment-5838758812
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566891`
Commit: `3c998abb1c8f9fce63b384a4f282f2e629a62e90`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- minitube
- auto-editor
- tinymediamanager

  ✅ 135 packages built:

- era
- deno
- catt
- gallery-dl
- jftui
- dmlive
- gleam
- gpodder
- delfin
- kodiPackages.sendtokodi
- kopuz
- linux-wallpaperengine
- kdePackages.plasmatube
- ani-cli
- losange
- lollypop
- memento
- clapper-enhancers
- monophony
- cliamp
- moodle-dl
- castero
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- invidtui
- mpv
- celluloid
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parrot
- jellyfin-tui
- clapper
- parabolic
- gtk-pipe-viewer
- gophertube
- mov-cli
- curseradio
- mkchromecast
- kdePackages.kalarm
- aurral
- dra-cla
- cine
- gonic
- plex-mpv-shim
- hypnotix
- ff2mpv-go
- python314Packages.bgutil-ytdlp-pot-provider
- pipeline
- photoqt
- python314Packages.tubeup
- python314Packages.yt-dlp
- python314Packages.yark
- ff2mpv
- cplay-ng
- qmplay2 (qmplay2-qt6)
- pinchflat
- qtgreet
- python314Packages.mpv
- previewqt
- radiance-vj
- persepolis
- radio-cli
- radioboat
- mpc-qt
- jellyfin-mpv-shim
- pipe-viewer
- hydrus
- scdl
- qmplay2-qt5
- somafm-cli
- shira
- qimgv
- switchfin
- svp
- jellytui
- klipperscreen
- szurubooru.server
- tomato-c
- kdePackages.audiotube
- stremio-linux-shell
- varia
- video-downloader
- tuba
- spotdl
- python314Packages.beets-ytimport
- quartoMinimal
- tartube-yt-dlp
- liquidsoap
- mealie
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- vimPlugins.ddc-filter-sorter_rank
- vidcutter
- vimPlugins.ddc-fuzzy
- wtwitch
- yoinks
- yewtube
- yt-dlp
- vimPlugins.ddc-source-around
- ytcc
- youtube-tui
- ytdl-sub
- vimPlugins.ddc-source-lsp
- ytui-music
- vimPlugins.ddc-source-file
- ytmdl
- haruna
- ytfzf
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-vim
- sharedown
- vrcvideocacher
- vimPlugins.denops-vim
- windmill
- kikoplay
- python313Packages.mpv
- ytdownloader
- python313Packages.yark
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.yt-dlp
- python313Packages.tubeup
- simple-live-app
- bluebubbles
- python313Packages.beets-ytimport
- tests.home-assistant-components.media_extractor
- quarto
- rstudioServerWrapper
- python314Packages.otter-grader
- rstudio-server
- rstudio
- rstudioWrapper
- music-assistant
- python313Packages.otter-grader

---

minitube
<pre>      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/znhanpma0jihwbw5l6zs8yc25yng7clp-qtbase-6.11.2/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
src/playlistmodel.cpp: In member function &#x27;virtual bool PlaylistModel::removeRows(int, int, const QModelIndex&amp;)&#x27;:
src/playlistmodel.cpp:311:16: warning: unused variable &#x27;video&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  311 |         Video *video = videos.takeAt(position);
      |                ^~~~~
src/standardfeedsview.cpp: In member function &#x27;virtual void StandardFeedsView::showEvent(QShowEvent*)&#x27;:
src/standardfeedsview.cpp:174:47: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  174 | void StandardFeedsView::showEvent(QShowEvent *event) {
      |                                   ~~~~~~~~~~~~^~~~~
src/standardfeedsview.cpp: In member function &#x27;virtual void StandardFeedsView::hideEvent(QHideEvent*)&#x27;:
src/standardfeedsview.cpp:184:47: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  184 | void StandardFeedsView::hideEvent(QHideEvent *event) {
      |                                   ~~~~~~~~~~~~^~~~~</pre>

auto-editor
<pre>CC: cache.nim
/build/nimcache/@mav.nim.c: In function &#x27;initEnCtx__ni_u65&#x27;:
/build/nimcache/@mav.nim.c:1413:36: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1413 |                 if (!!(((*codec_p0).sample_fmts == ((enum AVSampleFormat*) NIM_NIL)))) goto LA7_;
      |                                    ^
/build/nimcache/@mav.nim.c:1414:57: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1414 |                 (*encoderCtx_1).sample_fmt = (*codec_p0).sample_fmts[((NI)0)];
      |                                                         ^
/build/nimcache/@mav.nim.c: In function &#x27;addStream__ni_u3080&#x27;:
/build/nimcache/@mav.nim.c:1825:49: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1825 |                 (*ctx_1).sample_fmt = (*codec_1).sample_fmts[((NI)0)];
      |                                                 ^
CC: resampler.nim
CC: util/bar.nim
CC: analyze/audio.nim
CC: analyze/motion.nim
Error: execution of an external compiler program &#x27;gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -msse4.2 -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/1b817gj7vmjjjsgh7clijgs16ms6dn7n-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@mav.nim.c.o /build/nimcache/@mav.nim.c&#x27; failed with exit code: 1

build phase failed</pre>

---
### `aarch64-darwin`

  ⏩ 2 packages marked as broken and skipped:

- mpc-qt
- music-assistant

  ❌ 7 packages failed to build:

- auto-editor
- hydrus
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- switchfin
- ytdl-sub

  ✅ 80 packages built:

- catt
- cliamp
- ani-cli
- deno
- dmlive
- dra-cla
- era
- ff2mpv
- ff2mpv-go
- gallery-dl
- cplay-ng
- gonic
- curseradio
- gophertube
- gleam
- gtk-pipe-viewer
- invidtui
- gpodder
- jellyfin-tui
- jftui
- kodiPackages.sendtokodi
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
- mealie
- jellytui
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- python313Packages.yt-dlp
- python313Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.beets-ytimport
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- quarto
- quartoMinimal
- radio-cli
- radioboat
- python314Packages.otter-grader
- rstudio
- rstudioWrapper
- shira
- somafm-cli
- scdl
- spotdl
- tomato-c
- szurubooru.server
- video-downloader
- python313Packages.otter-grader
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-source-around
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-source-file
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.peek-nvim
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-fuzzy
- vimPlugins.vim-pluto
- yoinks
- yewtube
- yt-dlp
- youtube-tui
- wtwitch
- ytcc
- ytdownloader
- ytui-music
- ytfzf
- ytmdl

---

Error logs: `aarch64-darwin`

auto-editor
<pre>CC: av.nim
CC: media.nim
CC: cmds/completion.nim
CC: posix_utils.nim
CC: std/sysrand.nim
/nix/var/nix/b/2flafmk3qn9l801yyr2q4zhxxm/nimcache/@mav.nim.c:1519:23: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1519 |                 if (!!(((*codec_p0).sample_fmts == ((enum AVSampleFormat*) NIM_NIL)))) goto LA7_;
      |                         ~~~~~~~~~~~ ^
/nix/var/nix/b/2flafmk3qn9l801yyr2q4zhxxm/nimcache/@mav.nim.c:1520:44: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1520 |                 (*encoderCtx_1).sample_fmt = (*codec_p0).sample_fmts[((NI)0)];
      |                                              ~~~~~~~~~~~ ^
/nix/var/nix/b/2flafmk3qn9l801yyr2q4zhxxm/nimcache/@mav.nim.c:1931:36: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1931 |                 (*ctx_1).sample_fmt = (*codec_1).sample_fmts[((NI)0)];
      |                                       ~~~~~~~~~~ ^
3 errors generated.
CC: random.nim
Error: execution of an external compiler program &#x27;clang -c -w -ferror-limit=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -O3   -I/nix/store/jvf8ddnbp41aqb1my0z2zrrs1sjily93-nim-unwrapped-2.2.12/nim/lib -I/nix/var/nix/b/2flafmk3qn9l801yyr2q4zhxxm/source/src -o /nix/var/nix/b/2flafmk3qn9l801yyr2q4zhxxm/nimcache/@mav.nim.c.o /nix/var/nix/b/2flafmk3qn9l801yyr2q4zhxxm/nimcache/@mav.nim.c&#x27; failed with exit code: 1

build phase failed</pre>

previewqt
<pre>-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/rq88pmfxfl98jhzfhb46jvl0rl8nyd6g-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/xxg4glc2hdg4r72i4ic1rjz7wk1fcnlj-vulkan-headers-1.4.357.0/include
-- Found Cups: /nix/store/3cblcv764yk8c7ndxky60jda9m9yk9lx-cups-2.4.19-lib/lib/libcups.dylib (found version &quot;2.4.19&quot;)
CMake Error at CMakeLists.txt:114 (find_package):
  Could not find a package configuration file provided by &quot;ECM&quot; with any of
  the following names:

    ECM.cps
    ecm.cps
    ECMConfig.cmake
    ecm-config.cmake

  Add the installation prefix of &quot;ECM&quot; to CMAKE_PREFIX_PATH or set &quot;ECM_DIR&quot;
  to a directory containing one of the above files.  If &quot;ECM&quot; provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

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
================= 40 failed, 4 passed, 3 deselected in 11.65s ==================</pre>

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
================= 40 failed, 4 passed, 3 deselected in 13.60s ==================</pre>

switchfin
<pre>1 warning generated.
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
/nix/var/nix/b/08gh8bssh0qg57xhj0rji5cibb/source/app/src/view/video_view.cpp:881:49: warning: lambda capture &#x27;this&#x27; is not used [-Wunused-lambda-capture]
  881 |     this-&gt;btnVideoChapter-&gt;registerClickAction([this, chaps](brls::View* view) {
      |                                                 ^~~~~
1 warning generated.
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1268: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:236: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

ytdl-sub
<pre>tests/integration/plugins/test_filter.py: 16 warnings
tests/integration/plugins/test_music_tags.py: 2 warnings
tests/integration/plugins/test_nfo_tags.py: 16 warnings
tests/integration/plugins/test_output_options.py: 32 warnings
tests/integration/plugins/test_sync_with_source.py: 44 warnings
tests/integration/plugins/test_throttle_protection.py: 90 warnings
tests/integration/prebuilt_presets/test_filter_duration.py: 44 warnings
tests/integration/prebuilt_presets/test_filter_keywords.py: 96 warnings
tests/integration/prebuilt_presets/test_tv_show_by_date.py: 232 warnings
tests/integration/prebuilt_presets/test_tv_show_collection.py: 480 warnings
tests/integration/prebuilt_presets/test_url.py: 2 warnings
tests/unit/entries/test_entry.py: 12 warnings
tests/unit/script/functions/test_date_functions.py: 2 warnings
  /nix/store/dn427vbcm58q5hv5qcca7cil1dnpd8ha-ytdl-sub-2026.08.26.post1/lib/python3.14/site-packages/ytdl_sub/script/functions/date_functions.py:13: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return String(datetime.utcfromtimestamp(posix_timestamp.value).strftime(date_format.value))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/cli/test_entrypoint.py::test_subscription_shuffle - assert [&#x27;Rick Astley&#x27;, &quot;Guns N&#x27; Roses&quot;, &#x27;Eric Clapton&#x27;, &#x27;Michael Jackson&#x27;] ...
=== 1 failed, 1048 passed, 25 deselected, 1134 warnings in 525.52s (0:08:45) ===</pre>
