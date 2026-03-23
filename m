From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile: enable (most) tests
Date: Mon, 23 Mar 2026 13:28:36 +0000
Message-ID: <502350.c4110607625@nixpkgs.nixlore.dev>
In-Reply-To: <502350@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350#issuecomment-4110607625
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502350`
Commit: [`491d44f6aa89d2ec7f7cf23317f4138e221d5ea4`](https://github.com/NixOS/nixpkgs/commit/491d44f6aa89d2ec7f7cf23317f4138e221d5ea4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/491d44f6aa89d2ec7f7cf23317f4138e221d5ea4..pull/502350/head))
Merge: [`166583a33816c33721e9f064a3bc14c1cdd2a748`](https://github.com/NixOS/nixpkgs/commit/166583a33816c33721e9f064a3bc14c1cdd2a748)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23438757111

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist

  :white_check_mark: 10 packages built:

- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile.dist
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- python314Packages.qtile.dist

---

Error logs: `x86_64-linux`

python313Packages.qtile-extras
<pre>
test/layout/decorations/test_border_decorations.py: 1 warning
test/popup/test_menu.py: 1 warning
test/popup/test_toolkit.py: 20 warnings
test/widget/test_groupbox2.py: 2 warnings
test/widget/test_image.py: 3 warnings
test/widget/test_init_configure.py: 23 warnings
test/widget/test_snake.py: 1 warning
test/widget/test_snapcast.py: 5 warnings
test/widget/test_syncthing.py: 10 warnings
test/widget/test_tetris.py: 1 warning
test/widget/test_tooltip.py: 4 warnings
  /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=572) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_snapcast.py::test_snapcast_http_error[1-x11-error] - AssertionError: retry failed!
====== 1 failed, 350 passed, 1 skipped, 2 xfailed, 218 warnings in 57.71s ======
Default terminal has not been found.</pre>

---
### `aarch64-linux`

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

Error logs: `aarch64-linux`

python313Packages.qtile
<pre>test/test_match.py: 20 warnings
test/test_popup.py: 1 warning
test/test_qtile_cmd.py: 4 warnings
test/test_restart.py: 2 warnings
test/test_scratchpad.py: 9 warnings
test/test_sh.py: 8 warnings
test/test_swallow.py: 1 warning
test/test_when.py: 1 warning
test/test_window.py: 20 warnings
test/widgets/test_base.py: 10 warnings
test/widgets/test_check_updates.py: 1 warning
test/widgets/test_chord.py: 1 warning
test/widgets/test_clipboard.py: 2 warnings
  /nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1130) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_manager.py::test_windows_from_commands[1-x11-CommandsConfig] - AssertionError: Error launching qtile, traceback:
===== 1279 passed, 27 skipped, 876 warnings, 1 error in 586.90s (0:09:46) ======</pre>
