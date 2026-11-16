From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.murmurhash: 1.0.15 -> 1.0.16
Date: Mon, 16 Nov 2026 22:36:40 +0000
Message-ID: <589048.c6931474178@nixpkgs.nixlore.dev>
In-Reply-To: <589048@nixpkgs.nixlore.dev>
References: <589048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589048#issuecomment-6931474178
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589048`
Commit: [`489a9cea5c4f1773f4a0b6eaee9c44d463785731`](https://github.com/NixOS/nixpkgs/commit/489a9cea5c4f1773f4a0b6eaee9c44d463785731) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/489a9cea5c4f1773f4a0b6eaee9c44d463785731..pull/589048/head))
Merge: [`8a0fd29ebae369497f1ff9964d068e109207eb7d`](https://github.com/NixOS/nixpkgs/commit/8a0fd29ebae369497f1ff9964d068e109207eb7d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43966247598/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c07kgxkvmcn6sgdys06cnxs986g1r994-python3.13-cltk-2.0.4-dist \
  /nix/store/n3kfdkyaja3c8596gmhp84qyh5vln2bc-python3.13-argos-translate-files-1.4.4 \
  /nix/store/3nskb98bxmbvm1sgymladwg1xjv4i5hv-python3.14-libretranslate-1.9.6 \
  /nix/store/w79ch74ll5m1cgdkbc5g8sdg82gm7m5s-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/gh7ma21xfmnmm7a6vgpivsx7pfpnnx4l-python3.14-cltk-2.0.4-dist \
  /nix/store/ws3mszwp81kdxbrdrx7rjvgigij78jrk-python3.14-fastai-2.8.12-dist \
  /nix/store/ph6hqm3q7vl10i3nddgjdr2zgv8zs8is-python3.13-argostranslate-1.11.0-dist \
  /nix/store/v5djpj80mrpp9bh3xij6ixlmda640x91-python3.14-murmurhash-1.0.16-dist \
  /nix/store/i5pxq27l9b2xcci63p506hdk69jzqqfw-python3.14-murmurhash-1.0.16 \
  /nix/store/1wz4rhx9jljv6qbq371qx159y4fhf3i3-python3.14-spacy-transformers-1.3.9-dist \
  /nix/store/jip8iccznbvz0sq4s658c00dv8wmaa86-python3.13-spacy-3.8.19 \
  /nix/store/i15bh1nv49nwjh11r4rfc2l6lz4pwhaf-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/garpxdmjwxj1j4x63ps3aigv9zg2kx1n-python3.13-murmurhash-1.0.16 \
  /nix/store/yi0illbkwnfypgzc8d0m90kjnr5lv59h-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/3rp2769b372322h17zpxqm0wv3zjhb1r-python3.13-defeatbeta-api-0.0.63 \
  /nix/store/1hhpppn9m597jqww85gkzv009bwylqaq-python3.13-textnets-0.10.5 \
  /nix/store/gzydf0gklnqy7l3884ry6203aaf31lh8-python3.13-spacy-transformers-1.3.9 \
  /nix/store/xy0w6x5m54r33ymyxm27dip4pf4kpsla-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/v6jh64viwq2z0qjnb1vf1rbwgqkr8nb4-python3.14-thinc-8.3.12-dist \
  /nix/store/4dvf8icny3aqldi087jji7mhpb33w1j8-python3.13-murmurhash-1.0.16-dist \
  /nix/store/936v21zjf4kk2gk7q0p0qhsvisda17dy-python3.14-fastai-2.8.12 \
  /nix/store/ws3cqjy3f5jwrymi90lw3zjimnj35cq2-python3.14-textnets-0.10.5 \
  /nix/store/667fgd9dr6f7niscdxw81zmmkx5zw6zq-python3.14-spacy-3.8.19 \
  /nix/store/yhw19mrd9n6gp7kljwih2zj4vj982p5g-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/igzlk6zdvndj7c91cc6kgcsz094kn25w-python3.13-translatehtml-1.5.3 \
  /nix/store/favl8yfsfvjz3l3a4v84lxsf9r4zk9ck-python3.14-spacy-lookups-data-1.0.5 \
  /nix/store/3ldw7d52zq9mx77np6pa86qnjadw1d94-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/ds9hjs2p3vnv9l0bhia04qrq8bq790f4-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/zb28dm57w9v8f567wvgsa29nc0wx431l-python3.14-spacy-transformers-1.3.9 \
  /nix/store/iyg4xyf8q7qzjjin7gg2wg76ns6cc75q-python3.14-cltk-2.0.4 \
  /nix/store/m1q9yb16zl1667bacavkpibzlg8yqmrk-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/nhfz7d2928wsimbxld5jrypsj74bfh3c-owocr-1.26.8-dist \
  /nix/store/klanla1f3h61nvfhp9wkxff8y4z1k3si-python3.14-preshed-3.0.15-dist \
  /nix/store/1zb2nyi3l4vip9p8warbv2j1sw6vnpyv-python3.13-libretranslate-1.9.6-dist \
  /nix/store/5lc47xwm6ywiawpn9a3xal9c2vm31i61-python3.13-fastai-2.8.12 \
  /nix/store/iz2cs5bak8l6y6gkchq1hrqsqkhzkw2f-python3.14-textnets-0.10.5-dist \
  /nix/store/p3ghy79bd5hc5j7abibqm3hznx7jmzvc-python3.14-textacy-0.13.0 \
  /nix/store/pwb5s5zyq1afy2rc8380shmvwf048jav-python3.13-defeatbeta-api-0.0.63-dist \
  /nix/store/vm7z1kqyss6facsb52l8ab5v3bpws76s-python3.13-pysbd-0.3.4-dist \
  /nix/store/h7ppcagmfjlwf4jkqdsr456dr24ss2aw-python3.13-spacy-3.8.19-dist \
  /nix/store/di1g6wbh0zywqx4ippw5knqavmd6lsaw-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/s7j6fq8mbgxm9p8psc9i8awqn2vi7wsf-python3.14-argostranslate-1.11.0 \
  /nix/store/dkss7l2nzr5r72kdf9rcc9cz5gazy373-python3.14-libretranslate-1.9.6-dist \
  /nix/store/4rc8blvwkr4likk3s7pal3xavg5dxxrk-owocr-1.26.8 \
  /nix/store/2s3q6ynnmfm4nhaki1dlasq11xvk2d86-python3.13-textacy-0.13.0-dist \
  /nix/store/74g8vgkc169c6bfxhxar1wws7d83rw51-python3.13-textacy-0.13.0 \
  /nix/store/y5msa161mqghq0lssn3jkzkxzgnrakf8-python3.14-spacy-curated-transformers-2.1.2 \
  /nix/store/v5i07fhq7xr5arxbv9zsh76zmrnsarap-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/vm8dlwrqi1716inmppf5w6mhdb97xjhz-python3.14-argos-translate-files-1.4.4 \
  /nix/store/xcy38lv9yq3gp7fzjl08rpvdk39m4vdj-python3.13-thinc-8.3.12-dist \
  /nix/store/5wq92jkcfakfhxmica63zm2pw2svj6b2-python3.14-translatehtml-1.5.3 \
  /nix/store/55nkh99d57af7a7dcx0kk0r33z1srlvm-python3.14-pysbd-0.3.4 \
  /nix/store/k97lrd74w0ryw7n6syg9hsb93gzack4i-python3.14-defeatbeta-api-0.0.63-dist \
  /nix/store/pq4jqpp6knpc5qn7fl5cps3y7w6m3xhd-python3.14-translatehtml-1.5.3-dist \
  /nix/store/78fkmg5h063043bvl726mg8yd8an2fif-python3.14-spacy-3.8.19-dist \
  /nix/store/yf8kasfv1g6j0hs1hs7qamgzjff520lh-python3.14-libretranslate-1.9.6 \
  /nix/store/ynxmk5h3lqv9cbdxwgv2xkhx4wz1ag7g-python3.13-libretranslate-1.9.6 \
  /nix/store/jkykywdbbv8hrxnf3kpva4jd1hrfsv6c-python3.13-argostranslate-1.11.0 \
  /nix/store/4acicxsrsbbq21kb3kcg4biwla4zjaiy-python3.14-spacy-curated-transformers-2.1.2-dist \
  /nix/store/pc2qrsw6xiffq3z305fddpnad67zrm1v-alpaca-9.2.5 \
  /nix/store/chmpg1mddybjlzw0a8din45xhryf199g-python3.14-textacy-0.13.0-dist \
  /nix/store/r82iihhnazg2l65p8fjmb152g6kb2zz1-python3.14-thinc-8.3.12 \
  /nix/store/d67xjmrlmign47yg3kqc2x85y4jbi903-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/ynd88xrxbsl1dizhwhik445jarrripi8-python3.14-preshed-3.0.15 \
  /nix/store/64rc1pna2p9q7fqbsdp15sfi72hyfdcr-python3.14-libretranslate-1.9.6-dist \
  /nix/store/g8wmyghn4ncmbs000cjlfixphj5rbzhl-python3.14-pysbd-0.3.4-dist \
  /nix/store/8mj8n3h1qyaxn9fpgkv359yjvz8cm08b-python3.13-fastai-2.8.12-dist \
  /nix/store/3gnlw5wasfy3fzzd43b4c92rfb6rhjnf-python3.13-translatehtml-1.5.3-dist \
  /nix/store/yikmwfvx6bp4q4ci1nc9pzlci34bv7xp-python3.13-pysbd-0.3.4 \
  /nix/store/g67mxn4cz4i9y8vh92kb8b0si3pn5wab-python3.13-cltk-2.0.4 \
  /nix/store/cqgp78gi3k06a710s1iq4h1zyh64vmxs-python3.13-thinc-8.3.12 \
  /nix/store/3j08gqgxg9fzidx04fschp4lp0rn6nm6-python3.13-preshed-3.0.15 \
  /nix/store/kl0dsqi36l28i1hmhq0g5lha50gg60gs-python3.14-defeatbeta-api-0.0.63 \
  /nix/store/4lpzg0vvw1vlyc01xx96066024jgbd7v-python3.14-spacy-lookups-data-1.0.5-dist \
  /nix/store/nf8ffarr7nnh6h2h8r09n27r77imm1py-python3.13-preshed-3.0.15-dist \
  /nix/store/68imq2g4r62l34bnfpsqwb7ngaar4nxl-python3.13-textnets-0.10.5-dist \
  /nix/store/sk46r7jxnq0ib8a1hkfax0zr986js229-python3.14-argostranslate-1.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4517wv8azzc1fmy0b1wgpgdkwdwa4lw-python3.14-defeatbeta-api-0.0.63-dist \
  /nix/store/s5z5wclkw82af5408njr64h75g59vz43-python3.14-libretranslate-1.9.6 \
  /nix/store/7wxr93c544rcd7csay5mj02ldiidiibp-python3.13-defeatbeta-api-0.0.63-dist \
  /nix/store/a8zjq89zpp93lcxhw6rgfb6zxj80dzjk-python3.13-argostranslate-1.11.0-dist \
  /nix/store/r83rmcplzf03jl107mzhiq22im84786c-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/ig4g8p1z2kybnqrj5wmbh97h6mgp3569-python3.13-argostranslate-1.11.0 \
  /nix/store/kkjsr15jx5x6sd20rvhr7d4niyvbywzj-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/yvx3v7xx7p2lcc9cdmxcg7cswwqp50r1-python3.14-libretranslate-1.9.6 \
  /nix/store/wc5wa17ahh1rk505li4fk49fhj01aafn-python3.14-textacy-0.13.0 \
  /nix/store/i6jr658javq3ls53gcip50jgg0cyb294-python3.13-argos-translate-files-1.4.4 \
  /nix/store/am4qbmsmgwkx2qjw34zxjwhbkpdckjch-python3.13-textacy-0.13.0 \
  /nix/store/x2ag4l9yxsqgys0f85x9sqnba18kz6yy-python3.14-murmurhash-1.0.16-dist \
  /nix/store/86g25wcwcq43pp7w3hgzdmmzqgnzzpv3-python3.13-thinc-8.3.12 \
  /nix/store/40x6pj2vfcw288mrgpadlcd5y4fvf9fd-python3.13-pysbd-0.3.4 \
  /nix/store/i9mh3prqkxc5r9plm5474lg4c15ydmgg-python3.14-spacy-lookups-data-1.0.5 \
  /nix/store/7kk34j2aacwjhd6d8b3j8q48aja1wgf8-python3.14-preshed-3.0.15 \
  /nix/store/06s4cvgh31nilbqa5nv4ivvphizpbfia-python3.13-translatehtml-1.5.3 \
  /nix/store/q8g4wl885wmighl2khk888009bwflli3-python3.14-spacy-3.8.19-dist \
  /nix/store/3c78sj1x2921sqkpyaws2yx36j1m5b5l-python3.13-defeatbeta-api-0.0.63 \
  /nix/store/8sp6dr7g8zgqs1g7h0fww5214fmcj72q-python3.14-argostranslate-1.11.0 \
  /nix/store/x6wfzfrj015pciqdh0iq9phhg86wfciw-python3.14-defeatbeta-api-0.0.63 \
  /nix/store/i2542m7c6whssmbs4qriwrs2zx3mri5d-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/mc8zmw1pj4a4lgdnkbrwihidv3kap3wn-python3.14-libretranslate-1.9.6-dist \
  /nix/store/fkgpqjpxbh84rlv4sb31d9vwps462bis-python3.13-thinc-8.3.12-dist \
  /nix/store/n4wqkfx5czng8vcqgrd4hbh8n64ii43j-python3.13-preshed-3.0.15-dist \
  /nix/store/qk21rdf4h344x9syrwaccg6iz3yizgv8-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/pm32cxr7jlxhnr8cqn1mv4adllszfpfw-python3.13-spacy-3.8.19 \
  /nix/store/2smlk9jllsqjzj6362m6vcxmmmmpicps-python3.13-libretranslate-1.9.6 \
  /nix/store/qh18lhzqplgllycprhkqv7zl22djxjz1-python3.13-translatehtml-1.5.3-dist \
  /nix/store/2b1l6p324w267l22nn0dc784m7nk30kj-python3.14-spacy-transformers-1.3.9 \
  /nix/store/rd9r4klwxx2l6yaf0rpqk8xlknrf0z73-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/6jhp0905f0svbz9r9k1ibs70fjmk4mzq-owocr-1.26.8 \
  /nix/store/8pbr9pdb10rxb5ibvy9n26h7nmghz72k-python3.14-spacy-lookups-data-1.0.5-dist \
  /nix/store/a2ykh3n2gw440qxxnrf6y29m3l3m9g4b-python3.13-spacy-transformers-1.3.9 \
  /nix/store/n013lw4pmqwk7bm7naq79gcdjy4fbb95-python3.13-textnets-0.10.5 \
  /nix/store/4i6v7n398krqbv46ws1w64m1hav3h3bl-python3.14-textacy-0.13.0-dist \
  /nix/store/4p2dbr10s8nxmgf7bpsp0s41gixc5vpj-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/zk7zai6wlag7x71kpcgaim6p4wcr2jz3-python3.14-spacy-transformers-1.3.9-dist \
  /nix/store/fii8b7wip1lpkx35nryy5zn4nkfhwvpi-python3.14-translatehtml-1.5.3-dist \
  /nix/store/px0q0s6rmiwr5qdr46p2g1j4c6ijbwzk-python3.14-pysbd-0.3.4 \
  /nix/store/mw6wzys7bqj4z8p5msc0cdpahy9hx5vy-python3.13-fastai-2.8.12-dist \
  /nix/store/4c3ysk9s1np9rk31znr98ifmly40pyb4-python3.14-spacy-curated-transformers-2.1.2-dist \
  /nix/store/09sh38y77f1mxi9y4z34z5l9w8k5r7m0-python3.14-pysbd-0.3.4-dist \
  /nix/store/di0a1xla94b1my9xgfk333lw6q867qrm-python3.14-cltk-2.0.4-dist \
  /nix/store/cp7psazslq04mcysdvkfl5nk4viq37q9-python3.14-fastai-2.8.12-dist \
  /nix/store/ajya8m3bv1ksalbi26silq4vj3xpaw5g-python3.14-thinc-8.3.12 \
  /nix/store/7qwmsd3x59x1k7r85vsrwiq4g0lpll4w-python3.14-murmurhash-1.0.16 \
  /nix/store/zyilmdlxxm8v1nm4r8d41gv15vrrqkh7-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/hng21i7kwq1is38xsjqdimfngijqmn68-python3.13-fastai-2.8.12 \
  /nix/store/i5v9pnf40fxzaj90grypwarm7c76y6qq-python3.13-textacy-0.13.0-dist \
  /nix/store/4cljw1w8r5rv9lcaxpfxxhmwrx207yr3-python3.14-textnets-0.10.5-dist \
  /nix/store/488mgmlpnsg5y59k6rfiv5fh5xcppfa3-python3.14-textnets-0.10.5 \
  /nix/store/fzkbpv8r418d72fxrf628080x4v2l7kg-python3.13-spacy-3.8.19-dist \
  /nix/store/d85w204k9r9ga2g2q0djbbkxkzhpd3z4-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/k8j1n5c0518zb8nn6xb3b1jai48n5qxk-python3.14-argos-translate-files-1.4.4 \
  /nix/store/r3kg9gxpqp3hnpcdrwjc21gaq797w7sa-alpaca-9.2.5 \
  /nix/store/g4nzmvzl0dhfw83vdm020klqpcc06aj8-python3.13-cltk-2.0.4 \
  /nix/store/5hgkpcpvdl92i8dgg60xid91xlg7wgbs-python3.14-cltk-2.0.4 \
  /nix/store/ry3m50ahbl1zb7sry2d2isp3rpr0mzc7-python3.14-libretranslate-1.9.6-dist \
  /nix/store/80jwgmdnrj87avpq0ff557xh232i41hx-python3.14-translatehtml-1.5.3 \
  /nix/store/249s64awgsrdbd42cdl3n4idl84bpqw3-python3.14-preshed-3.0.15-dist \
  /nix/store/w17qwqy8q4ds2yq7ym38gvmglylzzr6m-python3.13-murmurhash-1.0.16 \
  /nix/store/hkdab1n22d1381z9r1hdypww2h6dch73-python3.14-fastai-2.8.12 \
  /nix/store/mf6n54234ir23nnqrjix0pp9y3aji3ll-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/rphl2l5sgj4gnj7knfl38i8xj8vjxxxh-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/psbna5xxqxwp1pfwjiq6d5ah1dlqhw98-python3.14-argostranslate-1.11.0-dist \
  /nix/store/kc3xd9bb2g0h5q1n5bmd8yy14v9aq8zx-python3.13-textnets-0.10.5-dist \
  /nix/store/0jl7bb20grllalawjw019fxqniabb6wa-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/2i44l9vh3k1bnzwgrcccgrw8xxd7c3qp-python3.14-spacy-3.8.19 \
  /nix/store/8a771yngjj826z72llgr0ff6lhx4gzr5-python3.13-pysbd-0.3.4-dist \
  /nix/store/nq3jbjn9mi55mqgq70bb4qzbfbkvw77y-python3.13-murmurhash-1.0.16-dist \
  /nix/store/21xgk1p16lg2r8063lbnfln4fksmb6pm-owocr-1.26.8-dist \
  /nix/store/vyc4na1fwrybw3w4xr0jk1kbb5qs9dq1-python3.14-thinc-8.3.12-dist \
  /nix/store/h3j8nx9p4a4xb0g56ab7vw8lnjrn503m-python3.13-preshed-3.0.15 \
  /nix/store/n1d7lg5aa2fxkf2pdl6qp5mfn68aa062-python3.13-libretranslate-1.9.6-dist \
  /nix/store/zmpiydfmrxmvm50dw7n0v2hjzhgqszkm-python3.13-cltk-2.0.4-dist \
  /nix/store/dsajxqj0lc0hnxb91x9rvl3c1il4gjlc-python3.14-spacy-curated-transformers-2.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7ab25gzbiq0yjszpdy7hy4bhgdp70s6-python3.13-translatehtml-1.5.3 \
  /nix/store/726fwk4ykx1w2qpzcjpnf5kibj04rjvm-python3.14-translatehtml-1.5.3-dist \
  /nix/store/hvkvnab20h3sl5kx1bswbqbnipqsm8fz-python3.14-cltk-2.0.4 \
  /nix/store/vx1p3firng28ajzxx84ljyjdh336l7jl-python3.14-translatehtml-1.5.3 \
  /nix/store/dhs5irdhs75wiyhw99k8cvmvl9z9jcis-python3.14-libretranslate-1.9.6 \
  /nix/store/x41xl2wpdxr929j389fri3j81d2ix6m1-python3.14-thinc-8.3.12 \
  /nix/store/ngmi3yznmpkhspwbggyg6ccsfq6k2l9l-python3.13-cltk-2.0.4-dist \
  /nix/store/38hbn9drbv57lsjxaqfgp12h8c0qz8fb-python3.14-pysbd-0.3.4-dist \
  /nix/store/fn6kg7ax46nx7jlz9bpchiw1f8cjclfm-python3.13-thinc-8.3.12-dist \
  /nix/store/yky76x1qwk55vjkkw95iabgm500d2ivb-python3.13-preshed-3.0.15 \
  /nix/store/5skbfazb3m2yi02nx4w7jry8y2vay42k-python3.13-libretranslate-1.9.6 \
  /nix/store/qg3g0dwclgxd1kqnv42jgfm4gxyqm94k-python3.14-textacy-0.13.0-dist \
  /nix/store/lav9kg4slcz7y48wzr7wk3vfwzmipdpr-python3.13-murmurhash-1.0.16-dist \
  /nix/store/gnan37yi3xm5bfr0aqz8jmwbpznsw24x-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/ps77abhs76mf2bd1shb560wcmz1nfgn4-python3.13-translatehtml-1.5.3-dist \
  /nix/store/3mgck64pzbgrnfg7aaiyl8dc189ids90-python3.14-spacy-3.8.19 \
  /nix/store/a9j3wf282b940pd7jilp0i0wkb7mhajn-python3.14-murmurhash-1.0.16 \
  /nix/store/kcsi67qcljq6v1lxqdkr1gdihrsz647x-python3.13-fastai-2.8.12-dist \
  /nix/store/y2hf2jxfqgiiykpx77mscvsa5lrfj0c4-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/csc152lmylsspa76c9b3y62zzf7k8r0s-python3.14-fastai-2.8.12-dist \
  /nix/store/5wd8jgirgywp6zbvc1p2lk1kk6qjrxdb-python3.14-spacy-transformers-1.3.9 \
  /nix/store/hh3imlh6fscpzqgf4arcqn2jspcrry48-python3.14-argostranslate-1.11.0-dist \
  /nix/store/liyvip0lkl7v7jcz67gx1fpanr5czld0-python3.13-textnets-0.10.5 \
  /nix/store/83gpn5pm40c2j6ypn5ya81by427944hp-python3.14-preshed-3.0.15 \
  /nix/store/w14xkpwrn4mvy9krcl0j35bga223f13m-python3.13-spacy-transformers-1.3.9 \
  /nix/store/1czlzmbmqhh5p1jzqm9l0cdfnpz9k4hg-python3.13-libretranslate-1.9.6-dist \
  /nix/store/9gdgh7h5zypzp4b1d0p11gi5pka6sbp9-python3.14-defeatbeta-api-0.0.63-dist \
  /nix/store/7dl74j6f9xjpq4w67ldc68r2f9kiadbf-python3.13-pysbd-0.3.4 \
  /nix/store/iclizrawhzwvpwii665czzfgk4w56h3z-python3.14-preshed-3.0.15-dist \
  /nix/store/hd0apxqki6gmqikj89pwilhp4fwpj5rs-python3.14-cltk-2.0.4-dist \
  /nix/store/y4701sl78l75whs8hrymhhmwmbmj6jrz-python3.13-spacy-3.8.19-dist \
  /nix/store/dz65lkdpwfr938n7yj3fk035vq62b56m-python3.13-murmurhash-1.0.16 \
  /nix/store/yh57g8df8a72fij5pfbckjrii2vcjsmv-python3.14-textnets-0.10.5-dist \
  /nix/store/2i5m11wfpsp28p5mvms3gzz27rp3ljry-python3.13-textnets-0.10.5-dist \
  /nix/store/d8baw017yh6smccykgvsr7l0pn4pazq6-python3.13-thinc-8.3.12 \
  /nix/store/m7fsry8q93xka0gf7mqcilh3pmn2319v-python3.14-libretranslate-1.9.6 \
  /nix/store/5wf549fs26czb6np5m11vszm63cclyn3-python3.14-argos-translate-files-1.4.4 \
  /nix/store/3plz7zzvx4a6yrqf70fa1wsb4snf13c7-python3.14-libretranslate-1.9.6-dist \
  /nix/store/i3nwphzvb6h96xk34wwsl2w74kh64zy7-python3.14-spacy-curated-transformers-2.1.2-dist \
  /nix/store/gn2hvb6hi02isvbki7hi40r0ahlznlhj-python3.13-fastai-2.8.12 \
  /nix/store/g33riwax1jwmpn83llhsnakb1agyws3a-python3.13-pysbd-0.3.4-dist \
  /nix/store/h61dr63hqsg5jyhylfg5kzqvax8459is-python3.14-spacy-transformers-1.3.9-dist \
  /nix/store/w8vzgr0dqhcaxgrvnc97xxxndxjdvq99-python3.14-spacy-lookups-data-1.0.5-dist \
  /nix/store/xcj3zrdi2v4iwmdw0s6dwfl3x3r0hg07-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/2mgdyic3n87lky4jpgmp9m4va5yrl7xc-python3.13-spacy-3.8.19 \
  /nix/store/7690adyzzdf4aj2mhxr23cq157rw9l5k-python3.14-thinc-8.3.12-dist \
  /nix/store/fvmcq6wy3pji7nbb4m5pqcpq2z1avm3v-python3.13-textacy-0.13.0 \
  /nix/store/kcwpzpfvw9aamnkwr5dgfdp780b6pqv5-python3.13-cltk-2.0.4 \
  /nix/store/bmwsf702j8a7g1lh09wqpn19lzgzcv1w-python3.13-preshed-3.0.15-dist \
  /nix/store/s64k66xiyfy4p5196lp9s187xk849x3c-python3.14-fastai-2.8.12 \
  /nix/store/yqgldxgw49dm008f8y00x7x3l7k5xd89-python3.14-spacy-curated-transformers-2.1.2 \
  /nix/store/r2g4z94xw3zw0q2w2iprrvvc0mkxqcr8-python3.14-spacy-3.8.19-dist \
  /nix/store/3viwafiz02d3nass0fvn13lasbb68r1i-python3.14-libretranslate-1.9.6-dist \
  /nix/store/5bxf3n1zlllamwwby8m7272xaf9f5697-python3.13-defeatbeta-api-0.0.63-dist \
  /nix/store/amr7bs4k8zdlpx0aqpsgnq5jx1agdsxx-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/x7ab9wacv55l64d96mh57vhjfgpyw280-python3.13-textacy-0.13.0-dist \
  /nix/store/g0k6d053jrja00dhqywnhbjdcnms50rr-python3.13-argos-translate-files-1.4.4 \
  /nix/store/2kis9lc7qcfyg24f57nxdxyxjzv512p9-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/qgwnjinin4sr17f2c8xccsmaypacsqfp-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/7sy9d617jqi0rnivmkqg28b3iviz50xj-python3.14-spacy-lookups-data-1.0.5 \
  /nix/store/hlb54zqmknqyg6rr264ljmbvwshb3yqh-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/sms6gsa779xccvxnv5rzw23v3bpp3ryi-python3.14-argostranslate-1.11.0 \
  /nix/store/vsi0amqcawfw3py140la948aa0cbgkdp-python3.14-murmurhash-1.0.16-dist \
  /nix/store/njg970bddhr8m9yfnsraks3669xw5ixc-python3.14-pysbd-0.3.4 \
  /nix/store/7hcabg73jmbwv4a85i3bsif63fr2c1yc-python3.14-defeatbeta-api-0.0.63 \
  /nix/store/9a8dllwmjpn630z0vs2z9cmwrn1xqrqa-python3.13-argostranslate-1.11.0-dist \
  /nix/store/aigdsl753p1l57g3avmzzjr0fm9f8dfy-python3.14-textacy-0.13.0 \
  /nix/store/xxb2zvf5xvrfx7naclchasj58ymjr5cw-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/4zkgy262hwnfwz1r1ckz4c3y79j9hnsy-python3.14-textnets-0.10.5 \
  /nix/store/j0idkvmf58blav6kvqkfvcday0722rwi-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/iaalvppfa6pfgqpxpfx733s8bpdn6x2b-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/6m80k2m0z9f1s4p4bd6md9bs53igvwlp-python3.13-argostranslate-1.11.0 \
  /nix/store/hfcwf6476bl31z6zx61l3lacl8xxmvc2-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/z03zdkbpbrcda7nz6q1i6fqpid1aygg5-python3.13-defeatbeta-api-0.0.63
```
---
### `x86_64-linux`

  :white_check_mark: 39 packages built:

