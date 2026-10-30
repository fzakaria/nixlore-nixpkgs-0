From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: 0.8.5 -> 0.8.9
Date: Fri, 30 Oct 2026 17:49:07 +0000
Message-ID: <570074.c6529605848@nixpkgs.nixlore.dev>
In-Reply-To: <570074@nixpkgs.nixlore.dev>
References: <570074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570074#issuecomment-6529605848
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030174907.kiacYShJeYO1Ibs7XYGigB0acpU-wJsGowOIH4B5f38@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570074`
Commit: [`988945b86910752d956bdcac229c4a6c6154967e`](https://github.com/NixOS/nixpkgs/commit/988945b86910752d956bdcac229c4a6c6154967e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/988945b86910752d956bdcac229c4a6c6154967e..pull/570074/head))
Merge: [`55049447c5b11fa9dd0cb6caa353af92de9179e9`](https://github.com/NixOS/nixpkgs/commit/55049447c5b11fa9dd0cb6caa353af92de9179e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41099308872/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8v6151zxms664jgkr3mpsx50q1pf8qn8-myanon-0.8.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/827wdx459224qw3wgx1985zw6x9g0yzh-myanon-0.8.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g48lvdll4amxjp6ym8ihga49r21d1ifi-myanon-0.8.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- myanon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- myanon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- myanon
