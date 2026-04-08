From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lupa: 2.6 -> 2.7
Date: Wed, 08 Apr 2026 12:50:36 +0000
Message-ID: <507851.c4206348496@nixpkgs.nixlore.dev>
In-Reply-To: <507851@nixpkgs.nixlore.dev>
References: <507851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507851#issuecomment-4206348496
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507851`
Commit: `e10ee240a967a69ee009f45330b2d8593c066da3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist

  :white_check_mark: 52 packages built:

- ha-mcp
- ha-mcp.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.lupa
- python313Packages.lupa.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pydocket
- python313Packages.pydocket.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.wikitextprocessor
- python313Packages.wikitextprocessor.dist
- python313Packages.wiktextract
- python313Packages.wiktextract.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
- python314Packages.lupa
- python314Packages.lupa.dist
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.optuna.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-pipeline.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- python314Packages.wikitextprocessor
- python314Packages.wikitextprocessor.dist
- python314Packages.wiktextract
- python314Packages.wiktextract.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python313Packages.ax-platform
<pre>  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/vkx2z1bs64bnn1lfjbjpw6i0x3lfpl1k-python3.13-botorch-0.17.0/lib/python3.13/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_cross_validation.py::CrossValidationTest::test_efficient_loo_cv_with_fully_bayesian_model - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
SUBFAILED[fit_tracking_metrics=True, surrogate_spec=SurrogateSpec(model_configs=[ModelConfig(botorch_model_class=None, model_options={}, mll_class=None, mll_options={}, input_transform_classes=&lt;class &#x27;botorch.utils.types.DEFAULT&#x27;&gt;, input_transform_options={}, outcome_transform_classes=None, outcome_transform_options={}, covar_module_class=None, covar_module_options={}, likelihood_class=None, likelihood_options={}, name=None)], metric_to_model_configs={}, eval_criterion=&#x27;Rank correlation&#x27;, outcomes=[], allow_batched_models=True, use_posterior_predictive=False, num_folds=10)] ax/adapter/tests/test_torch_adapter.py::TorchAdapterTest::test_fitting_auxiliary_experiment_dataset - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::AdapterWithPLBOTest::test_plbo_validation_fails_with_allowed_and_disallowed_transform - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::AdapterWithPLBOTest::test_plbo_with_learned_objective_and_extra_metrics - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_offline - AssertionError: &lt;ax.core.analysis_card.ErrorAnalysisCard object at 0x7ffd730ee5d0&gt; is an instance of &lt;class &#x27;ax.core.analysis_card.ErrorAnalysisCard&#x27;&gt;
SUBFAILED[jit_compile: False, use_input_warping: False, disable_progbar: False] ax/generation_strategy/tests/test_dispatch_utils.py::TestDispatchUtils::test_saas_options - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 6 failed, 1888 passed, 146 deselected, 3024 warnings in 3500.22s (0:58:20) ==</pre>

python314Packages.ax-platform
<pre>ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/0nxgpfz0wnsvl9wd24apfcwak6fxmy84-python3.14-botorch-0.17.0/lib/python3.14/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_cross_validation.py::CrossValidationTest::test_efficient_loo_cv_with_fully_bayesian_model - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
SUBFAILED[fit_tracking_metrics=True, surrogate_spec=SurrogateSpec(model_configs=[ModelConfig(botorch_model_class=None, model_options={}, mll_class=None, mll_options={}, input_transform_classes=&lt;class &#x27;botorch.utils.types.DEFAULT&#x27;&gt;, input_transform_options={}, outcome_transform_classes=None, outcome_transform_options={}, covar_module_class=None, covar_module_options={}, likelihood_class=None, likelihood_options={}, name=None)], metric_to_model_configs={}, eval_criterion=&#x27;Rank correlation&#x27;, outcomes=[], allow_batched_models=True, use_posterior_predictive=False, num_folds=10)] ax/adapter/tests/test_torch_adapter.py::TorchAdapterTest::test_fitting_auxiliary_experiment_dataset - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::AdapterWithPLBOTest::test_plbo_validation_fails_with_allowed_and_disallowed_transform - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::AdapterWithPLBOTest::test_plbo_with_learned_objective_and_extra_metrics - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_offline - AssertionError: &lt;ax.core.analysis_card.ErrorAnalysisCard object at 0x7ffd77609310&gt; is an instance of &lt;class &#x27;ax.core.analysis_card.ErrorAnalysisCard&#x27;&gt;
== 5 failed, 1888 passed, 146 deselected, 3040 warnings in 3496.01s (0:58:16) ==</pre>
