From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.formulaic: 1.1.1 -> 1.2.0
Date: Sat, 19 Jul 2025 00:59:10 +0000
Message-ID: <426255.c3091333331@nixpkgs.nixlore.dev>
In-Reply-To: <426255@nixpkgs.nixlore.dev>
References: <426255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426255#issuecomment-3091333331
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426255`

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/16382920236

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.lifelines
- python312Packages.lifelines.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist

  :white_check_mark: 18 packages built:

- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist

---

Error logs: `x86_64-linux`

python312Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /build/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /build/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
= 1 failed, 143 passed, 75 skipped, 1 deselected, 58 warnings in 214.67s (0:03:34) =</pre>

python313Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /build/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /build/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
= 1 failed, 143 passed, 75 skipped, 1 deselected, 58 warnings in 206.72s (0:03:26) =</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.lifelines
- python312Packages.lifelines.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist

  :white_check_mark: 18 packages built:

- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist

---

Error logs: `aarch64-linux`

python312Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /build/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /build/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
= 1 failed, 143 passed, 75 skipped, 1 deselected, 58 warnings in 93.35s (0:01:33) =</pre>

python313Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /build/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /build/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
= 1 failed, 143 passed, 75 skipped, 1 deselected, 58 warnings in 89.39s (0:01:29) =</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.lifelines
- python312Packages.lifelines.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist

  :white_check_mark: 4 packages built:

- python312Packages.formulaic
- python312Packages.formulaic.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist

---

Error logs: `x86_64-darwin`

python312Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /nix/build/nix-build-python3.12-lifelines-0.30.0.drv-0/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /nix/build/nix-build-python3.12-lifelines-0.30.0.drv-0/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
= 1 failed, 143 passed, 75 skipped, 1 deselected, 61 warnings in 67.62s (0:01:07) =</pre>

python313Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /nix/build/nix-build-python3.13-lifelines-0.30.0.drv-0/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /nix/build/nix-build-python3.13-lifelines-0.30.0.drv-0/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
= 1 failed, 143 passed, 75 skipped, 1 deselected, 61 warnings in 61.84s (0:01:01) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.lifelines
- python312Packages.lifelines.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist

  :white_check_mark: 4 packages built:

- python312Packages.formulaic
- python312Packages.formulaic.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist

---

Error logs: `aarch64-darwin`

python312Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /nix/build/nix-build-python3.12-lifelines-0.30.0.drv-0/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /nix/build/nix-build-python3.12-lifelines-0.30.0.drv-0/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
==== 1 failed, 143 passed, 75 skipped, 1 deselected, 61 warnings in 31.21s =====</pre>

python313Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /nix/build/nix-build-python3.13-lifelines-0.30.0.drv-0/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /nix/build/nix-build-python3.13-lifelines-0.30.0.drv-0/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
==== 1 failed, 143 passed, 75 skipped, 1 deselected, 61 warnings in 28.59s =====</pre>
