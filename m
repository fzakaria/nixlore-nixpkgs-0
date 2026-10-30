From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: 2.3.1 -> 2.4.0
Date: Fri, 30 Oct 2026 05:50:15 +0000
Message-ID: <580498.c6516000213@nixpkgs.nixlore.dev>
In-Reply-To: <580498@nixpkgs.nixlore.dev>
References: <580498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580498#issuecomment-6516000213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580498`
Commit: [`eb17a5802c8d21136fc4fdafb7d64402e4009fd8`](https://github.com/NixOS/nixpkgs/commit/eb17a5802c8d21136fc4fdafb7d64402e4009fd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb17a5802c8d21136fc4fdafb7d64402e4009fd8..pull/580498/head))
Merge: [`5d79523d2bb43d310dec578d32d6ff1a4743490e`](https://github.com/NixOS/nixpkgs/commit/5d79523d2bb43d310dec578d32d6ff1a4743490e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010192110/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43fr6k7g593iqcyp0s4v7xiay701xnqs-ctpv-1.1 \
  /nix/store/ayr4w85m52pjnhblm2bd0g6amy2ab6yb-ffmpegthumbnailer-2.4.0 \
  /nix/store/fym0h9jfjba3307f00iy8fz9yr61cwns-dux-files-2.0.0 \
  /nix/store/ndcp2ilywskg2d2b16aclh8k5kg54i6w-geeqie-3.3 \
  /nix/store/x4fxshrkv65118kwmfvz0z067lw48zvp-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/82apqmc3d6nhh5i65s3wnc6rwmawiwgh-tumbler-4.20.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c69wdcf9cl84cxnyl6gb7d38hkzam5hl-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/2ad52q3m8d8snz0zjzznyf08gdypkwzy-geeqie-3.3 \
  /nix/store/cjw11z5rk516i6mn6nwgc2afyqwfy3lh-ctpv-1.1 \
  /nix/store/bq255ap32scc9phsp49zx9k1cg2g5lp9-ffmpegthumbnailer-2.4.0 \
  /nix/store/78bkrbfxnc3yfxs3p8zhmyx110pk3lij-tumbler-4.20.2 \
  /nix/store/avmwfjk24fly6mjny2k1x71b1a3xda0y-dux-files-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lrixr85vf3zxigvd63m82809b7lka3yc-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/1y2g4ppdr04viv3zsj0v4k991bpva56n-ffmpegthumbnailer-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- ffmpegthumbnailer
- fzf-preview
- dux-files
- geeqie
- tumbler
- ctpv

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- ffmpegthumbnailer
- fzf-preview
- dux-files
- tumbler
- geeqie
- ctpv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ffmpegthumbnailer
- fzf-preview
