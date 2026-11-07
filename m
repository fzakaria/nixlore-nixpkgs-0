From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rattler-build: add missing system dependencies, enable structuredAttrs
Date: Sat, 07 Nov 2026 18:13:46 +0000
Message-ID: <584525.c6711174210@nixpkgs.nixlore.dev>
In-Reply-To: <584525@nixpkgs.nixlore.dev>
References: <584525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584525#issuecomment-6711174210
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 584525`
Commit: [`dc4b75b659bea85cd06cc82c10d44bb5884399bf`](https://github.com/NixOS/nixpkgs/commit/dc4b75b659bea85cd06cc82c10d44bb5884399bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc4b75b659bea85cd06cc82c10d44bb5884399bf..pull/584525/head))
Merge: [`eb41bde5c19d1708ff7ab2473d851f8cce7d1d7c`](https://github.com/NixOS/nixpkgs/commit/eb41bde5c19d1708ff7ab2473d851f8cce7d1d7c)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/42398612100/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/vizpl8rfissdridn3f3p57m45691rj5d-rattler-build-0.77.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/pad7cxva4bxrd0b9mhy3sm0jsw52jggd-rattler-build-0.77.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/q5z99203n7344rljmsgk69vyhaiqmm3h-rattler-build-0.77.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rattler-build

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rattler-build

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rattler-build
