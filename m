From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytimeparse: 1.1.9 -> 1.1.10
Date: Sun, 25 Oct 2026 02:56:09 +0000
Message-ID: <577190.c6392691125@nixpkgs.nixlore.dev>
In-Reply-To: <577190@nixpkgs.nixlore.dev>
References: <577190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577190#issuecomment-6392691125
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577190`
Commit: [`08c42b0584648125a3005c7090382716dd5b2bc2`](https://github.com/NixOS/nixpkgs/commit/08c42b0584648125a3005c7090382716dd5b2bc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08c42b0584648125a3005c7090382716dd5b2bc2..pull/577190/head))
Merge: [`cd9e3fa5749a0740011ffa85089964807adf51de`](https://github.com/NixOS/nixpkgs/commit/cd9e3fa5749a0740011ffa85089964807adf51de)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155662580/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k5cw6smcbhara7vsjx64z4dib88v0zjc-powerdns-admin-2026.08.1 \
  /nix/store/rq777xbz66wr281in281m6di0a7wn8i9-python3.14-dataclass-wizard-0.39.1-dist \
  /nix/store/m3l42iab4y2rv44wy7qljhc44anz67s6-vunnel-0.64.0-dist \
  /nix/store/ibavphya7ijx86vbkbv4i3p3pdf37hfx-python3.13-agate-sql-0.7.3 \
  /nix/store/75b98ys70r6a8pb2hvfkx274g205wca4-python3.13-dataclass-wizard-0.39.1-dist \
  /nix/store/ff6jky1r5hspvakzqfqfvk27rd4xv17l-python3.14-agate-dbf-0.2.4 \
  /nix/store/ifq8hvkqcg924rah5m0xqg1w1my4dp10-csvkit-2.2.0 \
  /nix/store/wifpn1djmsv5qmc7nqb41s455zhk1435-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/y44rv796z3f9mm3zxb1nlkig6sh3fnxa-python3.14-todoist-api-python-3.2.1-dist \
  /nix/store/j87lgpiw99081jdpw740sliw6k22gw4j-python3.14-agate-excel-0.4.2 \
  /nix/store/8gxg1832ilw8shm62i74h7av0xkq0xdp-python3.13-agate-sql-0.7.3-dist \
  /nix/store/ixvlrkrxcy4vwbbmxcb3m6i0a8c4s5nz-python3.14-agate-excel-0.4.2-dist \
  /nix/store/8p875xvg91lxgjpjhsghs7xf77xrg55v-python3.14-agate-dbf-0.2.4-dist \
  /nix/store/g0xxarb8py2jn9i6jgsnrg1imsj1pr39-vunnel-0.64.0 \
  /nix/store/sl4wkvdp8sczyhj9kh6jd001qq4yi2ym-python3.13-agate-excel-0.4.2 \
  /nix/store/0mysr78vh43nj1lwfm0azczdz8q0sqkd-python3.14-yardstick-0.16.2 \
  /nix/store/s0yxwja57pvn3fic834vdidvs27kvirk-python3.13-agate-1.14.2-dist \
  /nix/store/c59q1b6b5x2bcdp5rl2yyadzycqi0102-python3.14-agate-sql-0.7.3-dist \
  /nix/store/7rxhj5hq1am2m359jpjga3d6wv6kdinv-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/v0jlalj1md3q997p1zdy6y2b91m1b06m-python3.13-agate-dbf-0.2.4-dist \
  /nix/store/max7v55apd6gmcx3w51rfbmylpqy4nfq-python3.13-yardstick-0.16.2-dist \
  /nix/store/19wr6y52m5jymxxxir1f4rvgfnacnhz5-python3.13-pytimeparse-1.1.10-dist \
  /nix/store/s84x98xwraf6qskwpigxx7dmk4yj3r85-python3.14-dataclass-wizard-0.39.1-dist \
  /nix/store/siqj6lc4m3vsijs4g1svdm0c0z1m8x3s-python3.14-pytimeparse-1.1.10 \
  /nix/store/0i7dn21bb5jgrnkwx1jxrnn1i6y97rf4-python3.14-agate-1.14.2-dist \
  /nix/store/qs01ahnw8ch4mb3hvjm1y341ggkcaiss-python3.14-presenterm-export-0.2.7-dist \
  /nix/store/d3vynshl0vgmzii960r1vdy530yfkv0m-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/yl2qxaqgpf1da5glnxmlx586ssaiv1sj-python3.14-agate-1.14.2 \
  /nix/store/18vjvd3mdb6l5qnqqrka3jr6d1886v3l-python3.14-yardstick-0.16.2-dist \
  /nix/store/kvwimb5193x049wy1s955wwzv56ahb4z-python3.13-dataclass-wizard-0.39.1 \
  /nix/store/0136jndl1xdfkd25iyhknzjrzbcfkyvs-python3.14-pytimeparse-1.1.10-dist \
  /nix/store/hypvakm9n16hjzcfb79wpxrjznbqj0wr-python3.13-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/g952lhvfmmz2wyjja3nlikkcsiywc0hg-python3.13-dbt-adapters-1.24.5 \
  /nix/store/y7v7m023grc1bif4yzbxgw9xf2xxbc3p-python3.13-agate-excel-0.4.2-dist \
  /nix/store/mdiwv7zd8mravrfx7kiqdk2hh9dy31ws-python3.13-todoist-api-python-3.2.1 \
  /nix/store/sz93zbw9kl0s67x581m4w0nk3gwv4kq4-python3.14-dbt-adapters-1.24.5 \
  /nix/store/2434fg1v5maf6awrncb0zgzldn78pyrg-homeassistant-test-todoist-2026.10.3 \
  /nix/store/lp2h5lps407k675zqr3n0rwp4xb7ccbx-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/q8lv39lm561h11fibjz1822z4c6v5zrf-python3.13-presenterm-export-0.2.7 \
  /nix/store/271s0vh1f7c7k4nmpjcx399sz9g3xk13-python3.14-dataclass-wizard-0.39.1 \
  /nix/store/p113m58k5ir4miqrnshjbjmcjcih49fd-python3.14-dataclass-wizard-0.39.1 \
  /nix/store/bjs1sggi1s40vc2rk7d28xpzjbnzdx42-python3.14-presenterm-export-0.2.7 \
  /nix/store/bmm0j1jfbzdk44ij09nrx53ggil7ppa2-csvkit-2.2.0-dist \
  /nix/store/znydv4n9pkvz73kw3zrl4z7bjvwvw3wm-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/ipvljkc45px0mdqhagxp4xny42136y18-python3.13-pytimeparse-1.1.10 \
  /nix/store/33m8v1r3v18z1l4lrn4glmc5anzv1jn3-python3.14-agate-sql-0.7.3 \
  /nix/store/sm2cwdlds1gdxr5a9qn086xr80dynwpa-python3.13-agate-1.14.2 \
  /nix/store/zkvc1pnjkq9a3aiw9rlqfkyg77mivd9c-python3.13-todoist-api-python-3.2.1-dist \
  /nix/store/gqvq62s5cp768gw4j3n3z864s1v0ak26-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/r75jv1cz11m3glkfdkfqz5r9pmn77dd7-python3.13-yardstick-0.16.2 \
  /nix/store/1rkxwh88mpldh93m4qhmdg5lvz66s499-python3.13-agate-dbf-0.2.4 \
  /nix/store/yvxg7zkh7yj1s0a54plwfnwsnibdj6hf-python3.14-todoist-api-python-3.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4m3dvs7sm0738bh9kni674hv9g3m6y18-python3.14-dataclass-wizard-0.39.1 \
  /nix/store/pf8d6zqmbamkgw398993awgvxdiv9844-python3.14-agate-sql-0.7.3 \
  /nix/store/ygwljx5p8kmwvgc5cbhnlz7mw8sd4c7a-python3.13-agate-1.14.2-dist \
  /nix/store/2skkfq05qx8asmgbk3kdl2spz1xzsgs6-python3.13-agate-excel-0.4.2-dist \
  /nix/store/5855kavjdp8ws2cl3938yjxgn9wjjwcm-python3.13-presenterm-export-0.2.7 \
  /nix/store/k7mpkhyg7phbf7fx7zm3pc1slii50y52-python3.13-agate-dbf-0.2.4-dist \
  /nix/store/bmsyp3svw9gk4aczkqf73kk16qrsgkba-powerdns-admin-2026.08.1 \
  /nix/store/834d1d9kg4x0xz6hgrbg7ncsyixaqxib-python3.13-agate-sql-0.7.3-dist \
  /nix/store/m1548j8rjxhrdb3x60v9r5npsrvaz2c4-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/n1gqq09prgxb0yivrx1s1daqzl0rji7p-python3.14-dataclass-wizard-0.39.1 \
  /nix/store/bn1jmnliy7pa7q8lvg6cdxpqvy7krgjy-homeassistant-test-todoist-2026.10.3 \
  /nix/store/fl8pdfh692r6m5882515f45476sykjbz-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/lvyawphcd5h8gcrwss06ia8050japa9b-python3.14-todoist-api-python-3.2.1 \
  /nix/store/c16k2imsyr6l830mwlv07n68hfh2q5mr-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/dpp7kwm84jbckkmq9vdvsqwpihzgflla-python3.14-agate-dbf-0.2.4-dist \
  /nix/store/ybd3nz4r33ssi0hv9g0yhp8bjfld5z4s-python3.14-todoist-api-python-3.2.1-dist \
  /nix/store/ny9szcrnhwc7w63bjh53f4859mzia0wa-python3.14-agate-excel-0.4.2-dist \
  /nix/store/bf0w3z9sr8q43ibb7fc7d2l5p65h210x-python3.14-yardstick-0.16.2-dist \
  /nix/store/52x26hh7ah36adqgd79zbfzv3bjs5lma-python3.13-dataclass-wizard-0.39.1 \
  /nix/store/c37xqf2cw41n8l8gjh3s1krip6p5lcmy-python3.13-dbt-adapters-1.24.5 \
  /nix/store/hjy5979q75gsyq5l3jkzscp4p5w46xws-python3.13-agate-dbf-0.2.4 \
  /nix/store/ll20b99qda37ll02vlznppsl0a7w6pg0-python3.13-dataclass-wizard-0.39.1-dist \
  /nix/store/13rvqi6lzr9ph3rkdzpypyhh89rrkp35-python3.14-presenterm-export-0.2.7 \
  /nix/store/3ay8njcxdlhh7r5yqhds6l1hh9a5nf9d-vunnel-0.64.0-dist \
  /nix/store/qznc2a77i4za3gyv32bc6qsdy5b8j9hd-csvkit-2.2.0-dist \
  /nix/store/9dwjr1wj0k48y04z4mj1cly0pgdrlabz-python3.14-dataclass-wizard-0.39.1-dist \
  /nix/store/jg2gnv4p36i8mgjhvrafms72mi5zm7ym-python3.14-agate-sql-0.7.3-dist \
  /nix/store/v2cnr3vnhgb4zd2isqkj9j1gjgarpp9s-python3.14-pytimeparse-1.1.10-dist \
  /nix/store/wmi5h1zk6m1wqdwy3zbcbmmyc3z43n14-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/z5pp4b800k0mzdc46c2igp7hlsbyjcz2-python3.13-todoist-api-python-3.2.1-dist \
  /nix/store/mny3z1627lyyvybjkvsdqaczj2gdkqvv-python3.13-agate-excel-0.4.2 \
  /nix/store/g0z43whs2ljmgkbi117rzq26wa649lhj-python3.14-agate-dbf-0.2.4 \
  /nix/store/9r83qnhx88hxrhj8lk51pgy99zccjaf1-python3.14-agate-1.14.2-dist \
  /nix/store/2yf76w0mxvrf6rmmws62ycvl55mqvm2j-python3.14-presenterm-export-0.2.7-dist \
  /nix/store/2yslfq3ri0wv6s30qqv27ncfgdy4j1sz-python3.14-yardstick-0.16.2 \
  /nix/store/s66cd7p6nkbivv354gg9z6ir871gxlkf-python3.14-agate-excel-0.4.2 \
  /nix/store/c3vrdz3gzams6v3s1z67msz6h9h82y0w-python3.14-agate-1.14.2 \
  /nix/store/26nh08bajzxf0biyj24ir9q8rdsxzh3j-python3.14-pytimeparse-1.1.10 \
  /nix/store/0qbw5l91m4ksf7d6c5ssb4i7kqrn20x8-vunnel-0.64.0 \
  /nix/store/gwgl02g065bq6jyw9zh51vc9jnsrqpf9-python3.13-todoist-api-python-3.2.1 \
  /nix/store/lnry7hybf7mz7y04gqlga1jqdv4m37w2-python3.13-agate-sql-0.7.3 \
  /nix/store/jg89fi7n6s4fb5qjgzq1kczn5arlsas7-python3.13-pytimeparse-1.1.10 \
  /nix/store/nlbp5dkj8k8p62dr2a3lx5k59hxgmiqp-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/y4v318l52ryggxanafvi25cww658ndbj-python3.13-pytimeparse-1.1.10-dist \
  /nix/store/schp0cw6pk2ygvzvllvdsgl487mspccg-python3.14-dataclass-wizard-0.39.1-dist \
  /nix/store/1kswizdr1m0rhnd943aryf9blwpx5h74-python3.13-yardstick-0.16.2-dist \
  /nix/store/jkd50yk66n9wc6wsirmxamrc0lpjz7dr-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/lh9r6pfkf2xfi4zp40bxisr0bg5fm8pv-python3.14-dbt-adapters-1.24.5 \
  /nix/store/273065pqgx4xkn3isjhz8nab2w4x5m4d-python3.13-agate-1.14.2 \
  /nix/store/3h8nwh3axas80fpvdl4aw840z4zr8h6y-csvkit-2.2.0 \
  /nix/store/pybv4f2kx3mp02va48y67hqzfgxkfcdg-python3.13-yardstick-0.16.2 \
  /nix/store/q653yx4ddhnfav0ln2wr6zrp5j1ycavz-python3.13-dbt-common-1.39.0-unstable-2026-08-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/347pn4cj5wg55di2vb9dnf4qvs02sgih-python3.13-agate-sql-0.7.3 \
  /nix/store/y97c711qn6xqwn5zk6v1cyxmyaw84si9-python3.13-dataclass-wizard-0.39.1-dist \
  /nix/store/gb3vl9arlvs80cylkk14pzzw26n30rm6-python3.13-presenterm-export-0.2.7 \
  /nix/store/cfbig7njdpx6qq4l38ibj1p2xijj4wsf-python3.14-agate-excel-0.4.2 \
  /nix/store/2g56zf2f1kgx3pxlfvs2jb2m99jgki9j-python3.13-agate-1.14.2 \
  /nix/store/xlsnxj4qg11isgyhkhczjk029clmkl3i-python3.14-agate-dbf-0.2.4-dist \
  /nix/store/w0yy66wbiyrqffkn4n91a3677gmayn4c-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/dnh0ijfj4nah4c6sa201jyvi85rcvyap-python3.13-agate-excel-0.4.2-dist \
  /nix/store/j3dhk3a6fqfmb6g72lzayszwkqg737z5-python3.13-agate-1.14.2-dist \
  /nix/store/pk7j5j4qqrbmkc3h9n04bxvmwxj0f6kp-python3.13-presenterm-export-0.2.7-dist \
  /nix/store/zjpav4bwldjq8fcmri8lw5p53kjk7p8d-python3.13-agate-dbf-0.2.4-dist \
  /nix/store/sv2hhh1wz53swrlbpksrxb1mn2d895r4-python3.14-todoist-api-python-3.2.1-dist \
  /nix/store/ci6c53hk14cg7k77a9x3kw3qcgbz3xh3-python3.14-dataclass-wizard-0.39.1-dist \
  /nix/store/w42l7a43qjqp9d2frfnrdwsw4d1ynzh9-python3.14-todoist-api-python-3.2.1 \
  /nix/store/y51np09p74n2qkzc6jqdmc73ajhyzfg1-python3.14-dataclass-wizard-0.39.1 \
  /nix/store/1xwyrfdrqczil2c5y1anvwmaapifdqnr-python3.13-agate-excel-0.4.2 \
  /nix/store/wz4862qlxdkv64vpvc9aggj3qayphhyk-csvkit-2.2.0 \
  /nix/store/9xlmc9zl3878hdxb8rnbvb554fwqk82i-python3.14-presenterm-export-0.2.7 \
  /nix/store/f311ybhk7q664m4jvyxvfpipf43qns1f-python3.14-dbt-adapters-1.24.5 \
  /nix/store/a4s6nnngphl8rg2chicgkhqzskrf0z6h-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/xmffhwxyr96df07bddkw6l5bzd917d71-python3.14-agate-sql-0.7.3 \
  /nix/store/k3a5ildik1j76mc4qbm0669cbfbsmjp5-python3.13-todoist-api-python-3.2.1 \
  /nix/store/50gb1jlivckf521dkq7fw2qvah3y5q0x-python3.13-todoist-api-python-3.2.1-dist \
  /nix/store/qr43h74pkxcndbl340ii67l0wdczpw1q-python3.14-agate-excel-0.4.2-dist \
  /nix/store/ky9ird3bi7iqspw25i9abkabimxs15bv-python3.14-agate-dbf-0.2.4 \
  /nix/store/702szc9bs5hzw10q100m6xards79mh5h-python3.14-pytimeparse-1.1.10 \
  /nix/store/zfzd3snvfc1in1fpy2g9h8xk2c4lmmnl-python3.14-agate-1.14.2-dist \
  /nix/store/mn2gjshiqwz3hfy66ilngyqnrbiixbnn-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/im0dgzwgi3xnzr3mfw4dirqmm688h7d4-python3.13-agate-sql-0.7.3-dist \
  /nix/store/r7wypgk7qjqdmpad8mnkgm0liz374iiv-python3.14-agate-sql-0.7.3-dist \
  /nix/store/wwqrfj548mly3c1sji42w62fi5m86mf2-python3.14-dataclass-wizard-0.39.1-dist \
  /nix/store/x3lxayvp5k5zgnwsihz2wrhc6c6913an-python3.14-agate-1.14.2 \
  /nix/store/ikayc6awp53gvhqwmbaridq4pgjyfyh5-python3.14-pytimeparse-1.1.10-dist \
  /nix/store/w3ai8ng91zybyfsp434p6kaj3dvw1nh7-python3.13-dbt-adapters-1.24.5 \
  /nix/store/46mdb9z78wnlf92amr3ahkkmm6lzadnl-python3.14-dataclass-wizard-0.39.1 \
  /nix/store/wly9whpyahprkz1ygpykb506x4rymirf-python3.13-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/5dmdszc26pyas9rqk3p3ywq4jyg99fq4-python3.14-presenterm-export-0.2.7-dist \
  /nix/store/zagjyhjkmqdakh17n2dpdnbh4hsiil7p-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/iksnkwqjvq5n1n8k1f0rs9cgrqfkifsw-python3.13-dataclass-wizard-0.39.1 \
  /nix/store/3g6n7kw1g7rcbfqq5awvxsynwi67kis8-csvkit-2.2.0-dist \
  /nix/store/akxc0i8qb7xb9lf1w93gp5m07qcg5pdr-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/504mh884ppjf7046k5xmg4lgb5qcrpld-python3.13-pytimeparse-1.1.10-dist \
  /nix/store/pbx00srm9zddj4hqrrnf2lzwrhdccphj-python3.13-agate-dbf-0.2.4 \
  /nix/store/9aq8knl669vdiii57d7dm9y7kdw4yv5z-python3.13-pytimeparse-1.1.10
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-bigquery
- python313Packages.dbt-snowflake

  :white_check_mark: 27 packages built:

- dataclass-wizard
- python313Packages.agate
- python313Packages.agate-dbf
- python313Packages.agate-excel
- python313Packages.agate-sql
- csvkit
- python313Packages.dataclass-wizard
- python313Packages.dbt-adapters
- python313Packages.dbt-common
- python313Packages.presenterm-export
- python313Packages.pytimeparse
- python313Packages.todoist-api-python
- python313Packages.yardstick
- python314Packages.agate
- python314Packages.agate-dbf
- python314Packages.agate-excel
- python314Packages.agate-sql
- python314Packages.dataclass-wizard
- python314Packages.dbt-common
- python314Packages.dbt-adapters
- python314Packages.pytimeparse
- python314Packages.todoist-api-python
- python314Packages.yardstick
- python314Packages.presenterm-export
- vunnel
- powerdns-admin
- tests.home-assistant-components.todoist

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-bigquery
- python313Packages.dbt-snowflake

  :white_check_mark: 27 packages built:

- dataclass-wizard
- python313Packages.agate
- python313Packages.agate-dbf
- python313Packages.agate-excel
- python313Packages.agate-sql
- csvkit
- python313Packages.dataclass-wizard
- python313Packages.dbt-adapters
- python313Packages.dbt-common
- python313Packages.pytimeparse
- python313Packages.todoist-api-python
- python313Packages.yardstick
- python314Packages.agate
- python314Packages.agate-dbf
- python314Packages.agate-excel
- python314Packages.agate-sql
- python314Packages.dataclass-wizard
- python313Packages.presenterm-export
- python314Packages.dbt-common
- python314Packages.dbt-adapters
- python314Packages.pytimeparse
- python314Packages.todoist-api-python
- python314Packages.yardstick
- python314Packages.presenterm-export
- vunnel
- powerdns-admin
- tests.home-assistant-components.todoist

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- powerdns-admin
- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake
- python313Packages.yardstick
- python314Packages.yardstick
- vunnel

  :white_check_mark: 22 packages built:

- csvkit
- dataclass-wizard
- python313Packages.agate
- python313Packages.agate-dbf
- python313Packages.agate-excel
- python313Packages.agate-sql
- python313Packages.dataclass-wizard
- python313Packages.dbt-adapters
- python313Packages.dbt-common
- python313Packages.presenterm-export
- python313Packages.pytimeparse
- python313Packages.todoist-api-python
- python314Packages.agate
- python314Packages.agate-dbf
- python314Packages.agate-excel
- python314Packages.agate-sql
- python314Packages.dataclass-wizard
- python314Packages.dbt-adapters
- python314Packages.dbt-common
- python314Packages.presenterm-export
- python314Packages.pytimeparse
- python314Packages.todoist-api-python
