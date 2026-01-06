From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Tue, 06 Jan 2026 08:13:04 +0000
Message-ID: <477297.c3713633387@nixpkgs.nixlore.dev>
In-Reply-To: <477297@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#issuecomment-3713633387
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
### `aarch64-darwin`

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

Error logs: `x86_64-linux`

atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_lsp_completion.py
====== 1309 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 16.86s ======</pre>

python314Packages.atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_lsp_completion.py
====== 1309 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 17.63s ======</pre>

---

Error logs: `aarch64-linux`

atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/ysy144f03l7i86c8s27hip04s7ig1ya1-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/ysy144f03l7i86c8s27hip04s7ig1ya1-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/ysy144f03l7i86c8s27hip04s7ig1ya1-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/ysy144f03l7i86c8s27hip04s7ig1ya1-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_lsp_completion.py
====== 1309 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 28.28s ======</pre>

python314Packages.atopile
<pre>test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/pws9162yfbsqy6mach0ln9j588nd1wmk-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/pws9162yfbsqy6mach0ln9j588nd1wmk-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/pws9162yfbsqy6mach0ln9j588nd1wmk-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/pws9162yfbsqy6mach0ln9j588nd1wmk-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_lsp_completion.py
====== 1309 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 29.45s ======</pre>
