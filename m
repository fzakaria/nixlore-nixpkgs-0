From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: 2026-08-16 -> 2026-10-20
Date: Fri, 23 Oct 2026 04:51:35 +0000
Message-ID: <557527.c6357665446@nixpkgs.nixlore.dev>
In-Reply-To: <557527@nixpkgs.nixlore.dev>
References: <557527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557527#issuecomment-6357665446
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557527`
Commit: [`55e4c0f85b44255ac46d2e690ff750ac40502ef8`](https://github.com/NixOS/nixpkgs/commit/55e4c0f85b44255ac46d2e690ff750ac40502ef8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55e4c0f85b44255ac46d2e690ff750ac40502ef8..pull/557527/head))
Merge: [`007e1f39829cd58b0b117edcd2d32335f3cac355`](https://github.com/NixOS/nixpkgs/commit/007e1f39829cd58b0b117edcd2d32335f3cac355)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39902174533/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/25xqxkipyiyw41qjxaln50l0ybm7hb2z-oh-my-zsh-2026-10-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iq9v0i8narrm09dpiyqivs7ldqbqic7h-oh-my-zsh-2026-10-20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dis8ib6zcbkw1hqvpiig4rwwcikgvkpb-oh-my-zsh-2026-10-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oh-my-zsh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oh-my-zsh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oh-my-zsh
