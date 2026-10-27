From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: enable structuredAttrs
Date: Tue, 27 Oct 2026 01:07:17 +0000
Message-ID: <579468.c6431167244@nixpkgs.nixlore.dev>
In-Reply-To: <579468@nixpkgs.nixlore.dev>
References: <579468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579468#issuecomment-6431167244
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579468`
Commit: [`02973101c89f48f52e15ba5d4ced05ef152e7556`](https://github.com/NixOS/nixpkgs/commit/02973101c89f48f52e15ba5d4ced05ef152e7556) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02973101c89f48f52e15ba5d4ced05ef152e7556..pull/579468/head))
Merge: [`27047f05542aab5b3b0e63b04ee59d11e0f4ac53`](https://github.com/NixOS/nixpkgs/commit/27047f05542aab5b3b0e63b04ee59d11e0f4ac53)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/40430193982/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/5y2vi4rhfik9lz77glg0mg749gpy9zdb-gotop-4.2.0-man \
  /nix/store/6l86iddi62v47xxc47kc9a1g6iwlqvh5-gotop-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/3q8xcgqr4fpfnrmq9d985r2spv8qzsgr-gotop-4.2.0-man \
  /nix/store/aza222d4dnv7yvlb58b4zzxa2y55hdcp-gotop-4.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/s28nhp1119nk7i1w12m5y7x4f6rgfb3y-gotop-4.2.0-man \
  /nix/store/d4pb8xdw07a9bkjv29ih2xk7j98fgja3-gotop-4.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gotop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gotop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gotop
