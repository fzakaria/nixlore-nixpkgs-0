From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-tql: 1.2.0 -> 1.2.1
Date: Fri, 13 Nov 2026 08:18:00 +0000
Message-ID: <587240.c6847791469@nixpkgs.nixlore.dev>
In-Reply-To: <587240@nixpkgs.nixlore.dev>
References: <587240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587240#issuecomment-6847791469
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587240`
Commit: [`bcc457f1a44f000676177e743f92c1458d7505e8`](https://github.com/NixOS/nixpkgs/commit/bcc457f1a44f000676177e743f92c1458d7505e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcc457f1a44f000676177e743f92c1458d7505e8..pull/587240/head))
Merge: [`365c2a9cd5ed296e43825afbb5836ad2dd342ab4`](https://github.com/NixOS/nixpkgs/commit/365c2a9cd5ed296e43825afbb5836ad2dd342ab4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43391310312/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkf6l0clgrxa3v59k2p9inm3r2bb6ag3-diffsitter-0.8.4 \
  /nix/store/38ldfn6ys18i9dfm7yav2rgd4y8jh4b7-python3.14-tree-sitter-tql-1.2.1-dist \
  /nix/store/56z54kbqgs0g1mbb3jplkz1hrywkg3k9-steelix-0-unstable-2026-10-22 \
  /nix/store/6yiy73avzgpaw68qdi1r7d08g3s1fqkr-python3.14-tree-sitter-tql-1.2.1 \
  /nix/store/pk6k4rzqq3nk2afvjyb6sh0qhxqrs04c-python3.13-tree-sitter-tql-1.2.1-dist \
  /nix/store/5mnca8b5cqn4czar1rdz71rxvwzw7qim-tree-sitter-tql-1.2.1 \
  /nix/store/c0rilja7dnbldhspwlfrjklwkvnx0sax-python3.13-tree-sitter-tql-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vp8ij7x4ahjl3rpr6m3j9bn620x3xfg-python3.13-tree-sitter-tql-1.2.1-dist \
  /nix/store/z4srn6h4qdhbrp238hybpy3xnqyhi0fi-python3.14-tree-sitter-tql-1.2.1-dist \
  /nix/store/9cbghwdml3c5ify356dlq3i4h9nknyz2-tree-sitter-tql-1.2.1 \
  /nix/store/ra8jz7izv0hdcbx743jjl86srqq06w4j-steelix-0-unstable-2026-10-22 \
  /nix/store/w62dxsx5cv8i4kqz0nb6m944ssjshpf5-diffsitter-0.8.4 \
  /nix/store/i16fq4m3c6fwr81f4kdb8ac5nsci62nj-python3.13-tree-sitter-tql-1.2.1 \
  /nix/store/17wlgmzqz657p9m7z6bx9zgfqhmf1fzs-python3.14-tree-sitter-tql-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y46khngp6lpjbvv17v0yxjn9ipyx67q3-tree-sitter-tql-1.2.1 \
  /nix/store/3qbq3bngdiilz1v2vs3392gszni3clg0-python3.13-tree-sitter-tql-1.2.1 \
  /nix/store/vn20ym25r7xhxawivp3slv3bdqapq2jv-steelix-0-unstable-2026-10-22 \
  /nix/store/jvn1il7vrs9iywkwjx3g7bh5hka9473n-diffsitter-0.8.4 \
  /nix/store/assi32z6hh4ss0v1y9qprpbksgdwkh8r-python3.14-tree-sitter-tql-1.2.1 \
  /nix/store/87y8dcdgb930jvbds2p8bxjfxdbjk0mk-python3.13-tree-sitter-tql-1.2.1-dist \
  /nix/store/1vpqhr9pzq5m4wgmim5pv67gx9aiwhil-python3.14-tree-sitter-tql-1.2.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tql
- python314Packages.tree-sitter-grammars.tree-sitter-tql
- python313Packages.tree-sitter-grammars.tree-sitter-tql

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tql
- python313Packages.tree-sitter-grammars.tree-sitter-tql
- python314Packages.tree-sitter-grammars.tree-sitter-tql

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-tql
- python314Packages.tree-sitter-grammars.tree-sitter-tql
- steelix
- tree-sitter-grammars.tree-sitter-tql
