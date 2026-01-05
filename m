From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Mon, 05 Jan 2026 23:18:03 +0000
Message-ID: <477297.c3712437010@nixpkgs.nixlore.dev>
In-Reply-To: <477297@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#issuecomment-3712437010
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477297`
Commit: `23b3b499973558c993a8774d06b31753123e126c`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :x: 4 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- python314Packages.atopile
- python314Packages.atopile.dist

  :white_check_mark: 8 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist
- textlsp
- textlsp.dist

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :x: 4 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- python314Packages.atopile
- python314Packages.atopile.dist

  :white_check_mark: 8 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist
- textlsp
- textlsp.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist

  :white_check_mark: 6 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- textlsp
- textlsp.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist

  :white_check_mark: 6 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- textlsp
- textlsp.dist

---

Error logs: `x86_64-linux`

atopile
<pre>=========================== short test summary info ============================
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - decimal.InvalidOperation: [&lt;class &#x27;decimal.InvalidOperation&#x27;&gt;]
Falsifying example: test_can_evaluate_literals(
    expr=&#x27;Round&#x27;(
        &#x27;Multiply&#x27;(
            (&#x27;Add&#x27;(
                 (lit(0),
                  lit(int_to_decimal(-999_999_999_999_999_938_964_844))),
             ),
             &#x27;Multiply&#x27;(
                 (lit(int_to_decimal(-999_999_999_999_999_938_964_844)),
                  Quantity_Interval_Disjoint(([-∞, -1000000]))),
             )),
        ),
    ),
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.145.1&#x27;, b&#x27;AXicczRylHVkgEImRwbv/zq2TwyNhZIWB00Bi6CLMQNFgdjjk7ynT8QcBisAG5oReA==&#x27;) as a decorator on your test case
ERROR test/test_lsp_completion.py
= 1 failed, 1309 passed, 26 skipped, 21 xfailed, 5 warnings, 1 error in 32.51s =</pre>

python314Packages.atopile
<pre>  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - ExceptionGroup: Hypothesis found 2 distinct failures. (2 sub-exceptions)
ERROR test/test_lsp_completion.py
= 1 failed, 1309 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 33.40s =</pre>

---

Error logs: `aarch64-linux`

atopile
<pre>    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/ysy144f03l7i86c8s27hip04s7ig1ya1-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/ysy144f03l7i86c8s27hip04s7ig1ya1-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/ysy144f03l7i86c8s27hip04s7ig1ya1-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_muster.py::test_muster_select_returns_generator - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/build/logs/latest&#x27;
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - hypothesis.errors.FlakyStrategyDefinition: Inconsistent data generation! Data generation behaved differently between different runs. Is your data generation depending on external state?
ERROR test/test_lsp_completion.py
= 2 failed, 1308 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 42.12s =</pre>

python314Packages.atopile
<pre>    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/pws9162yfbsqy6mach0ln9j588nd1wmk-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/pws9162yfbsqy6mach0ln9j588nd1wmk-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/pws9162yfbsqy6mach0ln9j588nd1wmk-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_muster.py::test_muster_basic_dependencies - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/build/logs/latest&#x27;
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - ExceptionGroup: Hypothesis found 2 distinct failures. (2 sub-exceptions)
ERROR test/test_lsp_completion.py
= 2 failed, 1308 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 70.84s (0:01:10) =</pre>
