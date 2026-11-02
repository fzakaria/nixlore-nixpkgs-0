From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytapo: 3.4.19 -> 3.4.31
Date: Mon, 02 Nov 2026 09:58:57 +0000
Message-ID: <567927.c6574255735@nixpkgs.nixlore.dev>
In-Reply-To: <567927@nixpkgs.nixlore.dev>
References: <567927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567927#issuecomment-6574255735
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 567927`
Commit: [`7a92807eecd5c52cc9c90a25b762c9399fc0fc58`](https://github.com/NixOS/nixpkgs/commit/7a92807eecd5c52cc9c90a25b762c9399fc0fc58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a92807eecd5c52cc9c90a25b762c9399fc0fc58..pull/567927/head))
Merge: [`d93a5c6cb8c8b5a06e37a1d11815bfed5d263eeb`](https://github.com/NixOS/nixpkgs/commit/d93a5c6cb8c8b5a06e37a1d11815bfed5d263eeb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41424087720/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/br94dsiz3xjfj5y5kvn08afxs563lnjr-python3.14-pytapo-3.4.30-dist \
  /nix/store/anr081060n03m8w9jzjgsma5v9bys9h4-python3.14-pytapo-3.4.30 \
  /nix/store/0hmwz186qb9qsck0rbk8rzqgm1kb6hgg-python3.13-pytapo-3.4.30 \
  /nix/store/cacbxwfc4f6w6gxidm0ln19rhxqma9p4-python3.13-pytapo-3.4.30-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pd3xym2vcirimhhwax2yb7g4pmv5vzv3-python3.13-pytapo-3.4.30-dist \
  /nix/store/51dwl6sdmkgyjn110hfddr6m573bsnh7-python3.14-pytapo-3.4.30-dist \
  /nix/store/frr1lzxwgq3pgkh7xsi8z7nrg742yhf0-python3.13-pytapo-3.4.30 \
  /nix/store/jjk48f5h3nmf60m9rsy10vala8libz9n-python3.14-pytapo-3.4.30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iwv3w4n8z2a5yjg1wg8b9506d74mnpwq-python3.14-pytapo-3.4.30-dist \
  /nix/store/lvy9hz23627rvqpr3b3vg07bl0y1l3jz-python3.13-pytapo-3.4.30-dist \
  /nix/store/xr6pf05nh2kcmn42hdya9pqz58ps9plw-python3.13-pytapo-3.4.30 \
  /nix/store/q4a2l6qxm8gw6y0kz67s9f0cm72w0pf5-python3.14-pytapo-3.4.30
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pytapo
- python314Packages.pytapo

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pytapo
- python314Packages.pytapo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pytapo
- python314Packages.pytapo
