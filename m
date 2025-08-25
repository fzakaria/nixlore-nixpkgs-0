From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.einops: disable unreliable notebook tests
Date: Mon, 25 Aug 2025 17:21:44 +0000
Message-ID: <436813.c3221107381@nixpkgs.nixlore.dev>
In-Reply-To: <436813@nixpkgs.nixlore.dev>
References: <436813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436813#issuecomment-3221107381
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures seem to be from recent python bulk update. Some have fix PRs already.

- #436717
- #436594

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436813`
Commit: `bdd7ef230c07b581d1075175951009da5bbe0162`

---
### `x86_64-linux`

  :x: 28 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.viser
- python312Packages.viser.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)

  :white_check_mark: 86 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.einops
- python312Packages.einops.dist
- python312Packages.encodec
- python312Packages.encodec.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.hyper-connections
- python312Packages.hyper-connections.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.local-attention
- python312Packages.local-attention.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python312Packages.x-transformers
- python312Packages.x-transformers.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.einops
- python313Packages.einops.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.pymc
<pre>  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/rnx8gs47ips5blnav4fi2pxac5dl8kgw-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/__init__.py", line 50, in <module>
    from pymc import _version, gp, ode, sampling
  File "/nix/store/rnx8gs47ips5blnav4fi2pxac5dl8kgw-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/gp/__init__.py", line 17, in <module>
    from pymc.gp import cov, mean, util
  File "/nix/store/rnx8gs47ips5blnav4fi2pxac5dl8kgw-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/gp/util.py", line 25, in <module>
    from pymc.model.core import modelcontext
  File "/nix/store/rnx8gs47ips5blnav4fi2pxac5dl8kgw-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/model/__init__.py", line 17, in <module>
    from pymc.model.core import *
  File "/nix/store/rnx8gs47ips5blnav4fi2pxac5dl8kgw-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/model/core.py", line 53, in <module>
    from pymc.initial_point import PointType, make_initial_point_fn
  File "/nix/store/rnx8gs47ips5blnav4fi2pxac5dl8kgw-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/initial_point.py", line 30, in <module>
    from pymc.logprob.transforms import Transform
  File "/nix/store/rnx8gs47ips5blnav4fi2pxac5dl8kgw-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/logprob/__init__.py", line 52, in <module>
    import pymc.logprob.linalg
  File "/nix/store/rnx8gs47ips5blnav4fi2pxac5dl8kgw-python3.12-pymc-5.25.1/lib/python3.12/site-packages/pymc/logprob/linalg.py", line 17, in <module>
    from pytensor.tensor.math import _matrix_matrix_matmul
ImportError: cannot import name '_matrix_matrix_matmul' from 'pytensor.tensor.math' (/nix/store/47l64i4gy5iab0g65akaf2rjjbk0zm8b-python3.12-pytensor-2.32.0/lib/python3.12/site-packages/pytensor/tensor/math.py)</pre>

python312Packages.tyro
<pre>E   ModuleNotFoundError: No module named 'msgspec'
_ ERROR collecting tests/test_py311_generated/test_msgspec_subcommands_generated.py _
ImportError while importing test module '/build/source/tests/test_py311_generated/test_msgspec_subcommands_generated.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_py311_generated/test_msgspec_subcommands_generated.py:6: in <module>
    import msgspec
E   ModuleNotFoundError: No module named 'msgspec'
=========================== short test summary info ============================
ERROR tests/test_msgspec.py
ERROR tests/test_msgspec_advanced.py
ERROR tests/test_msgspec_subcommands.py
ERROR tests/test_py311_generated/test_msgspec_advanced_generated.py
ERROR tests/test_py311_generated/test_msgspec_generated.py
ERROR tests/test_py311_generated/test_msgspec_subcommands_generated.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 6 errors in 11.85s ==============================</pre>

python312Packages.whisperx
<pre>adding 'whisperx/vads/vad.py'
adding 'whisperx-3.4.2.dist-info/licenses/LICENSE'
adding 'whisperx-3.4.2.dist-info/METADATA'
adding 'whisperx-3.4.2.dist-info/WHEEL'
adding 'whisperx-3.4.2.dist-info/entry_points.txt'
adding 'whisperx-3.4.2.dist-info/top_level.txt'
adding 'whisperx-3.4.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built whisperx-3.4.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/whisperx-3.4.2...OK
Repacking wheel as ./whisperx-3.4.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for whisperx-3.4.2-py3-none-any.whl
  - ctranslate2<4.5.0 not satisfied by version 4.6.0</pre>
