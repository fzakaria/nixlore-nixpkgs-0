From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls_0_16: 0.16.0 -> 0.16.1
Date: Sun, 18 Oct 2026 20:35:37 +0000
Message-ID: <575740.c6254837945@nixpkgs.nixlore.dev>
In-Reply-To: <575740@nixpkgs.nixlore.dev>
References: <575740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575740#issuecomment-6254837945
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9d6f106`](https://github.com/Defelo/nixpkgs-review-gha/commit/9d6f106d4d71055be36c9a54bcb9e326e632a931))

Command: `nixpkgs-review pr 575740 --tests`
Commit: [`ea832b0e2ca6ea17cd5f5e0340862ce214dace8b`](https://github.com/NixOS/nixpkgs/commit/ea832b0e2ca6ea17cd5f5e0340862ce214dace8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea832b0e2ca6ea17cd5f5e0340862ce214dace8b..pull/575740/head))
Merge: [`ae4af77655900dcd95d9a426ed33509b45c33049`](https://github.com/NixOS/nixpkgs/commit/ae4af77655900dcd95d9a426ed33509b45c33049)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39163374053/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lxja48xnkrgyd5lsxlvqjci82mjz7if4-zls-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dbqhbwqxr30zkhvd4jalqkq0panh4h42-zls-0.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4v2h5ilw2fl6m5fapcf9qh9y9mby6anh-zls-0.16.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zls (zls_0_16)

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zls (zls_0_16)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zls (zls_0_16)
