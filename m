From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: various updates and fixes
Date: Thu, 30 Jul 2026 19:46:23 +0000
Message-ID: <547383.c5135535393@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383#issuecomment-5135535393
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547383`
Commit: `6cfb8fb448457a691dfce30a57a1ad1b6026eda2`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :x: 8 packages failed to build:

- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.brax
- python313Packages.clu
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.syne-tune

  :white_check_mark: 22 packages built:

- python313Packages.ale-py
- python313Packages.distrax
- python313Packages.dm-haiku
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flaxlib
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.numpyro
- python313Packages.pettingzoo
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.dm-haiku
- python314Packages.flaxlib

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :x: 6 packages failed to build:

- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.syne-tune

  :white_check_mark: 23 packages built:

- python313Packages.ale-py
- python313Packages.brax
- python313Packages.distrax
- python313Packages.dm-haiku
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flaxlib
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.numpyro
- python313Packages.pettingzoo
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.dm-haiku
- python314Packages.flaxlib

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.dm-haiku
- python313Packages.flaxlib
- python314Packages.dm-haiku
- python314Packages.flaxlib

---

python313Packages.botorch
<pre>SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qKnowledgeGradient&#x27;, double=True) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;LogExpectedImprovement&#x27;, double=True) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qExpectedImprovement&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qKnowledgeGradient&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;LogExpectedImprovement&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
FAILED test/models/test_fully_bayesian.py::TestNumpyVersionCheck::test_core_workflow_without_jax - AssertionError: 1 != 0 : Traceback (most recent call last):
FAILED test/models/test_map_saas.py::TestMapSaas::test_emsemble_map_saas - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/models/test_map_saas.py::TestMapSaas::test_ensemble_map_saas_state_dict_with_taus - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/models/test_map_saas.py::TestMapSaas::test_get_map_saas_model_with_tensor_tau - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[fit_gpytorch_mll_with_bounds] (dtype=torch.float32) test/models/transforms/test_input.py::TestInputTransforms::test_learned_feature_imputation - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[fit_gpytorch_mll_with_bounds] (dtype=torch.float64) test/models/transforms/test_input.py::TestInputTransforms::test_learned_feature_imputation - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/optim/test_optimize.py::TestAllOptimizers::test_negative_fixed_features - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/test_utils/test_mock.py::TestMock::test_decorator - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[gen_candidates_scipy] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[scipy_minimize] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[optimize_acqf] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[gen_batch_initial_conditions] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/test_utils/test_mock.py::TestMock::test_raises_when_unused - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/utils/test_evaluation.py::TestEvaluation::test_compute_in_sample_model_fit_metric - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
= 22 failed, 1719 passed, 6 skipped, 10 deselected, 933 warnings in 381.12s (0:06:21) =</pre>

python313Packages.brax
<pre>brax/training/agents/apg/train_test.py::APGTest::testNetworkEncoding0
brax/training/agents/apg/train_test.py::APGTest::testNetworkEncoding0
  /nix/store/g8h1vc3i75abg8fgnnapr8aj798rf6q1-python3.13-optax-0.2.8/lib/python3.13/site-packages/optax/_src/linear_algebra.py:44: DeprecationWarning: optax.global_norm is deprecated in favor of optax.tree.norm
    warnings.warn(

brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
brax/mjx/pipeline_test.py::PipelineTest::test_pipeline_init_with_ctrl
brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
  /build/source/brax/mjx/pipeline.py:77: DeprecationWarning: Accessing `contact` directly from `Data` is deprecated. Access it via `data._impl.contact` instead.
    brax_contact = _reformat_contact(sys, data.contact)

brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
  /build/source/brax/mjx/pipeline.py:112: DeprecationWarning: Accessing `ncon` directly from `Data` is deprecated. Access it via `data._impl.ncon` instead.
    if data.ncon &gt; 0:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED brax/envs/wrappers/dm_env_test.py::DmEnvTest::test_action_space - worker &#x27;gw12&#x27; crashed while running &#x27;brax/envs/wrappers/dm_env_test.py::DmE...
=========== 1 failed, 309 passed, 496 warnings in 140.90s (0:02:20) ============</pre>

---

python313Packages.botorch
<pre>SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qKnowledgeGradient&#x27;, double=True) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;LogExpectedImprovement&#x27;, double=True) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qExpectedImprovement&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qKnowledgeGradient&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;LogExpectedImprovement&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
FAILED test/models/test_fully_bayesian.py::TestNumpyVersionCheck::test_core_workflow_without_jax - AssertionError: 1 != 0 : Error in cpuinfo: failed to parse the list of poss...
FAILED test/models/test_map_saas.py::TestMapSaas::test_emsemble_map_saas - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/models/test_map_saas.py::TestMapSaas::test_ensemble_map_saas_state_dict_with_taus - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/models/test_map_saas.py::TestMapSaas::test_get_map_saas_model_with_tensor_tau - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[fit_gpytorch_mll_with_bounds] (dtype=torch.float32) test/models/transforms/test_input.py::TestInputTransforms::test_learned_feature_imputation - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[fit_gpytorch_mll_with_bounds] (dtype=torch.float64) test/models/transforms/test_input.py::TestInputTransforms::test_learned_feature_imputation - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/optim/test_optimize.py::TestAllOptimizers::test_negative_fixed_features - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/test_utils/test_mock.py::TestMock::test_decorator - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[gen_candidates_scipy] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[scipy_minimize] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[optimize_acqf] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[gen_batch_initial_conditions] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/test_utils/test_mock.py::TestMock::test_raises_when_unused - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/utils/test_evaluation.py::TestEvaluation::test_compute_in_sample_model_fit_metric - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
= 22 failed, 1713 passed, 6 skipped, 16 deselected, 934 warnings in 1476.62s (0:24:36) =</pre>
