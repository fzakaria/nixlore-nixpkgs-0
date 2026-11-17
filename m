From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awkward-cpp: 57 -> 58
Date: Tue, 17 Nov 2026 08:00:16 +0000
Message-ID: <588376.c6942255972@nixpkgs.nixlore.dev>
In-Reply-To: <588376@nixpkgs.nixlore.dev>
References: <588376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588376#issuecomment-6942255972
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588376`
Commit: [`5417f4dd27e2e86684a5bf2ce2d2d9c44694c6a0`](https://github.com/NixOS/nixpkgs/commit/5417f4dd27e2e86684a5bf2ce2d2d9c44694c6a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5417f4dd27e2e86684a5bf2ce2d2d9c44694c6a0..pull/588376/head))
Merge: [`8d9bc48e1878dccf7c44df543702e0eb7dbba2a4`](https://github.com/NixOS/nixpkgs/commit/8d9bc48e1878dccf7c44df543702e0eb7dbba2a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44031069125/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xb4h2czzw5r27xipj7jcm8x85a1y7hr-python3.14-awkward-cpp-58 \
  /nix/store/bfksc7fb618wr32x6qf3dqb65gni7fzs-python3.14-awkward-cpp-58-dist \
  /nix/store/k5n3wxjqf039nywg5v0kpwh1k3d4csyl-python3.13-awkward-cpp-58 \
  /nix/store/6wd268x0jyyr1y39q4ma6y38i0a0dkrf-python3.13-awkward-cpp-58-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xlvvd9v3w4v9hd77j7r6y43winc3pidw-python3.13-awkward-cpp-58 \
  /nix/store/vdbiprvwzvs5f4bbc25rmbppq2c76mac-python3.13-awkward-cpp-58-dist \
  /nix/store/prcxj7jnwzfdg2vwm6jhw52r81c6cqnr-python3.14-awkward-cpp-58-dist \
  /nix/store/79brc0br7ylnrdsjwiyiya67nvy9sycx-python3.14-awkward-cpp-58
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69dwqjn93g6dmwnini8q2zx50x60a0lg-python3.14-awkward-cpp-58 \
  /nix/store/gphk3dxnnlhkbdghhk8awpa207dhbm8w-python3.13-awkward-cpp-58 \
  /nix/store/8ah85d0jaw47mk2cxxrkjsbm2z8jq1d2-python3.14-awkward-cpp-58-dist \
  /nix/store/36i0qbrdjjc5ibgaqvikfr6aj3zrbb8f-python3.13-awkward-cpp-58-dist
```
---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python313Packages.awkward
- python313Packages.correctionlib
- python313Packages.awkward-pandas
- python313Packages.mplhep
- python313Packages.uproot
- python313Packages.vector
- python313Packages.fastjet
- python313Packages.coffea
- python314Packages.awkward-pandas
- python314Packages.correctionlib
- python314Packages.awkward
- python314Packages.mplhep
- python314Packages.uproot
- python314Packages.vector
- python314Packages.fastjet
- python314Packages.coffea

  :white_check_mark: 2 packages built:

- python313Packages.awkward-cpp
- python314Packages.awkward-cpp

---
### `aarch64-linux`

  :x: 16 packages failed to build:

- python313Packages.awkward
- python313Packages.correctionlib
- python313Packages.awkward-pandas
- python313Packages.mplhep
- python313Packages.uproot
- python313Packages.vector
- python313Packages.coffea
- python313Packages.fastjet
- python314Packages.awkward-pandas
- python314Packages.awkward
- python314Packages.correctionlib
- python314Packages.mplhep
- python314Packages.uproot
- python314Packages.vector
- python314Packages.coffea
- python314Packages.fastjet

  :white_check_mark: 2 packages built:

- python313Packages.awkward-cpp
- python314Packages.awkward-cpp

---
### `aarch64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- python313Packages.awkward
- python313Packages.awkward-pandas
- python313Packages.coffea
- python313Packages.correctionlib
- python313Packages.fastjet
- python313Packages.mplhep
- python313Packages.uproot
- python313Packages.vector
- python314Packages.awkward
- python314Packages.awkward-pandas
- python314Packages.coffea
- python314Packages.correctionlib
- python314Packages.fastjet
- python314Packages.mplhep
- python314Packages.uproot
- python314Packages.vector

  :white_check_mark: 2 packages built:

- python313Packages.awkward-cpp
- python314Packages.awkward-cpp
