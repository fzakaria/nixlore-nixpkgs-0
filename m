From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.goblint-cil: 2.1.1 -> 2.2.1
Date: Mon, 16 Nov 2026 22:28:15 +0000
Message-ID: <589045.c6931288606@nixpkgs.nixlore.dev>
In-Reply-To: <589045@nixpkgs.nixlore.dev>
References: <589045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589045#issuecomment-6931288606
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589045`
Commit: [`ed6fe3ea9283347945010698ede931c303e505bb`](https://github.com/NixOS/nixpkgs/commit/ed6fe3ea9283347945010698ede931c303e505bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed6fe3ea9283347945010698ede931c303e505bb..pull/589045/head))
Merge: [`61eb700d805a7c544e684b03ede0ea59706b09cf`](https://github.com/NixOS/nixpkgs/commit/61eb700d805a7c544e684b03ede0ea59706b09cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43966363660/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0mi6y4jmw3vqcb520ykxhlp4ha10lzlh-ocaml5.5.2-goblint-cil-2.2.0-man \
  /nix/store/hy4898qhkx9q778ag6la9zka0j3fm2i2-ocaml5.5.2-goblint-cil-2.2.0-dev \
  /nix/store/dn8gyqlban3crhv7dsdi46v3vyfp7ish-ocaml5.5.2-goblint-cil-2.2.0 \
  /nix/store/n9y54zlvc07612zifn9bwfzh21pmzqgv-ocaml5.5.2-superbol-studio-oss-1.0.0 \
  /nix/store/g7k93ggakmpbnalfkprxji3hb2smxyq5-ocaml5.5.2-superbol-studio-oss-1.0.0-doc \
  /nix/store/4rc8v00d0p95c35qf6gqy1145q3i74gk-vscode-extension-superbol-studio-oss-1.0.0 \
  /nix/store/ha4nqs0rqmx73mmgqfy5jryy1if7w7r8-ocaml5.5.2-superbol-studio-oss-1.0.0-man \
  /nix/store/67di60cvjbvldb0x1rzim9i86w2wxmis-ocaml5.5.2-superbol-studio-oss-1.0.0-dev \
  /nix/store/7l51hn659cwf7cfpygqwnp2sqcgh1an3-ocaml5.5.2-goblint-cil-2.2.0-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmp7vlwf1h8ch2f1avjiafa0jssf3qlk-ocaml5.5.2-superbol-studio-oss-1.0.0 \
  /nix/store/53na5yny3rlfdfndipi0d7z6ag2aqncn-ocaml5.5.2-superbol-studio-oss-1.0.0-doc \
  /nix/store/xpaq522ri4hvrazd4ys8q89lg0qycsk3-ocaml5.5.2-superbol-studio-oss-1.0.0-man \
  /nix/store/k78hqiwzw23cqv8xcmvdrrq7xzlwlal7-ocaml5.5.2-goblint-cil-2.2.0-man \
  /nix/store/ify9qidlj8dc14lxklki037iz1kf30bz-vscode-extension-superbol-studio-oss-1.0.0 \
  /nix/store/iszbchm29fn69i1ns8cja1axnm5q4cny-ocaml5.5.2-goblint-cil-2.2.0 \
  /nix/store/kgkz08dsn6cdqpjik24f2kam9an46k1d-ocaml5.5.2-goblint-cil-2.2.0-dev \
  /nix/store/j5h1fix3rl3zdnqlyw1cqj3s8cjrl0pc-ocaml5.5.2-superbol-studio-oss-1.0.0-dev \
  /nix/store/iaa5zgz3v3lp4yw2258giwkdfazlna52-ocaml5.5.2-goblint-cil-2.2.0-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jixizyc6x1gwsk917s0nnngss44gcydj-ocaml5.5.2-goblint-cil-2.2.0-man \
  /nix/store/swmv53wb63j7i2gmbw30zpy0ixdyb8xz-ocaml5.5.2-superbol-studio-oss-1.0.0-man \
  /nix/store/bivr6f9mb6y2xzp3w7xsz8i6qfm569hx-ocaml5.5.2-superbol-studio-oss-1.0.0 \
  /nix/store/s0mav6yzxqfkmsq82hj8ch3b437ykz10-ocaml5.5.2-goblint-cil-2.2.0 \
  /nix/store/4mz96i3d0mkpds0sqiyvn8kbqw7mymbf-vscode-extension-superbol-studio-oss-1.0.0 \
  /nix/store/lp6a9xv7bgq26n33l9f4x0fgwaxc0r84-ocaml5.5.2-superbol-studio-oss-1.0.0-dev \
  /nix/store/jl8ab04p2mglv7yyx83gkzr27cma83qp-ocaml5.5.2-goblint-cil-2.2.0-doc \
  /nix/store/4gypqdla8zpq4mv1n4kkps174zpwna7j-ocaml5.5.2-goblint-cil-2.2.0-dev \
  /nix/store/lvc4ajaxgw0b6nkw01yddwqk25kgjidn-ocaml5.5.2-superbol-studio-oss-1.0.0-doc
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.goblint-cil (ocamlPackages_latest.goblint-cil)
- ocamlPackages.superbol-studio-oss (ocamlPackages_latest.superbol-studio-oss)
- vscode-extensions.ocamlpro.superbol

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.goblint-cil (ocamlPackages_latest.goblint-cil)
- ocamlPackages.superbol-studio-oss (ocamlPackages_latest.superbol-studio-oss)
- vscode-extensions.ocamlpro.superbol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ocamlPackages.goblint-cil (ocamlPackages_latest.goblint-cil)
- ocamlPackages.superbol-studio-oss (ocamlPackages_latest.superbol-studio-oss)
- vscode-extensions.ocamlpro.superbol
