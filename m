From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xcaplib: init at 2.0.1-unstable-2025-03-20
Date: Sun, 03 Aug 2025 16:50:49 +0000
Message-ID: <428902.c3148547849@nixpkgs.nixlore.dev>
In-Reply-To: <428902@nixpkgs.nixlore.dev>
References: <428902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428902#issuecomment-3148547849
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428902`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16707237945

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428902-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/v9hm0v6mdjgmiq9zzwy9h3mh5gclhyjb-python3.12-xcaplib-2.0.1-unstable-2025-03-20 \
  /nix/store/wv0qc2xmnjvgw9k0jcp0r7iv647qag2i-python3.12-xcaplib-2.0.1-unstable-2025-03-20-dist \
  /nix/store/7khsrzflam7q44z78s77vkhh3cj3i77m-python3.13-xcaplib-2.0.1-unstable-2025-03-20 \
  /nix/store/2d177nlxiwfh9lvbc462gaax1i9cn2yx-python3.13-xcaplib-2.0.1-unstable-2025-03-20-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428902-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/52xz2hw21llsv358h01rm6d0bd12j4w7-python3.12-xcaplib-2.0.1-unstable-2025-03-20 \
  /nix/store/n5i0hghb0zg0gvd2nlb57xi0a9kwxfg2-python3.12-xcaplib-2.0.1-unstable-2025-03-20-dist \
  /nix/store/g9ipp9r3p384gbla6h5dibwazv93nj8d-python3.13-xcaplib-2.0.1-unstable-2025-03-20 \
  /nix/store/ycqi6a44ki2mp132cbc298rqw1v9vd63-python3.13-xcaplib-2.0.1-unstable-2025-03-20-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428902-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3hj1m1nj7ci8kvxrvv8a3lgrfbbk78d1-python3.12-xcaplib-2.0.1-unstable-2025-03-20 \
  /nix/store/j4qhbdgl9j59nhjv2hx8jyd42dq95dhi-python3.12-xcaplib-2.0.1-unstable-2025-03-20-dist \
  /nix/store/xfsl0qhiq3rryzznmvp2yb5vsyxkmg1r-python3.13-xcaplib-2.0.1-unstable-2025-03-20 \
  /nix/store/99ib5r6y82x3b9xhav1m77awmski15nw-python3.13-xcaplib-2.0.1-unstable-2025-03-20-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428902-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xliwrl2d74iyi8f5fbakhd129gk10ih3-python3.12-xcaplib-2.0.1-unstable-2025-03-20 \
  /nix/store/d16xrl1is67hln9n6cr4av0iy0ifghd3-python3.12-xcaplib-2.0.1-unstable-2025-03-20-dist \
  /nix/store/nq3jz702jmry7dasfxrsaa0hfdas77sh-python3.13-xcaplib-2.0.1-unstable-2025-03-20 \
  /nix/store/z07vpld4yzl5ijbviwsv82iyg2l7c3v9-python3.13-xcaplib-2.0.1-unstable-2025-03-20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.xcaplib
- python312Packages.xcaplib.dist
- python313Packages.xcaplib
- python313Packages.xcaplib.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.xcaplib
- python312Packages.xcaplib.dist
- python313Packages.xcaplib
- python313Packages.xcaplib.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.xcaplib
- python312Packages.xcaplib.dist
- python313Packages.xcaplib
- python313Packages.xcaplib.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.xcaplib
- python312Packages.xcaplib.dist
- python313Packages.xcaplib
- python313Packages.xcaplib.dist
