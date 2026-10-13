From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-artifact: 0.20.0 -> 0.23.1
Date: Tue, 13 Oct 2026 16:28:28 +0000
Message-ID: <573621.c6150228064@nixpkgs.nixlore.dev>
In-Reply-To: <573621@nixpkgs.nixlore.dev>
References: <573621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573621#issuecomment-6150228064
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c5ddbfd`](https://github.com/Defelo/nixpkgs-review-gha/commit/c5ddbfd0e1f9edb1fb9ed6776a5403c757590c4d))

Command: `nixpkgs-review pr 573621 --tests`
Commit: [`d686bc2b00bd94ee842a8b95b27a7e38898fbce7`](https://github.com/NixOS/nixpkgs/commit/d686bc2b00bd94ee842a8b95b27a7e38898fbce7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d686bc2b00bd94ee842a8b95b27a7e38898fbce7..pull/573621/head))
Merge: [`85b114fc04722a029a53b603a3286288b841a2a8`](https://github.com/NixOS/nixpkgs/commit/85b114fc04722a029a53b603a3286288b841a2a8)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/38428472622/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zjrq7yvh53dgyqzpvld3hys490hn5b81-radicle-artifact-0.23.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j172mxj6c16n61bnhpxgj6nx32hqnr0v-radicle-artifact-0.23.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5byah04l6am5g9c0d22mxz0l1g768wah-radicle-artifact-0.23.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-artifact
