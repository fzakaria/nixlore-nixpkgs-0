From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updog: 1.4 -> 2.0.1
Date: Tue, 30 Dec 2025 05:52:27 +0000
Message-ID: <475232.c3698381513@nixpkgs.nixlore.dev>
In-Reply-To: <475232@nixpkgs.nixlore.dev>
References: <475232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475232#issuecomment-3698381513
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475232`
Commit: [`6108020753c03ccb5e1f7854f3d8549e4da3f51e`](https://github.com/NixOS/nixpkgs/commit/6108020753c03ccb5e1f7854f3d8549e4da3f51e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6108020753c03ccb5e1f7854f3d8549e4da3f51e..pull/475232/head))
Merge: [`2528726a1e9622d6d96d2230bbc94e72d2cb2f5a`](https://github.com/NixOS/nixpkgs/commit/2528726a1e9622d6d96d2230bbc94e72d2cb2f5a)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20589791509

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475232-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s1krl1qhjfha377ivvv1lyf1xhmbli92-updog-2.0.1 \
  /nix/store/b1a5cwasgzaibp5vr9v5n2bh04nfqxl8-updog-2.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475232-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/rykds3xbw8kri10r6l3dvz6vlgigdr1y-updog-2.0.1 \
  /nix/store/v81wnaj3nnc2qz3ax3c86ry98gjqgc0d-updog-2.0.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475232-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5l28gpj3hrmz5a43njbn0hxba45gb4mw-updog-2.0.1 \
  /nix/store/yh60wayzpyrlyzcws9qj6h3qprkzjlsd-updog-2.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475232-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fapa490l2xq517sk09vq6ps7ihk9bgaf-updog-2.0.1 \
  /nix/store/grq8rrcs1f4xb4v1ls54asmjc5dmglkq-updog-2.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- updog
- updog.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- updog
- updog.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- updog
- updog.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- updog
- updog.dist
