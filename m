From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.deal-solver: skip failing test
Date: Mon, 23 Feb 2026 09:42:52 +0000
Message-ID: <493255.c3943671044@nixpkgs.nixlore.dev>
In-Reply-To: <493255@nixpkgs.nixlore.dev>
References: <493255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493255#issuecomment-3943671044
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493255`
Commit: [`f18c48ce2c734704f28e0294d028fc31ebf29fd4`](https://github.com/NixOS/nixpkgs/commit/f18c48ce2c734704f28e0294d028fc31ebf29fd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f18c48ce2c734704f28e0294d028fc31ebf29fd4..pull/493255/head))
Merge: [`8f2f5b139d7f6a02c20d5c3caa5515a4908c1bde`](https://github.com/NixOS/nixpkgs/commit/8f2f5b139d7f6a02c20d5c3caa5515a4908c1bde)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22300311072

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist

  :white_check_mark: 10 packages built:

- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist

---

Error logs: `x86_64-linux`

python314Packages.deal-solver
<pre>tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /build/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
=============== 4 failed, 6586 passed, 17805 warnings in 34.97s ================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist

  :white_check_mark: 10 packages built:

- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist

---

Error logs: `aarch64-linux`

python314Packages.deal-solver
<pre>tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /build/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
=============== 4 failed, 6586 passed, 17805 warnings in 19.84s ================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist

  :white_check_mark: 8 packages built:

- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist

---

Error logs: `x86_64-darwin`

python314Packages.deal-solver
<pre>tests/test_types/test_dict.py::test_setitem
tests/test_unsupported.py::test_set_item_to_not_a_name
  /nix/build/nix-4650-3725951348/source/deal_solver/_eval_stmt.py:75: DeprecationWarning: importing &#x27;Name&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if isinstance(target.value, astroid.Name):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
=============== 4 failed, 6586 passed, 17776 warnings in 45.65s ================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist

  :white_check_mark: 8 packages built:

- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist

---

Error logs: `aarch64-darwin`

python314Packages.deal-solver
<pre>tests/test_types/test_dict.py::test_setitem
tests/test_unsupported.py::test_set_item_to_not_a_name
  /nix/build/nix-3341-3901582417/source/deal_solver/_eval_stmt.py:75: DeprecationWarning: importing &#x27;Name&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if isinstance(target.value, astroid.Name):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
========== 4 failed, 6586 passed, 17776 warnings in 66.47s (0:01:06) ===========</pre>
