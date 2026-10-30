From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: 5.6.6 -> 5.6.8
Date: Fri, 30 Oct 2026 06:04:07 +0000
Message-ID: <579777.c6516177438@nixpkgs.nixlore.dev>
In-Reply-To: <579777@nixpkgs.nixlore.dev>
References: <579777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579777#issuecomment-6516177438
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579777`
Commit: [`c64c3fe952312faab3e9862857fef9b219d6afa8`](https://github.com/NixOS/nixpkgs/commit/c64c3fe952312faab3e9862857fef9b219d6afa8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c64c3fe952312faab3e9862857fef9b219d6afa8..pull/579777/head))
Merge: [`6eb58fdaa2b7856c6500b52a2b06fd93070c6ae0`](https://github.com/NixOS/nixpkgs/commit/6eb58fdaa2b7856c6500b52a2b06fd93070c6ae0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011599085/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnvyz2wc4d0qdwjp9zc77rj51cnq755i-media-downloader-5.6.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qax1l7b4cgwsxxv4fckgm28m8h5p9fq0-media-downloader-5.6.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- media-downloader

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- media-downloader
