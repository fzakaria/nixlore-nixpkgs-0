From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: enable __structuredAttrs
Date: Wed, 11 Nov 2026 14:09:26 +0000
Message-ID: <571136.c6798049003@nixpkgs.nixlore.dev>
In-Reply-To: <571136@nixpkgs.nixlore.dev>
References: <571136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571136#issuecomment-6798049003
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 571136`
Commit: [`346e2ecf18939d2856705adafa77c807cdd96fa5`](https://github.com/NixOS/nixpkgs/commit/346e2ecf18939d2856705adafa77c807cdd96fa5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/346e2ecf18939d2856705adafa77c807cdd96fa5..pull/571136/head))
Merge: [`674333917f40d7ed926698951e5e8d316b6da414`](https://github.com/NixOS/nixpkgs/commit/674333917f40d7ed926698951e5e8d316b6da414)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/43030528161/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/6yjlbv0fxriycqxsyiqpxh89iyj0ch33-cargo-leptos-0.3.11 \
  /nix/store/b6pxgg1q16jzqyfqx4vlr5wv5gaw4jd7-idmail-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/1hwv7hk78p5vvdpcb6m56pf5lxqdvv0p-idmail-1.0.2 \
  /nix/store/0j42wcd59pgkv814h1r7ip3plzybavaw-cargo-leptos-0.3.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/vq49q4k2ap0rbhmvqm2nwbxsdzkinlrc-cargo-leptos-0.3.11 \
  /nix/store/2zgiq128y0m6yml6f44szmwdh8gj32jq-idmail-1.0.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- cargo-leptos
- idmail

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- cargo-leptos
- idmail

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 2 packages built:

- cargo-leptos
- idmail
