From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.20.0 -> 2.21.0; python3Packages.keras: 3.13.2 -> 3.14.0
Date: Mon, 06 Apr 2026 23:32:17 +0000
Message-ID: <507074.c4195568659@nixpkgs.nixlore.dev>
In-Reply-To: <507074@nixpkgs.nixlore.dev>
References: <507074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507074#issuecomment-4195568659
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507074`
Commit: `12ab7cb9a4bb2b12e00f0a64fa62fa6ae48b3506`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 99 packages built:

- frigate
- gpt2tc
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- photoprism
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.baselines
- python313Packages.baselines.dist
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
- python313Packages.outlines
- python313Packages.outlines.dist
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
- python313Packages.tensorflow (python313Packages.tensorflow-bin, python313Packages.tensorflowWithoutCuda)
- python313Packages.tensorflow.dist (python313Packages.tensorflow-bin.dist, python313Packages.tensorflowWithoutCuda.dist)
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
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- tts
- tts.dist
- witnessme
- witnessme.dist

---
### `aarch64-linux`

  :white_check_mark: 90 packages built:

- frigate
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- photoprism
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.cleanlab
- python313Packages.cleanlab.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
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
- python313Packages.outlines
- python313Packages.outlines.dist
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
- python313Packages.tensorflow (python313Packages.tensorflow-bin, python313Packages.tensorflowWithoutCuda)
- python313Packages.tensorflow.dist (python313Packages.tensorflow-bin.dist, python313Packages.tensorflowWithoutCuda.dist)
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
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- witnessme
- witnessme.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.baselines
- python313Packages.baselines.dist
- tts
- tts.dist

  :white_check_mark: 20 packages built:

- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.gpt-2-simple
- python313Packages.gpt-2-simple.dist
- python313Packages.imgcat
- python313Packages.imgcat.dist
- python313Packages.orbax-export
- python313Packages.orbax-export.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.tensorflow (python313Packages.tensorflow-bin, python313Packages.tensorflowWithoutCuda)
- python313Packages.tensorflow.dist (python313Packages.tensorflow-bin.dist, python313Packages.tensorflowWithoutCuda.dist)
- python313Packages.tf-keras
- python313Packages.tf-keras.dist
- python313Packages.tflearn
- python313Packages.tflearn.dist
- witnessme
- witnessme.dist

---

Error logs: `x86_64-linux`

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
