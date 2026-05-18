From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: disable flaky tests
Date: Mon, 18 May 2026 11:05:06 +0000
Message-ID: <521526.c4477030581@nixpkgs.nixlore.dev>
In-Reply-To: <521526@nixpkgs.nixlore.dev>
References: <521526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521526#issuecomment-4477030581
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521526`
Commit: [`ee7e2fb0264ddee5087365f14085c8e6ceca3ad6`](https://github.com/NixOS/nixpkgs/commit/ee7e2fb0264ddee5087365f14085c8e6ceca3ad6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee7e2fb0264ddee5087365f14085c8e6ceca3ad6..pull/521526/head))
Merge: [`cb4645fb5211ec691aa3f7c5f6dba962e253128c`](https://github.com/NixOS/nixpkgs/commit/cb4645fb5211ec691aa3f7c5f6dba962e253128c)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26028508181

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist

  :white_check_mark: 6 packages built:

- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- python314Packages.qtile.dist

---

Error logs: `x86_64-linux`

python313Packages.qtile
<pre>test/widgets/test_sensors.py: 8 warnings
test/widgets/test_sep.py: 3 warnings
test/widgets/test_spacer.py: 4 warnings
test/widgets/test_systray.py: 4 warnings
test/widgets/test_tasklist.py: 13 warnings
test/widgets/test_textbox.py: 5 warnings
test/widgets/test_vertical_clock.py: 8 warnings
test/widgets/test_widget_init_configure.py: 135 warnings
test/widgets/test_widgetbox.py: 6 warnings
test/widgets/test_window_count.py: 2 warnings
test/widgets/test_windowname.py: 1 warning
test/widgets/test_windowtabs.py: 5 warnings
test/widgets/test_wlan.py: 3 warnings
  /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1140) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/shell_scripts/test_repl_server.py::test_repl_server_executes_code - ConnectionRefusedError: [Errno 111] Connect call failed (&#x27;127.0.0.1&#x27;, 41414)
==== 1 failed, 1361 passed, 27 skipped, 875 warnings in 1012.29s (0:16:52) =====</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist

  :white_check_mark: 10 packages built:

- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile.dist

---

Error logs: `aarch64-linux`

python314Packages.qtile-extras
<pre>test/widget/test_snapcast.py: 5 warnings
test/widget/test_syncthing.py: 10 warnings
test/widget/test_tetris.py: 1 warning
test/widget/test_tooltip.py: 4 warnings
  /nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=578) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/layout/decorations/test_border_decorations.py: 22 warnings
test/widget/test_tooltip.py: 7 warnings
test/widget/test_tvhwidget.py: 3 warnings
test/widget/test_unitstatus.py: 1 warning
test/widget/test_wordclock.py: 7 warnings
  /nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=572) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_currentlayouticon.py::test_currentlayouticon_missing_icon[1-x11-layout_list0] - assert []
= 1 failed, 350 passed, 1 skipped, 2 xfailed, 224 warnings, 6 rerun in 32.20s ==
Default terminal has not been found.</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
