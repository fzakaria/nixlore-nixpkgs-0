From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: 3.49.2 -> 3.49.6
Date: Wed, 22 Apr 2026 17:01:39 +0000
Message-ID: <512454.c4298285504@nixpkgs.nixlore.dev>
In-Reply-To: <512454@nixpkgs.nixlore.dev>
References: <512454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512454#issuecomment-4298285504
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512454`
Commit: [`f9d7e80773485fc40cad7744aa16ce89be643807`](https://github.com/NixOS/nixpkgs/commit/f9d7e80773485fc40cad7744aa16ce89be643807) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9d7e80773485fc40cad7744aa16ce89be643807..pull/512454/head))
Merge: [`0f700d0c7411406a31aecf271e4c002036a405bb`](https://github.com/NixOS/nixpkgs/commit/0f700d0c7411406a31aecf271e4c002036a405bb)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24791066263

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512454-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jy3wzjq65pqysaykxhny3g58fq9kmg9j-httrack-3.49.6 \
  /nix/store/wkyag2pbh5abpnkgsdg0p1yrnsivnv12-httraqt-1.4.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512454-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/47c2ln3da8n57qpkm4x6bl7402xbilqm-httrack-3.49.6 \
  /nix/store/xr3c34sb27iykjqbc4f6fr6r05swjan9-httraqt-1.4.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512454-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wg24zqfm7rq9jn77ymjzklgy8mp5wwfh-httrack-3.49.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512454-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/l0zb3sggzw5dlm6irqxnmbgsp8sb8xyq-httrack-3.49.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- httrack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- httrack
