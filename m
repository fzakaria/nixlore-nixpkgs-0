From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nampa: 1.0-unstable-2024-12-18 -> 1.0-unstable-2026-07-10
Date: Sun, 25 Oct 2026 04:49:49 +0000
Message-ID: <543137.c6393608263@nixpkgs.nixlore.dev>
In-Reply-To: <543137@nixpkgs.nixlore.dev>
References: <543137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543137#issuecomment-6393608263
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 543137 --eval local`
Commit: [`fee44eda6956582ba40c264f4913a301e08c66c2`](https://github.com/NixOS/nixpkgs/commit/fee44eda6956582ba40c264f4913a301e08c66c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fee44eda6956582ba40c264f4913a301e08c66c2..pull/543137/head))
Merge: [`527014d9e357ab71694568e19b28bc24971c575b`](https://github.com/NixOS/nixpkgs/commit/527014d9e357ab71694568e19b28bc24971c575b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40162304810/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ns5hkn19l5dlih9aqc1hchcxfp08sw87-python3.14-nampa-1.0-unstable-2026-07-10-dist \
  /nix/store/py9r2z6f25hihaa732k88r12i0mx7ikk-python3.13-nampa-1.0-unstable-2026-07-10-dist \
  /nix/store/p0rab0ik5kgn3fks6qj5xn1pk2222lpi-python3.14-nampa-1.0-unstable-2026-07-10 \
  /nix/store/dc6w54sr0jzryhklyivcflaqjh5s3081-python3.13-nampa-1.0-unstable-2026-07-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bidffgxdyqjanccx7xl98s1hv2frqs96-python3.14-nampa-1.0-unstable-2026-07-10-dist \
  /nix/store/izijd1ibyk1q70syml4bjiga1dcx9vg9-python3.13-nampa-1.0-unstable-2026-07-10 \
  /nix/store/3bfjdw5q84r3p5frvhqi6qp0bdj6p2i2-python3.13-nampa-1.0-unstable-2026-07-10-dist \
  /nix/store/568gr1lsvla2f8i276xhjb14r7r4v7xb-python3.14-nampa-1.0-unstable-2026-07-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vh9754666ly5nj2l1d3j6wsr6q1vqs1b-python3.14-nampa-1.0-unstable-2026-07-10 \
  /nix/store/7np9lmn0v7603qlrjvmsc6md62swjqbc-python3.13-nampa-1.0-unstable-2026-07-10-dist \
  /nix/store/m74b9yjcy8bp179xii89q16x82c0aqng-python3.13-nampa-1.0-unstable-2026-07-10 \
  /nix/store/g7lbs8k4v8wf6hx2xv35n190paxb11bi-python3.14-nampa-1.0-unstable-2026-07-10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nampa
- python314Packages.nampa

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nampa
- python314Packages.nampa

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.nampa
- python314Packages.nampa
