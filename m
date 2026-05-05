From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aqbanking: 6.8.1 -> 6.9.1
Date: Tue, 05 May 2026 07:07:03 +0000
Message-ID: <491671.c4377181283@nixpkgs.nixlore.dev>
In-Reply-To: <491671@nixpkgs.nixlore.dev>
References: <491671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491671#issuecomment-4377181283
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491671`
Commit: [`3edc00967576da20e32eeb2676da574429c3fd31`](https://github.com/NixOS/nixpkgs/commit/3edc00967576da20e32eeb2676da574429c3fd31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3edc00967576da20e32eeb2676da574429c3fd31..pull/491671/head))
Merge: [`46768299569e5714e9e44393f5cd69928b6f0293`](https://github.com/NixOS/nixpkgs/commit/46768299569e5714e9e44393f5cd69928b6f0293)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25361216695

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491671-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/52z5mlq0m40gwrzy4jnbv8k3k8sd73s5-gnucash-5.15 \
  /nix/store/6m87bzzwf3i2c1s2wk02pgrs9zr79h8z-kmymoney-5.2.2 \
  /nix/store/6m59vb3kkggz525bvfma9q1sldj07vwz-gnucash-5.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491671-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pxzyzzd13apv6vr5rj9fqi98sj6g8mac-gnucash-5.15 \
  /nix/store/fmbmp21v2y702fhpdbzbwvial6x46rfx-kmymoney-5.2.2 \
  /nix/store/rk2fp5yyg9ikqzzri46sqx2374n2735l-gnucash-5.15
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gnucash (python313Packages.gnucash)
- kmymoney
- python314Packages.gnucash

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gnucash (python313Packages.gnucash)
- kmymoney
- python314Packages.gnucash

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
