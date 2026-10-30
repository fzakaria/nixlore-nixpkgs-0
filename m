From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] promptfoo: 0.118.14 -> 0.125.1
Date: Fri, 30 Oct 2026 06:20:12 +0000
Message-ID: <580390.c6516392544@nixpkgs.nixlore.dev>
In-Reply-To: <580390@nixpkgs.nixlore.dev>
References: <580390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580390#issuecomment-6516392544
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580390`
Commit: [`fca85704db0f36ad32e36062b76d42e6416cee2d`](https://github.com/NixOS/nixpkgs/commit/fca85704db0f36ad32e36062b76d42e6416cee2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fca85704db0f36ad32e36062b76d42e6416cee2d..pull/580390/head))
Merge: [`d332fb08af5e48951f4e610498679665a2f69939`](https://github.com/NixOS/nixpkgs/commit/d332fb08af5e48951f4e610498679665a2f69939)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011873828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sigf6qqzqk3z66g25n5nmn3wr1pg3gj2-promptfoo-0.125.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0w4xg9khvfwgl66bsiy7b0bys6c1djn-promptfoo-0.125.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahbhw8dr3gyv814b98ixyy8cr8lmg9dw-promptfoo-0.125.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- promptfoo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- promptfoo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- promptfoo
