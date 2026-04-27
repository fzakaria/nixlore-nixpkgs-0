From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.equinox: disable flaky test
Date: Mon, 27 Apr 2026 07:33:59 +0000
Message-ID: <513784.c4325070318@nixpkgs.nixlore.dev>
In-Reply-To: <513784@nixpkgs.nixlore.dev>
References: <513784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513784#issuecomment-4325070318
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513784`
Commit: `6c7cf945c15067e2608c1846d9ea701ca326a3a0`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.bambi
- python313Packages.bambi.dist
- python314Packages.lineax
- python314Packages.lineax.dist
- python314Packages.optimistix
- python314Packages.optimistix.dist

  :white_check_mark: 28 packages built:

- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python314Packages.equinox
- python314Packages.equinox.dist
- python314Packages.flowmc
- python314Packages.flowmc.dist
- python314Packages.paramax
- python314Packages.paramax.dist

---

Error logs: `x86_64-linux`

python314Packages.lineax
<pre>E                       equinox.EquinoxRuntimeError: A form of iterative breakdown has occured in a linear solve. Try using a different solver for this problem or increase `restart` if using GMRES.
E
E                       -------------------
E
E                       An error occurred during the runtime of your JAX program.
E
E                       1) Setting the environment variable `EQX_ON_ERROR=breakpoint` is usually the most useful
E                       way to debug such errors. This can be interacted with using most of the usual commands
E                       for the Python debugger: `u` and `d` to move up and down frames, the name of a variable
E                       to print its value, etc.
E
E                       2) You may also like to try setting `JAX_DISABLE_JIT=1`. This will mean that you can
E                       (mostly) inspect the state of your program as if it was normal Python.
E
E                       3) See `https://docs.kidger.site/equinox/api/debug/` for more suggestions.

tests/test_vmap_jvp.py:129: EquinoxRuntimeError
=========================== short test summary info ============================
FAILED tests/test_vmap_jvp.py::test_vmap_jvp[float64-construct_matrix-False-make_jac_operator-solver13-tags13-False] - EquinoxRuntimeError: Above is the stack outside of JIT. Below is the stack ...
================== 1 failed, 335 passed in 348.25s (0:05:48) ===================</pre>
