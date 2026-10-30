From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.29.3 -> 1.30.5
Date: Fri, 30 Oct 2026 14:58:27 +0000
Message-ID: <575144.c6525839884@nixpkgs.nixlore.dev>
In-Reply-To: <575144@nixpkgs.nixlore.dev>
References: <575144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575144#issuecomment-6525839884
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575144`
Commit: [`ac0bf59d2285ff83cdf39ed0ee6dc4612ea81df4`](https://github.com/NixOS/nixpkgs/commit/ac0bf59d2285ff83cdf39ed0ee6dc4612ea81df4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac0bf59d2285ff83cdf39ed0ee6dc4612ea81df4..pull/575144/head))
Merge: [`80a219698783ecc46615e5f26fc79e9ac4ccf0ec`](https://github.com/NixOS/nixpkgs/commit/80a219698783ecc46615e5f26fc79e9ac4ccf0ec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41075775739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dwy9jzd8704h2malmm4g3bnb4rhljvqn-podman-desktop-1.30.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4cj8fqwyqzvqq31ic42fwgn1vjp3970n-podman-desktop-1.30.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- podman-desktop
