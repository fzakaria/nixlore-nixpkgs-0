From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 1.7.8 -> 2.0.0
Date: Tue, 29 Jul 2025 10:08:51 +0000
Message-ID: <429227.c3131716735@nixpkgs.nixlore.dev>
In-Reply-To: <429227@nixpkgs.nixlore.dev>
References: <429227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429227#issuecomment-3131716735
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429227`
Commit: [`ccfd7dc2930d62c599e4ea02e8f3f2196d92674c`](https://github.com/NixOS/nixpkgs/commit/ccfd7dc2930d62c599e4ea02e8f3f2196d92674c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccfd7dc2930d62c599e4ea02e8f3f2196d92674c..pull/429227/head))
Merge: [`71c9a5ac87ebf3ea5f1c9cf0b7e96046102c7ace`](https://github.com/NixOS/nixpkgs/commit/71c9a5ac87ebf3ea5f1c9cf0b7e96046102c7ace)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16583610625

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429227-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hbiil9r9vzy8dmz6pzvc9638ffmj75np-privatebin-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429227-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rghv3hqvmngz8pl48hm0ksglnwv0vxxx-privatebin-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429227-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vc1p725giahnhh6vwf9rhx8v1rwfh4ri-privatebin-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- privatebin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- privatebin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- privatebin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- privatebin
