From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monit: 6.0.0 -> 6.1.0
Date: Fri, 20 Nov 2026 22:47:37 +0000
Message-ID: <590451.c7052489818@nixpkgs.nixlore.dev>
In-Reply-To: <590451@nixpkgs.nixlore.dev>
References: <590451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590451#issuecomment-7052489818
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590451`
Commit: [`d61a018c1339c01c29dbfbd4c261ee43dc25fcd8`](https://github.com/NixOS/nixpkgs/commit/d61a018c1339c01c29dbfbd4c261ee43dc25fcd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d61a018c1339c01c29dbfbd4c261ee43dc25fcd8..pull/590451/head))
Merge: [`4ef39827396378c5cdfcf8a37f7f848a55e31b9f`](https://github.com/NixOS/nixpkgs/commit/4ef39827396378c5cdfcf8a37f7f848a55e31b9f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44830625579/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p8is90m1z34457094qz8imlhhckx5gbs-monit-6.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z5f0acy8czjz8akz7wgs9v16c01994h3-monit-6.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fb6bbyx44hfxz5fdgq17r3rhif4d41d0-monit-6.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- monit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- monit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- monit
