From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netclient: 1.7.0 -> 1.8.0
Date: Wed, 18 Nov 2026 21:22:13 +0000
Message-ID: <589654.c6992017746@nixpkgs.nixlore.dev>
In-Reply-To: <589654@nixpkgs.nixlore.dev>
References: <589654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589654#issuecomment-6992017746
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589654`
Commit: [`ee76bb9c08a9583a0f9f28c4cb1018a309db9fe4`](https://github.com/NixOS/nixpkgs/commit/ee76bb9c08a9583a0f9f28c4cb1018a309db9fe4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee76bb9c08a9583a0f9f28c4cb1018a309db9fe4..pull/589654/head))
Merge: [`a554d4364198d29826fa60fead8a8b1286669378`](https://github.com/NixOS/nixpkgs/commit/a554d4364198d29826fa60fead8a8b1286669378)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44399787044/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phjjla89sxpscf7qn0axbr0kaswji55l-netclient-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/77jn3whm3q3njd6kdj6zbvs1hfhnkkrx-netclient-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netclient

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netclient

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- netclient
