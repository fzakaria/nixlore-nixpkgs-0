From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb: fix darwin build
Date: Sat, 18 Apr 2026 23:16:34 +0000
Message-ID: <511235.c4274752064@nixpkgs.nixlore.dev>
In-Reply-To: <511235@nixpkgs.nixlore.dev>
References: <511235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511235#issuecomment-4274752064
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511235 --include-pr 413053`
Commit: `d901d0dbf2ed52470154cda951c5aef242c8f70f`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- alttab
- i3-balance-workspace
- i3a
- kitti3
- python313Packages.i3ipc
- python314Packages.i3ipc
- sway-contrib.inactive-windows-transparency

  :white_check_mark: 9 packages built:

- python313Packages.sphinxcontrib-wavedrom
- python313Packages.xcffib
- python313Packages.xpybutil
- python313Packages.xvfbwrapper
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.xcffib
- python314Packages.xpybutil
- python314Packages.xvfbwrapper
- xvfb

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
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-87136-654533483/source/test&#x27;
make[2]: *** [Makefile:629: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-87136-654533483/source/test&#x27;
make[1]: *** [Makefile:694: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-87136-654533483/source/test&#x27;
make: *** [Makefile:374: check-recursive] Error 1</pre>

python313Packages.i3ipc
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - json.decoder.JSONDecodeError: Expecting value: line 1 column 8179 (char 8178)
FAILED test/aio/test_requests.py::TestResquests::test_requests - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - FileNotFoundError: [Errno 2] No such file or directory
FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
FAILED test/aio/test_window.py::TestWindow::test_marks - json.decoder.JSONDecodeError: Expecting value: line 1 column 8179 (char 8178)
ERROR test/aio/test_get_config.py::TestGetConfig::test_get_config - AssertionError
ERROR test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - AssertionError
ERROR test/aio/test_output.py::TestOutput::test_output - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_requests.py::TestResquests::test_requests - AssertionError
ERROR test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - AssertionError
ERROR test/aio/test_ticks.py::TestTicks::test_tick_event - json.decoder.JSONDecodeError: Unterminated string starting at: line 1 colum...
ERROR test/aio/test_window.py::TestWindow::test_marks - AssertionError
======= 6 failed, 16 passed, 4 deselected, 1 warning, 7 errors in 3.16s ========</pre>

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
====== 6 failed, 16 passed, 4 deselected, 15 warnings, 7 errors in 2.57s =======</pre>
