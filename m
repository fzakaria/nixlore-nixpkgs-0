From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.17.8 -> 1.17.10
Date: Fri, 30 Oct 2026 08:14:28 +0000
Message-ID: <579867.c6518270120@nixpkgs.nixlore.dev>
In-Reply-To: <579867@nixpkgs.nixlore.dev>
References: <579867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579867#issuecomment-6518270120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579867`
Commit: [`45f05bc37fc224b5e42fcc76c60e1c576c3c6390`](https://github.com/NixOS/nixpkgs/commit/45f05bc37fc224b5e42fcc76c60e1c576c3c6390) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45f05bc37fc224b5e42fcc76c60e1c576c3c6390..pull/579867/head))
Merge: [`5958325bf97a8fceace801328caa609489d73729`](https://github.com/NixOS/nixpkgs/commit/5958325bf97a8fceace801328caa609489d73729)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41022445468/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ha2v2yyvyx2g7cf8sbcwryjdkzb1q238-go-ethereum-1.17.10 \
  /nix/store/86fwgpp3xpggbsan044qnr17klipxpv0-go-ethereum-1.17.10-geth
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vc64r74fmq02269gqqqrb58z5zd5hyhn-go-ethereum-1.17.10 \
  /nix/store/kxalg11l1bs87f08raclx7yhyms0p1i3-go-ethereum-1.17.10-geth
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ikjzssjvnafmsf58zxs1hany951fdq9-go-ethereum-1.17.10-geth \
  /nix/store/8d55gvgvam5bv6ff4z7amgbpgihij96k-go-ethereum-1.17.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-ethereum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-ethereum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-ethereum
