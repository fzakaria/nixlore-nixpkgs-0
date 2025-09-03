From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: 0-unstable-2025-06-23 -> 0-unstable-2025-09-02
Date: Wed, 03 Sep 2025 13:35:10 +0000
Message-ID: <439853.c3249289514@nixpkgs.nixlore.dev>
In-Reply-To: <439853@nixpkgs.nixlore.dev>
References: <439853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439853#issuecomment-3249289514
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439853`
Commit: [`f7d3937d926dcafa2ed1f801df47ea447e3d7241`](https://github.com/NixOS/nixpkgs/commit/f7d3937d926dcafa2ed1f801df47ea447e3d7241) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7d3937d926dcafa2ed1f801df47ea447e3d7241..pull/439853/head))
Merge: [`3642a10f7a8a9b121f1c03870d7f7d9f3cad3bff`](https://github.com/NixOS/nixpkgs/commit/3642a10f7a8a9b121f1c03870d7f7d9f3cad3bff)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17434530262

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439853-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sc5plmxgl3gxicr0m7f3ihjpy397m2m3-bruijn-0-unstable-2025-09-02 \
  /nix/store/brzv5h782vbqmg2nq25rik0h18i0bd6q-bruijn-0-unstable-2025-09-02-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439853-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jma9lp7lwcdv5bp2rc787av33p5gcyp9-bruijn-0-unstable-2025-09-02 \
  /nix/store/jlkdxf115d055b57rwvj33xibnk8v8b9-bruijn-0-unstable-2025-09-02-data
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439853-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d53wdavbgaw0i9br8ckm0lsg3xs090rn-bruijn-0-unstable-2025-09-02 \
  /nix/store/qacrbwkw63j920yd0lhcac3nqshinm0z-bruijn-0-unstable-2025-09-02-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439853-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jqici2k2v4ga9jp2vk3abqp4a0m8byfp-bruijn-0-unstable-2025-09-02 \
  /nix/store/f8xjp1sy75i0h4kf52llysfv7vpjj2py-bruijn-0-unstable-2025-09-02-data
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data
