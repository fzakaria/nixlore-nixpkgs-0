From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] synapse-admin-etkecc: 0.11.1-etke48 -> 0.11.1-etke49
Date: Sun, 26 Oct 2025 18:50:53 +0000
Message-ID: <455966.c3448780846@nixpkgs.nixlore.dev>
In-Reply-To: <455966@nixpkgs.nixlore.dev>
References: <455966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455966#issuecomment-3448780846
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455966`
Commit: [`845fc55db135f9bea59c9b3a48ec7c0ad403402a`](https://github.com/NixOS/nixpkgs/commit/845fc55db135f9bea59c9b3a48ec7c0ad403402a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/845fc55db135f9bea59c9b3a48ec7c0ad403402a..pull/455966/head))
Merge: [`df6f45c943b390700920b621996b40e162c9be15`](https://github.com/NixOS/nixpkgs/commit/df6f45c943b390700920b621996b40e162c9be15)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18822134688

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455966-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qcv4116rcrhg5h1pc6k80j7vmppv7cyd-synapse-admin-etkecc-0.11.1-etke49
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455966-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2lc3d0j92l331nk7ks9j5icl2lsdxfx7-synapse-admin-etkecc-0.11.1-etke49
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455966-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/klal7wzwij5q1066fnva3y90m1wjc626-synapse-admin-etkecc-0.11.1-etke49
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455966-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q60a7fpbdg9icswqin5v0zpzzw14fl0n-synapse-admin-etkecc-0.11.1-etke49
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
