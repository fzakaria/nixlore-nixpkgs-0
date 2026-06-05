From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.8.0 -> 2.8.2
Date: Fri, 05 Jun 2026 21:38:04 +0000
Message-ID: <528526.c4635721903@nixpkgs.nixlore.dev>
In-Reply-To: <528526@nixpkgs.nixlore.dev>
References: <528526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528526#issuecomment-4635721903
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The buld and I think tests went fine on my x86_64-linux box. For darwin:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528526`
Commit: `387d7f40cc6fd6d89eba4ae56504984fe9a07c92`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- mpc-qt

  :x: 8 packages failed to build:

- cliamp
- hydrus
- jellyfin-mpv-shim
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- switchfin
- video-downloader

  :white_check_mark: 75 packages built:

- ani-cli
- auto-editor
- botamusique
- catt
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
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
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
- shira
- somafm-cli
- spotdl
- subtitleedit
- szurubooru.server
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
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

Error logs: `aarch64-darwin`

cliamp
<pre>ok  	cliamp/external/soundcloud	0.376s
ok  	cliamp/external/spotify	0.514s
ok  	cliamp/external/ytmusic	0.390s
ok  	cliamp/history	0.310s
ok  	cliamp/internal/appdir	0.286s
ok  	cliamp/internal/appmeta	0.289s
ok  	cliamp/internal/browser	0.477s
ok  	cliamp/internal/embyapi	0.352s
ok  	cliamp/internal/fileutil	0.301s
ok  	cliamp/internal/fuzzy	0.296s
ok  	cliamp/internal/httpclient	0.318s
ok  	cliamp/internal/playback	0.315s
ok  	cliamp/internal/resume	0.313s
ok  	cliamp/internal/sshurl	0.298s
ok  	cliamp/internal/tomlutil	0.297s
--- FAIL: TestServerMultipleRequestsSameConnection (0.00s)
    client_test.go:189: NewServer: ipc: listen: listen unix /nix/var/nix/b/3lr04040yh7n3mdlnvd0772r1m/TestServerMultipleRequestsSameConnection311019092/001/cliamp.sock: bind: invalid argument
FAIL
FAIL	cliamp/ipc	0.327s
FAIL</pre>

python313Packages.mpv
<pre>FAILED tests/test_mpv.py::TestStreams::test_play_context - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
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
FAILED tests/test_mpv.py::CommandTests::test_sub_add - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_instance_method_property_observer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_unobserve_property_runtime_error - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
======================== 43 failed, 4 passed in 33.95s =========================</pre>

python314Packages.mpv
<pre>FAILED tests/test_mpv.py::TestStreams::test_play_context - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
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
FAILED tests/test_mpv.py::CommandTests::test_sub_add - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_instance_method_property_observer - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_unobserve_property_runtime_error - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - FileNotFoundError: [Errno 2] No such file or directory: &#x27;Xvfb&#x27;
======================== 43 failed, 4 passed in 37.39s =========================</pre>

switchfin
<pre>[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recycling_grid.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recyling_video.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/search_list.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
1 warning generated.
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1219: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
