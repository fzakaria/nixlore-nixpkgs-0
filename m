From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lk-jwt-service: 0.4.4 -> 0.8.0
Date: Thu, 08 Oct 2026 15:33:57 +0000
Message-ID: <569498.c6063409121@nixpkgs.nixlore.dev>
In-Reply-To: <569498@nixpkgs.nixlore.dev>
References: <569498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569498#issuecomment-6063409121
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 569498 --tests`
Commit: [`3f94d0bbdb83a3f7179181c5363a03bc105668c0`](https://github.com/NixOS/nixpkgs/commit/3f94d0bbdb83a3f7179181c5363a03bc105668c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f94d0bbdb83a3f7179181c5363a03bc105668c0..pull/569498/head))
Merge: [`a719dd0152d538a709c2f5423bd0ab3067625106`](https://github.com/NixOS/nixpkgs/commit/a719dd0152d538a709c2f5423bd0ab3067625106)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/37799818249/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/1bqcg5w0v1k8r2iwxcpr0gy0dm6294db-source-salted-a6gpijb6glds \
  /nix/store/dbg9gvpgiak2qfpz9f6vshc7zsgklx57-lk-jwt-service-0.8.0 \
  /nix/store/dy9rijg961rq3p6rx41qr8gnz7h24zhd-nixpkgs-manual-26.11 \
  /nix/store/s3in0i8696b3bbrqsk8sq4ricrwfyz1z-vm-test-run-lk-jwt-service
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/g0fbp1jvj34in1fa0m66841qjjnirs2d-lk-jwt-service-0.8.0 \
  /nix/store/r6dx4fjx1lcblhlbrxrq9c5kr0xdcldw-nixpkgs-manual-26.11 \
  /nix/store/nvwfmrirvcni9kl1aqvsfynfrar0wlp5-source-salted-a890w0k79q0q
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/81j2mgdhbv60skcsmyygbwj2b4l6bzd6-nixpkgs-manual-26.11 \
  /nix/store/imn8jxwvh3djgzw6mj4g3dyyvl5i3vz5-lk-jwt-service-0.8.0 \
  /nix/store/j0d9bmi21gay71xz3rcfkylbm9xybj7n-source-salted-bzzlnxjjxch9
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 tests built:

- lk-jwt-service.tests
- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- lk-jwt-service
- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- lk-jwt-service
- nixpkgs-manual
:grey_question: 1 package not supported on this runner:

- lk-jwt-service.tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 2 packages built:

- lk-jwt-service
- nixpkgs-manual
:grey_question: 1 package not supported on this runner:

- lk-jwt-service.tests
