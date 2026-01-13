From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.ibis-framework: disable additional failing test
Date: Tue, 13 Jan 2026 22:15:21 +0000
Message-ID: <477891.c3746802189@nixpkgs.nixlore.dev>
In-Reply-To: <477891@nixpkgs.nixlore.dev>
References: <477891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477891#issuecomment-3746802189
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477891`
Commit: `6d065b71c92bd8d4c9c9a5215f3cdf1a541d6bab`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.skrl
- python314Packages.skrl.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.wandb
- python314Packages.wandb.dist

  :white_check_mark: 116 packages built:

- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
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
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.holistic-trace-analysis
- python314Packages.holistic-trace-analysis.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist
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
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist

---

Error logs: `aarch64-darwin`

python314Packages.wandb
<pre>Setting COVERAGE_FILE to /nix/var/nix/builds/nix-build-python3.14-wandb-0.21.4.drv-0/b/source/.coverage
=============================== warnings summary ===============================
../../../../../../store/2p20k2cy8cv4bnh90lj5lma3fzwf17r5-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: 29 warnings
  /nix/store/2p20k2cy8cv4bnh90lj5lma3fzwf17r5-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: UnsupportedFieldAttributeWarning: The &#x27;repr&#x27; attribute with value False was provided to the `Field()` function, which has no effect in the context it was used. &#x27;repr&#x27; is field-specific metadata, and can only be attached to a model field using `Annotated` metadata or by assignment. This may have happened because an `Annotated` type alias using the `type` statement was used, or if the `Field()` function was attached to a single member of a union type.
    warnings.warn(

../../../../../../store/2p20k2cy8cv4bnh90lj5lma3fzwf17r5-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: 29 warnings
  /nix/store/2p20k2cy8cv4bnh90lj5lma3fzwf17r5-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: UnsupportedFieldAttributeWarning: The &#x27;frozen&#x27; attribute with value True was provided to the `Field()` function, which has no effect in the context it was used. &#x27;frozen&#x27; is field-specific metadata, and can only be attached to a model field using `Annotated` metadata or by assignment. This may have happened because an `Annotated` type alias using the `type` statement was used, or if the `Field()` function was attached to a single member of a union type.
    warnings.warn(

tests/unit_tests/test_wandb_settings_old.py::test__global_path_env_var_exists_and_is_writable
  /nix/var/nix/builds/nix-build-python3.14-wandb-0.21.4.drv-0/b/source/tests/unit_tests/test_wandb_settings_old.py:33: PytestWarning: Value of environment variable WANDB_CONFIG_DIR type should be str, but got PosixPath(&#x27;/nix/var/nix/builds/nix-build-python3.14-wandb-0.21.4.drv-0/b/pytest-of-_nixbld1/pytest-0/popen-gw7/test__global_path_env_var_exis0/config&#x27;) (type: PosixPath); converted to str implicitly
    monkeypatch.setenv(&quot;WANDB_CONFIG_DIR&quot;, config_dir)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_torch.py::test_watch_parameters_torch_jit[parameters] - AttributeError: &#x27;Linear&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED tests/unit_tests/test_torch.py::test_watch_parameters_torch_jit[all] - AttributeError: &#x27;Linear&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED tests/unit_tests/test_torch.py::test_watch_graph_torch_jit - AttributeError: &#x27;Net&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
= 3 failed, 1801 passed, 142 skipped, 3 xfailed, 5 xpassed, 59 warnings in 93.02s (0:01:33) =</pre>
