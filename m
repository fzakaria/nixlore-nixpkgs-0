From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gymnasium: 1.2.0 -> 1.2.1
Date: Tue, 23 Sep 2025 09:39:33 +0000
Message-ID: <445460.c3323169362@nixpkgs.nixlore.dev>
In-Reply-To: <445460@nixpkgs.nixlore.dev>
References: <445460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445460#issuecomment-3323169362
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445460`
Commit: [`cbb91e9dc7f0c1ab70441a8005a2573483408a56`](https://github.com/NixOS/nixpkgs/commit/cbb91e9dc7f0c1ab70441a8005a2573483408a56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbb91e9dc7f0c1ab70441a8005a2573483408a56..pull/445460/head))
Merge: [`6c338867bdcd2baab610802c18d1b78b83e11d04`](https://github.com/NixOS/nixpkgs/commit/6c338867bdcd2baab610802c18d1b78b83e11d04)

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17940547237

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 14 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist

---

Error logs: `x86_64-linux`

python312Packages.tianshou
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/continuous --ignore-glob=test/discrete --ignore-glob=test/highlevel --ignore-glob=test/modelbased --ignore-glob=test/offline -k not\ \(test_attr_unwrapped\)\ and\ not\ \(test_batch\)\ and\ not\ \(test_vecenv\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.136.9
collecting ...
collecting 4 items
collecting 17 items
collecting 84 items
collecting 124 items
collecting 156 items
collected 156 items / 70 deselected / 86 selected

test/base/test_action_space_sampling.py ....                             [  4%]
test/base/test_buffer.py ..................                              [ 25%]
test/base/test_collector.py ........../nix/store/g39sc31im41rn8zmsa76yrpjiqkxg1sw-pytest-check-hook/nix-support/setup-hook: line 23:   594 Killed                     /nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python312Packages.torchrl
<pre>SKIPPED [1] test/test_trainer.py:1021: torchsnapshot not found
SKIPPED [4] test/test_transforms.py:1567: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1634: Testing R3M on cuda only
SKIPPED [8] test/test_transforms.py:1670: Testing R3M on cuda only
SKIPPED [2] test/test_transforms.py:1719: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1771: no dm_control detected
SKIPPED [2] test/test_transforms.py:8938: Testing VIP on cuda only
SKIPPED [4] test/test_transforms.py:8974: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9071: Testing VIP on cuda only
SKIPPED [8] test/test_transforms.py:9161: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9208: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9392: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9471: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9792: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10176: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10831: no cuda device found
SKIPPED [1] test/test_transforms.py:11507: no dm_control detected
FAILED test/test_collector.py::TestCollectorGeneric::test_env_that_errors[MultiaSyncDataCollector] - ValueError: process object is closed
FAILED test/test_collector.py::TestCollectorGeneric::test_env_that_errors[MultiSyncDataCollector] - ValueError: process object is closed
= 2 failed, 20903 passed, 3055 skipped, 2450 deselected, 82719 warnings in 2525.12s (0:42:05) =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.tianshou
- python312Packages.tianshou.dist

  :white_check_mark: 14 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist

---

Error logs: `aarch64-linux`

python312Packages.tianshou
<pre>Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/continuous --ignore-glob=test/discrete --ignore-glob=test/highlevel --ignore-glob=test/modelbased --ignore-glob=test/offline -k not\ \(test_attr_unwrapped\)\ and\ not\ \(test_batch\)\ and\ not\ \(test_vecenv\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.136.9
collecting ...
collecting 4 items
collecting 84 items
collected 156 items / 70 deselected / 86 selected

test/base/test_action_space_sampling.py ....                             [  4%]
test/base/test_buffer.py ..................                              [ 25%]
test/base/test_collector.py ........../nix/store/7008anaafavnjn152r00aazqzsksqms7-pytest-check-hook/nix-support/setup-hook: line 23:   594 Killed                     /nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 16 packages built:

- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 20 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
