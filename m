From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-markdown-inline: 0.5.3 -> 0.5.4
Date: Sun, 25 Oct 2026 09:07:47 +0000
Message-ID: <578281.c6395756849@nixpkgs.nixlore.dev>
In-Reply-To: <578281@nixpkgs.nixlore.dev>
References: <578281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578281#issuecomment-6395756849
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578281`
Commit: [`56aed46fdaf510aa047da031e408804dedf239dd`](https://github.com/NixOS/nixpkgs/commit/56aed46fdaf510aa047da031e408804dedf239dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56aed46fdaf510aa047da031e408804dedf239dd..pull/578281/head))
Merge: [`ca66af9f9f5dca0b39b8da04bcfa84af724a52e6`](https://github.com/NixOS/nixpkgs/commit/ca66af9f9f5dca0b39b8da04bcfa84af724a52e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40178059226/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qz5460vmqafv6cyjzcrx9624xw8rfb06-evil-helix-20250915 \
  /nix/store/awrqwjkf8kpcm5gkrw98mws2bq4i8i6c-helix-25.07.1 \
  /nix/store/yak0qs0df12cjik8q4yyy6dsd0yw4yyk-python3.14-tree-sitter-markdown-inline-0.5.4-dist \
  /nix/store/xn23lavy6ai6764x7zzykg5660bww4yy-steelix-0-unstable-2026-10-18 \
  /nix/store/wgr8k63zgqwzj0kbic4j58xi33cb309i-tree-sitter-markdown_inline-0.5.4 \
  /nix/store/rxhvp9p7y2fwl0sw15q48a92k1znymk6-python3.14-tree-sitter-markdown-inline-0.5.4 \
  /nix/store/gcc47hx35l7863ph9azw934xbczg7skx-python3.13-tree-sitter-markdown-inline-0.5.4 \
  /nix/store/ca05bycv8lzh9gp8mfjwcxxli7xxfmk5-python3.13-tree-sitter-markdown-inline-0.5.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y00qihimslwqcjvd20b813j837d6ypzs-tree-sitter-markdown-0.5.3 \
  /nix/store/ii4iz2i0bzmdnrq0lpirzg0sikhgk4j0-python3.13-tree-sitter-markdown-inline-0.5.4-dist \
  /nix/store/zxvzyicdqwyx9jpr8c617mphq8wflmy1-python3.14-tree-sitter-markdown-inline-0.5.4-dist \
  /nix/store/pdva6hvzrpwcpvkmckf0pi4x51vvfjx7-python3.14-tree-sitter-markdown-0.5.3-dist \
  /nix/store/iniwc53jbqxk08qb2x3ndl38kz16hp4h-python3.14-tree-sitter-markdown-inline-0.5.4 \
  /nix/store/qlii0s53812p4qb1042fhhp0qrbfkx8p-tree-sitter-markdown_inline-0.5.4 \
  /nix/store/bznpa3skqmrim0m67g98dyvg9769f3m2-python3.14-tree-sitter-markdown-0.5.3 \
  /nix/store/j8rmxw6d39xad7jgb53c2fj8f7kaqajh-steelix-0-unstable-2026-10-18 \
  /nix/store/lqn0gdc2x3kr5amgqkimbaxjq0y845hp-diffsitter-0.8.4 \
  /nix/store/hgw8m013igg42d0933gjn541c84k4cz0-evil-helix-20250915 \
  /nix/store/3ab4xrmayx34zwfgyhp1q9y73pbkcsw8-python3.13-tree-sitter-markdown-0.5.3 \
  /nix/store/7jbjv572i74lyndgrpm4h2g8lgsvhmw8-helix-25.07.1 \
  /nix/store/9j3671dar67s9qcjciknv14pzhhn150n-python3.13-tree-sitter-markdown-inline-0.5.4 \
  /nix/store/fpr3y32my04b70kcx44l26692i42ky4h-python3.13-tree-sitter-markdown-0.5.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jqmg7pgif02k2wgb7ysd4yyw3332dl6a-python3.13-tree-sitter-markdown-0.5.3 \
  /nix/store/xpvi0jxb7yzcjl058gwfpgw1fyqwn8li-tree-sitter-markdown_inline-0.5.4 \
  /nix/store/a8hrd9xzr3wkdqv4kzh61smjxfiydyfa-helix-25.07.1 \
  /nix/store/7687dvm9jl0grb1xq2nnpahnkv5d2ds6-steelix-0-unstable-2026-10-18 \
  /nix/store/470l4dvam01y3xj7g7l741y9jqpgbjhg-evil-helix-20250915 \
  /nix/store/f0a4bh6naa9ijgqahs2x8s28fgmwcpq2-python3.14-tree-sitter-markdown-inline-0.5.4-dist \
  /nix/store/jip07kkv7hibc986cgvrsha7r106h24s-diffsitter-0.8.4 \
  /nix/store/lb5z3d5cmpywpmmv3lklf24fg4k3khar-python3.14-tree-sitter-markdown-inline-0.5.4 \
  /nix/store/qick7jba7bzjxfb4qcqm27ip2id1s43w-python3.13-tree-sitter-markdown-0.5.3-dist \
  /nix/store/sc8sas6mbhndh280nhnncs1saaiik7cc-python3.14-tree-sitter-markdown-0.5.3 \
  /nix/store/c91w03zc54v7z4ad758q49rxqn8gk8pz-python3.13-tree-sitter-markdown-inline-0.5.4 \
  /nix/store/9gw46m3g6rqlvqbmdjppmvzvv30pha76-python3.13-tree-sitter-markdown-inline-0.5.4-dist \
  /nix/store/8d8mxdbw33qbdf6jaq34bgwa7rrkv9js-python3.14-tree-sitter-markdown-0.5.3-dist \
  /nix/store/bvvc7b9nzqr2x8i8pzdqx6ky6pq8nvbg-tree-sitter-markdown-0.5.3
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-markdown
- python313Packages.tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-markdown

  :white_check_mark: 6 packages built:

- evil-helix
- helix
- python314Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- tree-sitter-grammars.tree-sitter-markdown-inline
- python313Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- steelix

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- diffsitter
- helix
- evil-helix
- python313Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- python313Packages.tree-sitter-grammars.tree-sitter-markdown
- python314Packages.tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-markdown-inline
- python314Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-markdown
- python313Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- python314Packages.tree-sitter-grammars.tree-sitter-markdown
- python314Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- steelix
- tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-markdown-inline
