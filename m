From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repak: 0.2.2 -> 0.2.3
Date: Tue, 12 May 2026 17:06:03 +0000
Message-ID: <519488.c4432924841@nixpkgs.nixlore.dev>
In-Reply-To: <519488@nixpkgs.nixlore.dev>
References: <519488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519488#issuecomment-4432924841
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519488`
Commit: [`22467a70515506d44c7fc4561f8040c0865a8542`](https://github.com/NixOS/nixpkgs/commit/22467a70515506d44c7fc4561f8040c0865a8542) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22467a70515506d44c7fc4561f8040c0865a8542..pull/519488/head))
Merge: [`343ea07fa36697b89b954f6dfa76610cd611c710`](https://github.com/NixOS/nixpkgs/commit/343ea07fa36697b89b954f6dfa76610cd611c710)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25749208393

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519488-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fqfsbccikj2m1w6inkc545jrh5bw30z5-repak-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519488-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/sqfnv856j9asq2hsd0qkan3593ryarah-repak-0.2.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519488-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/izf3dg3jpm75gh7vqycbarif98kk5534-repak-0.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519488-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zmb6hdv1b0xlv7af7flwv1x2wanjvai0-repak-0.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- repak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- repak

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- repak

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- repak
