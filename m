From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-drools: 0.1.0 -> 0.2.0
Date: Fri, 06 Nov 2026 03:12:15 +0000
Message-ID: <583183.c6675841656@nixpkgs.nixlore.dev>
In-Reply-To: <583183@nixpkgs.nixlore.dev>
References: <583183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583183#issuecomment-6675841656
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583183`
Commit: [`deaf508f8b0bb3a39e3c898088cfe97621440e38`](https://github.com/NixOS/nixpkgs/commit/deaf508f8b0bb3a39e3c898088cfe97621440e38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/deaf508f8b0bb3a39e3c898088cfe97621440e38..pull/583183/head))
Merge: [`4fbd37c061dd17dd0e8f3135b088db3a000caff6`](https://github.com/NixOS/nixpkgs/commit/4fbd37c061dd17dd0e8f3135b088db3a000caff6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42154371348/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jls4ighhbcwv4m8a4rm9xyp09c9sbsii-tree-sitter-drools-0.2.0 \
  /nix/store/x6z3ysb1r7yjyf47bfp3naniaps8wdk2-python3.13-tree-sitter-drools-0.2.0 \
  /nix/store/hak7x2zxn69mmf4xivas40w50r7invmv-diffsitter-0.8.4 \
  /nix/store/6rfzxrmd6sp89jc07sdvaxvsafril3db-python3.14-tree-sitter-drools-0.2.0 \
  /nix/store/n3findb4lf30kjlxkbmpvxy6mcmrcqps-python3.14-tree-sitter-drools-0.2.0-dist \
  /nix/store/6m5fifxq44415b8qjypxjcd8l6ivph7d-steelix-0-unstable-2026-10-22 \
  /nix/store/41mi96k72mwm22vd7hs7dc9slxfljh31-python3.13-tree-sitter-drools-0.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ndpflll50c39mwg2xgkx6w291hs8jz9v-python3.13-tree-sitter-drools-0.2.0 \
  /nix/store/8mv6jwnq66nfnf3l3va8q6rdgalwy08z-steelix-0-unstable-2026-10-22 \
  /nix/store/x0k0hd8hln4gxfnc5mcnh6ydfpcw9sq7-python3.13-tree-sitter-drools-0.2.0-dist \
  /nix/store/6y3a4lvi3v6grnhi3znk2d436ilbn5nb-python3.14-tree-sitter-drools-0.2.0 \
  /nix/store/l0k0xz2ny1fmwnz2m7q2r4l92wcjfs0v-tree-sitter-drools-0.2.0 \
  /nix/store/k6213ak9j3vyvxf71hayiz1cyg2x8b78-python3.14-tree-sitter-drools-0.2.0-dist \
  /nix/store/dyfg9kj2qqbrf1ny921b233h7q0ki8dr-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bslmzfvmaizym50wfny96scwg7vva7f8-python3.14-tree-sitter-drools-0.2.0 \
  /nix/store/2ynbzpz40plf6rfq99ix6q57h1incq8p-steelix-0-unstable-2026-10-22 \
  /nix/store/fml3h72vsab9yaxw357p4d7nhfggf46f-python3.13-tree-sitter-drools-0.2.0 \
  /nix/store/ky62zbarg13jksr9kqzxx3576g5scws1-diffsitter-0.8.4 \
  /nix/store/q70swiwrram0kjamsddajpr8b1lr0zx8-python3.14-tree-sitter-drools-0.2.0-dist \
  /nix/store/3q599ci45cvg1iprjbxr0x8sd1z4lbbl-python3.13-tree-sitter-drools-0.2.0-dist \
  /nix/store/fkiqw58rzvaf0rmv5a8pan3dw0v2dyra-tree-sitter-drools-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-drools
- python314Packages.tree-sitter-grammars.tree-sitter-drools
- python313Packages.tree-sitter-grammars.tree-sitter-drools

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-drools
- tree-sitter-grammars.tree-sitter-drools
- python313Packages.tree-sitter-grammars.tree-sitter-drools
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-drools
- python314Packages.tree-sitter-grammars.tree-sitter-drools
- steelix
- tree-sitter-grammars.tree-sitter-drools
