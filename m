From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unicode-segmentation-rs: 0.3.3 -> 1.0.1
Date: Fri, 30 Oct 2026 22:04:17 +0000
Message-ID: <543131.c6534472955@nixpkgs.nixlore.dev>
In-Reply-To: <543131@nixpkgs.nixlore.dev>
References: <543131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543131#issuecomment-6534472955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 543131`
Commit: [`12c0f5e9c411f60f71b55198e21519e5f915063f`](https://github.com/NixOS/nixpkgs/commit/12c0f5e9c411f60f71b55198e21519e5f915063f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12c0f5e9c411f60f71b55198e21519e5f915063f..pull/543131/head))
Merge: [`cd22ac254ca68b7a182796babc3b31c3cd6fb0f9`](https://github.com/NixOS/nixpkgs/commit/cd22ac254ca68b7a182796babc3b31c3cd6fb0f9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41135096366/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51pvgfgxc3hpswfjkxir3q3rnq7zhnbs-python3.14-unicode-segmentation-rs-1.0.0 \
  /nix/store/lz554qsyfnsfscj18lksaafxg41nfplk-python3.13-unicode-segmentation-rs-1.0.0-dist \
  /nix/store/bb7z2yzfkhzm1argfzkj5qd0pn95m7v6-python3.14-unicode-segmentation-rs-1.0.0-dist \
  /nix/store/hsv847mgmdqx625avr9qi2l8snrwzli2-python3.13-unicode-segmentation-rs-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jzaaz06z8jbwz9md4glvhzwzl1xdpknv-python3.13-unicode-segmentation-rs-1.0.0-dist \
  /nix/store/snzkys08yb6yblchcc09vg5zf2npiwx7-python3.14-unicode-segmentation-rs-1.0.0-dist \
  /nix/store/dv46yh8zsa5hz5fsxxddmwn5qzl929mm-python3.14-unicode-segmentation-rs-1.0.0 \
  /nix/store/r14qmypcqpwq27xvs5xsyxnnhv7xv3x2-python3.13-unicode-segmentation-rs-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffkc634pi52aa7zy9499lhgkdzsa3db3-python3.13-unicode-segmentation-rs-1.0.0 \
  /nix/store/v1q4bb2pa6mc2xd2zif7snpjp1n091lx-python3.14-unicode-segmentation-rs-1.0.0 \
  /nix/store/l490ralxxq7kam7dsnxr37z3547nccwi-python3.13-unicode-segmentation-rs-1.0.0-dist \
  /nix/store/fvnffsf5wkm3w64bfv825vragkh96qxc-python3.14-unicode-segmentation-rs-1.0.0-dist
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.translate-toolkit
- python314Packages.translate-toolkit
- python314Packages.weblate-language-data
- python314Packages.translation-finder
- weblate

  :white_check_mark: 2 packages built:

- python313Packages.unicode-segmentation-rs
- python314Packages.unicode-segmentation-rs

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.translate-toolkit
- python314Packages.translate-toolkit
- python314Packages.weblate-language-data
- python314Packages.translation-finder
- weblate

  :white_check_mark: 2 packages built:

- python313Packages.unicode-segmentation-rs
- python314Packages.unicode-segmentation-rs

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data

  :white_check_mark: 2 packages built:

- python313Packages.unicode-segmentation-rs
- python314Packages.unicode-segmentation-rs
