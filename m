From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxpy: 1.6.6 -> 1.7.1
Date: Sat, 19 Jul 2025 14:59:11 +0000
Message-ID: <426679.c3092395305@nixpkgs.nixlore.dev>
In-Reply-To: <426679@nixpkgs.nixlore.dev>
References: <426679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426679#issuecomment-3092395305
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426679`
Commit: `4bbbf496fcff1cc673958dc8c153a63fcf44cd54`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.cvxpy
- python312Packages.cvxpy.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.pepit
- python312Packages.pepit.dist
- python312Packages.qutip
- python312Packages.qutip.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.cvxpy
- python313Packages.cvxpy.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.pepit
- python313Packages.pepit.dist
- python313Packages.qutip
- python313Packages.qutip.dist

---

Error logs: `x86_64-linux`

python312Packages.cvxpy
<pre>
cvxpy/tests/test_python_backends.py::TestSciPyBackend::test_tensor_view_add_dicts
  /build/source/cvxpy/tests/test_python_backends.py:2540: SparseEfficiencyWarning: Comparing two sparse matrices using == is inefficient. Try using != instead.
    assert view.add_dicts({"a": {"c": one}}, {"a": {"c": one}}) == {"a": {"c": two}}

cvxpy/tests/test_valinvec2mixedint.py: 27 warnings
  /build/source/cvxpy/expressions/expression.py:498: FutureWarning:
      You didn't specify the order of the flatten expression. The default order
      used in CVXPY is Fortran ('F') order. This default will change to match NumPy's
      default order ('C') in a future version of CVXPY.
      To suppress this warning, please specify the order explicitly.

    warnings.warn(flatten_order_warning, FutureWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED cvxpy/tests/test_constant_atoms.py::test_constant_atoms[atom_info8-Minimize] - AssertionError: assert -1e-07 <= ((np.float64(60.25659799490541) - np.float64(60.256610769563)) / (1 + np.float64(60.256610769563)))
 +  where np.float64(60.256610769563) = <ufunc 'absolute'>(np.float64(60.256610769563))
 +    where <ufunc 'absolute'> = np.abs
= 1 failed, 1271 passed, 350 skipped, 8 deselected, 1067 warnings in 387.90s (0:06:27) =</pre>

python313Packages.cvxpy
<pre>
cvxpy/tests/test_python_backends.py::TestSciPyBackend::test_tensor_view_add_dicts
  /build/source/cvxpy/tests/test_python_backends.py:2540: SparseEfficiencyWarning: Comparing two sparse matrices using == is inefficient. Try using != instead.
    assert view.add_dicts({"a": {"c": one}}, {"a": {"c": one}}) == {"a": {"c": two}}

cvxpy/tests/test_valinvec2mixedint.py: 27 warnings
  /build/source/cvxpy/expressions/expression.py:498: FutureWarning:
      You didn't specify the order of the flatten expression. The default order
      used in CVXPY is Fortran ('F') order. This default will change to match NumPy's
      default order ('C') in a future version of CVXPY.
      To suppress this warning, please specify the order explicitly.

    warnings.warn(flatten_order_warning, FutureWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED cvxpy/tests/test_constant_atoms.py::test_constant_atoms[atom_info8-Minimize] - AssertionError: assert -1e-07 <= ((np.float64(60.25659799490541) - np.float64(60.256610769563)) / (1 + np.float64(60.256610769563)))
 +  where np.float64(60.256610769563) = <ufunc 'absolute'>(np.float64(60.256610769563))
 +    where <ufunc 'absolute'> = np.abs
= 1 failed, 1271 passed, 350 skipped, 8 deselected, 1069 warnings in 386.54s (0:06:26) =</pre>
