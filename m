From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ncdu: 2.9 -> 2.9.1
Date: Thu, 21 Aug 2025 21:10:13 +0000
Message-ID: <435661.c3212080358@nixpkgs.nixlore.dev>
In-Reply-To: <435661@nixpkgs.nixlore.dev>
References: <435661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435661#issuecomment-3212080358
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435661`
Commit: [`8c36e4d44e3641b1a10fb853cd851d362f7730a9`](https://github.com/NixOS/nixpkgs/commit/8c36e4d44e3641b1a10fb853cd851d362f7730a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c36e4d44e3641b1a10fb853cd851d362f7730a9..pull/435661/head))
Merge: [`99adcff76b6df77d446d6628c2c0b7422eca6829`](https://github.com/NixOS/nixpkgs/commit/99adcff76b6df77d446d6628c2c0b7422eca6829)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17138934962

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435661-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k3ww95c3xfsqbhwlxsa8869zlrr7dimf-ncdu-2.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435661-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8v2m4hh8rqvidbmg62yi33d16l4qvrgv-ncdu-2.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435661-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s1kpisspxvg94ynmhql6fbx11d95lv74-ncdu-2.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
