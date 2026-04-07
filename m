From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: add missing hash for x86_64-linux GPU
Date: Tue, 07 Apr 2026 09:32:03 +0000
Message-ID: <507520.c4197966151@nixpkgs.nixlore.dev>
In-Reply-To: <507520@nixpkgs.nixlore.dev>
References: <507520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507520#issuecomment-4197966151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507520 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `b8cebdb9ff24009e11806294cc8417f4845e382f`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.oryx
- python313Packages.oryx.dist

  :x: 2 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 106 packages built:

- frigate
- gpt2tc
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- nixpkgs-manual
- photoprism
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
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
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.gpt-2-simple
- python313Packages.gpt-2-simple.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.imgcat
- python313Packages.imgcat.dist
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
- python313Packages.orbax-export
- python313Packages.orbax-export.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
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
- python313Packages.tensorflow (python313Packages.tensorflow-bin, python313Packages.tensorflowWithCuda)
- python313Packages.tensorflow.dist (python313Packages.tensorflow-bin.dist, python313Packages.tensorflowWithCuda.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.tf-keras
- python313Packages.tf-keras.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tflearn
- python313Packages.tflearn.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.transformer-engine
- python313Packages.transformer-engine-jax
- python313Packages.transformer-engine-jax.dist
- python313Packages.transformer-engine.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.blackjax
- python314Packages.blackjax.dist
- tts
- tts.dist
- witnessme
- witnessme.dist

---

Error logs: `x86_64-linux`

python313Packages.torchrl
<pre>adding &#x27;torchrl/weight_update/utils.py&#x27;
adding &#x27;torchrl/weight_update/weight_sync_schemes.py&#x27;
adding &#x27;torchrl/weight_update/llm/__init__.py&#x27;
adding &#x27;torchrl/weight_update/llm/vllm_double_buffer.py&#x27;
adding &#x27;torchrl/weight_update/llm/vllm_nccl.py&#x27;
adding &#x27;torchrl-0.11.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;torchrl-0.11.1.dist-info/METADATA&#x27;
adding &#x27;torchrl-0.11.1.dist-info/WHEEL&#x27;
adding &#x27;torchrl-0.11.1.dist-info/entry_points.txt&#x27;
adding &#x27;torchrl-0.11.1.dist-info/top_level.txt&#x27;
adding &#x27;torchrl-0.11.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built torchrl-0.11.1-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torchrl-0.11.1-cp313-cp313-linux_x86_64.whl
  - tensordict&lt;0.12.0,&gt;=0.11.0 not satisfied by version 0.12.0</pre>
