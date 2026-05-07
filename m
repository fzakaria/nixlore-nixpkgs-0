From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.8.3 -> 1.9.0
Date: Thu, 07 May 2026 16:58:28 +0000
Message-ID: <517701.c4399222305@nixpkgs.nixlore.dev>
In-Reply-To: <517701@nixpkgs.nixlore.dev>
References: <517701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517701#issuecomment-4399222305
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517701`
Commit: [`83f525f2578c96698456d4508d20a45a40d2bb4a`](https://github.com/NixOS/nixpkgs/commit/83f525f2578c96698456d4508d20a45a40d2bb4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83f525f2578c96698456d4508d20a45a40d2bb4a..pull/517701/head))
Merge: [`8d83e51934ed00ac5f20cf054fe00cbe817938c1`](https://github.com/NixOS/nixpkgs/commit/8d83e51934ed00ac5f20cf054fe00cbe817938c1)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25505864691

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517701-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0d0k09agy1vqp0kaqajmr6pidzbp7nm8-mystmd-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517701-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/m2m3l8dym1an5i8lbjr08jab3xa3zg3z-mystmd-1.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517701-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vk55p9hxiv5ky570498mgxysgqikmmjx-mystmd-1.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517701-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/z79sdb7fhh3r3jp1dh7v8ijiwvfyg2i8-mystmd-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd
