From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] cccc: unbreak on GCC 15, 3.1.4 -> 3.2.0
Date: Mon, 25 May 2026 15:10:30 +0000
Message-ID: <524045.c4535277560@nixpkgs.nixlore.dev>
In-Reply-To: <524045@nixpkgs.nixlore.dev>
References: <524045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524045#issuecomment-4535277560
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524045`
Commit: [`29598a7627215acd82bd2d7989d5b5f87cc9095a`](https://github.com/NixOS/nixpkgs/commit/29598a7627215acd82bd2d7989d5b5f87cc9095a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29598a7627215acd82bd2d7989d5b5f87cc9095a..pull/524045/head))
Merge: [`598dd7d02f2a7a555ba3ccde41af2660191201ee`](https://github.com/NixOS/nixpkgs/commit/598dd7d02f2a7a555ba3ccde41af2660191201ee)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26407046141

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524045-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v895zz4h91p342crg61s4f2g91k1954b-cccc-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524045-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dlwhhm749vsccamzpzngx4jiby8ngyrk-cccc-3.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524045-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jxcqcbqvwjab3bn6mlx8j8a3ypjkl36c-cccc-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524045-aarch64-darwin \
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
