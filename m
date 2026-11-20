From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tantivy-go: 1.0.6 -> 1.0.7
Date: Fri, 20 Nov 2026 20:52:57 +0000
Message-ID: <590895.c7050351848@nixpkgs.nixlore.dev>
In-Reply-To: <590895@nixpkgs.nixlore.dev>
References: <590895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590895#issuecomment-7050351848
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590895`
Commit: [`28679158ea6610eaefcca1455d117bc752ab1167`](https://github.com/NixOS/nixpkgs/commit/28679158ea6610eaefcca1455d117bc752ab1167) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28679158ea6610eaefcca1455d117bc752ab1167..pull/590895/head))
Merge: [`91f90017ab870292a19be340c471dfee687e39bf`](https://github.com/NixOS/nixpkgs/commit/91f90017ab870292a19be340c471dfee687e39bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44812134899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lv5nfp3s0i066484s1pzp9bjkg64ybv6-tantivy-go-1.0.7 \
  /nix/store/s1l9zw8sq7ci4i9f1n8bnkcjr999a9r5-anytype-0.57.7 \
  /nix/store/l3n930bsyn1rar7i08ykykk3l1bl55ad-anytype-heart-0.51.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/272g8mafkvahkpcg5i5iaxxfihz1y64h-anytype-heart-0.51.7 \
  /nix/store/90ljjj009l3ir4bw03562x0zgh6l0pf8-tantivy-go-1.0.7 \
  /nix/store/y8f0alxhl7q084qjnqhynrw55wyy3mcl-anytype-0.57.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y6c2xglh1blkrjh2pfglgcwvgq93nxs7-tantivy-go-1.0.7 \
  /nix/store/qv6nhx3qzpxf349nv8i11n6h14z3wxm5-anytype-cli-0.4.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- anytype-cli

  :white_check_mark: 3 packages built:

- tantivy-go
- anytype-heart
- anytype

---
### `aarch64-linux`

  :x: 1 package failed to build:

- anytype-cli

  :white_check_mark: 3 packages built:

- tantivy-go
- anytype-heart
- anytype

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- anytype-cli
- tantivy-go
