From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sox_ng: 14.8.1 -> 14.9.0.1
Date: Thu, 26 Nov 2026 04:11:44 +0000
Message-ID: <592812.c7182379336@nixpkgs.nixlore.dev>
In-Reply-To: <592812@nixpkgs.nixlore.dev>
References: <592812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592812#issuecomment-7182379336
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592812`
Commit: [`6eff30baf3ba3ab9fcfad6d53ce0107167bb0db7`](https://github.com/NixOS/nixpkgs/commit/6eff30baf3ba3ab9fcfad6d53ce0107167bb0db7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6eff30baf3ba3ab9fcfad6d53ce0107167bb0db7..pull/592812/head))
Merge: [`22e7882ecfc5e66b8a4f34c17ea06fc19afb47b9`](https://github.com/NixOS/nixpkgs/commit/22e7882ecfc5e66b8a4f34c17ea06fc19afb47b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45751981627/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvqlp34a7qqmv5vm0qk7xp8np595q84w-sox-14.9.0 \
  /nix/store/r7dbx32g7y4f8c2ix49rx2anzdszmmww-sox-14.9.0-man \
  /nix/store/krj2hias331y15arqnj1ca5vd964s6lb-caesura-0.33.1 \
  /nix/store/012sn651rk2gbi4f869k7rhk8ni5r9lj-sox-14.9.0-lib \
  /nix/store/cbaqy2hzmkmg1qjd6sca1b62lisw0qqq-sox-14.9.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jac563bih16s965c47xvjfxyk7hn1g25-sox-14.9.0-lib \
  /nix/store/v4plqnh7vbi2284jm9iqdyxf09gd7d54-sox-14.9.0-dev \
  /nix/store/pwzh450n49gy58q56h6jrz1jrvrxcdvg-sox-14.9.0 \
  /nix/store/27xpvdcy137v3mk0axdva6mvxx0sdlvm-sox-14.9.0-man \
  /nix/store/xbqbdmcm7yw16dwpywmnng3d573bkkf2-caesura-0.33.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ginnjcdqjb3hdimkizlcic1rkwvf02ih-sox-14.9.0-dev \
  /nix/store/0s1l8nhbx7pp2546h6hzz4by6m3vs4j1-sox-14.9.0-man \
  /nix/store/jlqcg67pvr29h24a3074jf45h2w51kza-sox-14.9.0 \
  /nix/store/ifmw6p5kfhl5ah0545cccawiyk1ibwfd-sox-14.9.0-lib \
  /nix/store/734cq0318psshp7c99lwahp6qfd5wchp-caesura-0.33.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sox_ng
- caesura

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sox_ng
- caesura

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- caesura
- sox_ng
