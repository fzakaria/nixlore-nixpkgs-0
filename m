From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: enable python 3.13
Date: Fri, 03 Apr 2026 15:23:52 +0000
Message-ID: <506321.c4183931359@nixpkgs.nixlore.dev>
In-Reply-To: <506321@nixpkgs.nixlore.dev>
References: <506321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506321#issuecomment-4183931359
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506321`
Commit: [`de7b526c3b7c5abf6b83b9b86883475f529c4596`](https://github.com/NixOS/nixpkgs/commit/de7b526c3b7c5abf6b83b9b86883475f529c4596) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de7b526c3b7c5abf6b83b9b86883475f529c4596..pull/506321/head))
Merge: [`e327974457f2d4c4000b57ecdcd1ddb57e06c618`](https://github.com/NixOS/nixpkgs/commit/e327974457f2d4c4000b57ecdcd1ddb57e06c618)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/23951148190

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.cleanlab
- python313Packages.cleanlab.dist

  :white_check_mark: 4 packages built:

- python313Packages.skorch
- python313Packages.skorch.dist
- python314Packages.skorch
- python314Packages.skorch.dist

---

Error logs: `x86_64-linux`

python313Packages.cleanlab
<pre>    warnings.warn(

tests/test_multilabel_classification.py::TestMultiLabel::test_find_label_issues
  /build/source/cleanlab/filter.py:890: UserWarning: May not flag all label issues in class: 0, it has too few examples (see `min_examples_per_class` argument)
    warnings.warn(

tests/test_object_detection.py::test_visualize
  /build/source/cleanlab/object_detection/summary.py:418: RuntimeWarning: More than 20 figures have been opened. Figures created through the pyplot interface (`matplotlib.pyplot.figure`) are retained until explicitly closed and may consume too much memory. (To control this warning, see the rcParam `figure.max_open_warning`). Consider using `matplotlib.pyplot.close()`.
    fig, ax = plt.subplots(frameon=False, figsize=figsize)

tests/test_token_classification.py::test_find_label_issues[list labels]
tests/test_token_classification.py::test_find_label_issues[np.array labels]
  /build/source/cleanlab/token_classification/filter.py:83: UserWarning: `n_jobs` is not used when `low_memory=True`.
    warnings.warn(f&quot;`{arg_name}` is not used when `low_memory=True`.&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_object_detection.py::test_return_issues_ranked_by_scores - AttributeError: module &#x27;numpy&#x27; has no attribute &#x27;in1d&#x27;. Did you mean: &#x27;int16&#x27;?
FAILED tests/test_object_detection.py::test_bad_input_find_label_issues_internal - AttributeError: module &#x27;numpy&#x27; has no attribute &#x27;in1d&#x27;. Did you mean: &#x27;int16&#x27;?
= 2 failed, 1032 passed, 19 deselected, 2 xfailed, 3447 warnings in 283.50s (0:04:43) =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.cleanlab
- python313Packages.cleanlab.dist

  :white_check_mark: 4 packages built:

- python313Packages.skorch
- python313Packages.skorch.dist
- python314Packages.skorch
- python314Packages.skorch.dist

---

Error logs: `aarch64-linux`

python313Packages.cleanlab
<pre>    warnings.warn(

tests/test_multilabel_classification.py::TestMultiLabel::test_find_label_issues
  /build/source/cleanlab/filter.py:890: UserWarning: May not flag all label issues in class: 0, it has too few examples (see `min_examples_per_class` argument)
    warnings.warn(

tests/test_object_detection.py::test_visualize
  /build/source/cleanlab/object_detection/summary.py:418: RuntimeWarning: More than 20 figures have been opened. Figures created through the pyplot interface (`matplotlib.pyplot.figure`) are retained until explicitly closed and may consume too much memory. (To control this warning, see the rcParam `figure.max_open_warning`). Consider using `matplotlib.pyplot.close()`.
    fig, ax = plt.subplots(frameon=False, figsize=figsize)

tests/test_token_classification.py::test_find_label_issues[list labels]
tests/test_token_classification.py::test_find_label_issues[np.array labels]
  /build/source/cleanlab/token_classification/filter.py:83: UserWarning: `n_jobs` is not used when `low_memory=True`.
    warnings.warn(f&quot;`{arg_name}` is not used when `low_memory=True`.&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_object_detection.py::test_return_issues_ranked_by_scores - AttributeError: module &#x27;numpy&#x27; has no attribute &#x27;in1d&#x27;. Did you mean: &#x27;int16&#x27;?
FAILED tests/test_object_detection.py::test_bad_input_find_label_issues_internal - AttributeError: module &#x27;numpy&#x27; has no attribute &#x27;in1d&#x27;. Did you mean: &#x27;int16&#x27;?
= 2 failed, 1032 passed, 19 deselected, 2 xfailed, 5234 warnings in 280.95s (0:04:40) =</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
