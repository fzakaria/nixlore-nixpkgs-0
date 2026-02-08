From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscf: 2.12.0 -> 2.12.1
Date: Sun, 08 Feb 2026 02:28:27 +0000
Message-ID: <487868.c3865973300@nixpkgs.nixlore.dev>
In-Reply-To: <487868@nixpkgs.nixlore.dev>
References: <487868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487868#issuecomment-3865973300
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487868`
Commit: [`4e013fb4ab7f4da8912614d7e887ecb0ef3c4e98`](https://github.com/NixOS/nixpkgs/commit/4e013fb4ab7f4da8912614d7e887ecb0ef3c4e98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e013fb4ab7f4da8912614d7e887ecb0ef3c4e98..pull/487868/head))
Merge: [`e6e7abd4a5418f034adcc0441e2e80307a1ad6bf`](https://github.com/NixOS/nixpkgs/commit/e6e7abd4a5418f034adcc0441e2e80307a1ad6bf)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21789472733

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487868-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fjvv2xr2yxcg75dyvqijkq0j09d5b1np-python3.13-pyscf-2.12.1 \
  /nix/store/rmnxjj8rxlrkx7chxg866ag51f23dmhl-python3.13-pyscf-2.12.1-dist \
  /nix/store/x53gxrl3xcrfa6bqgzwbfw418vwy05sr-python3.13-simple-dftd3-1.2.1 \
  /nix/store/1ri4mifm0bnnpz45v1018ac4n2342xgl-python3.13-simple-dftd3-1.2.1-dist \
  /nix/store/d8jpx77zpjn5k2pd57ckhkd66dbjvqjx-python3.14-pyscf-2.12.1 \
  /nix/store/x5fxs2h6v3cb2slyha77nfzv7b3scwbq-python3.14-pyscf-2.12.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487868-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r34cxhb3f7i2a56xibypjczq9wy65gad-python3.13-pyscf-2.12.1 \
  /nix/store/ywrrphrjhqfbda8n1x1rn5bi5lhljd4d-python3.13-pyscf-2.12.1-dist \
  /nix/store/y3qvhnsh6rjkqnhl06bw7w74xmly6pwx-python3.14-pyscf-2.12.1 \
  /nix/store/5zi9mqff86v6a6dij174i777wjmyk0az-python3.14-pyscf-2.12.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.pyscf
- python313Packages.pyscf.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist
- python314Packages.pyscf
- python314Packages.pyscf.dist

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyscf
- python313Packages.pyscf.dist
- python314Packages.pyscf
- python314Packages.pyscf.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.pyscf
- python313Packages.pyscf.dist
- python314Packages.pyscf
- python314Packages.pyscf.dist

---

Error logs: `aarch64-darwin`

python313Packages.pyscf
<pre>
pyscf/pbc/symm/test/test_basis.py::KnownValues::test_C2h_symorb
  /nix/build/nix-9104-3500454004/source/pyscf/pbc/gto/cell.py:1316: UserWarning: Electron number 29 and spin 0 are not consistent in cell

    warnings.warn(&#x27;Electron number %d and spin %d are not consistent &#x27;

pyscf/pbc/tools/test/test_k2gamma.py::KnownValues::test_double_translation_indices
pyscf/pbc/tools/test/test_k2gamma.py::KnownValues::test_k2gamma
  /nix/build/nix-9104-3500454004/source/pyscf/pbc/gto/cell.py:1316: UserWarning: Electron number 3 and spin 0 are not consistent in cell

    warnings.warn(&#x27;Electron number %d and spin %d are not consistent &#x27;

pyscf/pbc/tools/test/test_pbc.py::KnownValues::test_coulG_ws
  /nix/build/nix-9104-3500454004/source/pyscf/pbc/tools/pbc.py:295: UserWarning: cell.gs is deprecated.  It is replaced by cell.mesh,the number of PWs (=2*gs+1) along each direction.
    warnings.warn(&#x27;cell.gs is deprecated.  It is replaced by cell.mesh,&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/lib/dft/test/test_sparse_dot.py::KnownValues::test_dot_aow_ao_sparse - AssertionError: np.float64(5.686866711302065e-25) != 0 within 24 places (np...
= 1 failed, 2856 passed, 53 skipped, 370 deselected, 281 warnings in 2926.76s (0:48:46) =</pre>

python314Packages.pyscf
<pre>
pyscf/pbc/symm/test/test_basis.py::KnownValues::test_C2h_symorb
  /nix/build/nix-9104-3500454005/source/pyscf/pbc/gto/cell.py:1316: UserWarning: Electron number 29 and spin 0 are not consistent in cell

    warnings.warn(&#x27;Electron number %d and spin %d are not consistent &#x27;

pyscf/pbc/tools/test/test_k2gamma.py::KnownValues::test_double_translation_indices
pyscf/pbc/tools/test/test_k2gamma.py::KnownValues::test_k2gamma
  /nix/build/nix-9104-3500454005/source/pyscf/pbc/gto/cell.py:1316: UserWarning: Electron number 3 and spin 0 are not consistent in cell

    warnings.warn(&#x27;Electron number %d and spin %d are not consistent &#x27;

pyscf/pbc/tools/test/test_pbc.py::KnownValues::test_coulG_ws
  /nix/build/nix-9104-3500454005/source/pyscf/pbc/tools/pbc.py:295: UserWarning: cell.gs is deprecated.  It is replaced by cell.mesh,the number of PWs (=2*gs+1) along each direction.
    warnings.warn(&#x27;cell.gs is deprecated.  It is replaced by cell.mesh,&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/lib/dft/test/test_sparse_dot.py::KnownValues::test_dot_aow_ao_sparse - AssertionError: np.float64(5.686866711302065e-25) != 0 within 24 places (np...
= 1 failed, 2856 passed, 53 skipped, 370 deselected, 281 warnings in 3008.11s (0:50:08) =</pre>
