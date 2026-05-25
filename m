From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cccc: unbreak on GCC 15, 3.1.4 -> 3.2.0
Date: Mon, 25 May 2026 09:39:53 +0000
Message-ID: <523269.c4533230869@nixpkgs.nixlore.dev>
In-Reply-To: <523269@nixpkgs.nixlore.dev>
References: <523269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523269#issuecomment-4533230869
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523269`
Commit: [`ddf6f37d4ffaa212be0ca6be4ac6609dcf8c6466`](https://github.com/NixOS/nixpkgs/commit/ddf6f37d4ffaa212be0ca6be4ac6609dcf8c6466) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddf6f37d4ffaa212be0ca6be4ac6609dcf8c6466..pull/523269/head))
Merge: [`1cf5e2146b3650f8f3397a59ef5476e521868971`](https://github.com/NixOS/nixpkgs/commit/1cf5e2146b3650f8f3397a59ef5476e521868971)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26393715847

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523269-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v895zz4h91p342crg61s4f2g91k1954b-cccc-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523269-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dlwhhm749vsccamzpzngx4jiby8ngyrk-cccc-3.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523269-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jxcqcbqvwjab3bn6mlx8j8a3ypjkl36c-cccc-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523269-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/flmgbsqi1mj19fylvs760gapi24mrrmj-cccc-3.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cccc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cccc

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cccc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cccc
