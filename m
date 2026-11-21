From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npiet: 1.3f -> 1.3h
Date: Sat, 21 Nov 2026 01:00:07 +0000
Message-ID: <590178.c7054689073@nixpkgs.nixlore.dev>
In-Reply-To: <590178@nixpkgs.nixlore.dev>
References: <590178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590178#issuecomment-7054689073
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590178`
Commit: [`424beb724d41ca05a95b82b0eb696a9e25ca3925`](https://github.com/NixOS/nixpkgs/commit/424beb724d41ca05a95b82b0eb696a9e25ca3925) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/424beb724d41ca05a95b82b0eb696a9e25ca3925..pull/590178/head))
Merge: [`3477bc40d635e00978996f4a039eaac6f3508892`](https://github.com/NixOS/nixpkgs/commit/3477bc40d635e00978996f4a039eaac6f3508892)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44843671798/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5qvipfgadag227wk8739yyfj9mf4m5y-npiet-1.3h
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hkcxf9yhv0sbiv12cm3pxvphh5605az4-npiet-1.3h
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qkv6navh411f3cj0v390qb0j4jdnphn1-npiet-1.3h
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- npiet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- npiet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- npiet
