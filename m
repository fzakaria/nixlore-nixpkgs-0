From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-delinker-extension: 0.9.2 -> 0.9.3
Date: Tue, 03 Nov 2026 11:04:37 +0000
Message-ID: <581155.c6602114601@nixpkgs.nixlore.dev>
In-Reply-To: <581155@nixpkgs.nixlore.dev>
References: <581155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581155#issuecomment-6602114601
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581155`
Commit: [`88138a52939e2bf800a9b0e046ef318f812416d3`](https://github.com/NixOS/nixpkgs/commit/88138a52939e2bf800a9b0e046ef318f812416d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88138a52939e2bf800a9b0e046ef318f812416d3..pull/581155/head))
Merge: [`ef76e5a6441e24f07f27c9f8cfc15f381a48f554`](https://github.com/NixOS/nixpkgs/commit/ef76e5a6441e24f07f27c9f8cfc15f381a48f554)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41623001585/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g16m9xszh1vmj64ygjlh5fzp9ybdblh7-ghidra-delinker-extension-0.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cihfxq508rp6g8ak8h4w2yy16kralv2n-ghidra-delinker-extension-0.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidra-delinker-extension

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.ghidra-delinker-extension

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghidra-extensions.ghidra-delinker-extension
