From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubefwd: 1.25.17 -> 1.25.18
Date: Fri, 30 Oct 2026 06:10:38 +0000
Message-ID: <580392.c6516264594@nixpkgs.nixlore.dev>
In-Reply-To: <580392@nixpkgs.nixlore.dev>
References: <580392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580392#issuecomment-6516264594
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580392`
Commit: [`7131ee2f892f588d87d90a5a80f1e53f259c133f`](https://github.com/NixOS/nixpkgs/commit/7131ee2f892f588d87d90a5a80f1e53f259c133f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7131ee2f892f588d87d90a5a80f1e53f259c133f..pull/580392/head))
Merge: [`f6fd4eef4b6d3dcb168ee7149c195af0da694344`](https://github.com/NixOS/nixpkgs/commit/f6fd4eef4b6d3dcb168ee7149c195af0da694344)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011754044/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zryaxk1b6z44n7hlbcvxkx8g5w9yrv9-kubefwd-1.25.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3axwqs1rjs9mzf2avsla0hkc16nm1r4h-kubefwd-1.25.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yzkn41ik6vy3k4imy1p1b1dm4kqqp1ra-kubefwd-1.25.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubefwd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubefwd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubefwd
