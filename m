From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comet-ml: 3.58.12 -> 3.59.0
Date: Fri, 27 Nov 2026 22:29:23 +0000
Message-ID: <594321.c7229370030@nixpkgs.nixlore.dev>
In-Reply-To: <594321@nixpkgs.nixlore.dev>
References: <594321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594321#issuecomment-7229370030
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594321`
Commit: [`bcd6f2a0c9c2727d284ebc3d80f408c06ecba335`](https://github.com/NixOS/nixpkgs/commit/bcd6f2a0c9c2727d284ebc3d80f408c06ecba335) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcd6f2a0c9c2727d284ebc3d80f408c06ecba335..pull/594321/head))
Merge: [`7f97bd41d1f23af50eb17e9346ba22232fb62ef4`](https://github.com/NixOS/nixpkgs/commit/7f97bd41d1f23af50eb17e9346ba22232fb62ef4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075871427/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aw91rabpabdrj83hdzyjijyknq9glqwj-python3.14-comet-ml-3.59.0 \
  /nix/store/ffm8ny8di1sbsgmd2mxxjwznkc2zlif0-python3.14-comet-ml-3.59.0-dist \
  /nix/store/crih689xvr0dcilihsn2xm8zbvfwz5ka-python3.14-cometx-3.6.11 \
  /nix/store/8lwd5p16m0fkmrgfhf9zg84lipblxnrn-python3.13-comet-ml-3.59.0-dist \
  /nix/store/4d57ydcabwixcs7wls7k6qhi06mny7pn-python3.13-comet-ml-3.59.0 \
  /nix/store/5x44h3ywvnm5hlm0xc71d0yd8mf4nsmp-python3.13-cometx-3.6.11-dist \
  /nix/store/arwz0y6cba517r97345jm80ygkiws6f7-python3.14-cometx-3.6.11-dist \
  /nix/store/c98lnhp0wkgy5518abklcmyj39q8ds7m-python3.13-cometx-3.6.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qs1rq17zngbamdyhis848cmigncp7lks-python3.13-cometx-3.6.11 \
  /nix/store/r94sg53qr8mrp304xkvwm149z2543wr2-python3.14-comet-ml-3.59.0 \
  /nix/store/46cvgy6bf11xkanjf9ngzn2jl0c82v82-python3.14-cometx-3.6.11-dist \
  /nix/store/cm45g8wcjmjh4njgyqzwn0nchra6mkhc-python3.14-comet-ml-3.59.0-dist \
  /nix/store/sbp4hqa3idn5cl2aymk6489k0n957i0p-python3.13-comet-ml-3.59.0 \
  /nix/store/jsm3y12prnn03zr2x7g7cxni4bmd0zcw-python3.13-cometx-3.6.11-dist \
  /nix/store/mjc6zp4dpcmn4glym763g46av45rnbwd-python3.14-cometx-3.6.11 \
  /nix/store/j4xzvmrrv2xyri32nf1yzxlbqgvimqkg-python3.13-comet-ml-3.59.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vf06vxdx24x8mmn7c7cj6r6krccnkrdw-python3.13-comet-ml-3.59.0 \
  /nix/store/51wmjpk319h84nq7kyk4xqab66x899z9-python3.13-cometx-3.6.11-dist \
  /nix/store/bncv7ib05hpg806w5y94qiagbmdkh9pb-python3.14-cometx-3.6.11 \
  /nix/store/k0ir836fqxv9yhf6c5ri4z2glpj34636-python3.14-cometx-3.6.11-dist \
  /nix/store/jvnyz78aaf0iw0spd6iw13zdd5srw2nb-python3.13-cometx-3.6.11 \
  /nix/store/acp2jznmn141jg0sh3zv7d7a4zcgiz4b-python3.13-comet-ml-3.59.0-dist \
  /nix/store/lnas3ld78pk2n4mirr76bmiyi4whvs6z-python3.14-comet-ml-3.59.0-dist \
  /nix/store/7fjg4kxma62jr8hvxr4yfhgjxyq7z1qv-python3.14-comet-ml-3.59.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.comet-ml
- python313Packages.comet-ml
- python313Packages.cometx
- python314Packages.cometx

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.comet-ml
- python314Packages.comet-ml
- python314Packages.cometx
- python313Packages.cometx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.comet-ml
- python313Packages.cometx
- python314Packages.comet-ml
- python314Packages.cometx
