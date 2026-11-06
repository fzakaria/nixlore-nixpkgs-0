From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eilmeldung: removed external dependencies
Date: Fri, 06 Nov 2026 13:44:43 +0000
Message-ID: <583944.c6686264593@nixpkgs.nixlore.dev>
In-Reply-To: <583944@nixpkgs.nixlore.dev>
References: <583944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583944#issuecomment-6686264593
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 583944`
Commit: [`cae047a1ccefc220e57d4ae3204ede8e392b1b72`](https://github.com/NixOS/nixpkgs/commit/cae047a1ccefc220e57d4ae3204ede8e392b1b72) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cae047a1ccefc220e57d4ae3204ede8e392b1b72..pull/583944/head))
Merge: [`d33da686f714e05fdecacd88fb99ad55cbc75bbf`](https://github.com/NixOS/nixpkgs/commit/d33da686f714e05fdecacd88fb99ad55cbc75bbf)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42221893704/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/wh8aiap1m3df79zixl3aqci4zpjahgsw-eilmeldung-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/nz7rfajmzpqshbnlj9ng7d3l1l30ps1z-eilmeldung-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/kxrnlrq98srzwpki7shc02cs60xf1zl7-eilmeldung-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eilmeldung

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eilmeldung

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eilmeldung
