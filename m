From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flax: 0.12.0 -> 0.12.1
Date: Thu, 20 Nov 2025 23:45:31 +0000
Message-ID: <463316.c3560670709@nixpkgs.nixlore.dev>
In-Reply-To: <463316@nixpkgs.nixlore.dev>
References: <463316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463316#issuecomment-3560670709
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463316`
Commit: `3aae229dceae009db3c62ebc263592cd1a68371f`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 76 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flaxlib
- python312Packages.flaxlib.dist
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
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist

---

Error logs: `x86_64-linux`

python312Packages.torchrl
<pre>SKIPPED [1] test/test_trainer.py:725: torchsnapshot not found
SKIPPED [1] test/test_trainer.py:1021: torchsnapshot not found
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
= 1 failed, 20927 passed, 3055 skipped, 2450 deselected, 82771 warnings in 3965.00s (1:06:05) =</pre>

python313Packages.torchrl
<pre>SKIPPED [1] test/test_trainer.py:725: torchsnapshot not found
SKIPPED [1] test/test_trainer.py:1021: torchsnapshot not found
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
FAILED test/test_collector.py::TestCollectorGeneric::test_env_that_errors[MultiSyncDataCollector] - ValueError: process object is closed
= 1 failed, 20927 passed, 3055 skipped, 2450 deselected, 82700 warnings in 3976.37s (1:06:16) =</pre>
