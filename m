From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.etils: replace importlib_resources with importlib.resources
Date: Tue, 06 Jan 2026 13:21:29 +0000
Message-ID: <477283.c3714677923@nixpkgs.nixlore.dev>
In-Reply-To: <477283@nixpkgs.nixlore.dev>
References: <477283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477283#issuecomment-3714677923
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477283`
Commit: `0258f6b69d40e88f6da3a0d918295c2e684f8ff3`

---
### `x86_64-linux`

  :x: 28 packages failed to build:

- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python314Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint.dist

  :white_check_mark: 78 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.array-record
- python313Packages.array-record.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.etils
- python313Packages.etils.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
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
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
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
- python314Packages.array-record
- python314Packages.array-record.dist
- python314Packages.dm-control
- python314Packages.dm-control.dist
- python314Packages.etils
- python314Packages.etils.dist
- python314Packages.mujoco
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.mujoco.dist

---

Error logs: `x86_64-linux`

python313Packages.brax
<pre>    training_state = jax.device_put_replicated(

brax/training/replay_buffers_test.py::QueueReplayTest::testCyclicQueueSample1
brax/training/replay_buffers_test.py::QueueReplayTest::testInsert1
brax/training/replay_buffers_test.py::QueueReplayTest::testInsertRollingBatches5
  /build/source/brax/training/replay_buffers.py:412: DeprecationWarning: jax.experimental.pjit.pjit has been deprecated. Please use `jax.jit` instead.
    self._partitioned_init = pjit.pjit(init, out_shardings=partition_spec)

brax/training/agents/sac/train_test.py::SACTest::testNetworkEncoding0
  /build/source/brax/training/agents/sac/train.py:108: DeprecationWarning: jax.device_put_replicated is deprecated; use jax.device_put instead.
    return jax.device_put_replicated(

brax/training/agents/apg/train_test.py::APGTest::testNetworkEncoding0
  /build/source/brax/training/agents/apg/train.py:313: DeprecationWarning: jax.device_put_replicated is deprecated; use jax.device_put instead.
    training_state = jax.device_put_replicated(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED brax/envs/wrappers/dm_env_test.py::DmEnvTest::test_action_space
=========== 1 failed, 312 passed, 332 warnings in 884.33s (0:14:44) ============</pre>

python313Packages.numpyro
<pre>FAILED test/infer/test_autoguide.py::test_autoguidelist_sample_posterior_with_sample_shape[sample_shape2-shape2-AutoDiagonalNormal]
FAILED test/test_distributions_mixture.py::test_mixture_same_batch_shape[False-batch_shape0-3-get_mvn]
FAILED test/test_distributions.py::test_expand_shuffle_regression[sample_shape0-1-base_shape2]
FAILED test/contrib/test_control_flow.py::test_scan_svi
FAILED test/contrib/test_funsor.py::test_gaussian_mixture_model
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]
FAILED test/test_distributions.py::test_log_prob[True-prepend_shape1-VonMises-&lt;lambda&gt;-params218]
FAILED test/test_distributions.py::test_has_rsample[Gumbel-&lt;lambda&gt;-params41]
FAILED test/infer/test_mcmc.py::test_dense_mass[0.8-NUTS]
FAILED test/infer/test_reparam.py::test_neals_funnel_smoke
FAILED test/test_distributions.py::test_distribution_constraints[prepend_shape2-WishartCholesky-None-params143]
FAILED test/test_distributions.py::test_log_prob_gradient[DirichletMultinomial-None-params183]
FAILED test/test_distributions.py::test_dist_pytree[Wishart-_wishart_to_scipy-params138]
FAILED test/test_distributions.py::test_dist_shape[prepend_shape1-Beta-&lt;lambda&gt;-params7]
FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[ESS]
FAILED test/contrib/test_enum_elbo.py::test_elbo_enumerate_plates_6[1]
FAILED test/test_distributions.py::test_distribution_constraints[prepend_shape2-BernoulliProbs-&lt;lambda&gt;-params168]
FAILED test/test_distributions.py::test_dist_pytree[_SparseCAR-None-params88]
FAILED test/infer/test_mcmc.py::test_dirichlet_categorical_x64[False-NUTS]
= 33 failed, 7786 passed, 1722 skipped, 49 xfailed, 1 xpassed, 529 warnings in 6368.75s (1:46:08) =</pre>

python313Packages.tensorflow-datasets
<pre>ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_baseclass - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_info - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_many/rlu_dmlab_explore_object_rewards_many_test.py::RluDmlabExploreObjectRewardsManyTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_session - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_many/rlu_dmlab_explore_object_rewards_many_test.py::RluDmlabExploreObjectRewardsManyTest::test_session - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_many/rlu_dmlab_explore_object_rewards_many_test.py::RluDmlabExploreObjectRewardsManyTest::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestSd::test_baseclass - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestSd::test_info - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_rooms_select_nonmatching_object/rlu_dmlab_rooms_select_nonmatching_object_test.py::RluDmlabRoomsSelectNonmatchingObjectTest::test_baseclass - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_rooms_select_nonmatching_object/rlu_dmlab_rooms_select_nonmatching_object_test.py::RluDmlabRoomsSelectNonmatchingObjectTest::test_info - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestSd::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestSd::test_session - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_rooms_select_nonmatching_object/rlu_dmlab_rooms_select_nonmatching_object_test.py::RluDmlabRoomsSelectNonmatchingObjectTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_rooms_select_nonmatching_object/rlu_dmlab_rooms_select_nonmatching_object_test.py::RluDmlabRoomsSelectNonmatchingObjectTest::test_session - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_rooms_select_nonmatching_object/rlu_dmlab_rooms_select_nonmatching_object_test.py::RluDmlabRoomsSelectNonmatchingObjectTest::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_rooms_watermaze/rlu_dmlab_rooms_watermaze_test.py::RluDmlabRoomsWatermazeTest::test_baseclass - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_rooms_watermaze/rlu_dmlab_rooms_watermaze_test.py::RluDmlabRoomsWatermazeTest::test_info - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
= 36 failed, 3194 passed, 570 skipped, 599 warnings, 128 errors in 203.94s (0:03:23) =</pre>

python313Packages.tianshou
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tianshou
pythonImportsCheckPhase completed in 30 seconds
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/continuous --ignore-glob=test/discrete --ignore-glob=test/highlevel --ignore-glob=test/modelbased --ignore-glob=test/offline -k not\ \(test_attr_unwrapped\)\ and\ not\ \(test_batch\)\ and\ not\ \(test_vecenv\)
============================= test session starts ==============================
platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.145.1
collected 156 items / 70 deselected / 86 selected

test/base/test_action_space_sampling.py ....                             [  4%]
test/base/test_buffer.py ..................                              [ 25%]
test/base/test_collector.py ........../nix/store/8b277lnn98fy2y89ms2p3z44wjp59shm-pytest-check-hook/nix-support/setup-hook: line 23:   597 Killed                     /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.torchrl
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
= 2 failed, 20926 passed, 3055 skipped, 2450 deselected, 82699 warnings in 9913.24s (2:45:13) =</pre>

python314Packages.orbax-checkpoint
<pre>FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v0_checkpoint_path - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_invalid_safetensors_checkpoint_orbax - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v11 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v1_direct_path - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v12 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_fails_with_incomplete_dtypes - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint0 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v1_missing_indicator_file - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/registry_test.py::PyTreeCheckpointableResolutionTest::test_v1_checkpoint_path_missing_pytree_metadata - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint2 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint1 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint5 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint6 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint3 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_load_safetensors_checkpoint4 - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_valid_safetensors_checkpoint - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_validate_fails_wrong_suffix - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_metadata - RuntimeError: Timeout should be used inside a task
FAILED orbax/checkpoint/experimental/v1/_src/layout/safetensors_layout_test.py::SafetensorsLayoutTest::test_validate_fails_not_file - RuntimeError: Timeout should be used inside a task
========= 59 failed, 755 passed, 45 skipped, 11742 warnings in 30.78s ==========</pre>
