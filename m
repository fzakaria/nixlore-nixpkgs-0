From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dm-tree: 0.1.9 -> 0.1.10
Date: Sun, 05 Apr 2026 20:19:39 +0000
Message-ID: <506906.c4189468796@nixpkgs.nixlore.dev>
In-Reply-To: <506906@nixpkgs.nixlore.dev>
References: <506906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506906#issuecomment-4189468796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506906`
Commit: `49e6626ca8eafd45375a47c42f3952d475ad91b5`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist

  :white_check_mark: 109 packages built:

- frigate
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.cleanlab
- python313Packages.cleanlab.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.dm-env
- python313Packages.dm-env.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dm-tree
- python313Packages.dm-tree.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.orbax-export
- python313Packages.orbax-export.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.blackjax
- python314Packages.blackjax.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.chex
- python314Packages.chex.dist
- python314Packages.dm-control
- python314Packages.dm-control.dist
- python314Packages.dm-env
- python314Packages.dm-env.dist
- python314Packages.dm-tree
- python314Packages.dm-tree.dist
- python314Packages.flowmc
- python314Packages.flowmc.dist
- python314Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint.dist

---

Error logs: `x86_64-linux`

python313Packages.unsloth-zoo
<pre>  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/dp0802nkf8ry0akh3dm5mgig8cflcs89-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/__init__.py&quot;, line 284, in &lt;module&gt;
    from .temporary_patches import (
        encode_conversations_with_harmony,
    )
  File &quot;/nix/store/dp0802nkf8ry0akh3dm5mgig8cflcs89-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/__init__.py&quot;, line 22, in &lt;module&gt;
    from .gpt_oss import *
  File &quot;/nix/store/dp0802nkf8ry0akh3dm5mgig8cflcs89-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/gpt_oss.py&quot;, line 1125, in &lt;module&gt;
    device_memory = torch.cuda.memory.mem_get_info(0)[-1]
                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/memory.py&quot;, line 842, in mem_get_info
    return torch.cuda.cudart().cudaMemGetInfo(device)
           ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 555, in cudart
    _lazy_init()
    ~~~~~~~~~~^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 471, in _lazy_init
    raise AssertionError(&quot;Torch not compiled with CUDA enabled&quot;)
AssertionError: Torch not compiled with CUDA enabled</pre>
