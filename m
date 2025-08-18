From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orbax-checkpoint: 0.11.22 -> 0.11.23
Date: Mon, 18 Aug 2025 22:42:51 +0000
Message-ID: <434839.c3198630510@nixpkgs.nixlore.dev>
In-Reply-To: <434839@nixpkgs.nixlore.dev>
References: <434839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434839#issuecomment-3198630510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434839`
Commit: `9bce75f8581fc7b492eae124f4d09106e0b81244`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.waymax
- python312Packages.waymax.dist

  :white_check_mark: 50 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymc
- python312Packages.pymc.dist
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
- python312Packages.viser
- python312Packages.viser.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

---

Error logs: `x86_64-linux`

python312Packages.minari
<pre>E            +  where np.False_ = <function all at 0x7ffdf358bbf0>([array([[[3.2...float32), ...] == array([[[[0.0...dtype=float32)
E            +    where <function all at 0x7ffdf358bbf0> = np.all
E
E               Use -v to get more diff)

tests/dataset/test_minari_storage.py:128: AssertionError
=============================== warnings summary ===============================
tests/utils/test_dataset_creation.py::test_record_infos_collector_env[info_override2]
tests/utils/test_dataset_creation.py::test_record_infos_collector_env[info_override5]
  /build/source/minari/dataset/minari_storage.py:174: UserWarning: env_spec is not serializable as Object of type ndarray is not JSON serializable. You will not be able to recover the environment from the dataset.
    warnings.warn(

tests/utils/test_dataset_creation.py: 51 warnings
  /build/source/minari/utils.py:305: UserWarning: env_spec is None, no environment spec is provided during collection for this dataset
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/dataset/test_minari_storage.py::test_add_episodes[observation_space1-parquet] - assert np.False_
= 1 failed, 521 passed, 3 skipped, 21 deselected, 53 warnings in 318.03s (0:05:18) =</pre>

python312Packages.waymax
<pre>waymax/env/wrappers/dm_env_wrapper_test.py .................             [ 75%]
waymax/metrics/abstract_metric_test.py .s...s.                           [ 77%]
waymax/metrics/comfort_test.py ...s                                      [ 78%]
waymax/metrics/imitation_test.py ....s                                   [ 79%]
waymax/metrics/metric_factory_test.py .....s...                          [ 82%]
waymax/metrics/overlap_test.py ...s                                      [ 83%]
waymax/metrics/roadgraph_test.py ...s..s....s                            [ 86%]
waymax/metrics/route_test.py .........s.........s..                      [ 92%]
waymax/rewards/abstract_reward_function_test.py ..s                      [ 93%]
waymax/rewards/linear_combination_reward_test.py ...s                    [ 94%]
waymax/utils/geometry_test.py ..................                         [100%]

=============================== warnings summary ===============================
waymax/dynamics/abstract_dynamics_test.py:30
  /build/source/waymax/dynamics/abstract_dynamics_test.py:30: PytestCollectionWarning: cannot collect test class 'TestDynamics' because it has a __init__ constructor (from: waymax/dynamics/abstract_dynamics_test.py)
    class TestDynamics(abstract_dynamics.DynamicsModel):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============ 311 passed, 42 skipped, 1 warning in 237.56s (0:03:57) ============
/nix/store/vf6ykalg0h0xjrg4f0cjg2krp8h82iqm-pytest-check-hook/nix-support/setup-hook: line 23:   545 Segmentation fault         (core dumped) /nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>
