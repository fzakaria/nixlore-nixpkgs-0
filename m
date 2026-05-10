From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evtx: 0.10.0 -> 0.11.2
Date: Sun, 10 May 2026 13:54:54 +0000
Message-ID: <518703.c4415457767@nixpkgs.nixlore.dev>
In-Reply-To: <518703@nixpkgs.nixlore.dev>
References: <518703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518703#issuecomment-4415457767
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518703`
Commit: [`cc086729383dd4020c0c23b2dcb08e695bbb7a7a`](https://github.com/NixOS/nixpkgs/commit/cc086729383dd4020c0c23b2dcb08e695bbb7a7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc086729383dd4020c0c23b2dcb08e695bbb7a7a..pull/518703/head))
Merge: [`bac68e274e3a7837b6a59edc7715a5d70aee57b8`](https://github.com/NixOS/nixpkgs/commit/bac68e274e3a7837b6a59edc7715a5d70aee57b8)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25630112891

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518703-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wdrq4h9xyv3ilw3b2is7hg9w6wffsf8l-evtx-0.11.2 \
  /nix/store/9ryi5k6367a6dycr4fj2m44vn4fgf7ip-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518703-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7j2slp9zkyvqjsqmkk7z9xhrv0ggk9ca-evtx-0.11.2 \
  /nix/store/am94pdysv6sqgjs9ks3impdd5q7lxlnf-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518703-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/nssn1l62v69xk85ai7571zj55krsbp4b-evtx-0.11.2 \
  /nix/store/6pdbyv2bb08qmk0zd8zq05had5vmzlh8-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518703-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yxglskwsqp6hh14mf2pgsajcfq381kgg-evtx-0.11.2 \
  /nix/store/65z32i2da8fn1srwbi9j503vq4dp96wi-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- evtx
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- evtx
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- evtx
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- evtx
- tests.config-nix-unit
