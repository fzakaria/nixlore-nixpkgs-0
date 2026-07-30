From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librejs-cmd: init at 0-unstable-2026-07-27
Date: Thu, 30 Jul 2026 08:29:55 +0000
Message-ID: <545356.c5128458781@nixpkgs.nixlore.dev>
In-Reply-To: <545356@nixpkgs.nixlore.dev>
References: <545356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545356#issuecomment-5128458781
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 545356`
Commit: [`84ef114ecff01256b2bc2e5c6498fcab42b8c6b5`](https://github.com/NixOS/nixpkgs/commit/84ef114ecff01256b2bc2e5c6498fcab42b8c6b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84ef114ecff01256b2bc2e5c6498fcab42b8c6b5..pull/545356/head))
Merge: [`7efe835be23d7a74f2a8d718d679b54c5b0123c1`](https://github.com/NixOS/nixpkgs/commit/7efe835be23d7a74f2a8d718d679b54c5b0123c1)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/30526593947/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kdarfhrbkmdqqxl5afjy17lb6g0c17d-librejs-cmd-0-unstable-2026-07-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hcc3v7kwzszjx3lq3bd5jp0wch4m894x-librejs-cmd-0-unstable-2026-07-27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgghk11axynjspbkqjwfspijzp52qysp-librejs-cmd-0-unstable-2026-07-27
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- librejs-cmd

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- librejs-cmd

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- librejs-cmd
