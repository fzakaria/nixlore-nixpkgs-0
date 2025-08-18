From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.jax[lib]: 0.6.2 -> 0.7.1
Date: Mon, 18 Aug 2025 13:55:58 +0000
Message-ID: <427588.c3197050429@nixpkgs.nixlore.dev>
In-Reply-To: <427588@nixpkgs.nixlore.dev>
References: <427588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427588#issuecomment-3197050429
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427588 --package python3Packages.jax`
Commit: `8d3370fd592c28c25e4d783ca7d88dc5351ed996`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python3Packages.jax
- python3Packages.jax.dist (python3Packages.jax.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python3Packages.jax
- python3Packages.jax.dist (python3Packages.jax.dist.dist)

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python3Packages.jax
- python3Packages.jax.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python3Packages.jax
- python3Packages.jax.dist (python3Packages.jax.dist.dist)

---

Error logs: `aarch64-darwin`

python3Packages.jax
<pre>       [ 0.32755727 , -0.16292901 ,  0.36086023 ],
       [-0.89855    , -0.9306742  ,  0.30420253 ],
       [ 0.4700789  ,  0.72444236 , -0.040413253]], dtype=float32)
FAILED tests/linalg_test.py::ScipyLinalgTest::testSolveTriangular9 - AssertionError:
Not equal to tolerance rtol=0.0001, atol=1e-06

Mismatched elements: 160 / 160 (100%)
Max absolute difference among violations: 9.270169
Max relative difference among violations: 476.554
 ACTUAL: array([[[0.5993011  , 0.1481528  , 4.0326166  , 0.59425926 ,
         0.15692338 , 0.30325112 , 3.796802   , 0.1714465  ,
         1.2916036  , 1.0908637  ],...
 DESIRED: array([[[-0.08125915 , -0.25842887 , -0.008479829, -0.15118487 ,
         -0.28587827 , -0.47274005 , -0.23783009 , -0.37468398 ,
          0.00729001 , -0.16181852 ],...
FAILED tests/linalg_test.py::LaxLinalgTest::testEigh3 - AssertionError: np.float32(14.160136) not less than or equal to np.float32(0.013507687)
FAILED tests/linalg_test.py::LaxLinalgTest::testEigh5 - AssertionError: np.float32(7.058923) not less than or equal to np.float32(0.0075361016)
FAILED tests/linalg_test.py::LaxLinalgTest::testEigh7 - AssertionError: np.float32(9.275328) not less than or equal to np.float32(0.009189508)
FAILED tests/svd_test.py::SvdTest::testSvdWithOnRankDeficientInputZeroColumns1 - RuntimeWarning: overflow encountered in dot
========= 75 failed, 29265 passed, 19362 skipped in 1418.60s (0:23:38) =========</pre>
