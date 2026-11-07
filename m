From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lk-jwt-service: add missing system dependencies
Date: Sat, 07 Nov 2026 18:00:57 +0000
Message-ID: <584539.c6711030099@nixpkgs.nixlore.dev>
In-Reply-To: <584539@nixpkgs.nixlore.dev>
References: <584539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584539#issuecomment-6711030099
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 584539 --tests`
Commit: [`1e2890622311f0dac0b4772cc80cc8a14de5cc76`](https://github.com/NixOS/nixpkgs/commit/1e2890622311f0dac0b4772cc80cc8a14de5cc76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e2890622311f0dac0b4772cc80cc8a14de5cc76..pull/584539/head))
Merge: [`894b5d9bd9d12678c2f0485b5db139013c10369e`](https://github.com/NixOS/nixpkgs/commit/894b5d9bd9d12678c2f0485b5db139013c10369e)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/42398569801/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/5carbn1vl5v3ij5m5l7ggka90lxr0zv5-vm-test-run-lk-jwt-service \
  /nix/store/mmawhvvgncc6pzzhf0kmx6hrzs9h0qrn-lk-jwt-service-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/2bn99nl3scgpsi12lzd29hazaw43lkci-lk-jwt-service-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/dyzr9vlfpsza8h5m1b6jmh7k8ras8ay2-lk-jwt-service-0.9.0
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
