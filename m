From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.deal-solver: skip failing test
Date: Mon, 23 Feb 2026 10:44:02 +0000
Message-ID: <493255.c3943981159@nixpkgs.nixlore.dev>
In-Reply-To: <493255@nixpkgs.nixlore.dev>
References: <493255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493255#issuecomment-3943981159
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493255`
Commit: `f18c48ce2c734704f28e0294d028fc31ebf29fd4`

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
### `aarch64-darwin`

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

Error logs: `x86_64-linux`

python314Packages.deal-solver
<pre>tests/test_exceptions.py::test_custom_error_bad_parents
tests/test_exceptions.py::test_custom_error_bad_parents
  /build/source/deal_solver/_theorem.py:104: DeprecationWarning: importing &#x27;FunctionDef&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if not isinstance(subnode, astroid.FunctionDef):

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
=============== 4 failed, 6586 passed, 17921 warnings in 49.43s ================</pre>

---

Error logs: `aarch64-darwin`

python314Packages.deal-solver
<pre>tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /nix/var/nix/builds/nix-22276-1590198645/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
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
=============== 4 failed, 6586 passed, 17921 warnings in 19.17s ================</pre>
