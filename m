From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lk-jwt-service: 0.8.0 -> 0.9.0
Date: Tue, 13 Oct 2026 14:41:13 +0000
Message-ID: <573608.c6148122542@nixpkgs.nixlore.dev>
In-Reply-To: <573608@nixpkgs.nixlore.dev>
References: <573608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573608#issuecomment-6148122542
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 573608 --tests`
Commit: [`3bc241a1566f526952f042a9ab02f26c7121fe6b`](https://github.com/NixOS/nixpkgs/commit/3bc241a1566f526952f042a9ab02f26c7121fe6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bc241a1566f526952f042a9ab02f26c7121fe6b..pull/573608/head))
Merge: [`a2b11abdb2b7e5bfc278ea154183b9227aa1e355`](https://github.com/NixOS/nixpkgs/commit/a2b11abdb2b7e5bfc278ea154183b9227aa1e355)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/38413582235/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/cvha2rz3p2a1n0v8a5k3l397nvfcw4r5-lk-jwt-service-0.9.0 \
  /nix/store/y8961w5684ggfip62jm3qkjl35ncxss0-vm-test-run-lk-jwt-service
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/l1cr697xvzlbvwln7czisr0p1d5ymhw7-lk-jwt-service-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/4974cgk5x0vfwn4bzmr968k1n8rijkmp-lk-jwt-service-0.9.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- lk-jwt-service.tests
:white_check_mark: 1 package built:

- lk-jwt-service

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- lk-jwt-service
:grey_question: 1 package not supported on this runner:

- lk-jwt-service.tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- lk-jwt-service
:grey_question: 1 package not supported on this runner:

- lk-jwt-service.tests
