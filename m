From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soju: enable structuredAttrs
Date: Wed, 11 Nov 2026 10:30:20 +0000
Message-ID: <586663.c6793434993@nixpkgs.nixlore.dev>
In-Reply-To: <586663@nixpkgs.nixlore.dev>
References: <586663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586663#issuecomment-6793434993
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 586663`
Commit: [`1177c1938fc8ecd2ccc42bd92f42a193b1002494`](https://github.com/NixOS/nixpkgs/commit/1177c1938fc8ecd2ccc42bd92f42a193b1002494) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1177c1938fc8ecd2ccc42bd92f42a193b1002494..pull/586663/head))
Merge: [`8327fb0cc96c890dfad48df453978ecce6119525`](https://github.com/NixOS/nixpkgs/commit/8327fb0cc96c890dfad48df453978ecce6119525)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/43003115160/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/sjsb8l561z0zilpm380bj3q7f936202x-soju-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/kwn9v1x09v5gwah9qmk1fwlq49phdj6m-soju-0.11.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- soju

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- soju

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- soju
