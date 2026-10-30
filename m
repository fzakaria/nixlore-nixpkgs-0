From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdaq: 3.0.27 -> 3.0.29
Date: Fri, 30 Oct 2026 05:27:31 +0000
Message-ID: <580489.c6515716861@nixpkgs.nixlore.dev>
In-Reply-To: <580489@nixpkgs.nixlore.dev>
References: <580489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580489#issuecomment-6515716861
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580489`
Commit: [`7408be4916006348a3a1e416f9e0e8397c9a244f`](https://github.com/NixOS/nixpkgs/commit/7408be4916006348a3a1e416f9e0e8397c9a244f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7408be4916006348a3a1e416f9e0e8397c9a244f..pull/580489/head))
Merge: [`a2a758299dee95b96cf838eaa86af6f1cd13f9e6`](https://github.com/NixOS/nixpkgs/commit/a2a758299dee95b96cf838eaa86af6f1cd13f9e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007761945/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jx6gm1sr6hgqhzlw8vdwfa4v4nw5xrj-libdaq-3.0.28-dev \
  /nix/store/q8axz4p59lrbqs1sxfkv2fkf8x0ki5il-libdaq-3.0.28 \
  /nix/store/00p6yc30yhrmcjnwi0vi18nbyhxx47aq-libdaq-3.0.28-lib
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4nc36nrp3fg82lf8n22qik869bvnv1g-libdaq-3.0.28-dev \
  /nix/store/p8swxd8hsp638vqqvij1xzhnjw9sidh4-libdaq-3.0.28 \
  /nix/store/9ryq4py2wkqv28phi8xcdgiavjzyhl6c-libdaq-3.0.28-lib
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- snort

  :white_check_mark: 1 package built:

- libdaq

---
### `aarch64-linux`

  :x: 1 package failed to build:

- snort

  :white_check_mark: 1 package built:

- libdaq
