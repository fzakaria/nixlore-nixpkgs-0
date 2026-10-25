From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-ocaml-interface: 0.24.2 -> 0.26.0
Date: Sun, 25 Oct 2026 15:42:34 +0000
Message-ID: <518562.c6399674549@nixpkgs.nixlore.dev>
In-Reply-To: <518562@nixpkgs.nixlore.dev>
References: <518562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518562#issuecomment-6399674549
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 518562`
Commit: [`fee2beb23db17361f0a2d52589c169796cad73d9`](https://github.com/NixOS/nixpkgs/commit/fee2beb23db17361f0a2d52589c169796cad73d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fee2beb23db17361f0a2d52589c169796cad73d9..pull/518562/head))
Merge: [`c029ec06a4ee73a5eb9a1aefdfbe95dd65e15a09`](https://github.com/NixOS/nixpkgs/commit/c029ec06a4ee73a5eb9a1aefdfbe95dd65e15a09)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40206783168/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g3bfxiawcmzifk3zlm5jwpqznaa6bzaf-evil-helix-20250915 \
  /nix/store/nhyphjbfqdg3bqsmg0sm9mzgv2bvfjnz-helix-25.07.1 \
  /nix/store/zvx69j4maq3hvcmxzjzmydp88nqry3gs-python3.14-tree-sitter-ocaml-0.25.0-dist \
  /nix/store/pf7p5k2q389zj6sh2ccv4r3q37h5i1fn-python3.13-tree-sitter-ocaml-0.25.0 \
  /nix/store/s3x8m1civp3q8a82znb0a0jnvjk1mg3k-tree-sitter-ocaml-0.25.0 \
  /nix/store/bwbx3i018jhxs1hsssm7pg0g17x1kh8k-steelix-0-unstable-2026-10-18 \
  /nix/store/z9014fr03521rj1nnknwvk21knxn8i6p-tree-sitter-ocaml_interface-0.26.0 \
  /nix/store/8nl0dy89yhmvrz03d6dgm5nx1zm1whns-python3.14-tree-sitter-ocaml-0.25.0 \
  /nix/store/9j8d04r1d2f2vc5rjgq41haz0d3ab77d-python3.13-tree-sitter-ocaml-interface-0.26.0 \
  /nix/store/rq5f9rl3wzzdidcl5jnjd3dhg8yz98g6-python3.13-tree-sitter-ocaml-interface-0.26.0-dist \
  /nix/store/mg0fvf7wmik5idlwswbvdmw8w7p0r1v7-python3.14-tree-sitter-ocaml-interface-0.26.0-dist \
  /nix/store/afdirwb4h1bnvl3blv5r43ns7xb8aqvn-diffsitter-0.8.4 \
  /nix/store/3bf9izv7ldzdmizvaq8a5r8w0ff2j4fm-python3.14-tree-sitter-ocaml-interface-0.26.0 \
  /nix/store/bcn8kr66m61kr6avzrqp3i3jfxw0r4av-python3.13-tree-sitter-ocaml-0.25.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85lm0g2csfxa9pwsgxz28a88wfh3vwg3-python3.13-tree-sitter-ocaml-interface-0.26.0-dist \
  /nix/store/96mpk7cjd2vjim1gplqx28wzfb47ism0-python3.13-tree-sitter-ocaml-0.25.0 \
  /nix/store/zi2xpbxj0m3qxzzwq46n5gv1knhjwk8a-steelix-0-unstable-2026-10-18 \
  /nix/store/qm0s02769bpdnprmd2rckpzhh472nydq-python3.14-tree-sitter-ocaml-0.25.0 \
  /nix/store/k35rl8x7f2v6hg9l5prhyf456xsfps17-python3.14-tree-sitter-ocaml-0.25.0-dist \
  /nix/store/yd6b8z590bxfxgdsx75qmamrbm02s325-diffsitter-0.8.4 \
  /nix/store/frd41chm0amsa93927ah28j14d97wa9l-evil-helix-20250915 \
  /nix/store/fnb3hhszz0kvqix4ifdcppvkqgi1rb4c-tree-sitter-ocaml-0.25.0 \
  /nix/store/lrhwa5xknmvjdmf8d90jb9v98d2v1dgl-python3.14-tree-sitter-ocaml-interface-0.26.0-dist \
  /nix/store/fm67cswm9g3ix1gyn5m9lpj14rdjbz8j-helix-25.07.1 \
  /nix/store/12fd4c3pf1xjn0dvlzp9i4fadndrhdjf-python3.13-tree-sitter-ocaml-interface-0.26.0 \
  /nix/store/5ydng7a7hbqypc8dkk577hmmxznp8vcm-python3.13-tree-sitter-ocaml-0.25.0-dist \
  /nix/store/hprjjyxlls295rk3lj9pb4knnnry6c82-python3.14-tree-sitter-ocaml-interface-0.26.0 \
  /nix/store/d8i46jpp4bn8hvik92l9if42aq1fla8a-tree-sitter-ocaml_interface-0.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8i2smd8prnqpy8a2v5f2cz3dkrz3726g-python3.14-tree-sitter-ocaml-0.25.0-dist \
  /nix/store/vka1gg7qsad1qa47dfdly427fgybv7by-helix-25.07.1 \
  /nix/store/lbd1wsaxl2ss03cap9a3ydxa4k6bvnsw-steelix-0-unstable-2026-10-18 \
  /nix/store/nwy1iycd2mi357c26j2f4b8n7wdgyy4a-evil-helix-20250915 \
  /nix/store/6jqw5jkfmhfqwixv6qky2ar7jmrcsm0v-python3.13-tree-sitter-ocaml-interface-0.26.0 \
  /nix/store/c11srqfxpw5nv8vzxiszkka76f6wpick-diffsitter-0.8.4 \
  /nix/store/bc8sqrd3kf3qplxp598mr5vkhq2sqlc5-python3.14-tree-sitter-ocaml-0.25.0 \
  /nix/store/hkh9dq8pli4x71zgykw9jzd87g0fyyzm-python3.14-tree-sitter-ocaml-interface-0.26.0-dist \
  /nix/store/abs91ljldalcdvrbajf5ks3v18z8ikmv-python3.13-tree-sitter-ocaml-0.25.0 \
  /nix/store/h77m4pll4lmww5s5i7pr87ydlrywxvhv-python3.13-tree-sitter-ocaml-interface-0.26.0-dist \
  /nix/store/im5y8hbahhw5mcr0mshwgjnnyf3sw03q-tree-sitter-ocaml-0.25.0 \
  /nix/store/xk7hxwzqbkh66rxipxl2ss1i5v2lnsvn-python3.13-tree-sitter-ocaml-0.25.0-dist \
  /nix/store/jrkvh13pmwr7ablwgi98yyg5apl9wivi-python3.14-tree-sitter-ocaml-interface-0.26.0 \
  /nix/store/fhlznlyx7m842h4rv98q6968n7rf45r2-tree-sitter-ocaml_interface-0.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- evil-helix
- helix
- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml
- tree-sitter-grammars.tree-sitter-ocaml
- tree-sitter-grammars.tree-sitter-ocaml-interface
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- steelix

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- diffsitter
- evil-helix
- helix
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml
- tree-sitter-grammars.tree-sitter-ocaml
- tree-sitter-grammars.tree-sitter-ocaml-interface
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml
- python313Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml
- python314Packages.tree-sitter-grammars.tree-sitter-ocaml-interface
- steelix
- tree-sitter-grammars.tree-sitter-ocaml
- tree-sitter-grammars.tree-sitter-ocaml-interface
