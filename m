From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: pin `python3Packages.curl-cffi` at v0.14.0
Date: Fri, 05 Jun 2026 21:22:49 +0000
Message-ID: <528578.c4635624859@nixpkgs.nixlore.dev>
In-Reply-To: <528578@nixpkgs.nixlore.dev>
References: <528578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528578#issuecomment-4635624859
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528578`
Commit: `751cbfa46b50fb197b27c9498d4aab6d5f2c0381`

---
### `aarch64-darwin`

  :x: 11 packages failed to build:

- cliamp
- hydrus
- jellyfin-mpv-shim
- mealie
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- scdl
- spotdl
- switchfin
- video-downloader

  :white_check_mark: 56 packages built:

- ani-cli
- auto-editor
- bilibili-tui
- botamusique
- catt
- cplay-ng
- curseradio
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- invidtui
- jellyfin-tui
- jellytui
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
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- radio-cli
- radioboat
- shira
- somafm-cli
- subtitleedit
- szurubooru.server
- tomato-c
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
<pre>ok  	cliamp/external/soundcloud	0.313s
ok  	cliamp/external/spotify	0.314s
ok  	cliamp/external/ytmusic	0.310s
ok  	cliamp/history	0.255s
ok  	cliamp/internal/appdir	0.247s
ok  	cliamp/internal/appmeta	0.243s
ok  	cliamp/internal/browser	0.241s
ok  	cliamp/internal/embyapi	0.277s
ok  	cliamp/internal/fileutil	0.252s
ok  	cliamp/internal/fuzzy	0.241s
ok  	cliamp/internal/httpclient	0.267s
ok  	cliamp/internal/playback	0.245s
ok  	cliamp/internal/resume	0.257s
ok  	cliamp/internal/sshurl	0.264s
ok  	cliamp/internal/tomlutil	0.259s
--- FAIL: TestServerMultipleRequestsSameConnection (0.00s)
    client_test.go:189: NewServer: ipc: listen: listen unix /nix/var/nix/b/0imd7g3651208jxgs192fm0d9m/TestServerMultipleRequestsSameConnection3056411481/001/cliamp.sock: bind: invalid argument
FAIL
FAIL	cliamp/ipc	0.272s
FAIL</pre>

mealie
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Found duplicated packages in closure for dependency &#x27;curl_cffi&#x27;:
  curl_cffi 0.14.0 (/nix/store/iiq3dja0is57sv3qf3b6xwsp6f0nd1k9-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/xb74k93qf780l5wixi4yjp08k9x7gq27-mealie-3.16.0
      ...depending on: /nix/store/jjravvfl3gmgg6bkygfpr2rijbrg1akq-python3.13-httpx-curl-cffi-0.1.5
      ...depending on: /nix/store/iiq3dja0is57sv3qf3b6xwsp6f0nd1k9-python3.13-curl-cffi-0.14.0
  curl_cffi 0.14.0 (/nix/store/w65fwb8fwbkalr4w66yb44haw28wz09m-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/xb74k93qf780l5wixi4yjp08k9x7gq27-mealie-3.16.0
      ...depending on: /nix/store/xr7is435b9imz4m2zz5n5z0j6x3swc33-yt-dlp-2026.03.17
      ...depending on: /nix/store/w65fwb8fwbkalr4w66yb44haw28wz09m-python3.13-curl-cffi-0.14.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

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
========================= 43 failed, 4 passed in 5.35s =========================</pre>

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
========================= 43 failed, 4 passed in 3.87s =========================</pre>

scdl
<pre>patching script interpreter paths in /nix/store/a5jf6asvr1f06fqy1i8in6rb810gbsc2-scdl-3.0.5-dist
Rewriting #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 to #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13
wrapping `/nix/store/r28dfa0v57h0biwj91j0hld5p3qmyshd-scdl-3.0.5/bin/scdl&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Found duplicated packages in closure for dependency &#x27;curl_cffi&#x27;:
  curl_cffi 0.14.0 (/nix/store/iiq3dja0is57sv3qf3b6xwsp6f0nd1k9-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/r28dfa0v57h0biwj91j0hld5p3qmyshd-scdl-3.0.5
      ...depending on: /nix/store/i3h834wa5w48sn5n3lby6kif715jc3fa-python3.13-soundcloud-v2-1.7.0
      ...depending on: /nix/store/iiq3dja0is57sv3qf3b6xwsp6f0nd1k9-python3.13-curl-cffi-0.14.0
  curl_cffi 0.14.0 (/nix/store/w65fwb8fwbkalr4w66yb44haw28wz09m-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/r28dfa0v57h0biwj91j0hld5p3qmyshd-scdl-3.0.5
      ...depending on: /nix/store/xr7is435b9imz4m2zz5n5z0j6x3swc33-yt-dlp-2026.03.17
      ...depending on: /nix/store/w65fwb8fwbkalr4w66yb44haw28wz09m-python3.13-curl-cffi-0.14.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

spotdl
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Found duplicated packages in closure for dependency &#x27;curl_cffi&#x27;:
  curl_cffi 0.14.0 (/nix/store/iiq3dja0is57sv3qf3b6xwsp6f0nd1k9-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/w9rhbzzn4nv5v7jx0iqdknpk7fhs9l2v-spotdl-4.5.0
      ...depending on: /nix/store/i3h834wa5w48sn5n3lby6kif715jc3fa-python3.13-soundcloud-v2-1.7.0
      ...depending on: /nix/store/iiq3dja0is57sv3qf3b6xwsp6f0nd1k9-python3.13-curl-cffi-0.14.0
  curl_cffi 0.14.0 (/nix/store/w65fwb8fwbkalr4w66yb44haw28wz09m-python3.13-curl-cffi-0.14.0)
    dependency chain:
      this derivation: /nix/store/w9rhbzzn4nv5v7jx0iqdknpk7fhs9l2v-spotdl-4.5.0
      ...depending on: /nix/store/xr7is435b9imz4m2zz5n5z0j6x3swc33-yt-dlp-2026.03.17
      ...depending on: /nix/store/w65fwb8fwbkalr4w66yb44haw28wz09m-python3.13-curl-cffi-0.14.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

switchfin
<pre>[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/player_setting.cpp.o
[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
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
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1219: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
