From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: 6.6.0 -> 6.7.0
Date: Tue, 14 Apr 2026 22:24:43 +0000
Message-ID: <509094.c4247563620@nixpkgs.nixlore.dev>
In-Reply-To: <509094@nixpkgs.nixlore.dev>
References: <509094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509094#issuecomment-4247563620
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- arviz-plots is a timing issue, that should be fine
- I suspect at least some of the other failures to be caused by GHA shenanigans

## `nixpkgs-review` result for [#509094](https://github.com/NixOS/nixpkgs/pull/509094)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509094`
Commit: [`ad8f3ea1292f76640bf9fc06e2db9372d8bf94d1`](https://github.com/NixOS/nixpkgs/commit/ad8f3ea1292f76640bf9fc06e2db9372d8bf94d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad8f3ea1292f76640bf9fc06e2db9372d8bf94d1..pull/509094/head))
Merge: [`535db7bbb4eff072c6debe669e5d48b598ca0b4e`](https://github.com/NixOS/nixpkgs/commit/535db7bbb4eff072c6debe669e5d48b598ca0b4e)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/24418722338

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :x: 11 packages failed to build:

- alpaca
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist

  :white_check_mark: 288 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- apkleaks
- apkleaks.dist
- checkov
- checkov.dist
- contact
- contact.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- flatten-references-graph
- flatten-references-graph.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- hp2p
- jadx
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- meshtastic
- meshtastic.dist
- multiqc
- multiqc.dist
- newelle
- prowler
- prowler.dist
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llama-cloud
- python313Packages.llama-cloud.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-google-genai.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.optuna.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-pipeline.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- quark-engine
- quark-engine.dist
- sasview
- sasview.dist
- skytemple
- skytemple.dist
- sptk
- strictdoc
- strictdoc.dist
- theharvester
- theharvester.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python313Packages.arviz-plots
<pre>    │           tau        (ci_bound) float64 16B 0.4849 2.251
    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={},
    kind=&#x27;kde&#x27;,  # or any other generated value
    ci_prob=0.5,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.150.2&#x27;, b&#x27;AABBACg/4AAAAAAAAA==&#x27;) as a decorator on your test case
FAILED tests/test_hypothesis_plots.py::test_plot_psense - DeadlineExceeded(&#x27;Test took 4141.77ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
FAILED tests/test_hypothesis_plots.py::test_plot_rank_dist - DeadlineExceeded(&#x27;Test took 3816.01ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
FAILED tests/test_hypothesis_plots.py::test_plot_trace_dist - DeadlineExceeded(&#x27;Test took 5427.55ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
============ 4 failed, 608 passed, 4 skipped in 1570.86s (0:26:10) =============</pre>

python313Packages.ax-platform
<pre>ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/f1lsifzgpwsmaj157xm98260fbb0m7ab-python3.13-botorch-0.17.0/lib/python3.13/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_cross_validation.py::CrossValidationTest::test_efficient_loo_cv_with_fully_bayesian_model - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_random_adapter.py::RandomAdapterTest::test_deduplicate - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_offline - AssertionError: &lt;ax.core.analysis_card.ErrorAnalysisCard object at 0x7fff5b23d1d0&gt; is an instance of &lt;class &#x27;ax.core.analysis_card.ErrorAnalysisCard&#x27;&gt;
SUBFAILED[jit_compile: False, use_input_warping: False, disable_progbar: True] ax/generation_strategy/tests/test_dispatch_utils.py::TestDispatchUtils::test_saas_options - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/generation_strategy/tests/test_generation_strategy.py::TestGenerationStrategy::test_deduplication_and_fallback - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 5 failed, 1888 passed, 146 deselected, 2986 warnings in 3842.72s (1:04:02) ==</pre>

python314Packages.arviz-plots
<pre>    │       Data variables:
    │           mu         (ci_bound) float64 16B 0.4389 1.671
    │           theta      (hierarchy, ci_bound) float64 112B -0.07926 1.204 ... 0.7839
    │           tau        (ci_bound) float64 16B 0.4849 2.251
    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={},
    compact=False,  # or any other generated value
    combined=False,  # or any other generated value
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.150.2&#x27;, b&#x27;AAAAAA==&#x27;) as a decorator on your test case
============ 3 failed, 609 passed, 4 skipped in 1363.86s (0:22:43) =============</pre>

python314Packages.ax-platform
<pre>ax/storage/sqa_store/tests/test_skip_runners_and_metrics.py::SkipRunnersAndMetricsTest::test_load_without_skip_raises_json_decode_error
  /build/source/ax/storage/sqa_store/load.py:406: SAWarning: TypeDecorator JSONEncodedText() will not produce a cache key because the ``cache_ok`` attribute is not set to True.  This can have significant performance implications including some performance degradations in comparison to prior SQLAlchemy versions.  Set this attribute to True if this type object&#x27;s state is safe to use in a cache key, or False to disable this warning. (Background on this warning at: https://sqlalche.me/e/20/cprf)
    .one_or_none()

ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/d4dw1xxnzyljkkn3r632j0msvfszhbd8-python3.14-botorch-0.17.0/lib/python3.14/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_cross_validation.py::CrossValidationTest::test_efficient_loo_cv_with_fully_bayesian_model - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 1 failed, 1891 passed, 146 deselected, 3027 warnings in 1436.98s (0:23:56) ==</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :x: 42 packages failed to build:

- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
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
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 247 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- apkleaks
- apkleaks.dist
- checkov
- checkov.dist
- contact
- contact.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- flatten-references-graph
- flatten-references-graph.dist
- hp2p
- jadx
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- meshtastic
- meshtastic.dist
- multiqc
- multiqc.dist
- newelle
- prowler
- prowler.dist
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llama-cloud
- python313Packages.llama-cloud.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-google-genai.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- quark-engine
- quark-engine.dist
- sasview
- sasview.dist
- skytemple
- skytemple.dist
- sptk
- strictdoc
- strictdoc.dist
- theharvester
- theharvester.dist

---

Error logs: `aarch64-linux`

python313Packages.arviz-plots
<pre>    |   File &quot;/nix/store/bmvljghibqnaw3acz9as712szzpxw6il-python3.13-hypothesis-6.150.2/lib/python3.13/site-packages/hypothesis/core.py&quot;, line 1041, in test
    |     raise DeadlineExceeded(
    |         datetime.timedelta(seconds=runtime), self.settings.deadline
    |     )
    | hypothesis.errors.DeadlineExceeded: Test took 3769.94ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.
    +------------------------------------
============================= slowest 10 durations =============================
45.20s call     tests/test_hypothesis_plots.py::test_plot_pair
42.87s call     tests/test_hypothesis_plots.py::test_plot_dgof_dist
23.69s call     tests/test_hypothesis_plots.py::test_plot_trace_dist
23.43s call     tests/test_hypothesis_plots.py::test_plot_psense
19.00s call     tests/test_hypothesis_plots.py::test_plot_dgof
15.86s call     tests/test_hypothesis_plots.py::test_plot_rank_dist
14.28s call     tests/test_hypothesis_plots.py::test_plot_ecdf_pit
13.66s call     tests/test_hypothesis_plots.py::test_plot_rank
12.42s call     tests/test_hypothesis_plots.py::test_plot_psense_quantities
8.37s call     tests/test_hypothesis_plots.py::test_plot_ppc_censored
=========================== short test summary info ============================
FAILED tests/test_hypothesis_plots.py::test_plot_pair - DeadlineExceeded(&#x27;Test took 3769.94ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
============= 1 failed, 611 passed, 4 skipped in 589.45s (0:09:49) =============</pre>

python313Packages.compressai
<pre>
../../nix/store/ls1q77702lr18891k4f4b77bbv4riyvk-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/jit/_script.py:1488
../../nix/store/ls1q77702lr18891k4f4b77bbv4riyvk-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/jit/_script.py:1488
tests/test_ops.py::TestLowerBound::test_lower_bound_script
tests/test_scripting.py::TestScripting::test_gdn
tests/test_scripting.py::TestScripting::test_gdn1
tests/test_scripting.py::TestScripting::test_masked_conv_A
  /nix/store/ls1q77702lr18891k4f4b77bbv4riyvk-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/jit/_script.py:1488: DeprecationWarning: `torch.jit.script` is deprecated. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

tests/test_train.py::test_train_example
tests/test_train.py::test_train_example
  /nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=732) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_eval_model.py::test_eval_model_ckpt[factorized-prior] - RuntimeError: label is too far
FAILED tests/test_eval_model.py::test_eval_model_ckpt[bmshj2018-factorized] - RuntimeError: label is too far
===== 2 failed, 140 passed, 4 skipped, 58 deselected, 9 warnings in 47.52s =====</pre>

python314Packages.compressai
<pre>[W414 20:06:51.452543143 NNPACK.cpp:54] Could not initialize NNPACK! Reason: Out of memory.
[W414 20:06:51.613798482 NNPACK.cpp:54] Could not initialize NNPACK! Reason: Out of memory.
[W414 20:06:52.544630458 NNPACK.cpp:54] Could not initialize NNPACK! Reason: Out of memory.
bad err=3 in Xbyak::Error
=============================== warnings summary ===============================
../../nix/store/nw66jyd2z25v0l26ph2d8a88kchgsmqy-python3.14-torch-geometric-2.7.0/lib/python3.14/site-packages/torch_geometric/llm/utils/backend_utils.py:26
  /nix/store/nw66jyd2z25v0l26ph2d8a88kchgsmqy-python3.14-torch-geometric-2.7.0/lib/python3.14/site-packages/torch_geometric/llm/utils/backend_utils.py:26: DeprecationWarning: `torch_geometric.distributed` has been deprecated since 2.7.0 and will no longer be maintained. For distributed training, refer to our tutorials on distributed training at https://pytorch-geometric.readthedocs.io/en/latest/tutorial/distributed.html or cuGraph examples at https://github.com/rapidsai/cugraph-gnn/tree/main/python/cugraph-pyg/cugraph_pyg/examples
    from torch_geometric.distributed import (

../../nix/store/12mhbfln0q50jc4n6cjnn2n762lfvpwq-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/jit/_script.py:1482
../../nix/store/12mhbfln0q50jc4n6cjnn2n762lfvpwq-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/jit/_script.py:1482
tests/test_scripting.py::TestScripting::test_masked_conv_A
  /nix/store/12mhbfln0q50jc4n6cjnn2n762lfvpwq-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/jit/_script.py:1482: DeprecationWarning: `torch.jit.script` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_eval_model.py::test_eval_model_ckpt[factorized-prior] - RuntimeError: label is too far
FAILED tests/test_eval_model.py::test_eval_model_ckpt[bmshj2018-factorized] - RuntimeError: label is too far
= 2 failed, 135 passed, 4 skipped, 63 deselected, 4 warnings in 132.85s (0:02:12) =</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 246 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- apkleaks
- apkleaks.dist
- checkov
- checkov.dist
- das
- das.dist
- flatten-references-graph
- flatten-references-graph.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- jadx
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- multiqc
- multiqc.dist
- prowler
- prowler.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.llama-cloud
- python313Packages.llama-cloud.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-google-genai.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.optuna.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-pipeline.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- quark-engine
- quark-engine.dist
- sptk
- theharvester
- theharvester.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 10 packages built:

- aider-chat-with-help
- aider-chat-with-help.dist
- cve-bin-tool
- cve-bin-tool.dist
- deeptools
- deeptools.dist
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.plotly
- python313Packages.plotly.dist

---

Error logs: `aarch64-darwin`

aider-chat-full
<pre>collecting ...
collecting 7 items
collecting 54 items
collecting 427 items
collected 475 items / 18 deselected / 457 selected

tests/basic/test_analytics.py .......                                    [  1%]
tests/basic/test_aws_credentials.py .....                                [  2%]
tests/basic/test_coder.py ..........................................     [ 11%]
tests/basic/test_commands.py ........................................... [ 21%]
.........................                                                [ 26%]
tests/basic/test_deprecated.py ...                                       [ 27%]
tests/basic/test_editblock.py .........................                  [ 32%]
tests/basic/test_editor.py .....                                         [ 33%]
tests/basic/test_exceptions.py ......                                    [ 35%]
tests/basic/test_find_or_blocks.py .                                     [ 35%]
tests/basic/test_history.py ......                                       [ 36%]
tests/basic/test_io.py .......................                           [ 41%]
tests/basic/test_linter.py ...s...                                       [ 43%]
tests/basic/test_main.py ......................................</pre>

multiqc
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6s4mvlpwi36q9wavvizj9njx85s10vkr-multiqc
unpacking source archive /nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/ataqv/v1.3.1/GM12878_STD_REP1.ataqv.json&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/ataqv/v1.3.1/GM12878_STD_REP2.ataqv.json&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/bcl2fastq/v2.18.0.12/README&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/bcl2fastq/v2.18.0.12/Small_Duplicate&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/bcl2fastq/v2.18.0.12/Small_FakeNewLane&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/bcl2fastq/v2.18.0.12/Small_FakeNewRun&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/bcl2fastq/v2.18.0.12/Small_Stats&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/bclconvert&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/cellranger/issue_2520&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data/data/modules/cellranger_arc&#x27;: No such file or directory
do not know how to unpack source archive /nix/store/jyzr1rzlfmg2fd891wvpmsm7ijhx5skg-test-data</pre>
