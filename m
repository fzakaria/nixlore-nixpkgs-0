From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: 4.63.0 -> 4.64.1
Date: Sun, 21 Dec 2025 08:37:22 +0000
Message-ID: <471086.c3678598314@nixpkgs.nixlore.dev>
In-Reply-To: <471086@nixpkgs.nixlore.dev>
References: <471086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471086#issuecomment-3678598314
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471086`
Commit: [`628aa163db9b7ae907b5d68d6502856798214357`](https://github.com/NixOS/nixpkgs/commit/628aa163db9b7ae907b5d68d6502856798214357) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/628aa163db9b7ae907b5d68d6502856798214357..pull/471086/head))
Merge: [`e6492986aa007c01e539c44535a8a254db990306`](https://github.com/NixOS/nixpkgs/commit/e6492986aa007c01e539c44535a8a254db990306)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/20407166957

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471086-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/9brhw3cqxcimzsrp5v43ajcpl1a71253-gitlab-ci-local-4.64.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471086-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/3nps1wvadwxfm8bvf31ri82zmlnr0i6a-gitlab-ci-local-4.64.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471086-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/0wwmkl1wyx2zcziyxc5cxvvymgn386ma-gitlab-ci-local-4.64.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471086-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/fkj11hr0xjr3dwpg26h85xvg8n4svks8-gitlab-ci-local-4.64.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitlab-ci-local

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitlab-ci-local
