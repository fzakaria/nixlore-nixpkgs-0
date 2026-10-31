From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray: 5.49.0 -> 5.57.2
Date: Sat, 31 Oct 2026 03:57:08 +0000
Message-ID: <521902.c6538698604@nixpkgs.nixlore.dev>
In-Reply-To: <521902@nixpkgs.nixlore.dev>
References: <521902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521902#issuecomment-6538698604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 521902`
Commit: [`13fd6e5d59efc510dde3421506aad8a62206c93d`](https://github.com/NixOS/nixpkgs/commit/13fd6e5d59efc510dde3421506aad8a62206c93d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13fd6e5d59efc510dde3421506aad8a62206c93d..pull/521902/head))
Merge: [`883f7b5c7893368ad507e35a2ca986f55aa3327d`](https://github.com/NixOS/nixpkgs/commit/883f7b5c7893368ad507e35a2ca986f55aa3327d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41163793879/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/745frjnnbfd2fflg2wyvyzh0nxzh6kgv-v2raya-2.2.7.5 \
  /nix/store/1lkj0aqc8biaa18z0q184xq2mxzksqfl-v2ray-core-5.55.0 \
  /nix/store/xrd4hhqb40bmdcfmsn6d0m5d9712kdc1-ivpn-service-3.16.1 \
  /nix/store/l9dggw96f5k24p9wyh7k020n48xqi92x-ivpn-ui-3.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hwbm9and8m9jrzsc02z1g1nsv21364wf-v2raya-2.2.7.5 \
  /nix/store/18llmpaigc9mik598pm6kgnl0f332q1l-v2ray-core-5.55.0 \
  /nix/store/p2blbrdrfzzl2pwarvb1n4pkfwjd5vj6-ivpn-service-3.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f1m5waybfpimwxc4y3ywwrqa4zmb6896-v2ray-core-5.55.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- v2ray
- v2raya
- ivpn-service
- ivpn-ui

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- v2ray
- v2raya
- ivpn-service

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- v2ray
