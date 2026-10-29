From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-26.05] deno: 2.8.3 -> 2.9.8
Date: Thu, 29 Oct 2026 03:50:13 +0000
Message-ID: <580339.c6487393120@nixpkgs.nixlore.dev>
In-Reply-To: <580339@nixpkgs.nixlore.dev>
References: <580339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580339#issuecomment-6487393120
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580339`
Commit: `fe86092d32075fe944ae89ce0d611bb70480b84e`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- mpc-qt

  ❌ 7 packages failed to build:

- jellyfin-mpv-shim
- hydrus
- python313Packages.mpv
- previewqt
- python314Packages.mpv
- switchfin
- video-downloader

  ✅ 73 packages built:

- botamusique
- auto-editor
- cliamp
- catt
- curseradio
- deno
- dmlive
- dra-cla
- era
- ff2mpv
- ff2mpv-go
- ani-cli
- gonic
- gallery-dl
- gophertube
- cplay-ng
- gtk-pipe-viewer
- invidtui
- gpodder
- jellyfin-tui
- kodiPackages.sendtokodi
- mkchromecast
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- mpvScripts.mpv-playlistmanager
- jellytui
- parrot
- persepolis
- pinchflat
- pipe-viewer
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- mealie
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- radio-cli
- radioboat
- scdl
- shira
- somafm-cli
- quartoMinimal
- subtitleedit
- spotdl
- tomato-c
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
- szurubooru.server
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- wtwitch
- ytdownloader
- ytfzf
- ytui-music
- ytmdl
- quarto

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
================= 40 failed, 4 passed, 3 deselected in 19.69s ==================</pre>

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
================= 40 failed, 4 passed, 3 deselected in 15.54s ==================</pre>

switchfin
<pre>[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recycling_grid.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recyling_video.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/search_list.cpp.o
1 warning generated.
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1219: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
