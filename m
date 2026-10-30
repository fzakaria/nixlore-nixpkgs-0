From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postcss: 8.5.28 -> 8.5.33
Date: Fri, 30 Oct 2026 17:29:22 +0000
Message-ID: <570532.c6529094571@nixpkgs.nixlore.dev>
In-Reply-To: <570532@nixpkgs.nixlore.dev>
References: <570532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570532#issuecomment-6529094571
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570532`
Commit: [`806a44453c23975e18f210bbe6809be67714518d`](https://github.com/NixOS/nixpkgs/commit/806a44453c23975e18f210bbe6809be67714518d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/806a44453c23975e18f210bbe6809be67714518d..pull/570532/head))
Merge: [`03ec3ee7b558765cc0e9d9d3506fef9f11e74646`](https://github.com/NixOS/nixpkgs/commit/03ec3ee7b558765cc0e9d9d3506fef9f11e74646)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41098406325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9433s9jkp0lydyx104609qaha6aj3d1-postcss-8.5.32
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/81x6hj3d6avvdavvy8909rxsi6j22f4l-postcss-8.5.32
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1k5ghjlyw8vndwpkwj3f9610scnx5lzk-postcss-8.5.32
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- postcss

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- postcss

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- postcss
