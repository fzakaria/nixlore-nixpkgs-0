From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: unpin buildGo125Module
Date: Tue, 01 Sep 2026 14:36:25 +0000
Message-ID: <558796.c5495615741@nixpkgs.nixlore.dev>
In-Reply-To: <558796@nixpkgs.nixlore.dev>
References: <558796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558796#issuecomment-5495615741
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a1e5b62`](https://github.com/Defelo/nixpkgs-review-gha/commit/a1e5b62a95c39b1ba833852cb3cc9aa25542e7d3))

Command: `nixpkgs-review pr 558796`
Commit: [`12c0b0728043437242d05bcb7b8cf4485bfb881d`](https://github.com/NixOS/nixpkgs/commit/12c0b0728043437242d05bcb7b8cf4485bfb881d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12c0b0728043437242d05bcb7b8cf4485bfb881d..pull/558796/head))
Merge: [`b4f25525c629bab8cd4c67691a35e7cb2bbb946c`](https://github.com/NixOS/nixpkgs/commit/b4f25525c629bab8cd4c67691a35e7cb2bbb946c)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33519975889/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pmgrmd4xh6w2s671arji0xn0kcx21xi7-sigsum-0.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qmwbr19scwb7q307cvj88w7mvkl358j8-sigsum-0.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s72af6mqfwv0l9xpnf0m8swcz9qymn71-sigsum-0.14.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sigsum

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sigsum

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sigsum
