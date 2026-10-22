From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyzig: 2026_03_26 -> 2026_10_20
Date: Thu, 22 Oct 2026 12:18:46 +0000
Message-ID: <577341.c6340554777@nixpkgs.nixlore.dev>
In-Reply-To: <577341@nixpkgs.nixlore.dev>
References: <577341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577341#issuecomment-6340554777
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 577341 --tests`
Commit: [`f1a99c4143832d10e7a7445e215a250984afe703`](https://github.com/NixOS/nixpkgs/commit/f1a99c4143832d10e7a7445e215a250984afe703) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1a99c4143832d10e7a7445e215a250984afe703..pull/577341/head))
Merge: [`7d096a9437515c2c84e114f12c28e34c6936db96`](https://github.com/NixOS/nixpkgs/commit/7d096a9437515c2c84e114f12c28e34c6936db96)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39775867704/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hnwl4l0p0sgy1ilym7q6pdx9qddhj034-anyzig-2026_10_20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y2ynisj31mmznn4xb80pidiarhz73zgq-anyzig-2026_10_20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l9aqf87y8dfifp9qij75fcjx388l9ys8-anyzig-2026_10_20
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anyzig

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anyzig

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- anyzig
