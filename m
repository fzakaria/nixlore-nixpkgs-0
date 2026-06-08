From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscf: 2.13.0 -> 2.13.1
Date: Mon, 08 Jun 2026 18:05:24 +0000
Message-ID: <529581.c4651933950@nixpkgs.nixlore.dev>
In-Reply-To: <529581@nixpkgs.nixlore.dev>
References: <529581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529581#issuecomment-4651933950
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529581`
Commit: [`7af7fd6364782802b7e8cb9505dfb3abe61e45c7`](https://github.com/NixOS/nixpkgs/commit/7af7fd6364782802b7e8cb9505dfb3abe61e45c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7af7fd6364782802b7e8cb9505dfb3abe61e45c7..pull/529581/head))
Merge: [`9b00c3694bb4a5d7efd5fe52e1e3b17d57c31da6`](https://github.com/NixOS/nixpkgs/commit/9b00c3694bb4a5d7efd5fe52e1e3b17d57c31da6)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27150573138

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529581-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k1sz9rlc6v48kcicjp7dwsaspx9lbgn4-python3.13-pyscf-2.13.1 \
  /nix/store/v9f09wk9ndijzq1by6cxc9srgvgngmvs-python3.13-pyscf-2.13.1-dist \
  /nix/store/dnwhrhm96bicacda7qfb85q7cia0225q-python3.13-simple-dftd3-1.4.0 \
  /nix/store/ik9pncylkl6hs819b7qhjim8azrrys0i-python3.13-simple-dftd3-1.4.0-dist \
  /nix/store/253q99nbmg149wqrzgmci1gqznx4p4ja-python3.14-pyscf-2.13.1 \
  /nix/store/x5z0qjajmaihnf6imqg6d68q0mq683sx-python3.14-pyscf-2.13.1-dist \
  /nix/store/0hyzp60xdxp2py2w5icigfbp438k4jiy-python3.14-simple-dftd3-1.4.0 \
  /nix/store/dh22w3cf06pkc309kzi0b9lszi87ngf1-python3.14-simple-dftd3-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529581-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/disjw461zlfclnzwi0pxan9jf9gfskbn-python3.13-pyscf-2.13.1 \
  /nix/store/ib2nmbkmxqr5z908iymvr35cwkdvfjqc-python3.13-pyscf-2.13.1-dist \
  /nix/store/g0w8av84cimv7h4k6zl3r73xkmii68m6-python3.14-pyscf-2.13.1 \
  /nix/store/2nl2nx1kxs5lgklv103b616x0q9wim3l-python3.14-pyscf-2.13.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pyscf
- python313Packages.simple-dftd3
- python314Packages.pyscf
- python314Packages.simple-dftd3

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pyscf
- python314Packages.pyscf

---

python313Packages.pyscf
<pre>
pyscf/sgx/grad/test/test_rks.py::KnownValues::test_finite_diff_grad
pyscf/sgx/grad/test/test_uks.py::KnownValues::test_finite_diff_grad
  /nix/build/nix-7035-985770196/source/pyscf/df/df_jk.py:484: LinAlgWarning: An ill-conditioned matrix detected: slice 0 has rcond = 3.491179807108977e-25.
    rho = scipy.linalg.solve(opt.j2c, jaux.T)

pyscf/sgx/grad/test/test_rks.py::KnownValues::test_finite_diff_grad
pyscf/sgx/grad/test/test_uks.py::KnownValues::test_finite_diff_grad
  /nix/build/nix-7035-985770196/source/pyscf/df/df_jk.py:484: LinAlgWarning: An ill-conditioned matrix detected: slice 0 has rcond = 2.114075770363223e-23.
    rho = scipy.linalg.solve(opt.j2c, jaux.T)

pyscf/sgx/grad/test/test_rks.py::KnownValues::test_finite_diff_grad
pyscf/sgx/grad/test/test_uks.py::KnownValues::test_finite_diff_grad
  /nix/build/nix-7035-985770196/source/pyscf/df/df_jk.py:484: LinAlgWarning: An ill-conditioned matrix detected: slice 0 has rcond = 1.1096910901012738e-23.
    rho = scipy.linalg.solve(opt.j2c, jaux.T)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/gw/test/test_gw.py::KnownValues::test_gwac_pade_frozen - AssertionError: np.float64(-0.4129411208312464) != -0.4129411145067107 with...
= 1 failed, 2941 passed, 53 skipped, 383 deselected, 95 warnings in 5966.58s (1:39:26) =</pre>

python314Packages.pyscf
<pre>
pyscf/sgx/grad/test/test_rks.py::KnownValues::test_finite_diff_grad
pyscf/sgx/grad/test/test_uks.py::KnownValues::test_finite_diff_grad
  /nix/build/nix-7035-985770197/source/pyscf/df/df_jk.py:484: LinAlgWarning: An ill-conditioned matrix detected: slice 0 has rcond = 3.491179807108977e-25.
    rho = scipy.linalg.solve(opt.j2c, jaux.T)

pyscf/sgx/grad/test/test_rks.py::KnownValues::test_finite_diff_grad
pyscf/sgx/grad/test/test_uks.py::KnownValues::test_finite_diff_grad
  /nix/build/nix-7035-985770197/source/pyscf/df/df_jk.py:484: LinAlgWarning: An ill-conditioned matrix detected: slice 0 has rcond = 2.114075770363223e-23.
    rho = scipy.linalg.solve(opt.j2c, jaux.T)

pyscf/sgx/grad/test/test_rks.py::KnownValues::test_finite_diff_grad
pyscf/sgx/grad/test/test_uks.py::KnownValues::test_finite_diff_grad
  /nix/build/nix-7035-985770197/source/pyscf/df/df_jk.py:484: LinAlgWarning: An ill-conditioned matrix detected: slice 0 has rcond = 1.1096910901012738e-23.
    rho = scipy.linalg.solve(opt.j2c, jaux.T)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/gw/test/test_gw.py::KnownValues::test_gwac_pade_frozen - AssertionError: np.float64(-0.4129411208312464) != -0.4129411145067107 with...
= 1 failed, 2941 passed, 53 skipped, 383 deselected, 95 warnings in 6075.30s (1:41:15) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.pyscf
- python314Packages.pyscf
