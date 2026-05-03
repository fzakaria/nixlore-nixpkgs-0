From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index-unwrapped: 0.1.9-unstable-2026-04-20 -> 0.1.10
Date: Sun, 03 May 2026 17:48:42 +0000
Message-ID: <516162.c4366785399@nixpkgs.nixlore.dev>
In-Reply-To: <516162@nixpkgs.nixlore.dev>
References: <516162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516162#issuecomment-4366785399
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516162`
Commit: [`d00dbc7dbb18468a0a507bdb2503411e52717289`](https://github.com/NixOS/nixpkgs/commit/d00dbc7dbb18468a0a507bdb2503411e52717289) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d00dbc7dbb18468a0a507bdb2503411e52717289..pull/516162/head))
Merge: [`03844d9a25419388ba3d223011c679f63fe9e15a`](https://github.com/NixOS/nixpkgs/commit/03844d9a25419388ba3d223011c679f63fe9e15a)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25285981258

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516162-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3650xz4a23kbbifmlprk9xagd5lkkl56-comma-2.3.3 \
  /nix/store/hcyk0b0hwavxcnqqp0y3r2ks89amayx7-nix-index-0.1.10 \
  /nix/store/06f91qjk16hf5rb44m82dgj9gkq3rfsd-nix-index-0.1.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516162-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/p427gy61c1qv6g8cfizjrigbkf00s5ca-comma-2.3.3 \
  /nix/store/zlskipgvvwh5fb21yjg2x1vxmnb0axnc-nix-index-0.1.10 \
  /nix/store/y1cldy4w9wcrmqhf9cx9s0jsc1cyafp0-nix-index-0.1.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516162-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dab4v2gxfq0fyjc8w2kscgz2ah3rzybb-comma-2.3.3 \
  /nix/store/qlrx9wi5pvc042sag5d6q4qwk7ypg8zk-nix-index-0.1.10 \
  /nix/store/nag38zx3kp3myilb05v4l31djrcdr1wm-nix-index-0.1.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516162-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/w85iy4bhq43nn10g18spd1ad2bmbg0fl-comma-2.3.3 \
  /nix/store/jvh13w37vxp0pjbm9yr7pkyiw1rbsfb5-nix-index-0.1.10 \
  /nix/store/f3b5m1vrnrrpg62ddncfi26jvychpcmc-nix-index-0.1.10
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- comma
- nix-index
- nix-index-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- comma
- nix-index
- nix-index-unwrapped

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- comma
- nix-index
- nix-index-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- comma
- nix-index
- nix-index-unwrapped
