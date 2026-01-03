From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygame: rename to pygame-original, point to pygame-ce for Python >= 3.14
Date: Sat, 03 Jan 2026 00:22:33 +0000
Message-ID: <475917.c3706524480@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917#issuecomment-3706524480
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475917`
Commit: `dc0cc23728c1ba738f829fe0366c02c72288e4f4`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.vmas
- python313Packages.vmas.dist

  :white_check_mark: 39 packages built:

- _20kly
- brutalmaze
- brutalmaze.dist
- drum-machine
- easyabc
- endgame-singularity
- endgame-singularity.dist
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- pysolfc
- pysolfc.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.pyautogui
- python313Packages.pyautogui.dist
- python313Packages.pygetwindow
- python313Packages.pygetwindow.dist
- python313Packages.pyrect
- python313Packages.pyrect.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.open-interpreter
- python314Packages.open-interpreter.dist
- python314Packages.pyautogui
- python314Packages.pyautogui.dist
- python314Packages.pygetwindow
- python314Packages.pygetwindow.dist
- python314Packages.pyrect
- python314Packages.pyrect.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist

  > flax/nnx/bridge/module.py:235: AttributeError
┃        > =========================== short test summary info ============================
┃        > FAILED tests/nnx/bridge/module_test.py::TestBridgeModule::test_compact_basic - AssertionError: 'Linear_0' not found in State({})
┃        > FAILED tests/nnx/bridge/module_test.py::TestBridgeModule::test_linen_submodule - KeyError: 'intermediates'
┃        > FAILED tests/nnx/bridge/module_test.py::TestBridgeModule::test_mutable_state - KeyError: 'counts'
┃        > FAILED tests/nnx/bridge/module_test.py::TestBridgeModule::test_pure_nnx_submodule - KeyError: 'intermediates'
┃        > FAILED tests/nnx/bridge/module_test.py::TestBridgeModule::test_shared_modules - AttributeError: 'Top' object has no attribute '_pytree__state'. Did you mea...
┃        > FAILED tests/nnx/bridge/module_test.py::TestBridgeModule::test_transforms - AttributeError: 'MLP' object has no attribute 'scope'
