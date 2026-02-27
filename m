From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpd2: 3.1.1 -> 3.1.2
Date: Fri, 27 Feb 2026 13:30:27 +0000
Message-ID: <492306.r3866961428@nixpkgs.nixlore.dev>
In-Reply-To: <492306@nixpkgs.nixlore.dev>
References: <492306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492306#pullrequestreview-3866961428
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#492306](https://github.com/NixOS/nixpkgs/pull/492306)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492306`
Commit: [`e63daa938b163d59c261e9dcce11d0d1d8acf74f`](https://github.com/NixOS/nixpkgs/commit/e63daa938b163d59c261e9dcce11d0d1d8acf74f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e63daa938b163d59c261e9dcce11d0d1d8acf74f..pull/492306/head))
Merge: [`cbc57596c335cfebba0bc4f2e92a6d126c967036`](https://github.com/NixOS/nixpkgs/commit/cbc57596c335cfebba0bc4f2e92a6d126c967036)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22487317539

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets
- python313Packages.beets.dist
- python313Packages.beets.doc
- python313Packages.beets.man

  :x: 7 packages failed to build:

- beets
- beets.dist
- beets.doc
- beets.man
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- supergee

  :white_check_mark: 32 packages built:

- autosuspend
- autosuspend.dist
- autosuspend.doc
- autosuspend.man
- high-tide
- miniplayer
- miniplayer.dist
- mpdris2
- plattenalbum
- poezio
- poezio.dist
- python313Packages.mpd2
- python313Packages.mpd2.dist
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- python314Packages.mpd2
- python314Packages.mpd2.dist
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile.dist
- rofi-mpd
- rofi-mpd.dist
- sonata
- sonata.dist
- tests.home-assistant-component-tests.mpd
- yams
- yams.dist

---

Error logs: `x86_64-linux`

python314Packages.qtile-extras
<pre>test/widget/test_groupbox2.py: 2 warnings
test/widget/test_image.py: 3 warnings
test/widget/test_init_configure.py: 23 warnings
test/widget/test_snake.py: 1 warning
test/widget/test_snapcast.py: 5 warnings
test/widget/test_syncthing.py: 10 warnings
test/widget/test_tetris.py: 1 warning
test/widget/test_tooltip.py: 4 warnings
  /nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=577) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/layout/decorations/test_border_decorations.py: 22 warnings
  /nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=574) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_syncthing.py::test_syncthing_http_error[1-x11-error] - assert []
= 1 failed, 348 passed, 1 skipped, 2 xfailed, 218 warnings in 65.65s (0:01:05) =
Default terminal has not been found.</pre>

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets
- python313Packages.beets.dist
- python313Packages.beets.doc
- python313Packages.beets.man

  :x: 9 packages failed to build:

- beets
- beets.dist
- beets.doc
- beets.man
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- supergee

  :white_check_mark: 30 packages built:

- autosuspend
- autosuspend.dist
- autosuspend.doc
- autosuspend.man
- high-tide
- miniplayer
- miniplayer.dist
- mpdris2
- plattenalbum
- poezio
- poezio.dist
- python313Packages.mpd2
- python313Packages.mpd2.dist
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile.dist
- python314Packages.mpd2
- python314Packages.mpd2.dist
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile.dist
- rofi-mpd
- rofi-mpd.dist
- sonata
- sonata.dist
- tests.home-assistant-component-tests.mpd
- yams
- yams.dist

---

Error logs: `aarch64-linux`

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
  /nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=577) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_syncthing.py::test_syncthing_no_api_key[1-x11-syncthing_manager0-True] - assert []
====== 1 failed, 348 passed, 1 skipped, 2 xfailed, 218 warnings in 34.96s ======
Default terminal has not been found.</pre>

python314Packages.qtile-extras
<pre>
test/layout/decorations/test_border_decorations.py: 1 warning
test/popup/test_menu.py: 1 warning
test/popup/test_toolkit.py: 20 warnings
test/widget/test_groupbox2.py: 2 warnings
test/widget/test_image.py: 4 warnings
test/widget/test_init_configure.py: 23 warnings
test/widget/test_snake.py: 1 warning
test/widget/test_snapcast.py: 5 warnings
test/widget/test_syncthing.py: 10 warnings
test/widget/test_tetris.py: 1 warning
test/widget/test_tooltip.py: 4 warnings
  /nix/store/qq0qwcldmiylcy4c0a0xilqwmbkmjd3y-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=580) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/widget/test_syncthing.py::test_syncthing_no_api_key[1-x11-syncthing_manager0-True] - assert []
= 1 failed, 348 passed, 1 skipped, 2 xfailed, 219 warnings, 1 rerun in 34.65s ==
Default terminal has not been found.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets
- python313Packages.beets.dist
- python313Packages.beets.doc
- python313Packages.beets.man

  :x: 4 packages failed to build:

- beets
- beets.dist
- beets.doc
- beets.man

  :white_check_mark: 9 packages built:

- mpdris2
- python313Packages.mpd2
- python313Packages.mpd2.dist
- python314Packages.mpd2
- python314Packages.mpd2.dist
- rofi-mpd
- rofi-mpd.dist
- yams
- yams.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets
- python313Packages.beets.dist
- python313Packages.beets.doc
- python313Packages.beets.man

  :x: 4 packages failed to build:

- beets
- beets.dist
- beets.doc
- beets.man

  :white_check_mark: 9 packages built:

- mpdris2
- python313Packages.mpd2
- python313Packages.mpd2.dist
- python314Packages.mpd2
- python314Packages.mpd2.dist
- rofi-mpd
- rofi-mpd.dist
- yams
- yams.dist
