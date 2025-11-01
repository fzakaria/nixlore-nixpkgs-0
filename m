From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broot: 1.49.1 -> 1.53.0, add updateScript, refactor
Date: Sat, 01 Nov 2025 14:52:19 +0000
Message-ID: <457552.c3476434825@nixpkgs.nixlore.dev>
In-Reply-To: <457552@nixpkgs.nixlore.dev>
References: <457552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457552#issuecomment-3476434825
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457552`
Commit: [`2052a1715f8f0e590d8c271f528a4d7777afbb24`](https://github.com/NixOS/nixpkgs/commit/2052a1715f8f0e590d8c271f528a4d7777afbb24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2052a1715f8f0e590d8c271f528a4d7777afbb24..pull/457552/head))
Merge: [`e946c4e093ee9aa843e9320e0f64b6a1c2c5e1af`](https://github.com/NixOS/nixpkgs/commit/e946c4e093ee9aa843e9320e0f64b6a1c2c5e1af)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18998049796

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457552-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gaai1wvwpvngpmv7477925kglfimh9lz-broot-1.52.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457552-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m760jxm2jmhvn8svz071cmb8dczhpp1w-broot-1.52.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457552-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gm4fgw629gqls50d4vljs944vl79chqc-broot-1.52.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457552-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v899si4m4n9ldjsk68glrf5jfywp3qjy-broot-1.52.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- broot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- broot

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- broot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- broot
