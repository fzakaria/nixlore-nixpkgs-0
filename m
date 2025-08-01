From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 3.0.2 -> 3.0.3
Date: Fri, 01 Aug 2025 10:40:19 +0000
Message-ID: <429670.c3144115417@nixpkgs.nixlore.dev>
In-Reply-To: <429670@nixpkgs.nixlore.dev>
References: <429670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429670#issuecomment-3144115417
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429670`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16670679040

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 14 packages built:

- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.xgboost
- python312Packages.xgboost.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.xgboost
- python313Packages.xgboost.dist
- xgboost
- xgboostWithCuda

---
### `aarch64-linux` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist

  :white_check_mark: 6 packages built:

- python312Packages.xgboost
- python312Packages.xgboost.dist
- python313Packages.xgboost
- python313Packages.xgboost.dist
- xgboost
- xgboostWithCuda

---

Error logs: `aarch64-linux`

python312Packages.pgmpy
<pre>  /build/source/pgmpy/models/BayesianNetwork.py:702: DeprecationWarning: DataFrameGroupBy.apply operated on the grouping columns. This behavior is deprecated, and in a future version of pandas the grouping columns will be excluded from the operation. Either pass `include_groups=False` to exclude the groupings or explicitly select the grouping columns after groupby to silence this warning.
    data_unique_indexes = data.groupby(list(data.columns)).apply(

pgmpy/tests/test_models/test_MarkovModel.py::TestMarkovModelMethods::test_bayesian_model
pgmpy/tests/test_models/test_MarkovNetwork.py::TestMarkovNetworkMethods::test_bayesian_model
  /build/source/pgmpy/models/MarkovNetwork.py:474: RuntimeWarning: invalid value encountered in scalar divide
    S_by_C = {key: S[key] / C[key] for key in S}

pgmpy/tests/test_sampling/test_continuous_sampling.py::TestNUTSInference::test_sampling
  /build/source/pgmpy/sampling/NUTS.py:187: RuntimeWarning: invalid value encountered in divide
    if np.random.rand() < candidate_set_size2 / (

pgmpy/tests/test_sampling/test_continuous_sampling.py::TestNUTSInference::test_sampling
  /build/source/pgmpy/sampling/NUTS.py:589: RuntimeWarning: invalid value encountered in divide
    if np.random.rand() < candidate_set_size2 / (

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pgmpy/tests/test_sampling/test_continuous_sampling.py::TestNUTSInference::test_sampling - AssertionError: np.False_ is not true
= 1 failed, 1157 passed, 22 skipped, 16 deselected, 532 warnings in 1538.91s (0:25:38) =</pre>

python313Packages.pgmpy
<pre>  /build/source/pgmpy/models/BayesianNetwork.py:702: DeprecationWarning: DataFrameGroupBy.apply operated on the grouping columns. This behavior is deprecated, and in a future version of pandas the grouping columns will be excluded from the operation. Either pass `include_groups=False` to exclude the groupings or explicitly select the grouping columns after groupby to silence this warning.
    data_unique_indexes = data.groupby(list(data.columns)).apply(

pgmpy/tests/test_models/test_MarkovModel.py::TestMarkovModelMethods::test_bayesian_model
pgmpy/tests/test_models/test_MarkovNetwork.py::TestMarkovNetworkMethods::test_bayesian_model
  /build/source/pgmpy/models/MarkovNetwork.py:474: RuntimeWarning: invalid value encountered in scalar divide
    S_by_C = {key: S[key] / C[key] for key in S}

pgmpy/tests/test_sampling/test_continuous_sampling.py::TestNUTSInference::test_sampling
  /build/source/pgmpy/sampling/NUTS.py:187: RuntimeWarning: invalid value encountered in divide
    if np.random.rand() < candidate_set_size2 / (

pgmpy/tests/test_sampling/test_continuous_sampling.py::TestNUTSInference::test_sampling
  /build/source/pgmpy/sampling/NUTS.py:589: RuntimeWarning: invalid value encountered in divide
    if np.random.rand() < candidate_set_size2 / (

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pgmpy/tests/test_sampling/test_continuous_sampling.py::TestNUTSInference::test_sampling - AssertionError: np.False_ is not true
= 1 failed, 1157 passed, 22 skipped, 16 deselected, 532 warnings in 1515.09s (0:25:15) =</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 13 packages failed to build:

- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.xgboost
- python312Packages.xgboost.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.xgboost
- python313Packages.xgboost.dist
- xgboost

---

Error logs: `x86_64-darwin`

xgboost
<pre>[  FAILED  ] 5 tests, listed below:
[  FAILED  ] LoopTest.Timeout
[  FAILED  ] LoopTest.Op
[  FAILED  ] LoopTest.Block
[  FAILED  ] SocketTest.Basic
[  FAILED  ] SocketTest.Bind

 5 FAILED TESTS
  YOU HAVE 1 DISABLED TEST

50% tests passed, 1 tests failed out of 2

Total Test time (real) =  61.83 sec

The following tests FAILED:
	  1 - TestXGBoostLib (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 13 packages failed to build:

- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python312Packages.xgboost
- python312Packages.xgboost.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.xgboost
- python313Packages.xgboost.dist
- xgboost

---

Error logs: `aarch64-darwin`

xgboost
<pre>[  FAILED  ] 5 tests, listed below:
[  FAILED  ] LoopTest.Timeout
[  FAILED  ] LoopTest.Op
[  FAILED  ] LoopTest.Block
[  FAILED  ] SocketTest.Basic
[  FAILED  ] SocketTest.Bind

 5 FAILED TESTS
  YOU HAVE 1 DISABLED TEST

50% tests passed, 1 tests failed out of 2

Total Test time (real) =  13.51 sec

The following tests FAILED:
	  1 - TestXGBoostLib (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
