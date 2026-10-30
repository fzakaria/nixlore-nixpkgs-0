From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bytecode: 0.19.0 -> 0.19.1
Date: Fri, 30 Oct 2026 18:19:35 +0000
Message-ID: <572783.c6530276240@nixpkgs.nixlore.dev>
In-Reply-To: <572783@nixpkgs.nixlore.dev>
References: <572783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572783#issuecomment-6530276240
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572783`
Commit: [`3788844054b5f48c55e625ca33b86abd26c57ed8`](https://github.com/NixOS/nixpkgs/commit/3788844054b5f48c55e625ca33b86abd26c57ed8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3788844054b5f48c55e625ca33b86abd26c57ed8..pull/572783/head))
Merge: [`bb532f4c5cccef158e999fd06f8ecddba3563a7e`](https://github.com/NixOS/nixpkgs/commit/bb532f4c5cccef158e999fd06f8ecddba3563a7e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41084906106/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87l57fdzfi35dsfxycqa5gxzi8rbymbd-python3.13-enamlx-0.6.4 \
  /nix/store/n5fqdirnlrxvpf9wrk0iy7vgqgsprr8z-python3.13-enaml-0.19.0-dist \
  /nix/store/krbfsijfhx5iy3lb0z04vgb0yibd5qm6-python3.14-enamlx-0.6.4-dist \
  /nix/store/f3n8c8sdd4q58q3f7xaxqbpxh39sknpp-python3.14-enaml-0.19.0-dist \
  /nix/store/s2aygq9df9ya4m2lqrcilcckljazgjjf-python3.14-enamlx-0.6.4 \
  /nix/store/vvxa73lczv2dn2r4ncg5957dpmypbqqc-python3.14-bytecode-0.19.1-dist \
  /nix/store/8q52sh60x3dhx9sfpvfyzkwm9mfyxid2-inkcut-2.1.7 \
  /nix/store/xcbyyhf8h56lwggfzkw4jdfqz3x81v7j-python3.14-bytecode-0.19.1 \
  /nix/store/6c2785df3nf1bg8g9d0m4rs62fh1fg30-inkcut-inkscape-plugin \
  /nix/store/5g502grflwb0cs7sl489mv0ppbh82a66-python3.14-enaml-0.19.0 \
  /nix/store/fsx1lh3ymk7x3wgw1l0kyc13lnprzayf-python3.13-enaml-0.19.0 \
  /nix/store/sw18yfb4jk0gdsrj26az25m5jzbjc7di-python3.13-enamlx-0.6.4-dist \
  /nix/store/yxzy25skqik6ilbcb2v8h37dm20d4px9-inkcut-2.1.7-dist \
  /nix/store/pin3bk6sdb1i0mn0jccylgd21x3ksf1j-python3.13-bytecode-0.19.1-dist \
  /nix/store/3hky0ndm7a9qnwfmgr3qkvhv650l72vq-python3.13-bytecode-0.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gbc8nj8jvmwhx9kjbi6c5890viwwawb-python3.14-enamlx-0.6.4 \
  /nix/store/r9bcacxbfh0p868bhg4mvgaa08m8jal7-python3.14-bytecode-0.19.1-dist \
  /nix/store/nq46zm3vns2lmwp0vn753az0ginbhzgh-inkcut-inkscape-plugin \
  /nix/store/6hfgr56vhpgq40j8wxv29gm7npdyb7ci-python3.13-enamlx-0.6.4 \
  /nix/store/c373xfgfir9bhk37xscmya3m7j3mcxjp-python3.14-bytecode-0.19.1 \
  /nix/store/jwp21dv2bc7d44h53agfyrhbxfwsd8ah-python3.13-bytecode-0.19.1-dist \
  /nix/store/bdblzji470m81rpa6l8499xl2m0c0viq-python3.13-enaml-0.19.0 \
  /nix/store/psbvz3s8zjwlbrp0vjka7mfmj40d2xqw-python3.14-enamlx-0.6.4-dist \
  /nix/store/18zfkswsh67pwjjgpinrarq35j880m6s-python3.14-enaml-0.19.0 \
  /nix/store/ghbwwa71mwp2yywld2a0kb9aiazdc0lr-inkcut-2.1.7-dist \
  /nix/store/14987f2k3s5gqn1dyq0v8kpvbw97x7mb-inkcut-2.1.7 \
  /nix/store/i5s840lsw66z4sppy9dby7avczd8rc1p-python3.14-enaml-0.19.0-dist \
  /nix/store/yvwa23b98sv8zcnxcpmdy4xsg981aikh-python3.13-enamlx-0.6.4-dist \
  /nix/store/4a88jynvfan0kgnzxn6zsfb156kvq72w-python3.13-enaml-0.19.0-dist \
  /nix/store/j1wgy9sfwwq2f0m3chd7xm3zhivqn4jf-python3.13-bytecode-0.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3hl770l9vxaifcwv9c9mhzlvzp1f8wdr-python3.14-enaml-0.19.0-dist \
  /nix/store/j4dw9rbncfmyk9xra0y6mck8b15b7ixn-python3.14-bytecode-0.19.1 \
  /nix/store/0mq7rrwm42dm4jnpvp0557yl2pvqj0z3-python3.14-enaml-0.19.0 \
  /nix/store/z241my3g15avgxfkd1ih90bvmzj4kvan-python3.14-bytecode-0.19.1-dist \
  /nix/store/gn4371qkh90gc8s25z4a9nh7wblwkds7-python3.13-bytecode-0.19.1-dist \
  /nix/store/snxg6k31mqm2w9kcm569ndicvihlg477-python3.13-bytecode-0.19.1 \
  /nix/store/y2qv4m9xigr09grqdkrv494l73mcd6ir-python3.13-enaml-0.19.0-dist \
  /nix/store/z86dq76mfm89r332rnk3h7yvdksabal8-python3.13-enaml-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.bytecode
- python313Packages.enaml
- python313Packages.enamlx
- python314Packages.bytecode
- python314Packages.enaml
- python314Packages.enamlx
- inkcut
- inkscape-extensions.inkcut

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.bytecode
- python313Packages.enaml
- python313Packages.enamlx
- python314Packages.bytecode
- python314Packages.enaml
- python314Packages.enamlx
- inkcut
- inkscape-extensions.inkcut

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- inkcut
- inkscape-extensions.inkcut
- python313Packages.enamlx
- python314Packages.enamlx

  :white_check_mark: 4 packages built:

- python313Packages.bytecode
- python313Packages.enaml
- python314Packages.bytecode
- python314Packages.enaml
