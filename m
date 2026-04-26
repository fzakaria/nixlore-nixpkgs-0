From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ready-check: 1.2.6 -> 1.7.0
Date: Sun, 26 Apr 2026 19:51:14 +0000
Message-ID: <513775.c4322863553@nixpkgs.nixlore.dev>
In-Reply-To: <513775@nixpkgs.nixlore.dev>
References: <513775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513775#issuecomment-4322863553
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513775`
Commit: [`ea5502483fcdb6b36299786cbd2689b45cd4a2e1`](https://github.com/NixOS/nixpkgs/commit/ea5502483fcdb6b36299786cbd2689b45cd4a2e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea5502483fcdb6b36299786cbd2689b45cd4a2e1..pull/513775/head))
Merge: [`d5f4b2d0994e8715b574a32c7df82732f69fe1db`](https://github.com/NixOS/nixpkgs/commit/d5f4b2d0994e8715b574a32c7df82732f69fe1db)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24965450937

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513775-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5c2zjl644z2spdrg0fgv9vsncxcl1009-ready-check-1.7.0 \
  /nix/store/l1g04dss9wcziiw5my22n6vg9pgksjhm-ready-check-1.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513775-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9mqjjc7v9mja32690rv98f21smqgvlym-ready-check-1.7.0 \
  /nix/store/9df65imxcg6x161pp4zw431alhyqdf9f-ready-check-1.7.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513775-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j3ilz9c61k01k8kxyzsx7lby8ip8hjn6-ready-check-1.7.0 \
  /nix/store/0p8m4achg7ygxyfz80mq83n5z2nx3mwn-ready-check-1.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513775-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kprx9i3zz1jwxxwxxhdc607nz80djacy-ready-check-1.7.0 \
  /nix/store/jc7fgdma5hjgilajiiccz684aldmynzx-ready-check-1.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ready-check
- ready-check.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ready-check
- ready-check.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ready-check
- ready-check.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ready-check
- ready-check.dist
