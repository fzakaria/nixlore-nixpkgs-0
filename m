From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build on Darwin
Date: Fri, 03 Jul 2026 01:05:49 +0000
Message-ID: <537990.c4871705666@nixpkgs.nixlore.dev>
In-Reply-To: <537990@nixpkgs.nixlore.dev>
References: <537990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537990#issuecomment-4871705666
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537990`
Commit: `b9c2759bb5eda150eeb9a4bdff209144e41fc3a4`

---
### `aarch64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 11 packages failed to build:

- alttab
- arftracksat
- i3-balance-workspace
- i3a
- kitti3
- perlPackages.Gtk3ImageView (perl5Packages.Gtk3ImageView)
- python313Packages.i3ipc
- python314Packages.i3ipc
- quodlibet
- quodlibet-without-gst-plugins
- sway-contrib.inactive-windows-transparency

  :white_check_mark: 38 packages built:

- drawio-headless
- eyewitness
- fox
- freeglut
- mesa (libGLX)
- magic-vlsi
- mesa_glu
- pandoc-drawio-filter
- python313Packages.dogtail
- python313Packages.mkdocs-drawio-exporter
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.xcffib
- xdot (python313Packages.xdot)
- python313Packages.xpybutil
- python313Packages.xvfbwrapper
- python314Packages.dogtail
- python314Packages.mkdocs-drawio-exporter
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.xcffib
- python314Packages.xdot
- python314Packages.xpybutil
- python314Packages.xvfbwrapper
- spacenav-cube-example
- tests.pkg-config.defaultPkgConfigPackages.glut
- tg-timer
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
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-39212-2444458517/source/test&#x27;
make[2]: *** [Makefile:629: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-39212-2444458517/source/test&#x27;
make[1]: *** [Makefile:694: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-39212-2444458517/source/test&#x27;
make: *** [Makefile:374: check-recursive] Error 1</pre>

arftracksat
<pre>In file included from /nix/var/nix/builds/nix-95064-611946015/source/representation/asset_loader.cpp:1:
/nix/var/nix/builds/nix-95064-611946015/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
/nix/var/nix/builds/nix-95064-611946015/source/representation/graphics.cpp:4:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    4 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:247: CMakeFiles/arftracksat.dir/representation/graphics.cpp.o] Error 1
In file included from /nix/var/nix/builds/nix-95064-611946015/source/representation/graphic_util.cpp:4:
In file included from /nix/var/nix/builds/nix-95064-611946015/source/representation/graphic_util.hpp:5:
/nix/var/nix/builds/nix-95064-611946015/source/representation/asset_loader.hpp:6:10: fatal error: &#x27;GL/gl.h&#x27; file not found
    6 | #include &lt;GL/gl.h&gt;
      |          ^~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:233: CMakeFiles/arftracksat.dir/representation/graphic_util.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/arftracksat.dir/build.make:219: CMakeFiles/arftracksat.dir/representation/asset_loader.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/arftracksat.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

perlPackages.Gtk3ImageView
<pre>-------------------
t/1_basics.t         (Wstat: 512 (exited 2) Tests: 38 Failed: 2)
  Failed tests:  6, 12
  Non-zero exit status: 2
t/2_transparent.t    (Wstat: 512 (exited 2) Tests: 1 Failed: 0)
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 4 tests but ran 1.
t/3_zoom.t           (Wstat: 65280 (exited 255) Tests: 1 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 7 tests but ran 1.
t/4_select.t         (Wstat: 65280 (exited 255) Tests: 1 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 2 tests but ran 1.
t/5_filter.t         (Wstat: 512 (exited 2) Tests: 1 Failed: 0)
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 10 tests but ran 1.
Files=7, Tests=43,  2 wallclock secs ( 0.01 usr  0.00 sys +  0.62 cusr  0.24 csys =  0.87 CPU)
Result: FAIL
Failed 5/7 test programs. 2/43 subtests failed.
make: *** [Makefile:910: test_dynamic] Error 255</pre>

python313Packages.i3ipc
<pre>                await self._loop.sock_sendall(self._cmd_socket, _pack(message_type, payload))
                buf = await self._loop.sock_recv(self._cmd_socket, _struct_header_size)
                break
            except ConnectionError as e:
                if not self._auto_reconnect:
                    raise e

                await self._reconnect()

        if not buf:
            return b&#x27;&#x27;

        magic, message_length, reply_type = _unpack_header(buf)
&gt;       assert reply_type == message_type.value
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError

i3ipc/aio/connection.py:420: AssertionError
---------------------------- Captured stdout setup -----------------------------
07/03/2026 01:02:07 - ERROR: Another window mana</pre>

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
====== 6 failed, 16 passed, 4 deselected, 15 warnings, 7 errors in 6.71s =======</pre>

quodlibet
<pre>patching script interpreter paths in /nix/store/hyra6da02cam6l9lihgi5j90y490s4jw-quodlibet-4.7.1
stripping (with command strip and flags -S) in  /nix/store/hyra6da02cam6l9lihgi5j90y490s4jw-quodlibet-4.7.1/lib /nix/store/hyra6da02cam6l9lihgi5j90y490s4jw-quodlibet-4.7.1/bin
checking for references to /nix/var/nix/builds/nix-92294-1487561307/ in /nix/store/j8md2k1bpalgaf6a3zad1va2mbma9900-quodlibet-4.7.1-doc...
patching script interpreter paths in /nix/store/j8md2k1bpalgaf6a3zad1va2mbma9900-quodlibet-4.7.1-doc
checking for references to /nix/var/nix/builds/nix-92294-1487561307/ in /nix/store/6m7151sk1n1iwrpqg5sn40jj0zcp6b7i-quodlibet-4.7.1-dist...
patching script interpreter paths in /nix/store/6m7151sk1n1iwrpqg5sn40jj0zcp6b7i-quodlibet-4.7.1-dist
Rewriting #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 to #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13
wrapping `/nix/store/hyra6da02cam6l9lihgi5j90y490s4jw-quodlibet-4.7.1/bin/.operon-wrapped&#x27;...
Rewriting #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 to #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13
wrapping `/nix/store/hyra6da02cam6l9lihgi5j90y490s4jw-quodlibet-4.7.1/bin/.quodlibet-wrapped&#x27;...
Rewriting #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 to #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13
wrapping `/nix/store/hyra6da02cam6l9lihgi5j90y490s4jw-quodlibet-4.7.1/bin/.exfalso-wrapped&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 49 seconds
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
dbus-daemon[33889]: Failed to start message bus: launchd&#x27;s environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.

dbus-run-session: EOF reading address from bus daemon</pre>

quodlibet-without-gst-plugins
<pre>stripping (with command strip and flags -S) in  /nix/store/hrkzxn8h4vblcci8d4ah7n4936q64vrg-quodlibet-without-gst-plugins-4.7.1/lib /nix/store/hrkzxn8h4vblcci8d4ah7n4936q64vrg-quodlibet-without-gst-plugins-4.7.1/bin
checking for references to /nix/var/nix/builds/nix-92294-1487561308/ in /nix/store/mi1yjpwynikpnfg4p81kvmpy4nz52yhr-quodlibet-without-gst-plugins-4.7.1-doc...
patching script interpreter paths in /nix/store/mi1yjpwynikpnfg4p81kvmpy4nz52yhr-quodlibet-without-gst-plugins-4.7.1-doc
checking for references to /nix/var/nix/builds/nix-92294-1487561308/ in /nix/store/akckr1ax04l32rv6qxwvkljy365vysl0-quodlibet-without-gst-plugins-4.7.1-dist...
patching script interpreter paths in /nix/store/akckr1ax04l32rv6qxwvkljy365vysl0-quodlibet-without-gst-plugins-4.7.1-dist
Rewriting #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 to #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13
wrapping `/nix/store/hrkzxn8h4vblcci8d4ah7n4936q64vrg-quodlibet-without-gst-plugins-4.7.1/bin/.operon-wrapped&#x27;...
Rewriting #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 to #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13
wrapping `/nix/store/hrkzxn8h4vblcci8d4ah7n4936q64vrg-quodlibet-without-gst-plugins-4.7.1/bin/.quodlibet-wrapped&#x27;...
Rewriting #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 to #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13
wrapping `/nix/store/hrkzxn8h4vblcci8d4ah7n4936q64vrg-quodlibet-without-gst-plugins-4.7.1/bin/.exfalso-wrapped&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 50 seconds
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
dbus-daemon[33888]: Failed to start message bus: launchd&#x27;s environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.

dbus-run-session: EOF reading address from bus daemon
/nix/store/rxlrxmbpsl9k17c5asznl0p88q9az4z1-xvfb-run-1+g87f6705/bin/.xvfb-run-wrapped: line 186: kill: (33876) - No such process</pre>
