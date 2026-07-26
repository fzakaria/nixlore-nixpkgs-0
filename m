From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-core: 1.4.9 -> 1.5.1
Date: Sun, 26 Jul 2026 23:23:16 +0000
Message-ID: <546039.c5085893439@nixpkgs.nixlore.dev>
In-Reply-To: <546039@nixpkgs.nixlore.dev>
References: <546039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546039#issuecomment-5085893439
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546039 --checkout commit`
Commit: `85bf3e545d967320bb3ac4fc8cb328bddba8e49c`

---
### `aarch64-darwin`

  :x: 19 packages failed to build:

- mlflow-server
- python313Packages.great-tables
- python313Packages.langchain-fireworks
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python313Packages.sphinx-llm
- python314Packages.great-tables
- python314Packages.langchain-fireworks
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.sphinx-llm

  :white_check_mark: 63 packages built:

- langgraph-cli
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-chroma
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-core
- python313Packages.langchain-deepseek
- python313Packages.langchain-google-genai
- python313Packages.langchain-groq
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-ollama
- python313Packages.langchain-openai
- python313Packages.langchain-perplexity
- python313Packages.langchain-tests
- python313Packages.langchain-text-splitters
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.shiny
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-chroma
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-core
- python314Packages.langchain-deepseek
- python314Packages.langchain-google-genai
- python314Packages.langchain-groq
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-ollama
- python314Packages.langchain-openai
- python314Packages.langchain-perplexity
- python314Packages.langchain-tests
- python314Packages.langchain-text-splitters
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.shiny

---

Error logs: `aarch64-darwin`

python313Packages.great-tables
<pre>
tests/test_text.py::test_html_class
tests/test_text.py::test_process_text_latex
  /nix/var/nix/b/4mcya3j1yc9w6f9wfihal2n4li/source/great_tables/_utils_render_latex.py:30: UserWarning: Using the `html()` helper function won&#x27;t convert HTML to LaTeX. Escaping HTML string instead.
    warnings.warn(msg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
88 snapshots passed. 5 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
SKIPPED [1] tests/data_color/test_data_color.py:92: Skipped
XFAIL tests/test__utils_nanoplots.py::test_nanoplot_unknown_plot_type
XFAIL tests/test_formats_nanoplots.py::test_generate_data_vals_fails_ambig
XFAIL tests/test_formats_nanoplots.py::test_nanoplot_ref_line_area
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label_single
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label[expr1]
XFAIL tests/test_locations.py::test_resolve_loc_spanner_labels[ids2-res2]
1474 passed, 1 skipped, 9 deselected, 6 xfailed, 13 warnings in 5.83s</pre>

python313Packages.mlflow-skinny
<pre>  self._finalize_license_expression()
running egg_info
creating mlflow_skinny.egg-info
writing mlflow_skinny.egg-info/PKG-INFO
writing dependency_links to mlflow_skinny.egg-info/dependency_links.txt
writing entry points to mlflow_skinny.egg-info/entry_points.txt
writing requirements to mlflow_skinny.egg-info/requires.txt
writing top-level names to mlflow_skinny.egg-info/top_level.txt
writing manifest file &#x27;mlflow_skinny.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;mlflow_skinny.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no previously-included files found matching &#x27;mlflow/server/js/node_modules/**/*&#x27;
warning: no previously-included files found matching &#x27;tests/**/*&#x27;
adding license file &#x27;LICENSE.txt&#x27;
writing manifest file &#x27;mlflow_skinny.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/rry0klmcnwx2jg493w5li2p7i8q8zpdp-python3-3.13.14/bin/python3.13):
	setuptools&lt;=82.0.1
		wanted: &lt;=82.0.1
		found: 83.0.0</pre>

python313Packages.mlflow-tracing
<pre>!!
  self._finalize_license_expression()
running egg_info
creating mlflow_tracing.egg-info
writing mlflow_tracing.egg-info/PKG-INFO
writing dependency_links to mlflow_tracing.egg-info/dependency_links.txt
writing requirements to mlflow_tracing.egg-info/requires.txt
writing top-level names to mlflow_tracing.egg-info/top_level.txt
writing manifest file &#x27;mlflow_tracing.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;mlflow_tracing.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no previously-included files found matching &#x27;mlflow/server/js/node_modules/**/*&#x27;
warning: no previously-included files found matching &#x27;tests/**/*&#x27;
adding license file &#x27;LICENSE.txt&#x27;
writing manifest file &#x27;mlflow_tracing.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/rry0klmcnwx2jg493w5li2p7i8q8zpdp-python3-3.13.14/bin/python3.13):
	setuptools&lt;=82.0.1
		wanted: &lt;=82.0.1
		found: 83.0.0</pre>

python314Packages.great-tables
<pre>
tests/test_text.py::test_html_class
tests/test_text.py::test_process_text_latex
  /nix/var/nix/b/5zrc670lh4w38h9k66xdrdj2k4/source/great_tables/_utils_render_latex.py:30: UserWarning: Using the `html()` helper function won&#x27;t convert HTML to LaTeX. Escaping HTML string instead.
    warnings.warn(msg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
88 snapshots passed. 5 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
SKIPPED [1] tests/data_color/test_data_color.py:92: Skipped
XFAIL tests/test__utils_nanoplots.py::test_nanoplot_unknown_plot_type
XFAIL tests/test_formats_nanoplots.py::test_generate_data_vals_fails_ambig
XFAIL tests/test_formats_nanoplots.py::test_nanoplot_ref_line_area
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label_single
XFAIL tests/test_locations.py::test_resolve_loc_spanners_label[expr1]
XFAIL tests/test_locations.py::test_resolve_loc_spanner_labels[ids2-res2]
1474 passed, 1 skipped, 9 deselected, 6 xfailed, 13 warnings in 35.30s</pre>

python314Packages.mlflow-skinny
<pre>  self._finalize_license_expression()
running egg_info
creating mlflow_skinny.egg-info
writing mlflow_skinny.egg-info/PKG-INFO
writing dependency_links to mlflow_skinny.egg-info/dependency_links.txt
writing entry points to mlflow_skinny.egg-info/entry_points.txt
writing requirements to mlflow_skinny.egg-info/requires.txt
writing top-level names to mlflow_skinny.egg-info/top_level.txt
writing manifest file &#x27;mlflow_skinny.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;mlflow_skinny.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no previously-included files found matching &#x27;mlflow/server/js/node_modules/**/*&#x27;
warning: no previously-included files found matching &#x27;tests/**/*&#x27;
adding license file &#x27;LICENSE.txt&#x27;
writing manifest file &#x27;mlflow_skinny.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3.14):
	setuptools&lt;=82.0.1
		wanted: &lt;=82.0.1
		found: 83.0.0</pre>

python314Packages.mlflow-tracing
<pre>!!
  self._finalize_license_expression()
running egg_info
creating mlflow_tracing.egg-info
writing mlflow_tracing.egg-info/PKG-INFO
writing dependency_links to mlflow_tracing.egg-info/dependency_links.txt
writing requirements to mlflow_tracing.egg-info/requires.txt
writing top-level names to mlflow_tracing.egg-info/top_level.txt
writing manifest file &#x27;mlflow_tracing.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;mlflow_tracing.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no previously-included files found matching &#x27;mlflow/server/js/node_modules/**/*&#x27;
warning: no previously-included files found matching &#x27;tests/**/*&#x27;
adding license file &#x27;LICENSE.txt&#x27;
writing manifest file &#x27;mlflow_tracing.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3.14):
	setuptools&lt;=82.0.1
		wanted: &lt;=82.0.1
		found: 83.0.0</pre>
