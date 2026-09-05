From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.jax: fix cuda support with cuda 13
Date: Sat, 05 Sep 2026 20:48:46 +0000
Message-ID: <560004.c5554686440@nixpkgs.nixlore.dev>
In-Reply-To: <560004@nixpkgs.nixlore.dev>
References: <560004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004#issuecomment-5554686440
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560004`
Commit: `12b2ee6c1964f3600d821e8f1bce748d671934fd`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.tensordict
- python313Packages.torchrl
- python314Packages.tensordict

  :white_check_mark: 109 packages built:

- frigate
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.array-record
- python313Packages.augmax
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.blackjax
- python313Packages.botorch
- python313Packages.brax
- python313Packages.chex
- python313Packages.cleanlab
- python313Packages.clu
- python313Packages.daft
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-control
- python313Packages.dm-haiku
- python313Packages.dm-sonnet
- python313Packages.edward
- python313Packages.equinox
- python313Packages.etils
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.flowmc
- python313Packages.gymnasium
- python313Packages.hoptorch
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jax-tap
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.keras
- python313Packages.kserve
- python313Packages.lerobot
- python313Packages.lineax
- python313Packages.minari
- python313Packages.mlcroissant
- python313Packages.mtcnn
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.nifty8
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.optuna-dashboard
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pettingzoo
- python313Packages.pymanopt
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.pyvers
- python313Packages.retina-face
- python313Packages.rlax
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.treescope
- python313Packages.vllm
- python313Packages.vmas
- python313Packages.waymax
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.array-record
- python314Packages.augmax
- python314Packages.blackjax
- python314Packages.chex
- python314Packages.daft
- python314Packages.dm-control
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.etils
- python314Packages.flowmc
- python314Packages.hoptorch
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jax-tap
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.mlcroissant
- python314Packages.mujoco
- python314Packages.mujoco-mjx
- python314Packages.nifty8
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.orbax-checkpoint
- python314Packages.paramax
- python314Packages.pymc
- python314Packages.pytensor
- python314Packages.pyvers
- python314Packages.scanpy
- python314Packages.scikit-bio
- python314Packages.treescope
- vllm

---

python313Packages.tensordict
<pre>FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[nested_td-device1] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[nested_tensorclass-device2] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[nested_stacked_td-device3] - TypeError: squeeze() received an invalid combination of arguments - got (La...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[stacked_td-device4] - TypeError: squeeze() received an invalid combination of arguments - got (La...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[idx_td-device5] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[sub_td-device6] - TypeError: squeeze() received an invalid combination of arguments - got (_S...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[sub_td2-device7] - TypeError: squeeze() received an invalid combination of arguments - got (_S...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[memmap_td-device8] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[permute_td-device9] - TypeError: squeeze() received an invalid combination of arguments - got (_P...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[unsqueezed_td-device10] - TypeError: squeeze() received an invalid combination of arguments - got (_U...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[squeezed_td-device11] - TypeError: squeeze() received an invalid combination of arguments - got (_S...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_reset_bs-device12] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_h5-device13] - TypeError: squeeze() received an invalid combination of arguments - got (Pe...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_params-device14] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_with_non_tensor-device15] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_with_non_tensor_and_metadata-device16] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_with_unbatched-device17] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[typed_td-device18] - TypeError: squeeze() received an invalid combination of arguments - got (_T...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[nested_typed_td-device19] - TypeError: squeeze() received an invalid combination of arguments - got (_N...
= 40 failed, 29081 passed, 5738 skipped, 31 deselected, 19 warnings in 257.74s (0:04:17) =</pre>

python314Packages.tensordict
<pre>FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[nested_td-device1] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[nested_tensorclass-device2] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[nested_stacked_td-device3] - TypeError: squeeze() received an invalid combination of arguments - got (La...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[stacked_td-device4] - TypeError: squeeze() received an invalid combination of arguments - got (La...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[idx_td-device5] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[sub_td-device6] - TypeError: squeeze() received an invalid combination of arguments - got (_S...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[sub_td2-device7] - TypeError: squeeze() received an invalid combination of arguments - got (_S...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[memmap_td-device8] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[permute_td-device9] - TypeError: squeeze() received an invalid combination of arguments - got (_P...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[unsqueezed_td-device10] - TypeError: squeeze() received an invalid combination of arguments - got (_U...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[squeezed_td-device11] - TypeError: squeeze() received an invalid combination of arguments - got (_S...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_reset_bs-device12] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_h5-device13] - TypeError: squeeze() received an invalid combination of arguments - got (Pe...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_params-device14] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_with_non_tensor-device15] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_with_non_tensor_and_metadata-device16] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[td_with_unbatched-device17] - TypeError: squeeze() received an invalid combination of arguments - got (Te...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[typed_td-device18] - TypeError: squeeze() received an invalid combination of arguments - got (_T...
FAILED test/test_tensordict.py::TestTensorDicts::test_squeeze_with_none[nested_typed_td-device19] - TypeError: squeeze() received an invalid combination of arguments - got (_N...
= 40 failed, 29081 passed, 5738 skipped, 31 deselected, 24 warnings in 261.13s (0:04:21) =</pre>
