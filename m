From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termirs: 0.2.5 -> 0.3.2
Date: Sun, 10 May 2026 18:25:27 +0000
Message-ID: <518784.c4416012938@nixpkgs.nixlore.dev>
In-Reply-To: <518784@nixpkgs.nixlore.dev>
References: <518784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518784#issuecomment-4416012938
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518784`
Commit: [`a76df6286cd806e88f316f5942d5801139c9c2e5`](https://github.com/NixOS/nixpkgs/commit/a76df6286cd806e88f316f5942d5801139c9c2e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a76df6286cd806e88f316f5942d5801139c9c2e5..pull/518784/head))
Merge: [`0e2d6affac47acdc207b4b40dbe203819704b9e6`](https://github.com/NixOS/nixpkgs/commit/0e2d6affac47acdc207b4b40dbe203819704b9e6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25635838465

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518784-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dacryvv123cvipklav7gn7r46y7aw0zi-termirs-0.3.2 \
  /nix/store/b29yijag630vv6vcq5grpal1gcyb9hb5-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518784-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bcz3zzf9k6ghsbrigw47i58j5m3ih3kl-termirs-0.3.2 \
  /nix/store/v93agf2zz89s5kaa8pr2qvhbib6infdw-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518784-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/iwrp54f9s26p9561g379z8sbmr86mafs-termirs-0.3.2 \
  /nix/store/wbf9rwc3cj7p5aw73pyzwkxs8yxm3h6b-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518784-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xk083jfxrdgdxv68s4i530r17g0gd4m4-termirs-0.3.2 \
  /nix/store/b0c9i7p2lq17j6bdl8vgjg8rcj5pqbi0-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- termirs
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- termirs
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- termirs
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- termirs
- tests.config-nix-unit
