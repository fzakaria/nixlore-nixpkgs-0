From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: fix timeout on Darwin
Date: Wed, 27 May 2026 12:40:50 +0000
Message-ID: <519195.c4554588540@nixpkgs.nixlore.dev>
In-Reply-To: <519195@nixpkgs.nixlore.dev>
References: <519195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519195#issuecomment-4554588540
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519195`
Commit: `a8778fc470dd5ad5292cb4fcd4faf425abab3af4`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 23 packages failed to build:

- alttab
- arftracksat
- eyewitness
- i3-balance-workspace
- i3-balance-workspace.dist
- i3a
- i3a.dist
- kitti3
- kitti3.dist
- perlPackages.Gtk3ImageView (perl5Packages.Gtk3ImageView)
- perlPackages.Gtk3ImageView.devdoc (perl5Packages.Gtk3ImageView.devdoc)
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- quodlibet
- quodlibet-without-gst-plugins
- quodlibet-without-gst-plugins.dist
- quodlibet-without-gst-plugins.doc
- quodlibet.dist
- quodlibet.doc
- sway-contrib.inactive-windows-transparency
- tg-timer

  :white_check_mark: 57 packages built:

- drawio-headless
- fox
- freeglut
- freeglut.dev
- mesa (libGLX)
- mesa.dev (libGLX.dev)
- magic-vlsi
- mesa_glu
- mesa_glu.dev
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- python313Packages.dogtail
- python313Packages.dogtail.dev
- python313Packages.dogtail.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.sphinxcontrib-wavedrom.dist
- python313Packages.xcffib
- python313Packages.xcffib.dist
- xdot (python313Packages.xdot)
- xdot.dist (python313Packages.xdot.dist)
- python313Packages.xpybutil
- python313Packages.xpybutil.dist
- python313Packages.xvfbwrapper
- python313Packages.xvfbwrapper.dist
- python314Packages.dogtail
- python314Packages.dogtail.dev
- python314Packages.dogtail.dist
- python314Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter.dist
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.sphinxcontrib-wavedrom.dist
- python314Packages.xcffib
- python314Packages.xcffib.dist
- python314Packages.xdot
- python314Packages.xdot.dist
- python314Packages.xpybutil
- python314Packages.xpybutil.dist
- python314Packages.xvfbwrapper
- python314Packages.xvfbwrapper.dist
- spacenav-cube-example
- tests.pkg-config.defaultPkgConfigPackages.glut
- unixbench
- xdummy
- xf86-input-void
- xf86-video-dummy
- xf86-video-nested
- xf86-video-suncg6
- xf86-video-sunffb
- xf86-video-sunleo
- xinit
- xorg-server
- xorg-server.dev
- xquartz
- xvfb
- xvfb-run

---

Error logs: `aarch64-darwin`

alttab
<pre>============================================================================
Testsuite summary for alttab 1.7.1
============================================================================
# TOTAL: 3
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 2
============================================================================
See test/test-suite.log for debugging.
============================================================================
make[3]: *** [Makefile:494: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/private/tmp/nix-build-alttab-1.7.1.drv-0/source/test&#x27;
make[2]: *** [Makefile:629: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/private/tmp/nix-build-alttab-1.7.1.drv-0/source/test&#x27;
make[1]: *** [Makefile:694: check-am] Error 2
make[1]: Leaving directory &#x27;/private/tmp/nix-build-alttab-1.7.1.drv-0/source/test&#x27;
make: *** [Makefile:374: check-recursive] Error 1</pre>

arftracksat
<pre>In file included from /private/tmp/nix-build-arftracksat-unstable-2025-09-15.drv-0/source/representation/asset_loader.cpp:1:
/private/tmp/nix-build-arftracksat-unstable-2025-09-15.drv-0/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
/private/tmp/nix-build-arftracksat-unstable-2025-09-15.drv-0/source/representation/graphics.cpp:4:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    4 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
In file included from /private/tmp/nix-build-arftracksat-unstable-2025-09-15.drv-0/source/representation/graphic_util.cpp:4:
In file included from /private/tmp/nix-build-arftracksat-unstable-2025-09-15.drv-0/source/representation/graphic_util.hpp:5:
/private/tmp/nix-build-arftracksat-unstable-2025-09-15.drv-0/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:233: CMakeFiles/arftracksat.dir/representation/graphic_util.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:247: CMakeFiles/arftracksat.dir/representation/graphics.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:219: CMakeFiles/arftracksat.dir/representation/asset_loader.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/arftracksat.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

perlPackages.Gtk3ImageView
<pre>-------------------
t/1_basics.t         (Wstat: 6 (Signal: ABRT) Tests: 0 Failed: 0)
  Non-zero wait status: 6
  Parse errors: Bad plan.  You planned 38 tests but ran 0.
t/2_transparent.t    (Wstat: 6 (Signal: ABRT) Tests: 0 Failed: 0)
  Non-zero wait status: 6
  Parse errors: Bad plan.  You planned 4 tests but ran 0.
t/3_zoom.t           (Wstat: 6 (Signal: ABRT) Tests: 0 Failed: 0)
  Non-zero wait status: 6
  Parse errors: Bad plan.  You planned 7 tests but ran 0.
t/4_select.t         (Wstat: 6 (Signal: ABRT) Tests: 0 Failed: 0)
  Non-zero wait status: 6
  Parse errors: Bad plan.  You planned 2 tests but ran 0.
t/5_filter.t         (Wstat: 6 (Signal: ABRT) Tests: 0 Failed: 0)
  Non-zero wait status: 6
  Parse errors: Bad plan.  You planned 10 tests but ran 0.
Files=7, Tests=1, 16 wallclock secs ( 0.01 usr  0.01 sys +  0.77 cusr  0.41 csys =  1.20 CPU)
Result: FAIL
Failed 5/7 test programs. 0/1 subtests failed.
make: *** [Makefile:910: test_dynamic] Error 255</pre>

python313Packages.i3ipc
<pre>  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_requests.py::TestResquests::test_requests - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - FileNotFoundError: [Errno 2] No such file or directory
FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_window.py::TestWindow::test_marks - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_event_exceptions.py::TestEventExceptions::test_event_exceptions - Failed: Timeout (&gt;5.0s) from pytest-timeout.
ERROR test/aio/test_get_config.py::TestGetConfig::test_get_config - AssertionError
ERROR test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - AssertionError
ERROR test/aio/test_output.py::TestOutput::test_output - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_requests.py::TestResquests::test_requests - AssertionError
ERROR test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - AssertionError
ERROR test/aio/test_ticks.py::TestTicks::test_tick_event - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_window.py::TestWindow::test_marks - AssertionError
======= 6 failed, 15 passed, 4 deselected, 1 warning, 8 errors in 12.47s =======</pre>

python314Packages.i3ipc
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_requests.py::TestResquests::test_requests - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - FileNotFoundError: [Errno 2] No such file or directory
FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - json.decoder.JSONDecodeError: Expecting &#x27;:&#x27; delimiter: line 1 column 8179 (...
FAILED test/aio/test_window.py::TestWindow::test_marks - json.decoder.JSONDecodeError: Expecting value: line 1 column 8179 (char 8178)
ERROR test/aio/test_get_config.py::TestGetConfig::test_get_config - AssertionError
ERROR test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - AssertionError
ERROR test/aio/test_output.py::TestOutput::test_output - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_requests.py::TestResquests::test_requests - AssertionError
ERROR test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - AssertionError
ERROR test/aio/test_ticks.py::TestTicks::test_tick_event - json.decoder.JSONDecodeError: Expecting &#x27;:&#x27; delimiter: line 1 column 8179 (...
ERROR test/aio/test_window.py::TestWindow::test_marks - AssertionError
====== 6 failed, 16 passed, 4 deselected, 15 warnings, 7 errors in 3.39s =======</pre>

quodlibet
<pre>gzipping man pages under /nix/store/nyv1nf5j1d2q2x13x07z53ax6q68gf8q-quodlibet-4.7.1/share/man/
patching script interpreter paths in /nix/store/nyv1nf5j1d2q2x13x07z53ax6q68gf8q-quodlibet-4.7.1
stripping (with command strip and flags -S) in  /nix/store/nyv1nf5j1d2q2x13x07z53ax6q68gf8q-quodlibet-4.7.1/lib /nix/store/nyv1nf5j1d2q2x13x07z53ax6q68gf8q-quodlibet-4.7.1/bin
checking for references to /private/tmp/nix-build-quodlibet-4.7.1.drv-0/ in /nix/store/b68m0m67vcy2avdvrka99lcb9y0wf834-quodlibet-4.7.1-doc...
patching script interpreter paths in /nix/store/b68m0m67vcy2avdvrka99lcb9y0wf834-quodlibet-4.7.1-doc
checking for references to /private/tmp/nix-build-quodlibet-4.7.1.drv-0/ in /nix/store/xv8cwv7q2wn3mz8nxjnys97bxifrnsvk-quodlibet-4.7.1-dist...
patching script interpreter paths in /nix/store/xv8cwv7q2wn3mz8nxjnys97bxifrnsvk-quodlibet-4.7.1-dist
Rewriting #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 to #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13
wrapping `/nix/store/nyv1nf5j1d2q2x13x07z53ax6q68gf8q-quodlibet-4.7.1/bin/.operon-wrapped&#x27;...
Rewriting #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 to #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13
wrapping `/nix/store/nyv1nf5j1d2q2x13x07z53ax6q68gf8q-quodlibet-4.7.1/bin/.quodlibet-wrapped&#x27;...
Rewriting #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 to #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13
wrapping `/nix/store/nyv1nf5j1d2q2x13x07z53ax6q68gf8q-quodlibet-4.7.1/bin/.exfalso-wrapped&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
dbus-daemon[33749]: Failed to start message bus: launchd&#x27;s environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.

