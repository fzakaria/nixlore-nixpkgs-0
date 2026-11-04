From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-c3: 0.11.0 -> 13.0.1
Date: Wed, 04 Nov 2026 08:32:33 +0000
Message-ID: <557892.c6626353958@nixpkgs.nixlore.dev>
In-Reply-To: <557892@nixpkgs.nixlore.dev>
References: <557892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557892#issuecomment-6626353958
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 557892`
Commit: [`481871e3d991c40ba7f92d41104d4da0ab8d60ab`](https://github.com/NixOS/nixpkgs/commit/481871e3d991c40ba7f92d41104d4da0ab8d60ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/481871e3d991c40ba7f92d41104d4da0ab8d60ab..pull/557892/head))
Merge: [`b11225a802ddfb63fa618f19b805fa6a2a1327cf`](https://github.com/NixOS/nixpkgs/commit/b11225a802ddfb63fa618f19b805fa6a2a1327cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41798727586/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rvvr5ywh9wx20k645zsvi9jgf5j59y1-python3.13-tree-sitter-c3-0.13.0 \
  /nix/store/5nfvdgapc0q202lkycai9an254fqr1ly-python3.13-tree-sitter-c3-0.13.0-dist \
  /nix/store/l3plwad3xwb4mqsybpch6kq78sy2k39l-tree-sitter-c3-0.13.0 \
  /nix/store/j58iz9p829yrxb56kh2x61lsrbfh8dza-python3.14-tree-sitter-c3-0.13.0-dist \
  /nix/store/wxzz8j0w5qgjswm5nfl9yfp30fc8p78z-steelix-0-unstable-2026-10-22 \
  /nix/store/skz19m2l8p2w42h7m2hvjwcfrb7895r0-python3.14-tree-sitter-c3-0.13.0 \
  /nix/store/3dnccdcvkc4k9ksmm641a2plrlrgvlxs-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2adbvfyvz5kyv4zr4cl6rvwvwb5dwrz-python3.14-tree-sitter-c3-0.13.0-dist \
  /nix/store/yiw0lssgd6brkg068cnhvmpq8s0ax5vd-python3.13-tree-sitter-c3-0.13.0 \
  /nix/store/y5b2s5sks4rlm2n9g74ry2k8q68qiap1-steelix-0-unstable-2026-10-22 \
  /nix/store/73ys3x7ra48j2kwv98zad6wc2jrxfgpl-python3.13-tree-sitter-c3-0.13.0-dist \
  /nix/store/ii5v431mys1vzm8kxw9nw86n5i25wnwi-python3.14-tree-sitter-c3-0.13.0 \
  /nix/store/va1ikpfg6k91p99fdmc9m6v68hzv8b4v-tree-sitter-c3-0.13.0 \
  /nix/store/1pb5y73vnh4xc7qmyiawhjc6am1hhwpx-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/27jv1qjbp7dmd1cfa6dnl32l7w53k4bq-steelix-0-unstable-2026-10-22 \
  /nix/store/4rlnmx6l8yqadndmc1w93mz929hjdcf7-python3.13-tree-sitter-c3-0.13.0-dist \
  /nix/store/cjz8nlwzvpjj56bl76vlw3l4wz3g58k3-python3.14-tree-sitter-c3-0.13.0 \
  /nix/store/3gani3kbfb5w5vmp2qz33ywj9m4gy91l-tree-sitter-c3-0.13.0 \
  /nix/store/5dkxidl718p29mka5q7dbgl756qygz6z-diffsitter-0.8.4 \
  /nix/store/93mypxwkg89igx530gp0z5dgbdngxxhi-python3.13-tree-sitter-c3-0.13.0 \
  /nix/store/whw4a06bicv4pb18cbc40wnh9s9ih2m5-python3.14-tree-sitter-c3-0.13.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-c3
- python314Packages.tree-sitter-grammars.tree-sitter-c3
- python313Packages.tree-sitter-grammars.tree-sitter-c3

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-c3
- python313Packages.tree-sitter-grammars.tree-sitter-c3
- python314Packages.tree-sitter-grammars.tree-sitter-c3

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-c3
- python314Packages.tree-sitter-grammars.tree-sitter-c3
- steelix
- tree-sitter-grammars.tree-sitter-c3
