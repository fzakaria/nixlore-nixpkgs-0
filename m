From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: 1.71 -> 1.73
Date: Tue, 03 Nov 2026 10:46:05 +0000
Message-ID: <581208.c6601583925@nixpkgs.nixlore.dev>
In-Reply-To: <581208@nixpkgs.nixlore.dev>
References: <581208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581208#issuecomment-6601583925
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581208`
Commit: [`d3c68dbae79523aa605d57f5005873142d049984`](https://github.com/NixOS/nixpkgs/commit/d3c68dbae79523aa605d57f5005873142d049984) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3c68dbae79523aa605d57f5005873142d049984..pull/581208/head))
Merge: [`7e236763b96f15c94e3f9935440fcfb297220641`](https://github.com/NixOS/nixpkgs/commit/7e236763b96f15c94e3f9935440fcfb297220641)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41620473977/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckjwdn1aij6y1grfj4zn69k6mqfqpc6h-decker-1.72
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cvv3qff81d6qvmniq39x3gm4b4r9xr6w-decker-1.72
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bbivzh2vdsr53x2shjbap6j6c8vfrl4n-decker-1.72
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- decker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- decker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- decker
