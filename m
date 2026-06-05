From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exa-py: 2.12.0-unstable-2026-04-15 -> 2.13.1-unstable-2026-06-03
Date: Fri, 05 Jun 2026 23:37:13 +0000
Message-ID: <528620.c4636400907@nixpkgs.nixlore.dev>
In-Reply-To: <528620@nixpkgs.nixlore.dev>
References: <528620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528620#issuecomment-4636400907
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528620`
Commit: [`d6ced4c232dcaa9ffafc64a4bafff06dd5c8ae3e`](https://github.com/NixOS/nixpkgs/commit/d6ced4c232dcaa9ffafc64a4bafff06dd5c8ae3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6ced4c232dcaa9ffafc64a4bafff06dd5c8ae3e..pull/528620/head))
Merge: [`2c0bf0fa88481ecd118b1dd07dee5c2a430250e0`](https://github.com/NixOS/nixpkgs/commit/2c0bf0fa88481ecd118b1dd07dee5c2a430250e0)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27045536950

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528620-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4pbyq9ccgy468c57zk5ms7vma6lmpi3j-python3.13-exa-py-2.13.1-unstable-2026-06-03 \
  /nix/store/84vy3dqd0ckjadnafd8gq57vqyxnilq6-python3.13-exa-py-2.13.1-unstable-2026-06-03-dist \
  /nix/store/ywk6sq2zj33yng3k09fpvifqvygmbvbm-python3.14-exa-py-2.13.1-unstable-2026-06-03 \
  /nix/store/a5wxdcyf4psgkqv0gks2l4hyy1xngks6-python3.14-exa-py-2.13.1-unstable-2026-06-03-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528620-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/k038gm4k4h9y2399jk0iz06xcsgfhc0b-python3.13-exa-py-2.13.1-unstable-2026-06-03 \
  /nix/store/i0hqnq1fbcd8zdgg5csqqdxc9m07wm4x-python3.13-exa-py-2.13.1-unstable-2026-06-03-dist \
  /nix/store/8klmcdnj869g0g5836dv2n2qwkcqdbzq-python3.14-exa-py-2.13.1-unstable-2026-06-03 \
  /nix/store/7gvkmacz0dk7n65w6k8mdq1xnqkdbmbd-python3.14-exa-py-2.13.1-unstable-2026-06-03-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528620-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4kmpl31xns681w142465prriyqka41j7-python3.13-exa-py-2.13.1-unstable-2026-06-03 \
  /nix/store/m8v531ngcsd65m24x0rc41zmpg1ywisy-python3.13-exa-py-2.13.1-unstable-2026-06-03-dist \
  /nix/store/f6axjrxj713fwvk4dp4ph4kgawqrqyd3-python3.14-exa-py-2.13.1-unstable-2026-06-03 \
  /nix/store/k621f7wrrs8hf6al4vk23pcgw2xfh7ry-python3.14-exa-py-2.13.1-unstable-2026-06-03-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528620-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6sgxwbcayn1b3gcz877jabgz0d681qj9-python3.13-exa-py-2.13.1-unstable-2026-06-03 \
  /nix/store/fbgg1wz4jzxb7mgqi7bs82rzcn12yd0y-python3.13-exa-py-2.13.1-unstable-2026-06-03-dist \
  /nix/store/r6fb158ab2c44q93malqw63grrd0ld5z-python3.14-exa-py-2.13.1-unstable-2026-06-03 \
  /nix/store/5kjp35932l3y549imp1j8gld9a0621pj-python3.14-exa-py-2.13.1-unstable-2026-06-03-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.exa-py
- python313Packages.exa-py.dist
- python314Packages.exa-py
- python314Packages.exa-py.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.exa-py
- python313Packages.exa-py.dist
- python314Packages.exa-py
- python314Packages.exa-py.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.exa-py
- python313Packages.exa-py.dist
- python314Packages.exa-py
- python314Packages.exa-py.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.exa-py
- python313Packages.exa-py.dist
- python314Packages.exa-py
- python314Packages.exa-py.dist
