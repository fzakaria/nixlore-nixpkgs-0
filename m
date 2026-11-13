From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-tera: 0.1.2 -> 0.1.3
Date: Fri, 13 Nov 2026 07:40:51 +0000
Message-ID: <587420.c6847138118@nixpkgs.nixlore.dev>
In-Reply-To: <587420@nixpkgs.nixlore.dev>
References: <587420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587420#issuecomment-6847138118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587420`
Commit: [`436f44603dfcd5e5d804b1dcf897deabcb6867a0`](https://github.com/NixOS/nixpkgs/commit/436f44603dfcd5e5d804b1dcf897deabcb6867a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/436f44603dfcd5e5d804b1dcf897deabcb6867a0..pull/587420/head))
Merge: [`bfbbe25e6fb9921df25a5f9eee7b408b4b5eb8e4`](https://github.com/NixOS/nixpkgs/commit/bfbbe25e6fb9921df25a5f9eee7b408b4b5eb8e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43385973015/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0lk1h00j6rfp4b0hfsl1av2mflnxa0xp-tree-sitter-tera-0.1.3 \
  /nix/store/c590msf650svffkdyhhk1lvq2nxy9bx8-python3.14-tree-sitter-tera-0.1.3 \
  /nix/store/80n9jmlx9j3xf8kqidy706h0yqjn87jf-diffsitter-0.8.4 \
  /nix/store/3ydzd4wsivwkas8zhybmchlzizayn3ax-evil-helix-20250915 \
  /nix/store/2a8glqr4682w24dnikzn2hib48j3647p-python3.13-tree-sitter-tera-0.1.3 \
  /nix/store/jgn6763vvmi580nhymzs06xvk456fhjr-python3.13-tree-sitter-tera-0.1.3-dist \
  /nix/store/va79h1zg92181p5qzrpg5b3bladvvwi4-steelix-0-unstable-2026-10-22 \
  /nix/store/nnqhvfv5clkq3c3nzxwyyh1l3hjlpljb-python3.14-tree-sitter-tera-0.1.3-dist \
  /nix/store/pjv2z6xdajs955zl7d12wqqy73vsg9zr-helix-25.07.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aj4djvhhl25809k711xf8bn739xrni53-python3.14-tree-sitter-tera-0.1.3-dist \
  /nix/store/2ffigpfw0w064r1jbwjv98f3swjpikqc-steelix-0-unstable-2026-10-22 \
  /nix/store/1vzsb3ni90shwx3137li37g70yd7j66q-tree-sitter-tera-0.1.3 \
  /nix/store/q5mw4i04lsrdjsm34g1sxd3c5fgqqdn5-evil-helix-20250915 \
  /nix/store/kkc3v8sxhyws7nk0nvrvli1adv0cqdbj-python3.14-tree-sitter-tera-0.1.3 \
  /nix/store/32iyb0vqhn6gw2pxkwhqxiadrl7s8wh2-python3.13-tree-sitter-tera-0.1.3-dist \
  /nix/store/fs18b8lwikrj15p9s8if57hizq3mlbwc-python3.13-tree-sitter-tera-0.1.3 \
  /nix/store/kjdn0wh5hyicyz0vn8p505399d8zala7-helix-25.07.1 \
  /nix/store/n2pzm9gxl019q3bp0ydbp525r4sy3fqz-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6vjm6as0flmk2pjzyw1pl2r3z63a9479-helix-25.07.1 \
  /nix/store/kgdw8mbdhfxrj8kxp3cbh8h3g1h0pa7s-steelix-0-unstable-2026-10-22 \
  /nix/store/0kybl4saaqzlxzhbcg0z7ihsdghrj2l3-evil-helix-20250915 \
  /nix/store/idmapszx1pmfwi922h76p11h6maw6lv2-python3.14-tree-sitter-tera-0.1.3-dist \
  /nix/store/j6k1c7qa3v6c0ii2szp2ifi3agd6pdsm-diffsitter-0.8.4 \
  /nix/store/82fy6l6kj1kzz5hqz5k3wzpx4ijq0pi4-python3.13-tree-sitter-tera-0.1.3-dist \
  /nix/store/5xb6a1f8azly0b0v89cw3mdczsmic8kr-python3.14-tree-sitter-tera-0.1.3 \
  /nix/store/jl8ssmhx2d7lvpigs9jaasa8whqr88gc-tree-sitter-tera-0.1.3 \
  /nix/store/yn87gb8mdxc4ccn8hma3visj5rv3qa1d-python3.13-tree-sitter-tera-0.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tera
- python313Packages.tree-sitter-grammars.tree-sitter-tera
- python314Packages.tree-sitter-grammars.tree-sitter-tera

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tera
- python314Packages.tree-sitter-grammars.tree-sitter-tera
- python313Packages.tree-sitter-grammars.tree-sitter-tera

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-tera
- python314Packages.tree-sitter-grammars.tree-sitter-tera
- steelix
- tree-sitter-grammars.tree-sitter-tera