dbus-run-session: EOF reading address from bus daemon</pre>

quodlibet-without-gst-plugins
<pre>gzipping man pages under /nix/store/0h5pwm3968bibfapqrj55w4f2vac1hn5-quodlibet-without-gst-plugins-4.7.1/share/man/
patching script interpreter paths in /nix/store/0h5pwm3968bibfapqrj55w4f2vac1hn5-quodlibet-without-gst-plugins-4.7.1
stripping (with command strip and flags -S) in  /nix/store/0h5pwm3968bibfapqrj55w4f2vac1hn5-quodlibet-without-gst-plugins-4.7.1/lib /nix/store/0h5pwm3968bibfapqrj55w4f2vac1hn5-quodlibet-without-gst-plugins-4.7.1/bin
checking for references to /private/tmp/nix-build-quodlibet-without-gst-plugins-4.7.1.drv-0/ in /nix/store/1j9vdk5ks3vjsj0jxh7dbjyvvpqzq20f-quodlibet-without-gst-plugins-4.7.1-doc...
patching script interpreter paths in /nix/store/1j9vdk5ks3vjsj0jxh7dbjyvvpqzq20f-quodlibet-without-gst-plugins-4.7.1-doc
checking for references to /private/tmp/nix-build-quodlibet-without-gst-plugins-4.7.1.drv-0/ in /nix/store/pcbzn9xrm5nbj8chmi0265zzzhiq7mj1-quodlibet-without-gst-plugins-4.7.1-dist...
patching script interpreter paths in /nix/store/pcbzn9xrm5nbj8chmi0265zzzhiq7mj1-quodlibet-without-gst-plugins-4.7.1-dist
Rewriting #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 to #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13
wrapping `/nix/store/0h5pwm3968bibfapqrj55w4f2vac1hn5-quodlibet-without-gst-plugins-4.7.1/bin/.operon-wrapped&#x27;...
Rewriting #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 to #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13
wrapping `/nix/store/0h5pwm3968bibfapqrj55w4f2vac1hn5-quodlibet-without-gst-plugins-4.7.1/bin/.quodlibet-wrapped&#x27;...
Rewriting #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 to #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13
wrapping `/nix/store/0h5pwm3968bibfapqrj55w4f2vac1hn5-quodlibet-without-gst-plugins-4.7.1/bin/.exfalso-wrapped&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
dbus-daemon[36456]: Failed to start message bus: launchd&#x27;s environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.

dbus-run-session: EOF reading address from bus daemon</pre>

tg-timer
<pre>   12  AppKit                              0x000000018920b570 +[NSSystemAppearanceProxy systemProxy] + 60
        13  AppKit                              0x000000018920b500 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 32
        14  AppKit                              0x0000000189209298 -[NSApplication init] + 972
        15  AppKit                              0x0000000189208d00 +[NSApplication sharedApplication] + 128
        16  libgdk-3.0.dylib                    0x000000010079c3e8 _gdk_quartz_display_open + 208
        17  libgdk-3.0.dylib                    0x000000010076705c gdk_display_manager_open_display + 456
        18  libgtk-3.0.dylib                    0x0000000101041a14 gtk_init + 32
        19  libgtk-3.0.dylib                    0x0000000100ed5154 gtk_application_startup + 92
        20  libgobject-2.0.0.dylib              0x0000000100923f40 g_closure_invoke + 216
        21  libgobject-2.0.0.dylib              0x000000010093ffbc signal_emit_unlocked_R + 932
        22  libgobject-2.0.0.dylib              0x000000010093f0bc signal_emit_valist_unlocked + 1800
        23  libgobject-2.0.0.dylib              0x000000010093f5ec g_signal_emit + 88
        24  libgio-2.0.0.dylib                  0x00000001018c96a8 g_application_register + 312
        25  libgio-2.0.0.dylib                  0x00000001018cc42c g_application_real_local_command_line + 1464
        26  libgio-2.0.0.dylib                  0x00000001018c9f60 g_application_run + 480
        27  tg-timer-dbg                        0x00000001005a7074 main + 260
        28  dyld                                0x0000000184993e00 start + 6992
)
libc++abi: terminating due to uncaught exception of type NSException
make: *** [Makefile:2095: test] Abort trap: 6</pre>
