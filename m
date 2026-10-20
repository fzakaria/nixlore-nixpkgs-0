From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawterm: 0-unstable-2026-10-01 -> 0-unstable-2026-10-12
Date: Tue, 20 Oct 2026 03:35:40 +0000
Message-ID: <575050.c6282730585@nixpkgs.nixlore.dev>
In-Reply-To: <575050@nixpkgs.nixlore.dev>
References: <575050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575050#issuecomment-6282730585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575050`
Commit: [`a4bc8d1e07b7eb984287f96781c435c1fae5fb0f`](https://github.com/NixOS/nixpkgs/commit/a4bc8d1e07b7eb984287f96781c435c1fae5fb0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4bc8d1e07b7eb984287f96781c435c1fae5fb0f..pull/575050/head))
Merge: [`425a935fcb867f45e614ab2e03809cc962d29095`](https://github.com/NixOS/nixpkgs/commit/425a935fcb867f45e614ab2e03809cc962d29095)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39364490926/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xd3fjydm1kldw776v1d98128gf2giv1z-drawterm-0-unstable-2026-10-12 \
  /nix/store/7yi8j2kpj4v0xhlzmmxv7g4vkhdnyl2d-drawterm-0-unstable-2026-10-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qnf2iyav9mgl2grwdcrpbsmvq36ihm8n-drawterm-0-unstable-2026-10-12 \
  /nix/store/7vx7s75ff7hyvrjjskfzm67zqx3z5a1x-drawterm-0-unstable-2026-10-12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89by6x7qmajzgqv7kc3smh804mmamskd-drawterm-0-unstable-2026-10-12
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- drawterm
- drawterm-wayland

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- drawterm
- drawterm-wayland

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drawterm
