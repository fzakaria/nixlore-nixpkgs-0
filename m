From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: various updates and fixes
Date: Fri, 31 Jul 2026 07:34:08 +0000
Message-ID: <547383.c5140489239@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383#issuecomment-5140489239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547383`
Commit: `f7c949323cf4e75a2810f93e7b9a9ac417ae6307`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :x: 8 packages failed to build:

- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.clu
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.syne-tune
- python314Packages.blackjax

  :white_check_mark: 26 packages built:

- python313Packages.ale-py
- python313Packages.blackjax
- python313Packages.brax
- python313Packages.distrax
- python313Packages.dm-haiku
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flaxlib
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.jax-tap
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
- python314Packages.jax-tap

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

  :white_check_mark: 27 packages built:

- python313Packages.ale-py
- python313Packages.blackjax
- python313Packages.brax
- python313Packages.distrax
- python313Packages.dm-haiku
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flaxlib
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.jax-tap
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
- python314Packages.blackjax
- python314Packages.dm-haiku
- python314Packages.flaxlib
- python314Packages.jax-tap

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- python313Packages.blackjax
- python313Packages.dm-haiku
- python313Packages.flaxlib
- python313Packages.jax-tap
- python314Packages.blackjax
- python314Packages.dm-haiku
- python314Packages.flaxlib
- python314Packages.jax-tap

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
= 22 failed, 1719 passed, 6 skipped, 10 deselected, 933 warnings in 1033.75s (0:17:13) =</pre>

python314Packages.blackjax
<pre>    | pytest.PytestUnraisableExceptionWarning: Exception ignored while finalizing file &lt;_io.FileIO name=32 mode=&#x27;wb&#x27; closefd=True&gt;: None
    |
    +---------------- 3 ----------------
    | Traceback (most recent call last):
    |   File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/subprocess.py&quot;, line 1139, in __del__
    |     _warn(&quot;subprocess %s is still running&quot; % self.pid,
    |     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |           ResourceWarning, source=self)
    |           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | ResourceWarning: subprocess 755 is still running
    |
    | The above exception was the direct cause of the following exception:
    |
    | Traceback (most recent call last):
    |   File &quot;/nix/store/hdw07vcf3h94alv8xd2ga5nil4mwgyf3-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 67, in collect_unraisable
    |     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
    |     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | pytest.PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function Popen.__del__ at 0x7ffff658e1f0&gt;: None
    |
    +------------------------------------</pre>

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
= 22 failed, 1713 passed, 6 skipped, 16 deselected, 934 warnings in 1305.49s (0:21:45) =</pre>
