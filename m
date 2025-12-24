From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graphemeu: init at 0.10.0, python3Packages.grapheme: remove
Date: Wed, 24 Dec 2025 16:13:32 +0000
Message-ID: <473415.c3690177199@nixpkgs.nixlore.dev>
In-Reply-To: <473415@nixpkgs.nixlore.dev>
References: <473415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473415#issuecomment-3690177199
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473415`
Commit: [`df0b7bc54ad56a85416e9b775400dddaf322af16`](https://github.com/NixOS/nixpkgs/commit/df0b7bc54ad56a85416e9b775400dddaf322af16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df0b7bc54ad56a85416e9b775400dddaf322af16..pull/473415/head))
Merge: [`031c6229558a6501cd1514faef72f0a4b71d3192`](https://github.com/NixOS/nixpkgs/commit/031c6229558a6501cd1514faef72f0a4b71d3192)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/20488779664

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist

  :white_check_mark: 79 packages built:

- bikeshed
- bikeshed.dist
- forbidden
- forbidden.dist
- ghunt
- ghunt.dist
- home-assistant
- home-assistant-component-tests.alexa
- home-assistant-component-tests.august
- home-assistant-component-tests.automation
- home-assistant-component-tests.cast
- home-assistant-component-tests.cloud
- home-assistant-component-tests.default_config
- home-assistant-component-tests.google_assistant
- home-assistant-component-tests.http
- home-assistant-component-tests.loqed
- home-assistant-component-tests.mastodon
- home-assistant-component-tests.matter
- home-assistant-component-tests.miele
- home-assistant-component-tests.mobile_app
- home-assistant-component-tests.netatmo
- home-assistant-component-tests.onedrive
- home-assistant-component-tests.overseerr
- home-assistant-component-tests.owntracks
- home-assistant-component-tests.plaato
- home-assistant-component-tests.rachio
- home-assistant-component-tests.recovery_mode
- home-assistant-component-tests.script
- home-assistant-component-tests.toon
- home-assistant-component-tests.withings
- home-assistant-component-tests.yale
- home-assistant-component-tests.yolink
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant.dist
- mastodon-archive
- mastodon-archive.dist
- prowler
- prowler.dist
- python-matter-server
- python-matter-server.dist
- python312Packages.alive-progress
- python312Packages.alive-progress.dist
- python312Packages.graphemeu
- python312Packages.graphemeu.dist
- python312Packages.home-assistant-chip-clusters
- python312Packages.home-assistant-chip-clusters.dist
- python312Packages.home-assistant-chip-core
- python312Packages.home-assistant-chip-core.dist
- python312Packages.home-assistant-chip-wheels
- python312Packages.mastodon-py
- python312Packages.mastodon-py.dist
- python312Packages.pymoo
- python312Packages.pymoo.dist
- python312Packages.python-matter-server
- python312Packages.python-matter-server.dist
- python313Packages.alive-progress
- python313Packages.alive-progress.dist
- python313Packages.graphemeu
- python313Packages.graphemeu.dist
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-clusters.dist
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-core.dist
- python313Packages.home-assistant-chip-wheels
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.mastodon-py
- python313Packages.mastodon-py.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- retool
- retool.dist
- subprober
- subprober.dist
- world-serpant-search
- world-serpant-search.dist

---

Error logs: `x86_64-linux`

python312Packages.ax-platform
<pre>  invalid value encountered in divide

ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning:

  invalid value encountered in sqrt

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/is5yjb8b5migdw52zj35f58977nqq6nj-python3.12-botorch-0.16.1/lib/python3.12/site-packages/botorch/acquisition/analytic.py:340: NumericsWarning:

  ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_offline - AssertionError: &lt;ax.analysis.analysis_card.ErrorAnalysisCard object at 0x7fff63ed06e0&gt; is an instance of &lt;class &#x27;ax.analysis.analysis_card.ErrorAnalysisCard&#x27;&gt;
== 1 failed, 1519 passed, 110 deselected, 3629 warnings in 2214.53s (0:36:54) ==</pre>

python313Packages.ax-platform
<pre>
ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning:

  invalid value encountered in sqrt

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/mcqr1qbha14dd6dbnkk9lm3z7bs9l9h1-python3.13-botorch-0.16.1/lib/python3.13/site-packages/botorch/acquisition/analytic.py:340: NumericsWarning:

  ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_random_adapter.py::RandomAdapterTest::test_deduplicate - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_offline - AssertionError: &lt;ax.analysis.analysis_card.ErrorAnalysisCard object at 0x7fff6ac47250&gt; is an instance of &lt;class &#x27;ax.analysis.analysis_card.ErrorAnalysisCard&#x27;&gt;
== 2 failed, 1518 passed, 110 deselected, 3623 warnings in 2196.35s (0:36:36) ==</pre>

---
### `aarch64-linux`

  :white_check_mark: 83 packages built:

- bikeshed
- bikeshed.dist
- forbidden
- forbidden.dist
- ghunt
- ghunt.dist
- home-assistant
- home-assistant-component-tests.alexa
- home-assistant-component-tests.august
- home-assistant-component-tests.automation
- home-assistant-component-tests.cast
- home-assistant-component-tests.cloud
- home-assistant-component-tests.default_config
- home-assistant-component-tests.google_assistant
- home-assistant-component-tests.http
- home-assistant-component-tests.loqed
- home-assistant-component-tests.mastodon
- home-assistant-component-tests.matter
- home-assistant-component-tests.miele
- home-assistant-component-tests.mobile_app
- home-assistant-component-tests.netatmo
- home-assistant-component-tests.onedrive
- home-assistant-component-tests.overseerr
- home-assistant-component-tests.owntracks
- home-assistant-component-tests.plaato
- home-assistant-component-tests.rachio
- home-assistant-component-tests.recovery_mode
- home-assistant-component-tests.script
- home-assistant-component-tests.toon
- home-assistant-component-tests.withings
- home-assistant-component-tests.yale
- home-assistant-component-tests.yolink
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant.dist
- mastodon-archive
- mastodon-archive.dist
- prowler
- prowler.dist
- python-matter-server
- python-matter-server.dist
- python312Packages.alive-progress
- python312Packages.alive-progress.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.graphemeu
- python312Packages.graphemeu.dist
- python312Packages.home-assistant-chip-clusters
- python312Packages.home-assistant-chip-clusters.dist
- python312Packages.home-assistant-chip-core
- python312Packages.home-assistant-chip-core.dist
- python312Packages.home-assistant-chip-wheels
- python312Packages.mastodon-py
- python312Packages.mastodon-py.dist
- python312Packages.pymoo
- python312Packages.pymoo.dist
- python312Packages.python-matter-server
- python312Packages.python-matter-server.dist
- python313Packages.alive-progress
- python313Packages.alive-progress.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.graphemeu
- python313Packages.graphemeu.dist
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-clusters.dist
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-core.dist
- python313Packages.home-assistant-chip-wheels
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.mastodon-py
- python313Packages.mastodon-py.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- retool
- retool.dist
- subprober
- subprober.dist
- world-serpant-search
- world-serpant-search.dist
