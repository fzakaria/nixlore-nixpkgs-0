From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketesa: 1.2.1 -> 1.3.0
Date: Fri, 19 Jun 2026 19:05:43 +0000
Message-ID: <533387.c4754090033@nixpkgs.nixlore.dev>
In-Reply-To: <533387@nixpkgs.nixlore.dev>
References: <533387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533387#issuecomment-4754090033
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`83c0556`](https://github.com/Defelo/nixpkgs-review-gha/commit/83c0556b160af2e6bf3e739a04d067c9e65f510c))

Command: `nixpkgs-review pr 533387`
Commit: [`f4126ac6ff92db6afd54cb96d78b90da3c1d1440`](https://github.com/NixOS/nixpkgs/commit/f4126ac6ff92db6afd54cb96d78b90da3c1d1440) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4126ac6ff92db6afd54cb96d78b90da3c1d1440..pull/533387/head))
Merge: [`3447db2033c50abd946d5cbb5bed13291035eb8e`](https://github.com/NixOS/nixpkgs/commit/3447db2033c50abd946d5cbb5bed13291035eb8e)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27843526563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1p27khmnca1z2i6snjyhwdx2j35bjdi1-ketesa-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rpngdxgl9nd2m5zhjarxlaranl9hm9fg-ketesa-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bas6pbd9micwixasp7vvvpxy4jgg4gdd-ketesa-1.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ketesa
