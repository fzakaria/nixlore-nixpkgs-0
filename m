From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] synapse-admin-etkecc: 0.11.1-etke51 -> 0.11.1-etke52
Date: Fri, 09 Jan 2026 23:00:51 +0000
Message-ID: <478554.c3730867448@nixpkgs.nixlore.dev>
In-Reply-To: <478554@nixpkgs.nixlore.dev>
References: <478554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478554#issuecomment-3730867448
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478554`
Commit: [`cc6330fe558b37e7881636786f33ca18af654f89`](https://github.com/NixOS/nixpkgs/commit/cc6330fe558b37e7881636786f33ca18af654f89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc6330fe558b37e7881636786f33ca18af654f89..pull/478554/head))
Merge: [`5afcad92f929a2c7b2c67cc0b4ad584de5cf84d3`](https://github.com/NixOS/nixpkgs/commit/5afcad92f929a2c7b2c67cc0b4ad584de5cf84d3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20867699374

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478554-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0p0a3j3gxw1305x69wg4rnz71b1845xn-synapse-admin-etkecc-0.11.1-etke52
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478554-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wwf9iyvxcmfrgjrvcl1v6bd9yn3ijx7r-synapse-admin-etkecc-0.11.1-etke52
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478554-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yvwjwjc23dpwgxl331r8sfb3hf6ld9z0-synapse-admin-etkecc-0.11.1-etke52
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478554-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m9hix103gak209bri6qy6d7pd7xjpddv-synapse-admin-etkecc-0.11.1-etke52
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
