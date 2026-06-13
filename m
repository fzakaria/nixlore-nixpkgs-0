From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] go-httpbin: 2.23.0 -> 2.23.1
Date: Sat, 13 Jun 2026 13:25:14 +0000
Message-ID: <531360.c4698649827@nixpkgs.nixlore.dev>
In-Reply-To: <531360@nixpkgs.nixlore.dev>
References: <531360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531360#issuecomment-4698649827
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`feda3ef`](https://github.com/Defelo/nixpkgs-review-gha/commit/feda3ef36fd99c4a0055d697fb32bb0565b852cd))

Command: `nixpkgs-review pr 531360 -a go-httpbin.tests`
Commit: [`e565b3c855a6d000c3e3eeafd61688cc1eba17d3`](https://github.com/NixOS/nixpkgs/commit/e565b3c855a6d000c3e3eeafd61688cc1eba17d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e565b3c855a6d000c3e3eeafd61688cc1eba17d3..pull/531360/head))
Merge: [`99fc967ba4a420d7c99ed614c60d1c025c4d6cba`](https://github.com/NixOS/nixpkgs/commit/99fc967ba4a420d7c99ed614c60d1c025c4d6cba)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27467913434/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2dlw7r6i7h4a5gv1lya27m13m4k0gxwv-vm-test-run-go-httpbin \
  /nix/store/x3ibwsjx1vsb071zzq2sy5ai0sanl6f4-go-httpbin-2.23.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rdrannwwzzx1v2dx186fmyn0yfv221vi-go-httpbin-2.23.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a5qycd79qk8vrqx5pwhnnb5w8ypxdrhn-go-httpbin-2.23.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- go-httpbin
- go-httpbin.tests.go-httpbin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- go-httpbin
:grey_question: 1 package not supported on this runner:

- go-httpbin.tests.go-httpbin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- go-httpbin
:grey_question: 1 package not supported on this runner:

- go-httpbin.tests.go-httpbin
