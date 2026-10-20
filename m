From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-spr: init at 0-unstable-2026-07-28
Date: Tue, 20 Oct 2026 23:57:52 +0000
Message-ID: <495420.c6304510735@nixpkgs.nixlore.dev>
In-Reply-To: <495420@nixpkgs.nixlore.dev>
References: <495420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495420#issuecomment-6304510735
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 495420`
Commit: [`6c6569436ead6d9d867c73832bb81ae74ccb2414`](https://github.com/NixOS/nixpkgs/commit/6c6569436ead6d9d867c73832bb81ae74ccb2414) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c6569436ead6d9d867c73832bb81ae74ccb2414..pull/495420/head))
Merge: [`d2f33722cb0e04581928cd2620e927ed3e2206af`](https://github.com/NixOS/nixpkgs/commit/d2f33722cb0e04581928cd2620e927ed3e2206af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39517221550/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4film1pfc9w8a5vawv133dvy7n8y5rz-jj-spr-0-unstable-2026-07-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0zb2bplysqk960nkk3c9k1mn8i8ijx5-jj-spr-0-unstable-2026-07-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vmplgkxyid6aszbr9iix97sk90hk2n0i-jj-spr-0-unstable-2026-07-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jj-spr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jj-spr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jj-spr
