From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyzig: 2026_11_03 -> 2026_11_12, set version via `-Dforce-version`
Date: Tue, 17 Nov 2026 16:50:11 +0000
Message-ID: <589557.c6954697743@nixpkgs.nixlore.dev>
In-Reply-To: <589557@nixpkgs.nixlore.dev>
References: <589557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589557#issuecomment-6954697743
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4164f19`](https://github.com/Defelo/nixpkgs-review-gha/commit/4164f19c8eda754657862f3788664852acfe7404))

Command: `nixpkgs-review pr 589557 --tests`
Commit: [`0b91f12c9b49dfa96eb970fd67c8756174c653a8`](https://github.com/NixOS/nixpkgs/commit/0b91f12c9b49dfa96eb970fd67c8756174c653a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b91f12c9b49dfa96eb970fd67c8756174c653a8..pull/589557/head))
Merge: [`409382c88d6ddd092e97bba9faef903659a127f9`](https://github.com/NixOS/nixpkgs/commit/409382c88d6ddd092e97bba9faef903659a127f9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/44127735549/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/72pm2jnqg2kwxf382s6ibdbna50yim0y-anyzls-2026_11_12 \
  /nix/store/aczkmvs8bf9scam5rd8fyxgdzwkdggnm-anyzig-2026_11_12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qliay5zxbld41mmqpaz8nma4mpsxxdzb-anyzig-2026_11_12 \
  /nix/store/3gjbilk79znila4zx5df6cl9d9zgcmp2-anyzls-2026_11_12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/whfs726d8rms569giwq6c114sarh42sd-anyzls-2026_11_12 \
  /nix/store/alic6sihfyn4573qqwcqix1x18rrmn9m-anyzig-2026_11_12
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anyzig
- anyzls

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anyzig
- anyzls

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- anyzig
- anyzls
