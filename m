From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ranger: spring cleaning
Date: Sat, 29 Nov 2025 11:39:22 +0000
Message-ID: <466236.c3591598232@nixpkgs.nixlore.dev>
In-Reply-To: <466236@nixpkgs.nixlore.dev>
References: <466236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466236#issuecomment-3591598232
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466236`
Commit: [`11e3087acf7b33ae0d1086ebafcc6b85f4b2fa30`](https://github.com/NixOS/nixpkgs/commit/11e3087acf7b33ae0d1086ebafcc6b85f4b2fa30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11e3087acf7b33ae0d1086ebafcc6b85f4b2fa30..pull/466236/head))
Merge: [`2a9f312c0f21c9f35e87216f33b234392e59121a`](https://github.com/NixOS/nixpkgs/commit/2a9f312c0f21c9f35e87216f33b234392e59121a)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19783301023

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466236-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/x1vd4cfz9qg0j3560q3lq3q5cgl83b8x-ranger-1.9.4-unstable-2025-11-14 \
  /nix/store/brwy5sd1avxxnx2kc1crng3n4gryry5q-ranger-1.9.4-unstable-2025-11-14-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466236-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/zvkqvjxr82bmyl8pificnx6d12x17yzp-ranger-1.9.4-unstable-2025-11-14 \
  /nix/store/m429ri9l04dcxzvkix4snrzkcmwyrchp-ranger-1.9.4-unstable-2025-11-14-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466236-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/35cy8cdk5v020i430gjcqzjxcjprlns1-ranger-1.9.4-unstable-2025-11-14 \
  /nix/store/bqgx16jbb2i7xgw0zgd1ycnrkcrw98wj-ranger-1.9.4-unstable-2025-11-14-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466236-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/4l25lxkcm9d6852a3k5fhq7j06pcbyb0-ranger-1.9.4-unstable-2025-11-14 \
  /nix/store/f17nn0vcbsi79cihs2lp946ghyssjzy1-ranger-1.9.4-unstable-2025-11-14-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ranger
- ranger.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ranger
- ranger.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ranger
- ranger.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ranger
- ranger.dist
