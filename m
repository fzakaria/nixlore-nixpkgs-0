From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace-bridge: 1.7.0 -> 1.8.2
Date: Fri, 30 Oct 2026 12:20:27 +0000
Message-ID: <578790.c6522705344@nixpkgs.nixlore.dev>
In-Reply-To: <578790@nixpkgs.nixlore.dev>
References: <578790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578790#issuecomment-6522705344
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578790`
Commit: [`e5dc7b29463d91a3a6441160a0d892c73199eb41`](https://github.com/NixOS/nixpkgs/commit/e5dc7b29463d91a3a6441160a0d892c73199eb41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5dc7b29463d91a3a6441160a0d892c73199eb41..pull/578790/head))
Merge: [`7dc5e2164e2e6edcbf07e820a53f6620f20a41a8`](https://github.com/NixOS/nixpkgs/commit/7dc5e2164e2e6edcbf07e820a53f6620f20a41a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41053081712/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cydgbz3yrhibap44wfrd0zdir1xlmlmc-carapace-bridge-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hnk1pdqbncw29k8wz4mk7s10y4jqxmz8-carapace-bridge-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfsh8vhs0j6dycmahwkpvkd2gacbg88b-carapace-bridge-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- carapace-bridge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- carapace-bridge

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- carapace-bridge
