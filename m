From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cysignals: 1.12.6 -> 1.13.1
Date: Wed, 21 Oct 2026 15:45:13 +0000
Message-ID: <569717.c6320097194@nixpkgs.nixlore.dev>
In-Reply-To: <569717@nixpkgs.nixlore.dev>
References: <569717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569717#issuecomment-6320097194
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569717`
Commit: [`7ff574e47512b7038abb411dd49858e1cb25efc8`](https://github.com/NixOS/nixpkgs/commit/7ff574e47512b7038abb411dd49858e1cb25efc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ff574e47512b7038abb411dd49858e1cb25efc8..pull/569717/head))
Merge: [`9b5b2ce8e683ea2ad5e388c1efb9802fdbb2ad38`](https://github.com/NixOS/nixpkgs/commit/9b5b2ce8e683ea2ad5e388c1efb9802fdbb2ad38)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39584321112/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xa232pygkab8h2wrmgxihikdsh0gzx27-python3.14-primecountpy-0.2.1-dist \
  /nix/store/rl0gzfwdx90kvx9msd9a3pqw3mzx0nan-python3.14-pplpy-0.9.0 \
  /nix/store/04lry000lr8jg6fwjijpph2r31gkcxy1-python3.13-fpylll-0.6.4-dist \
  /nix/store/yqjn1ff23g4pcj2pdg2g9bmap3ywgyd7-python3.14-fpylll-0.6.4 \
  /nix/store/8ca3lj1sxx5gar661kg1m426rdkjc6ap-python3.14-cypari2-2.2.4 \
  /nix/store/1amxcaax0sl740var4ax2xbr0mvlrqxx-python3.13-cypari2-2.2.4 \
  /nix/store/a7lzfcha043l6g49p10l48b14scssin2-python3.13-primecountpy-0.2.1-dist \
  /nix/store/9salwdvrawn9c4kiqksqmyhn1dsnqblm-python3.14-cypari2-2.2.4-dist \
  /nix/store/kgbr3gd0zd5cd4gr135d2dw7i86d3zsj-sage-10.9 \
  /nix/store/v9xwayjp5k54fm6lppily37kkj4x8cs5-python3.13-cysignals-1.13.1 \
  /nix/store/qwrfpdgnw0qq83g3cml32hfkay24xkwp-python3.13-pplpy-0.9.0 \
  /nix/store/p1lhwm8w12kr22sglyh6minph0pk95aq-python3.13-cysignals-1.13.1-dist \
  /nix/store/pzs38wyrqjm7xsgjv83yjgkd6jgi57f3-python3.14-primecountpy-0.2.1 \
  /nix/store/24fssfla6mq9lfn8j52spyz1i8w0gx19-python3.14-cysignals-1.13.1 \
  /nix/store/k6frw9zxzqpnl6a2pi7vy0mry5cdqh1j-python3.13-fpylll-0.6.4 \
  /nix/store/x36nh2z7anzl73ljw54b124ijj6f7zad-python3.13-pplpy-0.9.0-dist \
  /nix/store/6yqw48vypl4v6d47h6wsr5wsm4m6hjr2-python3.14-cysignals-1.13.1-dist \
  /nix/store/zrwp8daq1avfq8vpl47wb4avx112s0n2-sage-10.9 \
  /nix/store/pfhz8i6mhyfzy9kaf5ywi4djbfirs5rn-python3.13-cypari2-2.2.4-dist \
  /nix/store/1shaxr6h5096b1yj9s366qnqyn5qn77j-python3.14-fpylll-0.6.4-dist \
  /nix/store/lp9g608gf4aghifs1fg26cm9kvw558da-python3.13-primecountpy-0.2.1 \
  /nix/store/ppxgqwxr8f1al7crymlshqmcmi5pz4bk-python3.14-pplpy-0.9.0-doc \
  /nix/store/cp230rhlx0xr48l2hw21ag7vf5q07b7q-python3.13-pplpy-0.9.0-doc \
  /nix/store/kgcfb3y2dm7m1aa9qmx76z8jipdl5nka-python3.14-pplpy-0.9.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/39x2j066sxyb2kbivpq2qr75fnk2758w-python3.14-fpylll-0.6.4 \
  /nix/store/8yw2m82m40gj7y5accr4xq45kpk6nf2x-python3.13-pplpy-0.9.0 \
  /nix/store/bcx17lx9k6syjpkfvdn60sarzk5ba36r-python3.14-pplpy-0.9.0-dist \
  /nix/store/zkl57bihx5l2xrfakwwnkf8a1llpsk64-python3.14-pplpy-0.9.0-doc \
  /nix/store/js66mp09h2kyjarg5xf0b63sxj9jfdgx-python3.14-cysignals-1.13.1 \
  /nix/store/33vvz7p8yhj7bnrxgaf5jqrk4n8asyxm-python3.14-cysignals-1.13.1-dist \
  /nix/store/8wlw67yq9l0z9yjkhc8h16cwxwwry31l-python3.14-cypari2-2.2.4 \
  /nix/store/qqayycqhxp47xwyi8xz2kxzr09dc7kk2-python3.13-cypari2-2.2.4 \
  /nix/store/4az0rxcxkc6nc8wm5lkgc191rncaqb9c-python3.14-cypari2-2.2.4-dist \
  /nix/store/6y70w44wyl65ii7agvlk9khw7xrqd9ih-python3.14-primecountpy-0.2.1 \
  /nix/store/mzsfcfradcgj8bqz96412yydls4n5581-python3.13-fpylll-0.6.4-dist \
  /nix/store/50hajka02j8iyvspd099vcaimycshzqf-python3.13-cysignals-1.13.1 \
  /nix/store/769n2bg15gzixlvqjwsnj0nbrsf0f7v2-python3.13-primecountpy-0.2.1 \
  /nix/store/gp2bz5kl9byzrbv5hwxz51ap94pvhfah-python3.13-pplpy-0.9.0-doc \
  /nix/store/7ia73llxfqyyk6b56vy5dzbkwalkgrpg-python3.13-cypari2-2.2.4-dist \
  /nix/store/lq6c868jhl4qi0k93r9vzdziiwrxd3fv-python3.13-fpylll-0.6.4 \
  /nix/store/1qbmf375lf9dk45nl39s0vbspj37mgrd-python3.14-fpylll-0.6.4-dist \
  /nix/store/k46wna5vkzdh2q6miqgs7506rj5k8qzd-python3.13-primecountpy-0.2.1-dist \
  /nix/store/2h7ifdxf7qs2phqkapw7a8x8zprxsqhx-python3.13-pplpy-0.9.0-dist \
  /nix/store/bywcwknnw065iskbxj78sx2zc0vpljxs-python3.14-pplpy-0.9.0 \
  /nix/store/hj0hyqc4282wxll3mr32hdny3xv2sipv-python3.14-primecountpy-0.2.1-dist \
  /nix/store/qcdnz8x3pzimdvc6664nf1rckb00k28q-python3.13-cysignals-1.13.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/30ii27g8fdahzdhanwjik8igcmil7p8c-sage-10.9 \
  /nix/store/ay22xwsbsryxrjvmsj8jsggacgl9xbwy-python3.14-fpylll-0.6.4 \
  /nix/store/rrk3hzn4fk2rgy8fxxzl8agqzkcdk3nx-python3.13-primecountpy-0.2.1 \
  /nix/store/gdfa3r6fhfmzwjg07pw3ldyjaj1iwy4k-python3.14-pplpy-0.9.0-doc \
  /nix/store/jpwdv93m3kynbl0axf91q44bc8sz1kpx-python3.13-tesserocr-2.11.0 \
  /nix/store/fb8vg2i8a1qjpkwxjrwdiy378qjx45c4-python3.13-fpylll-0.6.4 \
  /nix/store/r7dkd7vpwfir3pilc9w66gnk5f4xplkl-python3.13-fpylll-0.6.4-dist \
  /nix/store/c2kb24laf8fym1g58pzhllp8asaiq537-python3.14-fpylll-0.6.4-dist \
  /nix/store/5baqg53ris1l95hmrk3kq5sn3ckim4g4-python3.13-cysignals-1.13.1-dist \
  /nix/store/ys0672j41qk5hxzhmkgq1h8afdwi3adf-python3.13-pplpy-0.9.0-dist \
  /nix/store/85f46ljqwwclgycsy0zyg4nrp5vx2cy8-python3.14-cysignals-1.13.1-dist \
  /nix/store/d5gkk4dyg4isyd3van4jdzlfcw64cmgw-python3.14-tesserocr-2.11.0 \
  /nix/store/mqxx1wmj37slmwrcx8rdbck1hjc891q1-python3.13-pplpy-0.9.0-doc \
  /nix/store/rdn85l5wvfb2qarxmn13mgxyr2frim7w-python3.13-cypari2-2.2.4-dist \
  /nix/store/ga8jy1wy89dq1axd7fqcdvxvyqz7598h-python3.13-pplpy-0.9.0 \
  /nix/store/jb5pwqb0h4l8nr4wf20a6vpny7bq62y3-python3.14-cypari2-2.2.4-dist \
  /nix/store/7v2z0rz5i90r5zi43a3bd0p7bim9jlz6-python3.14-cysignals-1.13.1 \
  /nix/store/bj9766l29m0yybpnxqndwcp1cz5z9b48-python3.14-primecountpy-0.2.1-dist \
  /nix/store/jf3fph8wdkcjar40ap4n41y4k1zkwhl2-python3.13-cypari2-2.2.4 \
  /nix/store/py32qbj5lv572c8qy7bbf07jcbsm34pn-python3.14-tesserocr-2.11.0-dist \
  /nix/store/rbcr7xr6h8r4hrb9qc4bdp28mingnsib-python3.13-primecountpy-0.2.1-dist \
  /nix/store/3mxdfq5riwmgdkns0ic3r2av6k2rpll2-sage-10.9 \
  /nix/store/a504ysiqcfqq3gmcaxc91m26kpimdw4k-python3.13-tesserocr-2.11.0-dist \
  /nix/store/dmr3prwh6fvymmyd3c5aiqrkhpxcngnd-python3.14-pplpy-0.9.0-dist \
  /nix/store/wigl041s27vrncjdz7bwr9va8zzgjc5r-python3.13-cysignals-1.13.1 \
  /nix/store/53pwpxgmh58d50b2g44vipwy349l0s17-python3.14-primecountpy-0.2.1 \
  /nix/store/bmbck2x85p875s2dmya3l0iidlf53frn-python3.14-pplpy-0.9.0 \
  /nix/store/vxwqib5kykchnsb2b1sdj8piamykx66d-python3.14-cypari2-2.2.4
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.tesserocr
- python314Packages.tesserocr
- scantpaper
- weblate

  :white_check_mark: 12 packages built:

- python313Packages.cysignals
- python313Packages.pplpy
- python313Packages.primecountpy
- python314Packages.cypari2
- python314Packages.cysignals
- python314Packages.fpylll
- python314Packages.pplpy
- python314Packages.primecountpy
- python313Packages.fpylll
- python313Packages.cypari2
- sageWithDoc
- sage

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.tesserocr
- python314Packages.tesserocr
- scantpaper
- sage
- sageWithDoc
- weblate

  :white_check_mark: 10 packages built:

- python313Packages.cysignals
- python313Packages.pplpy
- python313Packages.primecountpy
- python314Packages.cypari2
- python314Packages.cysignals
- python314Packages.fpylll
- python314Packages.pplpy
- python314Packages.primecountpy
- python313Packages.cypari2
- python313Packages.fpylll

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- python313Packages.cypari2
- python313Packages.cysignals
- python313Packages.fpylll
- python313Packages.pplpy
- python313Packages.primecountpy
- python313Packages.tesserocr
- python314Packages.cypari2
- python314Packages.cysignals
- python314Packages.fpylll
- python314Packages.pplpy
- python314Packages.primecountpy
- python314Packages.tesserocr
- sage
- sageWithDoc
