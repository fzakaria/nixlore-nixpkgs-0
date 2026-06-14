From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-findutils: 0.8.0 -> 0.9.0
Date: Sun, 14 Jun 2026 00:56:09 +0000
Message-ID: <531509.c4700276093@nixpkgs.nixlore.dev>
In-Reply-To: <531509@nixpkgs.nixlore.dev>
References: <531509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531509#issuecomment-4700276093
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`243c571`](https://github.com/Defelo/nixpkgs-review-gha/commit/243c5714ae0d47b85e0a5b6373e0d497f7912173))

Command: `nixpkgs-review pr 531509`
Commit: [`df0aacb29ea6cfb554a72a2e7c0a07c5dad981d6`](https://github.com/NixOS/nixpkgs/commit/df0aacb29ea6cfb554a72a2e7c0a07c5dad981d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df0aacb29ea6cfb554a72a2e7c0a07c5dad981d6..pull/531509/head))
Merge: [`459691f56e68b1bbe021fae47cccd4c247dfc77f`](https://github.com/NixOS/nixpkgs/commit/459691f56e68b1bbe021fae47cccd4c247dfc77f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27483864649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v5ipd50hqnwm8pdmvzvjmy5cqzag49f2-uutils-findutils-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/05j5j799dwgmg38gii5jrf0va6nqrva2-uutils-findutils-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l6g8x2bw8j5v8vvrvg9y9nd6bhm7f32i-uutils-findutils-0.9.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- uutils-findutils

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- uutils-findutils

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- uutils-findutils
