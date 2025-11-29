From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: move to `by-name`, build without docs
Date: Sat, 29 Nov 2025 13:27:57 +0000
Message-ID: <466253.c3591679432@nixpkgs.nixlore.dev>
In-Reply-To: <466253@nixpkgs.nixlore.dev>
References: <466253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466253#issuecomment-3591679432
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466253`
Commit: [`31c21ec53ddaf8ab1302de602e2fa39efbb18bc3`](https://github.com/NixOS/nixpkgs/commit/31c21ec53ddaf8ab1302de602e2fa39efbb18bc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31c21ec53ddaf8ab1302de602e2fa39efbb18bc3..pull/466253/head))
Merge: [`0d08e3c61f763adebc042d086148031d42b3a23a`](https://github.com/NixOS/nixpkgs/commit/0d08e3c61f763adebc042d086148031d42b3a23a)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19784027077

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466253-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/gsfll0i4zdqwd1i9f53jvqx8xvp5cwgb-cachix-1.9.1-bin \
  /nix/store/573jq036y3n5fbiif8p2c8wyzqj88h2g-devenv-1.11.1 \
  /nix/store/cvr8hkn2fqgknfrkkllwzz80ffavhlim-omnix-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466253-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/chabmdw3singi4gbya4a19nkmpipy3gc-cachix-1.9.1-bin \
  /nix/store/vcdj2mx92x43faik31acgdv6sl506vw2-devenv-1.11.1 \
  /nix/store/z41r7hrfkyg43nr93j2r1hdnwfmckw33-omnix-1.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466253-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/87jal3f2zxaxcdzy2d41biykp61srsdm-cachix-1.9.1-bin \
  /nix/store/v298a46wp9knhicn98sjpqvby5290xyd-devenv-1.11.1 \
  /nix/store/9vyp6s0nhwbwryjc8vhgc21jhc0iqj1h-omnix-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466253-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/65r8k3pk815mqfnxgd7j89bm414d10y8-cachix-1.9.1-bin \
  /nix/store/ich0ybzx2z2nqb2pn0r9iy100ccs5w1h-devenv-1.11.1 \
  /nix/store/x6rkx6aj83v1nbxiwadih561xja6hypw-omnix-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cachix (cachix.bin)
- devenv
- omnix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- cachix (cachix.bin)
- devenv
- omnix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cachix (cachix.bin)
- devenv
- omnix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cachix (cachix.bin)
- devenv
- omnix
