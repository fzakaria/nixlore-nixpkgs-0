From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: enable strictDeps, structuredAttrs
Date: Sat, 16 May 2026 09:12:39 +0000
Message-ID: <520751.c4466427592@nixpkgs.nixlore.dev>
In-Reply-To: <520751@nixpkgs.nixlore.dev>
References: <520751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520751#issuecomment-4466427592
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520751`
Commit: [`0c462983fb705568b75b253a0f98ef348bab5296`](https://github.com/NixOS/nixpkgs/commit/0c462983fb705568b75b253a0f98ef348bab5296) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c462983fb705568b75b253a0f98ef348bab5296..pull/520751/head))
Merge: [`0eaff65ece0b6dd93691b4fc250451e6cb5932f7`](https://github.com/NixOS/nixpkgs/commit/0eaff65ece0b6dd93691b4fc250451e6cb5932f7)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957441275

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520751-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/v9fr0gdxxwc2wd8lsly8qwxvvyl1rpn2-fastfetch-2.63.1 \
  /nix/store/6lyl4skfyx1j2yk51zy0sg12s7pnqyjz-fastfetch-2.63.1-man \
  /nix/store/6b5lvhk34k7vx933h98sg7shmp1iw5ls-fastfetch-2.63.1 \
  /nix/store/ra5364fd0r9xzalvzys1xwy6bxmsz97i-fastfetch-2.63.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520751-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s6117bihchaf65055i6jr71d4nmal43g-fastfetch-2.63.1 \
  /nix/store/xz5qhj714z5n20z9zg76qw0j3dsd2azc-fastfetch-2.63.1-man \
  /nix/store/2d7qkz7yl1qvm6z9yb0m9q2mfhaigld5-fastfetch-2.63.1 \
  /nix/store/7f6n5jr38d83im14c2b9fgjxq834w4r3-fastfetch-2.63.1-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520751-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/isdmyjw237k7as3d9c5qiwnj025jb14d-fastfetch-2.63.1 \
  /nix/store/npr9craqhj27rjj16n2rm4wkpalfz6f4-fastfetch-2.63.1-man \
  /nix/store/8jf4qds9aw5d9fs9d58rqsqkvnnwlnxj-fastfetch-2.63.1 \
  /nix/store/nyngjpfjpx5bwjg1kigvsbjwagd8570r-fastfetch-2.63.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520751-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/a3vrprirppgxr48k6w1mf7s3p1qs07n0-fastfetch-2.63.1 \
  /nix/store/zblg2qvrnc33mpsgk9karkrswa8kckai-fastfetch-2.63.1-man \
  /nix/store/j8ghkynjpd9zf07j6yzy76dvp8cl56f3-fastfetch-2.63.1 \
  /nix/store/mx53a8zbwqi4p0f0ph42ikkdiyx5sn30-fastfetch-2.63.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
