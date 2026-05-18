From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: disable flaky tests
Date: Mon, 18 May 2026 12:02:27 +0000
Message-ID: <521526.c4477455204@nixpkgs.nixlore.dev>
In-Reply-To: <521526@nixpkgs.nixlore.dev>
References: <521526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521526#issuecomment-4477455204
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521526`
Commit: [`e1fe85f76cdec1e594a6f774867813f1f2b30e06`](https://github.com/NixOS/nixpkgs/commit/e1fe85f76cdec1e594a6f774867813f1f2b30e06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1fe85f76cdec1e594a6f774867813f1f2b30e06..pull/521526/head))
Merge: [`1342f5f79dbe4f80146d6a1230890c400742d6b5`](https://github.com/NixOS/nixpkgs/commit/1342f5f79dbe4f80146d6a1230890c400742d6b5)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26031121150

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- python314Packages.qtile.dist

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
  /nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=575) is multi-threaded, use of fork() may lead to deadlocks in the child.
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
====== 1 failed, 350 passed, 1 skipped, 2 xfailed, 218 warnings in 32.06s ======
Default terminal has not been found.</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