- libretranslate
- owocr
- python313Packages.argostranslate
- python313Packages.argos-translate-files
- python313Packages.defeatbeta-api
- python313Packages.fastai
- python313Packages.kokoro
- python313Packages.cltk
- python313Packages.murmurhash
- python313Packages.preshed
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.thinc
- python313Packages.translatehtml
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- alpaca
- python314Packages.defeatbeta-api
- python314Packages.kokoro
- python313Packages.libretranslate
- python314Packages.murmurhash
- python314Packages.preshed
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.libretranslate
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.thinc
- python314Packages.translatehtml
- python314Packages.spacy-transformers
- python314Packages.fastai

---
### `aarch64-linux`

  :white_check_mark: 39 packages built:

- libretranslate
- owocr
- alpaca
- python313Packages.argostranslate
- python313Packages.argos-translate-files
- python313Packages.defeatbeta-api
- python313Packages.cltk
- python313Packages.kokoro
- python313Packages.murmurhash
- python313Packages.preshed
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.libretranslate
- python313Packages.textnets
- python313Packages.thinc
- python313Packages.translatehtml
- python313Packages.fastai
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.defeatbeta-api
- python314Packages.fastai
- python313Packages.textacy
- python314Packages.kokoro
- python314Packages.murmurhash
- python314Packages.preshed
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.libretranslate
- python314Packages.thinc
- python314Packages.translatehtml
- python314Packages.textnets
- python314Packages.argos-translate-files

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 37 packages built:

- libretranslate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.defeatbeta-api
- python313Packages.fastai
- python313Packages.kokoro
- python313Packages.libretranslate
- python313Packages.murmurhash
- python313Packages.preshed
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.thinc
- python313Packages.translatehtml
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.defeatbeta-api
- python314Packages.fastai
- python314Packages.kokoro
- python314Packages.libretranslate
- python314Packages.murmurhash
- python314Packages.preshed
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.thinc
- python314Packages.translatehtml
