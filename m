From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.glyphslib: 6.15.0 -> 6.16.1
Date: Mon, 19 Oct 2026 12:03:55 +0000
Message-ID: <575583.c6266757994@nixpkgs.nixlore.dev>
In-Reply-To: <575583@nixpkgs.nixlore.dev>
References: <575583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575583#issuecomment-6266757994
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575583`
Commit: [`b4900d8d12072df3568b2230636337c081e8e113`](https://github.com/NixOS/nixpkgs/commit/b4900d8d12072df3568b2230636337c081e8e113) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4900d8d12072df3568b2230636337c081e8e113..pull/575583/head))
Merge: [`18d1fd02a1dd859b9a8af872f68e6f7a4665293c`](https://github.com/NixOS/nixpkgs/commit/18d1fd02a1dd859b9a8af872f68e6f7a4665293c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39246952294/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7b9pg12al0qc7q2123vxhhybq1g0ps3-python3.14-gftools-0.10.4-dist \
  /nix/store/78hcz8r4k742m8fr6m9vhvb72pymvpkm-martian-mono-1.1.0-webfont \
  /nix/store/v3z2fqcfxymzkhyg92jdhfmh650bn8ia-python3.14-fontbakery-1.1.0 \
  /nix/store/rqlc3z9z1iwfng69sl8s6vxfc9y20919-python3.13-glyphsets-1.1.3-dist \
  /nix/store/cbglncg1lhql0fg96bdqfi0bd6wpkq5n-python3.13-collidoscope-0.6.5 \
  /nix/store/spqhrwjl1x3vw5k5xxygs1yc9h9rnjw8-python3.14-glyphtools-0.8.0 \
  /nix/store/cr8y9fc7dlh7nvjfdncx3yxmcnikn8p6-python3.13-collidoscope-0.6.5-dist \
  /nix/store/pci8kwxq1xxqgg12nc8f29pafhqh98cd-python3.13-glyphslib-6.16.1-dist \
  /nix/store/wr5fd1rlw4i33711f7xlb5da4m8rv9pc-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/ahir8jj548qay06szr80rbb4k5gkzc77-python3.13-glyphtools-0.8.0-dist \
  /nix/store/n5v4isg7ps6rsir7qgayxbqzcrg1vs95-python3.14-babelfont-3.1.3-dist \
  /nix/store/aw61qh2va6i8z94d9szpynk3gspw323k-martian-mono-1.1.0 \
  /nix/store/n8ycp9nz49y3y4w341ykbm8730qfhmq0-python3.14-glyphslib-6.16.1-dist \
  /nix/store/206q6hwibcgpqw735znzdc633mzgffrf-pixel-code-2.2 \
  /nix/store/7i71wsqi4xa3rjs0rnw5y2fwhc0qwx46-python3.13-glyphtools-0.8.0 \
  /nix/store/555pk3zwskrvdcy42w7f1wd213qygg2m-python3.13-fontbakery-1.1.0-dist \
  /nix/store/w75yw2jja08pwyd4jmqzxyrdxj35sa17-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/y7qc9ih47b1qxn9if367a9jifb7aac9g-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/f1sk2bbds1qrxmv6rnd4yhbgxbwqgcqs-python3.13-diffenator2-0.5.0-dist \
  /nix/store/nb0wgayxq0km2jsz7g3cllr6r30z8mrs-jetbrains-mono-2.304-webfont \
  /nix/store/kh82a44gdagmj3rgwvbhk508fpzc345h-python3.13-babelfont-3.1.3 \
  /nix/store/626q8hdvbfjk4rcj74r36algmlglz124-python3.13-glyphslib-6.16.1 \
  /nix/store/r114596rbmgylgg02zrk259cr4kpjrp0-smc-manjari-2.200 \
  /nix/store/arjb8g1pxv2f4pppvzq5nvl6ggv6md40-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/hc2zajiyd20hv1x76v6px79acqdzgh8b-python3.14-glyphsets-1.1.3 \
  /nix/store/lzggrxa4wq96n63i272czh6fsin2hb2j-python3.14-fontmake-3.12.2-dist \
  /nix/store/9bp3jfv4gsag70lj9npvha5skpqislls-chilanka-1.7 \
  /nix/store/mkcxbkaj1z8pjcspwfl9114x42dgy870-python3.13-babelfont-3.1.3-dist \
  /nix/store/d61kik7g6pz2dw20ri5k884jiw543ahh-pixel-code-2.2-webfont \
  /nix/store/21w2k6y71gm41b4ybrg8xgmgivv15kik-python3.14-babelfont-3.1.3 \
  /nix/store/3wkz4jh51i3s7dls7gkydsfkl9ypqyp6-python3.14-glyphtools-0.8.0-dist \
  /nix/store/99fz318xvhq67svs36x9x91jhp6sjy16-python3.13-fontmake-3.12.2 \
  /nix/store/2hsvjp83vrr1gqzh41k575gskvc8swql-python3.14-collidoscope-0.6.5-dist \
  /nix/store/wj6gdl08zr73cbv5dra6agb9nlxqggpd-python3.14-gftools-0.10.4 \
  /nix/store/n7d7nnzlmza4ci7jbrxsifnspnr43jv3-python3.14-gftools-0.10.4 \
  /nix/store/23d0lgqp8mw0y8p8pxd1w35sx7lczfa4-python3.14-collidoscope-0.6.5 \
  /nix/store/4ajpfn9x09kpbkclwknnmpydcf0igmi3-python3.14-diffenator2-0.5.0 \
  /nix/store/z93jb22553malimifpm5a8a2ijd6c7r3-python3.13-gftools-0.10.4-dist \
  /nix/store/j6y1w8v5pxifj7a56b2bw4ml82dd8gxp-python3.14-glyphsets-1.1.3-dist \
  /nix/store/i0hgq66l58ch1qc4gpqskcvhwrf9bk95-python3.13-fontmake-3.12.2-dist \
  /nix/store/bg1jvcjdyz4wf41d3x90c989w8n354pv-python3.14-gftools-0.10.4-dist \
  /nix/store/ny610dci7ygwys6w612g3jssfkplj8dq-python3.13-diffenator2-0.5.0 \
  /nix/store/6lxghk9jjzw6dfkr3vk6z9x9a1vc4wj5-python3.14-fontbakery-1.1.0 \
  /nix/store/i9navzlxi57x2kxa8l12rzxn4ynqxiii-python3.13-glyphsets-1.1.3 \
  /nix/store/bbi3czzw0rxb8rn2lfzbav1lhg6cnf94-python3.13-gftools-0.10.4 \
  /nix/store/lgfhmr1jgl5c9h1csnssq8m5zh4i1hna-jetbrains-mono-2.304 \
  /nix/store/gpm3bfaycm9hyci97k9i7m97wlvfnf24-python3.14-fontbakery-1.1.0-dist \
  /nix/store/c28amr1c21j0r6byxbqnkx1d3d2z8d29-python3.13-fontbakery-1.1.0 \
  /nix/store/ri0vanfm0kr0xl3kcw3ivll0gl9wyi79-python3.14-glyphslib-6.16.1 \
  /nix/store/h4zp07bm10w3dmc22iibkyxkp1rxkj0m-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/p82mp7inzn4wpb2h55gxl6hnchx8p8fv-python3.14-fontbakery-1.1.0-dist \
  /nix/store/q80ac0nhs2ybka5n0lvz1ka04y5i1qw7-python3.14-diffenator2-0.5.0-dist \
  /nix/store/46h76lqchvsqqk6zmhwn07gx46d0shx6-python3.14-fontmake-3.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nkhpx9w76c0q3ifmv88xdyj8dh8x1bdl-python3.13-glyphsets-1.1.3-dist \
  /nix/store/98ji6f3nrijls0il2hygp05q8d2mjc3n-python3.14-glyphsets-1.1.3 \
  /nix/store/awbv5cjw3125hsmxnm1dbxpwd6nfk4ig-python3.13-glyphslib-6.16.1-dist \
  /nix/store/8k4ncbnnmqwxlmxvdd6z1zxyhh9dmx93-jetbrains-mono-2.304-webfont \
  /nix/store/cx35496arkbgp7s873jssxa5wg76mnnc-python3.14-glyphsets-1.1.3-dist \
  /nix/store/5i7cc2wkyadgn1i1hfkafnscgfx1zn00-python3.13-fontbakery-1.1.0 \
  /nix/store/q0pk0pqcrva168a98hb3yq901nxnmk2x-python3.13-babelfont-3.1.3-dist \
  /nix/store/6kf3rzn7wwy7s0kjp1nls370l5fv2dhh-python3.14-glyphslib-6.16.1 \
  /nix/store/wyrb9vrb5pi1b7zvg5vlmms707yd0ksp-python3.14-babelfont-3.1.3 \
  /nix/store/nyq16radq6i854dgglryi5sqzvk0c22g-python3.14-fontmake-3.12.2-dist \
  /nix/store/f8gln3gri9lr6lv3kaywzd0yaj3s00ss-python3.14-gftools-0.10.4 \
  /nix/store/bsmm765nkqf7990w2gzl8hy3z895lbj4-python3.14-glyphslib-6.16.1-dist \
  /nix/store/hayn866l764najc2dp80bljfm592y95j-python3.14-gftools-0.10.4-dist \
  /nix/store/5wa288cy7dxsmn49f64486jjyg4g7dx7-python3.14-fontbakery-1.1.0-dist \
  /nix/store/4a8a2iira90qzbi04bfq9c79mj5339aj-python3.13-glyphslib-6.16.1 \
  /nix/store/sahd6rhfbkgr3yg2lnqahpfj3jxfhk8l-python3.13-fontmake-3.12.2-dist \
  /nix/store/mbfr6s096x079v6b9v9wlqqz7m1y52sz-python3.13-fontmake-3.12.2 \
  /nix/store/rdaf0afx96ksnkkg3ahcx40c4g6gg6lg-python3.14-fontbakery-1.1.0-dist \
  /nix/store/1yav1mks61z7lqcyn6hc6ml3862asj81-python3.13-glyphtools-0.8.0 \
  /nix/store/6np1czqj519sn1zb9nyfa8888xrlgr00-python3.14-fontmake-3.12.2 \
  /nix/store/khkb1d98a0b4n5z3f8qbh3nxilmg5g9c-python3.14-babelfont-3.1.3-dist \
  /nix/store/gv41c6flffv87929jc5l8qir5n1c3bb4-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/z11lcndfd0zbv1rjdvpajn8bjn9gwysv-python3.14-collidoscope-0.6.5 \
  /nix/store/hdkg9a1hzvscbc16g4ly3fhk8l7gln2l-python3.14-gftools-0.10.4-dist \
  /nix/store/z8w1gyfyl9fm4flmbmsi7gr2zww2fa05-martian-mono-1.1.0-webfont \
  /nix/store/g4kvllrr3axcpxd5x05zwarwnjpmll5g-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/d26y9safcrfzjg19gsg16cs80w34rlb7-python3.13-gftools-0.10.4 \
  /nix/store/z5rai2844v209abxpbkq6pghjlrkbyw0-python3.14-collidoscope-0.6.5-dist \
  /nix/store/sp4gb7p12y9krg3qyih2zwg6p0wr4zy7-python3.13-babelfont-3.1.3 \
  /nix/store/2bwwn6hkzpr6sm0i6f6jini1qfik1js3-pixel-code-2.2 \
  /nix/store/fgdzfqlrfhhscnr23h75k43s70wfff6y-smc-manjari-2.200 \
  /nix/store/brd1a34dzb2xz81gkv5c0s8jxjlv6756-python3.13-glyphtools-0.8.0-dist \
  /nix/store/cjj2cbgnr23pq76kfbz1ppyx4bg3ksbm-python3.14-fontbakery-1.1.0 \
  /nix/store/fmkc22g6rw7apx9hvmrzz8bxr865bhkh-python3.13-fontbakery-1.1.0-dist \
  /nix/store/87fz3x47m6mrxwbl37bq4ziha64iklss-python3.14-diffenator2-0.5.0 \
  /nix/store/lx92y6zf2cxyg4q7chn2pp75qyjgn2rc-python3.14-diffenator2-0.5.0-dist \
  /nix/store/9z5p4y24v1bb148jpq3bkv6z5n5cjahq-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/jdhqgjakqamm398x2j5im1d1qffdy2wl-python3.14-glyphtools-0.8.0-dist \
  /nix/store/h3i0316jx138z5z4na1w70idl9994yry-python3.13-diffenator2-0.5.0 \
  /nix/store/6wdj8bsicw32b431xfzzyxxscpkbj6k6-python3.13-collidoscope-0.6.5-dist \
  /nix/store/flw27wibix7z3a0gqi8ifc3mzzxfwpp1-python3.13-diffenator2-0.5.0-dist \
  /nix/store/1mx2lc8mlv7279gm2yg5yn4pa78mb54d-python3.13-collidoscope-0.6.5 \
  /nix/store/fdwshm7h9n3szy36ck3avqc5jqpcz4b1-martian-mono-1.1.0 \
  /nix/store/mxhqhz6s7plibqa4bd6ak0fiawck2m80-python3.14-gftools-0.10.4 \
  /nix/store/xk4wghy2ji4za4xakhz5rmghpw9bsbsc-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/mhcj6qml7fifr34ddi1hfwnivwb2j51i-chilanka-1.7 \
  /nix/store/cj576awk9i1706aw9h2p6djax0w3gzkh-python3.14-glyphtools-0.8.0 \
  /nix/store/l1ffxqp79szadfjn26wq2yiv4h3wipd0-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/k0w4b33xjp16pq1gv94pg4cj6rykb5j2-jetbrains-mono-2.304 \
  /nix/store/77f27bz66gh2rwplkbw2m23n6v95hxi2-python3.14-fontbakery-1.1.0 \
  /nix/store/2vpb871036dw7liwwpgqhm6lv926a35v-pixel-code-2.2-webfont \
  /nix/store/fl57k9hn50wc114y5nddj2z7l65n2879-python3.13-glyphsets-1.1.3 \
  /nix/store/27ysq220q8q5mn7cj42nf24c294lnnqc-python3.13-gftools-0.10.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1s2i86mqy3mxyr0p0pavp48bfifhnra6-python3.13-diffenator2-0.5.0-dist \
  /nix/store/ryy7k6wa8vx2wdfypx1km1bqhdymf6z8-python3.13-collidoscope-0.6.5 \
  /nix/store/hdca66v8zvi7q13dd1890sv3cqvyica3-pixel-code-2.2 \
  /nix/store/i1gv6i290p3ynifgyya1zdz50qiw7clq-python3.14-gftools-0.10.4-dist \
  /nix/store/m0vjbyr0nnm9kjfv3aa1ii3x8xhiydrl-martian-mono-1.1.0 \
  /nix/store/wfmmd2q13jvlv2k3hpbjr8vzycr0565v-python3.14-babelfont-3.1.3 \
  /nix/store/rjywzxagfpsv01f41kjkkl1fnpynpf4m-python3.14-glyphtools-0.8.0-dist \
  /nix/store/cx9cl9kzwkr00dz72d6xd4k1mcd6y5lg-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/cw8r2017aa7qhd2vvkx6pr2hax2xiadm-python3.14-fontbakery-1.1.0-dist \
  /nix/store/5136mrk92rjz7a1jywj9l0hw007dphmy-python3.13-diffenator2-0.5.0 \
  /nix/store/ciw1qx47pgr7j6czsgmvif7k2vz3krsl-python3.13-fontbakery-1.1.0 \
  /nix/store/lvd4ql2mjr0z9mfg56grlnz263qz89cg-python3.14-diffenator2-0.5.0 \
  /nix/store/s2ing57mwp0zp5ws0m38w1bhcqpxhdlc-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/4nj3x2pa9nzgbf37ksibyr6qj611xaxr-python3.14-fontmake-3.12.2 \
  /nix/store/cv7s69l3cyghc54z2b1krs1jbkyxd93v-python3.13-babelfont-3.1.3 \
  /nix/store/mpzpwp393yid9gaqd6x1zvgvn6ki6fba-python3.14-glyphtools-0.8.0 \
  /nix/store/lax9s1sk0sbqn2apbd34m251vvv29j71-jetbrains-mono-2.304-webfont \
  /nix/store/1hl30ryhpjl08giwkpm4j79aq6rh8adl-python3.14-diffenator2-0.5.0-dist \
  /nix/store/x2hbi9xxzmksiiw2dnfqy78x2b6kpxy2-python3.14-babelfont-3.1.3-dist \
  /nix/store/v1mkpb873f77z40y7dfjisnr2qc7qprv-python3.13-babelfont-3.1.3-dist \
  /nix/store/cs38kc2ar2mjhzi4h3hq7p2a7ab37xp1-chilanka-1.7 \
  /nix/store/y31932n7cgxqv0xq73gh64vh38j6p98i-python3.14-glyphslib-6.16.1-dist \
  /nix/store/12rfqwc2dp3my47ga42w8wgk9agni43l-python3.14-collidoscope-0.6.5-dist \
  /nix/store/n80qm9l4kr5i3kfc5hk94w1i915pqpkh-pixel-code-2.2-webfont \
  /nix/store/6cjvf1w3bmwqdjhhb4p0fx4hnb8m0jl2-python3.14-gftools-0.10.4 \
  /nix/store/361vn4i7mi5z6fc8jg8dm6ry31svnnb6-python3.13-glyphsets-1.1.3 \
  /nix/store/80pvjy8vflr8xaazg3pfza1sxxhmmwwl-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/z9802ywm843975iz7i27jyhs886j2zns-python3.14-gftools-0.10.4 \
  /nix/store/vvmvrghifgndaxm5kqhxrj0gj9ybwlai-python3.13-glyphslib-6.16.1-dist \
  /nix/store/xjvjm5wnh1gh6k3q5w7sx52bpw2j74bh-python3.14-fontbakery-1.1.0-dist \
  /nix/store/f13bfwdai5xjy2i72l2p89dlz6zgfikn-python3.13-glyphslib-6.16.1 \
  /nix/store/b72dikplvhw3rdd1mhqi1dg1rdhpc1a3-python3.14-fontbakery-1.1.0 \
  /nix/store/n4jfp4czjm08bprkl5i8glns4nyw3z43-smc-manjari-2.200 \
  /nix/store/xs5dya252kck58a61l44jbcxrzxjp86z-python3.14-glyphslib-6.16.1 \
  /nix/store/pr1vnwz41apym5a11qdv9226acfm39wi-martian-mono-1.1.0-webfont \
  /nix/store/rxiyq9iiy7xw7kiwxgdxx259jjbjzsyh-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/7dl0f7aq75qw99jhazvacik08n6mf7r6-python3.14-glyphsets-1.1.3-dist \
  /nix/store/xm06qq6b3dz9qsdxvpb3qyfjayjfmvvq-python3.13-gftools-0.10.4 \
  /nix/store/hzlzwsa8vsfgsi26zz0kcwdiz163if1d-python3.14-collidoscope-0.6.5 \
  /nix/store/13znqd3i056lvgy2p29imzfk7yr7x4f6-python3.13-glyphsets-1.1.3-dist \
  /nix/store/i39g8pzw2bimpk58qgab7i0lslrv7bgq-jetbrains-mono-2.304 \
  /nix/store/mrgwhaxrwdm2jw6qq9cfyvjw7qkc3wqs-python3.13-gftools-0.10.4-dist \
  /nix/store/47v75h5k1agxqvsiyw36h97dqm9c5q2i-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/knlx01xrivmmv3lnayyv992a0y0m8h4x-python3.14-fontmake-3.12.2-dist \
  /nix/store/mvskmxc0548yd2sb8rsy63ij43r7x3hj-python3.13-fontmake-3.12.2-dist \
  /nix/store/z4mx4g1l0d2gcig6pbpxfa493ra3svsm-python3.13-glyphtools-0.8.0 \
  /nix/store/9i5f5fz0ygf7aw0516q5wblzni2506nl-python3.13-glyphtools-0.8.0-dist \
  /nix/store/knpl4r95ijwkrx0b02cfi50440x9bc09-python3.14-fontbakery-1.1.0 \
  /nix/store/8naanhz3sxwj1m96rwqiz0ss2b0i6k4i-python3.13-fontbakery-1.1.0-dist \
  /nix/store/ly4440a1s9y4hf8nslhqm9pbz5jh0h5i-python3.14-glyphsets-1.1.3 \
  /nix/store/vp729w8hv9rxlijxsmwly5d0drj4cmhc-python3.13-fontmake-3.12.2 \
  /nix/store/nzkmc3q50370zzph89w41x0h9hnhrv1d-python3.14-gftools-0.10.4-dist \
  /nix/store/gjfvfmajylak26ilx55kygh9gai48jrv-python3.13-collidoscope-0.6.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- fira-math
- fontbakery
- gftools
- jetbrains-mono
- martian-mono
- pixel-code
- python313Packages.diffenator2
- python313Packages.babelfont
- python313Packages.fontmake
- python313Packages.collidoscope
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.fontbakery
- python313Packages.glyphtools
- python314Packages.babelfont
- python314Packages.collidoscope
- python314Packages.diffenator2
- python314Packages.fontbakery
- python314Packages.fontmake
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.notobuilder
- smc-chilanka
- smc-manjari
- python313Packages.gftools
- python313Packages.notobuilder

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- fontbakery
- fira-math
- gftools
- martian-mono
- pixel-code
- jetbrains-mono
- python313Packages.babelfont
- python313Packages.collidoscope
- python313Packages.fontmake
- python313Packages.fontbakery
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.diffenator2
- python314Packages.babelfont
- python314Packages.collidoscope
- python314Packages.diffenator2
- python314Packages.fontbakery
- python314Packages.fontmake
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.notobuilder
- smc-chilanka
- smc-manjari
- python313Packages.gftools
- python313Packages.notobuilder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 28 packages built:

- fira-math
- fontbakery
- gftools
- jetbrains-mono
- martian-mono
- pixel-code
- python313Packages.babelfont
- python313Packages.collidoscope
- python313Packages.diffenator2
- python313Packages.fontbakery
- python313Packages.fontmake
- python313Packages.gftools
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.notobuilder
- python314Packages.babelfont
- python314Packages.collidoscope
- python314Packages.diffenator2
- python314Packages.fontbakery
- python314Packages.fontmake
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.notobuilder
- smc-chilanka
- smc-manjari
