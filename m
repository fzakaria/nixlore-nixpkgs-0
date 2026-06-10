From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifstate: 2.3.0 -> 2.4.1
Date: Wed, 10 Jun 2026 14:14:53 +0000
Message-ID: <529289.c4671179331@nixpkgs.nixlore.dev>
In-Reply-To: <529289@nixpkgs.nixlore.dev>
References: <529289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529289#issuecomment-4671179331
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`23ce281`](https://github.com/Defelo/nixpkgs-review-gha/commit/23ce2811c1cfba2750e605c427c7c31415a81779))

Command: `nixpkgs-review pr 529289`
Commit: [`cce0ea2329c63d98bda8a0096a9a6116ba3039db`](https://github.com/NixOS/nixpkgs/commit/cce0ea2329c63d98bda8a0096a9a6116ba3039db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cce0ea2329c63d98bda8a0096a9a6116ba3039db..pull/529289/head))
Merge: [`1bd3b2071f009dd698f205bbf22cb79346848183`](https://github.com/NixOS/nixpkgs/commit/1bd3b2071f009dd698f205bbf22cb79346848183)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27282410064/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4v4xis9lf7jh049cp4nm7cn2d8p9wap2-ifstate-2.4.1 \
  /nix/store/164pjq72876bnd44var2lk2h5xj6bhky-ifstate-2.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fvrh66n5x272ka17gx2fadq4i7dkxyxj-ifstate-2.4.1 \
  /nix/store/87fdx5biwhjhasvyf92xl6ykma9qswp6-ifstate-2.4.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ifstate

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ifstate
