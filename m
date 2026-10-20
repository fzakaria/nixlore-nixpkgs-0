From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-cue: 0.1.0 -> 0.2.0
Date: Tue, 20 Oct 2026 06:30:21 +0000
Message-ID: <574501.c6284898780@nixpkgs.nixlore.dev>
In-Reply-To: <574501@nixpkgs.nixlore.dev>
References: <574501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574501#issuecomment-6284898780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574501`
Commit: [`beeec0a53c5420b82c4ee09bd98e58a9144ae378`](https://github.com/NixOS/nixpkgs/commit/beeec0a53c5420b82c4ee09bd98e58a9144ae378) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/beeec0a53c5420b82c4ee09bd98e58a9144ae378..pull/574501/head))
Merge: [`99a1220d2ee4176c531b59f2dbb769286991c511`](https://github.com/NixOS/nixpkgs/commit/99a1220d2ee4176c531b59f2dbb769286991c511)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39378850000/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zdnvjaiazshp765pyfr5jdqanz401b77-python3.14-tree-sitter-cue-0.2.0 \
  /nix/store/nkjrmnid3xsk86fnrav5m4yc1yn375c3-evil-helix-20250915 \
  /nix/store/xhs4hgwh1bcwclf3gz17cfw15q526czi-python3.14-tree-sitter-cue-0.2.0-dist \
  /nix/store/6n5c5siq5bzxipyafcxcdvssgkrb72cc-helix-25.07.1 \
  /nix/store/9qyawvqaikvabzsrfpi7zilx404flgyn-tree-sitter-cue-0.2.0 \
  /nix/store/mdl51bp95a1j8ny7sic3bami7xhmhfli-python3.13-tree-sitter-cue-0.2.0-dist \
  /nix/store/i44bfg86yzal9dl23vkdriv2zynp30jy-steelix-0-unstable-2026-10-18 \
  /nix/store/mvi5dirlpzs33lzvdzhknmpgarr8qfnz-python3.13-tree-sitter-cue-0.2.0 \
  /nix/store/8wgzqy9prxfwf6gczzki5i55x8qp2nvs-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzr8aynk6f3a0d3l92ngbcywisdv92cf-python3.14-tree-sitter-cue-0.2.0-dist \
  /nix/store/41cygh4i7h2aa7q0rn2pcc87ij1dfbjr-python3.13-tree-sitter-cue-0.2.0-dist \
  /nix/store/yqlpnfwp0q24hlwvi0512xdaajwgmzsf-steelix-0-unstable-2026-10-18 \
  /nix/store/mkyxgh2d3kkp6icjj2f6rmwxyw26n86z-tree-sitter-cue-0.2.0 \
  /nix/store/a5v3jkgrwrrggr780c6xm7dx4i3hpfgn-diffsitter-0.8.4 \
  /nix/store/33zrpxglkr0gcrix2bc5wci245d6aisp-evil-helix-20250915 \
  /nix/store/fwpfg84mwwldmq9h22bvv9bcyfhraj3f-helix-25.07.1 \
  /nix/store/k9s5b75a3qizvsjqiyj89135b3gginfg-python3.13-tree-sitter-cue-0.2.0 \
  /nix/store/3iycss0h5bwb14sxza7vgwx1m76s4p69-python3.14-tree-sitter-cue-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rs5is3jzm2mqmni3xrxi8qqahd2s0a39-helix-25.07.1 \
  /nix/store/m1whd8hss99mncz6y9bm8lhg8imcpz7l-steelix-0-unstable-2026-10-18 \
  /nix/store/xb1ry8z71p50bb6nrrzbb75f2c9qbaxj-evil-helix-20250915 \
  /nix/store/kh2hk5f8z9z3ylcqrf2j7lrb07x8x6xy-diffsitter-0.8.4 \
  /nix/store/hv1kqx21xspa2l6mqxdql5gicfv6vql6-python3.13-tree-sitter-cue-0.2.0 \
  /nix/store/4nckfqjqf0d8s3l8vr1wxlii96irpcw1-tree-sitter-cue-0.2.0 \
  /nix/store/1ag33c3v09mfck32w2bnf6kq5fm711v0-python3.14-tree-sitter-cue-0.2.0-dist \
  /nix/store/6mrds99fhxqi00qxhn11wlmcjnddmf54-python3.13-tree-sitter-cue-0.2.0-dist \
  /nix/store/dkqwj42qdhr6n4fajhgv8mr2z1i15yhz-python3.14-tree-sitter-cue-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- helix
- evil-helix
- steelix
- tree-sitter-grammars.tree-sitter-cue
- python313Packages.tree-sitter-grammars.tree-sitter-cue
- python314Packages.tree-sitter-grammars.tree-sitter-cue

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-cue
- python314Packages.tree-sitter-grammars.tree-sitter-cue
- python313Packages.tree-sitter-grammars.tree-sitter-cue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-cue
- python314Packages.tree-sitter-grammars.tree-sitter-cue
- steelix
- tree-sitter-grammars.tree-sitter-cue
