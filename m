From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imgsize: 4.0.1 -> 4.0.2
Date: Sun, 31 May 2026 22:34:21 +0000
Message-ID: <526516.c4588381056@nixpkgs.nixlore.dev>
In-Reply-To: <526516@nixpkgs.nixlore.dev>
References: <526516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526516#issuecomment-4588381056
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526516`
Commit: [`331748b1e9d1ade26aa3ab09dbfc632949df2273`](https://github.com/NixOS/nixpkgs/commit/331748b1e9d1ade26aa3ab09dbfc632949df2273) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/331748b1e9d1ade26aa3ab09dbfc632949df2273..pull/526516/head))
Merge: [`05eb74ddd17a7b5fe86fe68b20c67f32db45f8da`](https://github.com/NixOS/nixpkgs/commit/05eb74ddd17a7b5fe86fe68b20c67f32db45f8da)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/26726274592

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526516-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hdw1ragy25fi2fm4zgxp45slh406jyk9-python3.13-imgsize-4.0.2 \
  /nix/store/jmy0indz2dl1cxzklj26bkjqajhvgis5-python3.13-imgsize-4.0.2-dist \
  /nix/store/y32y43rd0j7r2i3hf4yv7q1m0y9gyzqa-python3.14-imgsize-4.0.2 \
  /nix/store/8hk6ld5hjyr9sd5pwi0wp8nvi8d0hzkn-python3.14-imgsize-4.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526516-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i2cmfwp62x9bn7qf1fmavz9fzgsbacz7-python3.13-imgsize-4.0.2 \
  /nix/store/2dd81v4vgr06gf5wr2zhlx03vlhn9g17-python3.13-imgsize-4.0.2-dist \
  /nix/store/p3d60hlbasqi6gzdmh5hgj8z8xpvclxi-python3.14-imgsize-4.0.2 \
  /nix/store/ja1zh0bwy1qqjaa9q1kf00b28g7pmgx5-python3.14-imgsize-4.0.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526516-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dkh6kcrjal0sfmx03r2zpv53rjf1clwx-python3.13-imgsize-4.0.2 \
  /nix/store/prx0iz69l42n22a48bjbahcja79kgndp-python3.13-imgsize-4.0.2-dist \
  /nix/store/1wam7s8i2x86j5lb5lgyhj4yab1d9hnx-python3.14-imgsize-4.0.2 \
  /nix/store/jkbgnq7qkscn7i7mwdn5vbwl2xza6nm6-python3.14-imgsize-4.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526516-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zyaxxib5fzdlijf5syp72nbfbdagpwjm-python3.13-imgsize-4.0.2 \
  /nix/store/kj7smffzxny3zhms8ay5grw820ymy9kk-python3.13-imgsize-4.0.2-dist \
  /nix/store/sfirnfd70vb7ps9j9yrjbawlz2p5x9kq-python3.14-imgsize-4.0.2 \
  /nix/store/ksbv2pwm00z5rk11kq343dr7sci6by1y-python3.14-imgsize-4.0.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.imgsize
- python314Packages.imgsize

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.imgsize
- python314Packages.imgsize

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.imgsize
- python314Packages.imgsize

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.imgsize
- python314Packages.imgsize
