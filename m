From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyinterp: init at 2025.8.1
Date: Thu, 28 Aug 2025 15:03:54 +0000
Message-ID: <437926.c3233873529@nixpkgs.nixlore.dev>
In-Reply-To: <437926@nixpkgs.nixlore.dev>
References: <437926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437926#issuecomment-3233873529
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437926`

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/17299284944

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pyinterp
- python312Packages.pyinterp.dist
- python313Packages.pyinterp
- python313Packages.pyinterp.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.pyinterp
- python312Packages.pyinterp.dist
- python313Packages.pyinterp
- python313Packages.pyinterp.dist

---

Error logs: `aarch64-linux`

python312Packages.pyinterp
<pre>
        calculated = core.quadrivariate_float64(grid,
                                                mx.ravel(),
                                                my.ravel(),
                                                mz.ravel(),
                                                mu.ravel(),
                                                interpolator,
                                                num_threads=0,
                                                bounds_error=True)
>       assert np.all(expected.ravel() == calculated)
E       assert np.False_
E        +  where np.False_ = <function all at 0xfffff3ccf7f0>(array([-0.049...hape=(55000,)) == array([-0.049...hape=(55000,))
E        +    where <function all at 0xfffff3ccf7f0> = np.all
E
E           Use -v to get more diff)

build/lib.linux-aarch64-cpython-312/pyinterp/tests/core/test_quadrivariate.py:70: AssertionError
=========================== short test summary info ============================
FAILED build/lib.linux-aarch64-cpython-312/pyinterp/tests/core/test_quadrivariate.py::test_interpolator - assert np.False_
================ 1 failed, 201 passed, 11 deselected in 53.56s =================</pre>

python313Packages.pyinterp
<pre>
        calculated = core.quadrivariate_float64(grid,
                                                mx.ravel(),
                                                my.ravel(),
                                                mz.ravel(),
                                                mu.ravel(),
                                                interpolator,
                                                num_threads=0,
                                                bounds_error=True)
>       assert np.all(expected.ravel() == calculated)
E       assert np.False_
E        +  where np.False_ = <function all at 0xffffebda37f0>(array([-0.049...hape=(55000,)) == array([-0.049...hape=(55000,))
E        +    where <function all at 0xffffebda37f0> = np.all
E
E           Use -v to get more diff)

build/lib.linux-aarch64-cpython-313/pyinterp/tests/core/test_quadrivariate.py:70: AssertionError
=========================== short test summary info ============================
FAILED build/lib.linux-aarch64-cpython-313/pyinterp/tests/core/test_quadrivariate.py::test_interpolator - assert np.False_
================ 1 failed, 201 passed, 11 deselected in 52.50s =================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pyinterp
- python312Packages.pyinterp.dist
- python313Packages.pyinterp
- python313Packages.pyinterp.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pyinterp
- python312Packages.pyinterp.dist
- python313Packages.pyinterp
- python313Packages.pyinterp.dist
