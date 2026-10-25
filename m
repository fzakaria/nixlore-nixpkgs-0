From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-opam: 0-unstable-2026-04-05 -> 0.1.1-unstable-2026-11-11
Date: Sun, 25 Oct 2026 16:38:49 +0000
Message-ID: <512301.c6400283891@nixpkgs.nixlore.dev>
In-Reply-To: <512301@nixpkgs.nixlore.dev>
References: <512301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512301#issuecomment-6400283891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 512301`
Commit: [`7130b80697e7362dbe520840b8352d606f79181f`](https://github.com/NixOS/nixpkgs/commit/7130b80697e7362dbe520840b8352d606f79181f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7130b80697e7362dbe520840b8352d606f79181f..pull/512301/head))
Merge: [`e38b73695726c4618d4126ae00c379b7b86d8ad4`](https://github.com/NixOS/nixpkgs/commit/e38b73695726c4618d4126ae00c379b7b86d8ad4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40212196320/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m04yyaw26f89fmqfhi25qf5d0fvfhdx5-python3.13-tree-sitter-opam-0.1.0+unstable20261011-dist \
  /nix/store/k44rxrr3a0x35lm1nnm87kck4p08g3sl-python3.13-tree-sitter-opam-0.1.0+unstable20261011 \
  /nix/store/chzr3cxd5v0zd003j9z8khsfwnnc0gr0-python3.14-tree-sitter-opam-0.1.0+unstable20261011 \
  /nix/store/cj36qk8qdbyfs7xdy9il0ppfc252lhqr-python3.14-tree-sitter-opam-0.1.0+unstable20261011-dist \
  /nix/store/cah3fm1miwfj54cp71gqsfrd6rvw4ym5-diffsitter-0.8.4 \
  /nix/store/k3wrr1cwkhr8vpvnp9cir7iaalfkacxw-tree-sitter-opam-0.1.0-unstable-2026-10-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flxn93mdaqbkajxxdmnl6qcfss8ffnw3-tree-sitter-opam-0.1.0-unstable-2026-10-11 \
  /nix/store/0yixs65i61kgx3cmpl53vkps5nbmydj8-python3.14-tree-sitter-opam-0.1.0+unstable20261011-dist \
  /nix/store/r4lcq0jnyfwp9yk87l4mgc2l3zgyhmka-diffsitter-0.8.4 \
  /nix/store/8r1qawdng1a1whi2gg49x1zpc11lifqr-python3.13-tree-sitter-opam-0.1.0+unstable20261011-dist \
  /nix/store/banysa26j9aa1bhghs9jipz8kccqfl04-python3.14-tree-sitter-opam-0.1.0+unstable20261011 \
  /nix/store/f7rh3i2zi74vdgf123wh6c29fqxqdxxl-python3.13-tree-sitter-opam-0.1.0+unstable20261011
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnr524akzjz5s3a4siyf9xfxwz11kbd6-python3.13-tree-sitter-opam-0.1.0+unstable20261011-dist \
  /nix/store/s2vbgx4fi8rd9zxlcl0ys3f4h785s7rq-diffsitter-0.8.4 \
  /nix/store/ghnwqbbcv7wk87x9v8005igy79z8my08-python3.14-tree-sitter-opam-0.1.0+unstable20261011-dist \
  /nix/store/91yb1bpg88vaq2imx7z8vyz7k9fbhx02-tree-sitter-opam-0.1.0-unstable-2026-10-11 \
  /nix/store/g75rsh2g1cjpr9bjly1mm5f5rq18hyai-python3.13-tree-sitter-opam-0.1.0+unstable20261011 \
  /nix/store/fd83qqd6vz2xxvfx09imarchb2qczzk6-python3.14-tree-sitter-opam-0.1.0+unstable20261011
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-opam
- python313Packages.tree-sitter-grammars.tree-sitter-opam
- python314Packages.tree-sitter-grammars.tree-sitter-opam

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-opam
- python313Packages.tree-sitter-grammars.tree-sitter-opam
- python314Packages.tree-sitter-grammars.tree-sitter-opam

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-opam
- python314Packages.tree-sitter-grammars.tree-sitter-opam
- tree-sitter-grammars.tree-sitter-opam
