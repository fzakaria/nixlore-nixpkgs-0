From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.skops: update inputs, python313Packages.fastapi-mcp: use pytest-asyncio_0
Date: Thu, 28 Aug 2025 09:39:35 +0000
Message-ID: <437831.c3232746985@nixpkgs.nixlore.dev>
In-Reply-To: <437831@nixpkgs.nixlore.dev>
References: <437831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437831#issuecomment-3232746985
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437831`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17291755000

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 8 packages built:

- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.skops
- python312Packages.skops.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.skops
- python313Packages.skops.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 8 packages built:

- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.skops
- python312Packages.skops.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.skops
- python313Packages.skops.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.skops
- python312Packages.skops.dist
- python313Packages.skops
- python313Packages.skops.dist

  :white_check_mark: 4 packages built:

- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist

---

Error logs: `x86_64-darwin`

python312Packages.skops
<pre>=============================== warnings summary ===============================
skops/io/tests/test_visualize.py::TestVisualizeTree::test_print_pipeline
skops/io/tests/test_visualize.py::TestVisualizeTree::test_unsafe_nodes
skops/io/tests/test_visualize.py::TestVisualizeTree::test_all_nodes_trusted
  /nix/store/5h425v2g2jnhbhs55h3n7c713rvi5f7q-python3.12-scikit-learn-1.7.1/lib/python3.12/site-packages/sklearn/linear_model/_sag.py:348: ConvergenceWarning: The max_iter was reached which means the coef_ did not converge
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_multiple_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances_overwrite - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_to_existing_section - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_alt_text - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestCardSaveWithPlots::test_copy_plots - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
= 10 failed, 232 passed, 67 skipped, 6 deselected, 2 xfailed, 3 warnings in 83.36s (0:01:23) =</pre>

python313Packages.skops
<pre>=============================== warnings summary ===============================
skops/io/tests/test_visualize.py::TestVisualizeTree::test_print_pipeline
skops/io/tests/test_visualize.py::TestVisualizeTree::test_unsafe_nodes
skops/io/tests/test_visualize.py::TestVisualizeTree::test_all_nodes_trusted
  /nix/store/33mjhmv27mzpjndw72k0sbhqanww019g-python3.13-scikit-learn-1.7.1/lib/python3.13/site-packages/sklearn/linear_model/_sag.py:348: ConvergenceWarning: The max_iter was reached which means the coef_ did not converge
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_multiple_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances_overwrite - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_to_existing_section - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_alt_text - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestCardSaveWithPlots::test_copy_plots - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
= 10 failed, 232 passed, 67 skipped, 6 deselected, 2 xfailed, 3 warnings in 140.78s (0:02:20) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.skops
- python312Packages.skops.dist
- python313Packages.skops
- python313Packages.skops.dist

  :white_check_mark: 4 packages built:

- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist

---

Error logs: `aarch64-darwin`

python312Packages.skops
<pre>=============================== warnings summary ===============================
skops/io/tests/test_visualize.py::TestVisualizeTree::test_print_pipeline
skops/io/tests/test_visualize.py::TestVisualizeTree::test_unsafe_nodes
skops/io/tests/test_visualize.py::TestVisualizeTree::test_all_nodes_trusted
  /nix/store/k0nix45ryhmqsjd2hzbjrn2fgzy6vzjl-python3.12-scikit-learn-1.7.1/lib/python3.12/site-packages/sklearn/linear_model/_sag.py:348: ConvergenceWarning: The max_iter was reached which means the coef_ did not converge
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_multiple_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances_overwrite - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_to_existing_section - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_alt_text - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestCardSaveWithPlots::test_copy_plots - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
= 10 failed, 232 passed, 67 skipped, 6 deselected, 2 xfailed, 3 warnings in 13.06s =</pre>

python313Packages.skops
<pre>=============================== warnings summary ===============================
skops/io/tests/test_visualize.py::TestVisualizeTree::test_print_pipeline
skops/io/tests/test_visualize.py::TestVisualizeTree::test_unsafe_nodes
skops/io/tests/test_visualize.py::TestVisualizeTree::test_all_nodes_trusted
  /nix/store/s9zzfw2mbc0rb7wizgljl7jrnps85aaj-python3.13-scikit-learn-1.7.1/lib/python3.13/site-packages/sklearn/linear_model/_sag.py:348: ConvergenceWarning: The max_iter was reached which means the coef_ did not converge
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_multiple_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_duplicate_permutation_importances_overwrite - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPermutationImportance::test_permutation_importances_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_to_existing_section - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_description - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestAddPlot::test_add_plot_with_alt_text - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED skops/card/tests/test_card.py::TestCardSaveWithPlots::test_copy_plots - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
= 10 failed, 232 passed, 67 skipped, 6 deselected, 2 xfailed, 3 warnings in 10.86s =</pre>
