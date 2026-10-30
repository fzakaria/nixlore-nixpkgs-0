From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-scfg: 0-unstable-2025-10-29 -> 1.0
Date: Fri, 30 Oct 2026 20:22:04 +0000
Message-ID: <557214.c6532693378@nixpkgs.nixlore.dev>
In-Reply-To: <557214@nixpkgs.nixlore.dev>
References: <557214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557214#issuecomment-6532693378
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 557214`
Commit: [`3080489fc9f98352a7c5ba80bf28bc700e2dec0f`](https://github.com/NixOS/nixpkgs/commit/3080489fc9f98352a7c5ba80bf28bc700e2dec0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3080489fc9f98352a7c5ba80bf28bc700e2dec0f..pull/557214/head))
Merge: [`9251ecd5a662fee99b4702261ea51232c8955235`](https://github.com/NixOS/nixpkgs/commit/9251ecd5a662fee99b4702261ea51232c8955235)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41121708519/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxdhwaissmwphqagyxb92sph2g31cy7n-tree-sitter-scfg-1.0 \
  /nix/store/aaiyv7hla05p2zcckrinpinmi0kqiwn4-python3.13-tree-sitter-scfg-1.0 \
  /nix/store/xpbqac8c4bq6cqa7ivrj3qjk74gpkmpr-python3.14-tree-sitter-scfg-1.0-dist \
  /nix/store/34bzsdp9msgzl2n5fmi2awv3cd6s8l6m-diffsitter-0.8.4 \
  /nix/store/vjki3r5jwmkl94k21vr71sq8ha7vgmmm-python3.14-tree-sitter-scfg-1.0 \
  /nix/store/1kljsp51fgd7mmkgprjw4r1c7yjcna9h-python3.13-tree-sitter-scfg-1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sdnjyhmcb9iwhm5xd0ll428s61vrsfni-python3.13-tree-sitter-scfg-1.0-dist \
  /nix/store/1wbrv9ibqygfkf8sfvv2k00i4gh48shx-python3.14-tree-sitter-scfg-1.0-dist \
  /nix/store/k360jwv4lqxpc4vj154c27ag9sfnkyk2-tree-sitter-scfg-1.0 \
  /nix/store/8y42manj812n4x5ry1sa765hbbp5blah-python3.13-tree-sitter-scfg-1.0 \
  /nix/store/wd5q91nriaipmn76vs6sr0v9r9rsz821-python3.14-tree-sitter-scfg-1.0 \
  /nix/store/h33smizaf9pm6hypb8zhls90zxifs76f-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/251d81q12wy4ymhq827nsf68pvd62w63-python3.13-tree-sitter-scfg-1.0-dist \
  /nix/store/90h38f6clqgjlfkvcqxack5kc4g7ygk2-python3.14-tree-sitter-scfg-1.0 \
  /nix/store/l2d68vcdlp35idhhhx0saym8a1si542m-python3.14-tree-sitter-scfg-1.0-dist \
  /nix/store/rir833w2innzl23kwrjrs7hxq8i588ip-diffsitter-0.8.4 \
  /nix/store/2c8bvz7nqdgvr2ph0xsbk2id8rmvij3a-python3.13-tree-sitter-scfg-1.0 \
  /nix/store/b5sl253i263m6vdk07mrxl9jgrilj2jx-tree-sitter-scfg-1.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-scfg
- python313Packages.tree-sitter-grammars.tree-sitter-scfg
- python314Packages.tree-sitter-grammars.tree-sitter-scfg

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-scfg
- python313Packages.tree-sitter-grammars.tree-sitter-scfg
- python314Packages.tree-sitter-grammars.tree-sitter-scfg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-scfg
- python314Packages.tree-sitter-grammars.tree-sitter-scfg
- tree-sitter-grammars.tree-sitter-scfg
