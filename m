From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lk-jwt-service: 0.10.0 -> 0.10.1
Date: Wed, 09 Dec 2026 16:45:32 +0000
Message-ID: <599899.c7558719033@nixpkgs.nixlore.dev>
In-Reply-To: <599899@nixpkgs.nixlore.dev>
References: <599899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599899#issuecomment-7558719033
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 599899 --tests`
Commit: [`b8fab6f138b65886d4bebeaeec1e8f010641e30f`](https://github.com/NixOS/nixpkgs/commit/b8fab6f138b65886d4bebeaeec1e8f010641e30f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8fab6f138b65886d4bebeaeec1e8f010641e30f..pull/599899/head))
Merge: [`00e27df453463ba5a317c000a596686a87a8c956`](https://github.com/NixOS/nixpkgs/commit/00e27df453463ba5a317c000a596686a87a8c956)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/48352261802/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/018dwsacjpc8vy4n7ffv0zzzgi1fvkq7-vm-test-run-lk-jwt-service \
  /nix/store/0jdzi8h8njb9785sgibb6sbmd85513n5-lk-jwt-service-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/k4jd7qw8hq5b8kpkkv0xdq9p1mhb7hjw-lk-jwt-service-0.10.1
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
