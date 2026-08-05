From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-core: 1.5.1 -> 1.5.4
Date: Wed, 05 Aug 2026 19:17:23 +0000
Message-ID: <549339.c5196254506@nixpkgs.nixlore.dev>
In-Reply-To: <549339@nixpkgs.nixlore.dev>
References: <549339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549339#issuecomment-5196254506
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549339 --checkout commit`
Commit: `b707ab13d1c6b3b56b59122d5a5d16d494352715`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python313Packages.great-tables
- python313Packages.langchain-fireworks
- python313Packages.sphinx-llm
- python314Packages.great-tables
- python314Packages.langchain-fireworks
- python314Packages.sphinx-llm

  :white_check_mark: 76 packages built:

- langgraph-cli
- mlflow-server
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
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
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
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow
- python314Packages.shiny

---

python313Packages.great-tables
<pre>
tests/test_text.py::test_html_class
tests/test_text.py::test_process_text_latex
  /nix/var/nix/b/38pgbqn43xwyxc1f8wicci1ky0/source/great_tables/_utils_render_latex.py:30: UserWarning: Using the `html()` helper function won&#x27;t convert HTML to LaTeX. Escaping HTML string instead.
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
1474 passed, 1 skipped, 9 deselected, 6 xfailed, 13 warnings in 5.52s</pre>

python314Packages.great-tables
<pre>
tests/test_text.py::test_html_class
tests/test_text.py::test_process_text_latex
  /nix/var/nix/b/74c6jnp399wy0m5mzlrm379n74/source/great_tables/_utils_render_latex.py:30: UserWarning: Using the `html()` helper function won&#x27;t convert HTML to LaTeX. Escaping HTML string instead.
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
1474 passed, 1 skipped, 9 deselected, 6 xfailed, 13 warnings in 5.19s</pre>
