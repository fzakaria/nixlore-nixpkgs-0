From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.70.0 -> 2.76.0
Date: Fri, 23 Oct 2026 21:51:36 +0000
Message-ID: <575797.c6375469901@nixpkgs.nixlore.dev>
In-Reply-To: <575797@nixpkgs.nixlore.dev>
References: <575797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575797#issuecomment-6375469901
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 575797`
Commit: [`1ad64e06449ce79d21c03358a36ef813c1da95ef`](https://github.com/NixOS/nixpkgs/commit/1ad64e06449ce79d21c03358a36ef813c1da95ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ad64e06449ce79d21c03358a36ef813c1da95ef..pull/575797/head))
Merge: [`1d94de3f97108fe319bd24dd29fdd2d87123c9e2`](https://github.com/NixOS/nixpkgs/commit/1d94de3f97108fe319bd24dd29fdd2d87123c9e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40028773445/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xrvi4b331ljkj8m1mj5zj83klapaskl7-zennotes-desktop-2.75.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62ad1xclrb2c8lgwaykjhhdpmp3p2h28-zennotes-desktop-2.75.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9zg4ynypkyiy6pmxnsy67rf6wvl4mrk-zennotes-desktop-2.75.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zennotes-desktop
