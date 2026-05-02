From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waymore: 6.5 -> 8.7
Date: Sat, 02 May 2026 18:11:28 +0000
Message-ID: <515919.c4364425013@nixpkgs.nixlore.dev>
In-Reply-To: <515919@nixpkgs.nixlore.dev>
References: <515919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515919#issuecomment-4364425013
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515919`
Commit: [`3579028d148c610feef24dd469b188553f8c928c`](https://github.com/NixOS/nixpkgs/commit/3579028d148c610feef24dd469b188553f8c928c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3579028d148c610feef24dd469b188553f8c928c..pull/515919/head))
Merge: [`d830556af0f257bedffe2c9415b23f629af02eca`](https://github.com/NixOS/nixpkgs/commit/d830556af0f257bedffe2c9415b23f629af02eca)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25258375804

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515919-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/b98ifs80pza28cc70ghgxhz79xhrwb80-waymore-8.7 \
  /nix/store/skjf9qv2ph96npd56ag271alxnwy6a7z-waymore-8.7-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515919-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fr88b0bd1msapyyazq9nch14cs8ric0a-waymore-8.7 \
  /nix/store/4fnjf7i7cysp2vwmlhj0ash0kpz22wv4-waymore-8.7-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515919-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/was7mjxq7sgxwvv6b0hxni8cyf9hjnh4-waymore-8.7 \
  /nix/store/n2h7cy3zaw7kq0nmnza4nk1c1mrb2axv-waymore-8.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515919-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zh83vd9ma41x2kiyfjlx888vmwk2ndkx-waymore-8.7 \
  /nix/store/mxich74i7nv171c7ax3hsrmy3il5kwmb-waymore-8.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- waymore
- waymore.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- waymore
- waymore.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- waymore
- waymore.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- waymore
- waymore.dist
