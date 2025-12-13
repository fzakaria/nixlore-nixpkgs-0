From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] smtp4dev: 3.11.0 -> 3.12.0
Date: Sat, 13 Dec 2025 17:37:53 +0000
Message-ID: <470486.c3649654241@nixpkgs.nixlore.dev>
In-Reply-To: <470486@nixpkgs.nixlore.dev>
References: <470486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470486#issuecomment-3649654241
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470486`
Commit: [`7726a2c9aec176ad5c91206fd272aecf19253cdb`](https://github.com/NixOS/nixpkgs/commit/7726a2c9aec176ad5c91206fd272aecf19253cdb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7726a2c9aec176ad5c91206fd272aecf19253cdb..pull/470486/head))
Merge: [`5af88ba01c1670063321e3134b9a1b8f19ce972f`](https://github.com/NixOS/nixpkgs/commit/5af88ba01c1670063321e3134b9a1b8f19ce972f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20195429639

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470486-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v8y99hdsj0gayw8ms00xqi8gkzx088ws-smtp4dev-3.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470486-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hn8qlzi1b5w9295s457b55w39hr9iyx1-smtp4dev-3.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470486-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ng78x9zh7wd3z07v1h5q85xqwhigkqdp-smtp4dev-3.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
