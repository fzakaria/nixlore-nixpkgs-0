From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: 5.128.0 -> 5.129.0
Date: Sun, 22 Nov 2026 08:50:56 +0000
Message-ID: <591588.c7076774032@nixpkgs.nixlore.dev>
In-Reply-To: <591588@nixpkgs.nixlore.dev>
References: <591588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591588#issuecomment-7076774032
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591588`
Commit: [`dbe2bc1bfdbb737dfaea6d4dcde5dfb27865069f`](https://github.com/NixOS/nixpkgs/commit/dbe2bc1bfdbb737dfaea6d4dcde5dfb27865069f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbe2bc1bfdbb737dfaea6d4dcde5dfb27865069f..pull/591588/head))
Merge: [`bbd75d747e89173745978bbf2dcdf8de2db94f5a`](https://github.com/NixOS/nixpkgs/commit/bbd75d747e89173745978bbf2dcdf8de2db94f5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45003623377/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ckvd8x5r1y2h72fmln67z8rb7dx67nw-yandex-music-5.128.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i50lrh7jdsj25dsa83ajh7pb4rp2d5d2-yandex-music-5.128.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yandex-music

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yandex-music

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- yandex-music
