From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odfdo: 3.27.1 -> 3.27.3
Date: Fri, 06 Nov 2026 05:15:13 +0000
Message-ID: <578190.c6677550565@nixpkgs.nixlore.dev>
In-Reply-To: <578190@nixpkgs.nixlore.dev>
References: <578190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578190#issuecomment-6677550565
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 578190`
Commit: [`fcccb05b63079cd931e409632b06cfb2639cb7ca`](https://github.com/NixOS/nixpkgs/commit/fcccb05b63079cd931e409632b06cfb2639cb7ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcccb05b63079cd931e409632b06cfb2639cb7ca..pull/578190/head))
Merge: [`7c1f4992ea98b43330a05c7fe1ff357d282bb0ba`](https://github.com/NixOS/nixpkgs/commit/7c1f4992ea98b43330a05c7fe1ff357d282bb0ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42165486060/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ab0skh6xcgq74myp1lk8dwfm66rsv882-python3.13-odsparsator-1.17.0 \
  /nix/store/fmgim1a8iyzrxjyswziir4clqppdwz7w-python3.13-docling-serve-1.38.2-dist \
  /nix/store/i23g7wh01bxvrcbrl77vxhb2ggw8wrz0-python3.14-odfdo-3.27.3 \
  /nix/store/ycq0gqw2wk33wm5yndnd0kbyb1mhgx3x-python3.14-odfdo-3.27.3-dist \
  /nix/store/2snyz745r20gcsc9r7mm3ijyglcm8vhm-python3.14-odsgenerator-1.17.0-dist \
  /nix/store/s8hk9v8b3lm8czh3qz6c4yq3685nza75-python3.14-docling-serve-1.38.2 \
  /nix/store/gsfl6ml5yd4qamd08vbbdsagmx6zmwy7-python3.14-docling-serve-1.38.2 \
  /nix/store/cvgl9ddgwf5w3kfm7zac4iw0vizbgqyq-python3.14-odsgenerator-1.17.0 \
  /nix/store/7zrla5mdylb34j02gg7r0vjm3n8vw25z-python3.13-odsgenerator-1.17.0-dist \
  /nix/store/zrq976dmhz4fc6gp4jm2xgkh9pdxdjln-python3.13-odfdo-3.27.3 \
  /nix/store/pd65ddn0xsp8d80xfxs8hwbz4fyyyypg-python3.13-odsparsator-1.17.0-dist \
  /nix/store/wa1lil6dwgc2zsb4wvmig308b4j6gl2v-python3.13-odfdo-3.27.3-dist \
  /nix/store/f1zjjxw7wqmrsaiivqa0q7zhlxbqbbxj-python3.13-odsgenerator-1.17.0 \
  /nix/store/3zx4dr2ddikvakbqhqbmzigx424z90mh-python3.14-docling-serve-1.38.2-dist \
  /nix/store/2h08lka0ninzfz0vcywxnxymi0aphjg4-python3.14-odsparsator-1.17.0 \
  /nix/store/ck8rafsmni130nmzph7c3sxvbd5i168m-python3.14-docling-serve-1.38.2-dist \
  /nix/store/p743dpyc1l4jzd10mqai1aggk2sv1ykv-python3.14-odsparsator-1.17.0-dist \
  /nix/store/97fy2c1vfrvqz9hp4k9nzz57m5rzcqza-python3.13-docling-serve-1.38.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jdmdfklzmq5xwz74klya0mqxymddsdb-python3.14-odsgenerator-1.17.0 \
  /nix/store/hj6mswcyzzzlp77klnc2wds0v5kr3ipd-python3.14-docling-serve-1.38.2-dist \
  /nix/store/pcip5489agxx84h8hkqzrib099h26df1-python3.13-odsgenerator-1.17.0 \
  /nix/store/ip87fiizkfry4dmxqzqjjwblacvcvawp-python3.13-docling-serve-1.38.2-dist \
  /nix/store/mgv9vq9dp78wrz3825w7j99irdj69v86-python3.13-odsgenerator-1.17.0-dist \
  /nix/store/wqa8zwrpvwga8b75ndm4k3hgjnnz7a5n-python3.13-odsparsator-1.17.0 \
  /nix/store/czmnsii9hl8f5d1vafsi5lppxqsscbhf-python3.14-odfdo-3.27.3 \
  /nix/store/35j8b9wks34l656zddz95jnfci3flca3-python3.14-odfdo-3.27.3-dist \
  /nix/store/16f384hmmi7h8yzmazr8yv27mfacmdmh-python3.13-odfdo-3.27.3 \
  /nix/store/7qafpnszwiqfmj4rjd2x93fn0b1n7dg5-python3.14-odsgenerator-1.17.0-dist \
  /nix/store/3281j5xp9lnpzlvmhgjrj2fmsnasvkpy-python3.13-odfdo-3.27.3-dist \
  /nix/store/jgkiflznjk8iiiajwyyg9cq9nx98g66c-python3.14-docling-serve-1.38.2-dist \
  /nix/store/djps4lr0rzmnpk35hr8kkwm3hhg42lmg-python3.14-odsparsator-1.17.0 \
  /nix/store/54g2f2ajkal099wd80yknnqd1jqx1hpy-python3.14-docling-serve-1.38.2 \
  /nix/store/63fjz6arg7q0z2fri8x5k759f3sfa6br-python3.13-docling-serve-1.38.2 \
  /nix/store/3aljxga5lpqy59hbpyvildq1wl06gfga-python3.13-odsparsator-1.17.0-dist \
  /nix/store/24vykvz05qfhjpb5aypdk9lib3jvrjrq-python3.14-odsparsator-1.17.0-dist \
  /nix/store/klrwa609fl3kzclr5sm7achi8dm27jbk-python3.14-docling-serve-1.38.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msz3kkxwlbha7yjp6c6jrj3hklvwscz7-python3.13-odsparsator-1.17.0-dist \
  /nix/store/bvxmpa25m155c8sgx43hapsp6z2f8xrr-python3.13-odfdo-3.27.3 \
  /nix/store/jqx2d9d6zazg5gw1r7rayg3i827c14p8-python3.14-odsgenerator-1.17.0-dist \
  /nix/store/4gwfyfwjwpaxr32iy9dfwbh8b463jda9-python3.13-odsgenerator-1.17.0 \
  /nix/store/pxlbd6s1fg9swywmb1dy3rvnnqydddkh-python3.14-odsparsator-1.17.0-dist \
  /nix/store/6zl8mxjq8hl5n5piqkflhr106543k8l6-python3.13-odfdo-3.27.3-dist \
  /nix/store/hhms99wg2i4l59xw9r5cysnbglw740lx-python3.13-odsgenerator-1.17.0-dist \
  /nix/store/9ccgl2lgh06ld6iqyxwqlnl8qbbwzmcj-python3.14-odfdo-3.27.3 \
  /nix/store/2l8mxlkifj5df5iqq2wi4akdzppwmza3-python3.13-odsparsator-1.17.0 \
  /nix/store/2lpp9mv1mnwy9cnc4dfg9zv2lvack8xl-python3.14-odfdo-3.27.3-dist \
  /nix/store/5jbvikdc59ffva98pvdxa69ci08r3yqc-python3.14-odsparsator-1.17.0 \
  /nix/store/v2ap6w3iq6q7hwi7x166734hi6vkai9b-python3.14-odsgenerator-1.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.odfdo
- python313Packages.odsgenerator
- python313Packages.odsparsator
- python314Packages.docling-serve
- python314Packages.odfdo
- python314Packages.odsgenerator
- python314Packages.odsparsator
- docling-serve
- python313Packages.docling-serve

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.odfdo
- python313Packages.odsgenerator
- python313Packages.odsparsator
- python314Packages.docling-serve
- python314Packages.odfdo
- python314Packages.odsgenerator
- python314Packages.odsparsator
- docling-serve
- python313Packages.docling-serve

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.odfdo
- python313Packages.odsgenerator
- python313Packages.odsparsator
- python314Packages.odfdo
- python314Packages.odsgenerator
- python314Packages.odsparsator
