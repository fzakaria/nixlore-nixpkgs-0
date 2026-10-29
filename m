From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: use system aws-lc
Date: Thu, 29 Oct 2026 20:01:06 +0000
Message-ID: <580571.c6506999866@nixpkgs.nixlore.dev>
In-Reply-To: <580571@nixpkgs.nixlore.dev>
References: <580571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580571#issuecomment-6506999866
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580571`
Commit: `1609ea373ec8799c7d2c3cd18c697dc18b9cccee`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- mpc-qt

  ❌ 6 packages failed to build:

- hydrus
- python313Packages.mpv
- python314Packages.mpv
- rstudio
- rstudioWrapper
- switchfin

  ✅ 80 packages built:

- auto-editor
- cliamp
- catt
- ani-cli
- deno
- cplay-ng
- dmlive
- era
- dra-cla
- ff2mpv-go
- gallery-dl
- curseradio
- ff2mpv
- gonic
- gleam
- gophertube
- gpodder
- invidtui
- gtk-pipe-viewer
- jellyfin-tui
- jftui
- kodiPackages.sendtokodi
- jellytui
- mkchromecast
- moodle-dl
- mealie
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- mov-cli
- pipe-viewer
- pinchflat-ngx
- persepolis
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
- python314Packages.otter-grader
- radio-cli
- radioboat
- quartoMinimal
- python313Packages.otter-grader
- scdl
- somafm-cli
- spotdl
- tomato-c
- szurubooru.server
- shira
- video-downloader
- vimPlugins.ddc-fuzzy
- vimPlugins.ddc-source-around
- vimPlugins.ddc-source-file
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.vim-pluto
- vimPlugins.peek-nvim
- wtwitch
- yewtube
- yoinks
- yt-dlp
- youtube-tui
- ytdl-sub
- vimPlugins.ddc-filter-matcher_head
- ytcc
- ytdownloader
- ytui-music
- ytmdl
- ytfzf

---

Error logs: `aarch64-darwin`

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
================= 40 failed, 4 passed, 3 deselected in 12.65s ==================</pre>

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
================= 40 failed, 4 passed, 3 deselected in 14.15s ==================</pre>

rstudio
<pre>  262 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
/nix/var/nix/b/3n5h1ayjgb427mlvgj59lr2h91/source/src/cpp/session/include/session/SessionPackageProvidedExtension.hpp:75:12: note: in instantiation of member function &#x27;std::vector&lt;rstudio::core::FilePath&gt;::~vector&#x27; requested here
   75 |    virtual ~Indexer() {}
      |            ^
/nix/var/nix/b/3n5h1ayjgb427mlvgj59lr2h91/source/src/cpp/shared_core/include/shared_core/system/User.hpp:39:7: note: forward declaration of &#x27;rstudio::core::FilePath&#x27;
   39 | class FilePath;
      |       ^
[ 74%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionPackrat.cpp.o
[ 74%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionPath.cpp.o
[ 74%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionPlots.cpp.o
[ 74%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionPlumberViewer.cpp.o
[ 75%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionPPM.cpp.o
[ 75%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionProfiler.cpp.o
6 errors generated.
make[2]: *** [src/cpp/session/CMakeFiles/rsession.dir/build.make:1507: src/cpp/session/CMakeFiles/rsession.dir/modules/SessionPackageProvidedExtension.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 75%] Building CXX object src/cpp/session/CMakeFiles/rsession.dir/modules/SessionProjectTemplate.cpp.o
make[1]: *** [CMakeFiles/Makefile2:1657: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

switchfin
<pre>[ 91%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/people_source.cpp.o
[ 92%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/player_setting.cpp.o
[ 92%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recycling_grid.cpp.o
[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recyling_video.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/search_list.cpp.o
1 warning generated.
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
/nix/var/nix/b/2psg2348cj335qp9jrpk25949f/source/app/src/view/video_view.cpp:881:49: warning: lambda capture &#x27;this&#x27; is not used [-Wunused-lambda-capture]
  881 |     this-&gt;btnVideoChapter-&gt;registerClickAction([this, chaps](brls::View* view) {
      |                                                 ^~~~~
1 warning generated.</pre>
