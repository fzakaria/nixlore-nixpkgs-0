From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcp: 0.24.2 -> 0.24.8
Date: Wed, 13 May 2026 20:54:26 +0000
Message-ID: <519860.c4445133801@nixpkgs.nixlore.dev>
In-Reply-To: <519860@nixpkgs.nixlore.dev>
References: <519860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519860#issuecomment-4445133801
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519860`
Commit: [`560f565a6406d16c7b093342ddcdc53ea82b15fd`](https://github.com/NixOS/nixpkgs/commit/560f565a6406d16c7b093342ddcdc53ea82b15fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/560f565a6406d16c7b093342ddcdc53ea82b15fd..pull/519860/head))
Merge: [`2ea4802a7955bbb68a89482e5cc9b656a24cdcb3`](https://github.com/NixOS/nixpkgs/commit/2ea4802a7955bbb68a89482e5cc9b656a24cdcb3)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25825264395

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519860-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gyiz4zj3a8h99fjbkrwxik58nz4c3lr6-disko-1.13.0 \
  /nix/store/nqnfjj4i6a5iv3lhpf9fw1d2xhq4cdn7-xcp-0.24.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519860-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2sv31mvbym7yga3kikac1wrcy68qbp01-disko-1.13.0 \
  /nix/store/3w6nsfl3gam00yzg3d2vwwwv0h92nk0b-xcp-0.24.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519860-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/45ri46bkaxrgwaxdp9f1ckwlm9jydgsf-disko-1.13.0 \
  /nix/store/iywa3d86dhgwmy2dy4aizcnim4p8lz4a-xcp-0.24.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519860-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zb7w26zjgzfnhhzvcyf838ch81wgszy7-disko-1.13.0 \
  /nix/store/6nqzc9bldl5hgqf97njb5gl8mila9cjm-xcp-0.24.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- disko
- xcp

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- disko
- xcp

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- disko
- xcp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- disko
- xcp
