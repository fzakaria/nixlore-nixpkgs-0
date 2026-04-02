From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydo: 0.27.0 -> 0.30.0
Date: Thu, 02 Apr 2026 17:46:34 +0000
Message-ID: <497519.c4179452282@nixpkgs.nixlore.dev>
In-Reply-To: <497519@nixpkgs.nixlore.dev>
References: <497519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497519#issuecomment-4179452282
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497519`
Commit: [`5bef0d1381bac873a53e29f7e6f0729b75adb92f`](https://github.com/NixOS/nixpkgs/commit/5bef0d1381bac873a53e29f7e6f0729b75adb92f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bef0d1381bac873a53e29f7e6f0729b75adb92f..pull/497519/head))
Merge: [`e72bc5d176fc08186e2db224a0be9246a2ea3ed9`](https://github.com/NixOS/nixpkgs/commit/e72bc5d176fc08186e2db224a0be9246a2ea3ed9)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/23913782511

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497519-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fp7i68prxgrncfrid3y812h1yirq0c7i-python3.13-pydo-0.29.0 \
  /nix/store/bb91xlf8jc4jamigxycvkddpanvnaz09-python3.13-pydo-0.29.0-dist \
  /nix/store/pps6fcal77mg7c6w6qals2c029qlp1xp-python3.14-pydo-0.29.0 \
  /nix/store/g3w4w44313cjfvlp2lv5g3ayl8xwh5y3-python3.14-pydo-0.29.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497519-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nxdhhcbbpw64n5smg6mdzl7bbacybg5b-python3.13-pydo-0.29.0 \
  /nix/store/nnygd6bsi8pkakli1q366h79jk57l1c8-python3.13-pydo-0.29.0-dist \
  /nix/store/qzsvpxswh3xv1v7fz26bd6m1p7qjj7cv-python3.14-pydo-0.29.0 \
  /nix/store/cv9jv4fxg69fz81c1rl48ssm9ch0a6qz-python3.14-pydo-0.29.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497519-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/n2dsifvnlv7x6vx50r548q9pg79f9m4b-python3.13-pydo-0.29.0 \
  /nix/store/7apr6dh2zbpvxncgs7iqz1911bb4dm6y-python3.13-pydo-0.29.0-dist \
  /nix/store/9bs447wl76a7102qfxg57hkanxyjwfm2-python3.14-pydo-0.29.0 \
  /nix/store/prxy33m69mlfxj5s52b2myfs3j0dzd72-python3.14-pydo-0.29.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497519-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4iydk10hyv2yx6848x4dk2zdvmpblf4v-python3.13-pydo-0.29.0 \
  /nix/store/jp0spq07y6lapf2xh3riqi5xp1zansap-python3.13-pydo-0.29.0-dist \
  /nix/store/mixsr62r6cvfzw48i6b7nwinqhiylpcl-python3.14-pydo-0.29.0 \
  /nix/store/gr0ml2jab4fnrfj8v1s0i3lbk1ipskg6-python3.14-pydo-0.29.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pydo
- python313Packages.pydo.dist
- python314Packages.pydo
- python314Packages.pydo.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pydo
- python313Packages.pydo.dist
- python314Packages.pydo
- python314Packages.pydo.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pydo
- python313Packages.pydo.dist
- python314Packages.pydo
- python314Packages.pydo.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pydo
- python313Packages.pydo.dist
- python314Packages.pydo
- python314Packages.pydo.dist
