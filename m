From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dmsuite: init at 0.3.0
Date: Tue, 22 Jul 2025 14:10:38 +0000
Message-ID: <426180.c3102922535@nixpkgs.nixlore.dev>
In-Reply-To: <426180@nixpkgs.nixlore.dev>
References: <426180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426180#issuecomment-3102922535
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426180`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16446681868

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.dmsuite
- python312Packages.dmsuite.dist
- python313Packages.dmsuite
- python313Packages.dmsuite.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.dmsuite
- python312Packages.dmsuite.dist
- python313Packages.dmsuite
- python313Packages.dmsuite.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.dmsuite
- python312Packages.dmsuite.dist
- python313Packages.dmsuite
- python313Packages.dmsuite.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.dmsuite
- python312Packages.dmsuite.dist
- python313Packages.dmsuite
- python313Packages.dmsuite.dist

---

Error logs: `aarch64-darwin`

python312Packages.dmsuite
<pre>        nodes = dmat.nodes
        assert np.allclose(nodes[0], dmat.xmin)
        assert np.allclose(nodes[-1], dmat.xmax)
        func = nodes**2
        dfunc = 2 * nodes
        d2func = 2.0
        d1_cheb = dmat.at_order(1) @ func
        d2_cheb = dmat.at_order(2) @ func
        d3_cheb = dmat.at_order(3) @ func
        assert np.allclose(d1_cheb, dfunc)
        assert np.allclose(d2_cheb, d2func)
>       assert np.allclose(d3_cheb, 0.0, atol=1e-6)
E       assert False
E        +  where False = <function allclose at 0x1046a6bb0>(array([-1.27562089e-07, -3.15194484e-08,  3.28873284e-09,  8.14907253e-10,\n       -2.24190444e-10, -3.31965566e-11,  6...9,  4.74392436e-09,\n       -5.41331246e-09,  1.37370080e-08, -8.38190317e-09, -9.08970833e-07,\n       -1.10268593e-06]), 0.0, atol=1e-06)
E        +    where <function allclose at 0x1046a6bb0> = np.allclose

tests/test_polydiff.py:49: AssertionError
=========================== short test summary info ============================
FAILED tests/test_polydiff.py::test_cheb_scaled - assert False
========================= 1 failed, 7 passed in 0.52s ==========================</pre>

python313Packages.dmsuite
<pre>        nodes = dmat.nodes
        assert np.allclose(nodes[0], dmat.xmin)
        assert np.allclose(nodes[-1], dmat.xmax)
        func = nodes**2
        dfunc = 2 * nodes
        d2func = 2.0
        d1_cheb = dmat.at_order(1) @ func
        d2_cheb = dmat.at_order(2) @ func
        d3_cheb = dmat.at_order(3) @ func
        assert np.allclose(d1_cheb, dfunc)
        assert np.allclose(d2_cheb, d2func)
>       assert np.allclose(d3_cheb, 0.0, atol=1e-6)
E       assert False
E        +  where False = <function allclose at 0x102ae87f0>(array([-1.27562089e-07, -3.15194484e-08,  3.28873284e-09,  8.14907253e-10,\n       -2.24190444e-10, -3.31965566e-11,  6...9,  4.74392436e-09,\n       -5.41331246e-09,  1.37370080e-08, -8.38190317e-09, -9.08970833e-07,\n       -1.10268593e-06]), 0.0, atol=1e-06)
E        +    where <function allclose at 0x102ae87f0> = np.allclose

tests/test_polydiff.py:49: AssertionError
=========================== short test summary info ============================
FAILED tests/test_polydiff.py::test_cheb_scaled - assert False
========================= 1 failed, 7 passed in 0.51s ==========================</pre>
