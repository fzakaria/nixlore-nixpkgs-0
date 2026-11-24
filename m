From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 26.10.30 -> 26.11.15
Date: Tue, 24 Nov 2026 22:18:16 +0000
Message-ID: <592428.c7146063884@nixpkgs.nixlore.dev>
In-Reply-To: <592428@nixpkgs.nixlore.dev>
References: <592428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592428#issuecomment-7146063884
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592428`
Commit: [`e38bd5a35854327ee113b012362a568b2a7e00b3`](https://github.com/NixOS/nixpkgs/commit/e38bd5a35854327ee113b012362a568b2a7e00b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e38bd5a35854327ee113b012362a568b2a7e00b3..pull/592428/head))
Merge: [`9ff498534d1681bad9ce448189adf51f4fe438e5`](https://github.com/NixOS/nixpkgs/commit/9ff498534d1681bad9ce448189adf51f4fe438e5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45495973033/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/24yrwr3jm48h6vfxabgzkdv6qb7b3sp5-shotcut-26.11.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yqmiajmdkd3f5hck9fmb1cfszvd324k5-shotcut-26.11.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gbyxzgbqd9cb19n7ggy479psjm623p35-shotcut-26.11.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shotcut

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shotcut

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shotcut
