From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskhound: 1.0.0 -> 1.1.5
Date: Fri, 08 May 2026 10:54:58 +0000
Message-ID: <517952.c4405856999@nixpkgs.nixlore.dev>
In-Reply-To: <517952@nixpkgs.nixlore.dev>
References: <517952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517952#issuecomment-4405856999
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517952`
Commit: [`f79a8405b424bca432896026af76b0dcb823a54a`](https://github.com/NixOS/nixpkgs/commit/f79a8405b424bca432896026af76b0dcb823a54a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f79a8405b424bca432896026af76b0dcb823a54a..pull/517952/head))
Merge: [`1bcfdbd468d9290b03f0ce02faa30c157c7bc59c`](https://github.com/NixOS/nixpkgs/commit/1bcfdbd468d9290b03f0ce02faa30c157c7bc59c)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25551371070

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517952-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/08pj6ak12g56rdy84x821yn2jjifdlhw-taskhound-1.1.5 \
  /nix/store/ymi35iqahpy5193ib42h7spbd9n3jskd-taskhound-1.1.5-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517952-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kc0wcabjc9k6xd7v0x5j4da6x99hvx8k-taskhound-1.1.5 \
  /nix/store/3lds74r9j5a3rp9lz7crkd64lscrk3s6-taskhound-1.1.5-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517952-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/drpn3ayk41lp9gbid7lmb8cnprdr043g-taskhound-1.1.5 \
  /nix/store/spams9gx82jncswkrgisjzip182xc9pf-taskhound-1.1.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517952-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qxrl67h16kk66kpwykpy8ysn3l9jf2w0-taskhound-1.1.5 \
  /nix/store/ixr3lfvpds6bs04lssbibygv585gfar4-taskhound-1.1.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- taskhound
- taskhound.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- taskhound
- taskhound.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- taskhound
- taskhound.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- taskhound
- taskhound.dist
