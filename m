From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvgm: 0-unstable-2026-10-26 -> 0-unstable-2026-11-04
Date: Wed, 11 Nov 2026 14:19:16 +0000
Message-ID: <584631.c6798279210@nixpkgs.nixlore.dev>
In-Reply-To: <584631@nixpkgs.nixlore.dev>
References: <584631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584631#issuecomment-6798279210
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584631`
Commit: [`bc75eb870ee9286b013b8bbc99b8f1b89a491419`](https://github.com/NixOS/nixpkgs/commit/bc75eb870ee9286b013b8bbc99b8f1b89a491419) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc75eb870ee9286b013b8bbc99b8f1b89a491419..pull/584631/head))
Merge: [`8154d40a045b1d8df6bb71cc387a0d29c3a896d9`](https://github.com/NixOS/nixpkgs/commit/8154d40a045b1d8df6bb71cc387a0d29c3a896d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43036082918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xnp3p5wy14s3n7dl53payhiik1n28d0-vgmplay-libvgm-0.52.0-unstable-2026-10-07 \
  /nix/store/vfz57i1iry3zmy5xk7k31pxzzdcy64ix-libvgm-0-unstable-2026-11-04-dev \
  /nix/store/bl644p859nmsmndmpijb0ipps41gwz4n-fmtoy-0-unstable-2024-12-15 \
  /nix/store/5hbp0jgar774r4b14ry6fzf4pfi8dscn-libvgm-0-unstable-2026-11-04 \
  /nix/store/jh7nlgm5x0rlly296dn1lcraxk1lkhbl-mmlgui-210420-preview-unstable-2026-01-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a19r7sg5xri8m0xxbhr19naxhag6a2pr-libvgm-0-unstable-2026-11-04-dev \
  /nix/store/51c48wwan1d1mb8zyf29ch2pg4pqk333-vgmplay-libvgm-0.52.0-unstable-2026-10-07 \
  /nix/store/x3p59k530pr3pkca9cf88r7pn6xmk3jc-libvgm-0-unstable-2026-11-04 \
  /nix/store/b8dspim5l8l2x134ria2lwcma39qzmdk-mmlgui-210420-preview-unstable-2026-01-09 \
  /nix/store/vsfv0sn0ilj59abn717dbgm66b7kh7dp-fmtoy-0-unstable-2024-12-15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/256zwrhvyl9zqd0m3bbxzlapzf7wghia-vgmplay-libvgm-0.52.0-unstable-2026-10-07 \
  /nix/store/n2vxcx8wd1kpr7is6zbzqgipfkxqhfap-libvgm-0-unstable-2026-11-04-dev \
  /nix/store/rp1pw57hjzma3dwyzcy10a3nsi8yfx3q-mmlgui-210420-preview-unstable-2026-01-09 \
  /nix/store/ba2bf3032vlwcpy3jyfdcaym95gr4yr0-libvgm-0-unstable-2026-11-04
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libvgm
- vgmplay-libvgm
- fmtoy
- mmlgui

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fmtoy
- libvgm
- vgmplay-libvgm
- mmlgui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- libvgm
- mmlgui
- vgmplay-libvgm
