From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-lua: 1.8.24 -> 1.8.25
Date: Thu, 07 May 2026 18:41:59 +0000
Message-ID: <517780.c4400065999@nixpkgs.nixlore.dev>
In-Reply-To: <517780@nixpkgs.nixlore.dev>
References: <517780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517780#issuecomment-4400065999
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517780`
Commit: [`6eb466f6d9694a0cd64b2ec751d85adc6be48479`](https://github.com/NixOS/nixpkgs/commit/6eb466f6d9694a0cd64b2ec751d85adc6be48479) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6eb466f6d9694a0cd64b2ec751d85adc6be48479..pull/517780/head))
Merge: [`f31d30da91cfbc04f5904d73244f668b46fa3d53`](https://github.com/NixOS/nixpkgs/commit/f31d30da91cfbc04f5904d73244f668b46fa3d53)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25514883983

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517780-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ly2pzcb4f92jy4flwr02fv6nq84giggk-z-lua-1.8.25
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517780-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/z91z2pzbnwlh6i29h0synxl5nfqahrcq-z-lua-1.8.25
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517780-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/m649wxr1zgrxxzkn1lk55x5fmfd1r8w4-z-lua-1.8.25
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517780-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/z2fhmgfpsniyyi8gxnk37wfx13pdy87f-z-lua-1.8.25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- z-lua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- z-lua

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- z-lua

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- z-lua
