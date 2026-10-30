From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-pytz: 2026.3.1.20260727 -> 2026.6.0.20261031
Date: Fri, 30 Oct 2026 23:19:53 +0000
Message-ID: <539693.c6535571723@nixpkgs.nixlore.dev>
In-Reply-To: <539693@nixpkgs.nixlore.dev>
References: <539693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539693#issuecomment-6535571723
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 539693`
Commit: [`8a8a6195ed60046e35c078bfcffd303adcd4ecd4`](https://github.com/NixOS/nixpkgs/commit/8a8a6195ed60046e35c078bfcffd303adcd4ecd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a8a6195ed60046e35c078bfcffd303adcd4ecd4..pull/539693/head))
Merge: [`60270c9a9848b7e7b8b3c0d76160267701d30c81`](https://github.com/NixOS/nixpkgs/commit/60270c9a9848b7e7b8b3c0d76160267701d30c81)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41138582904/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53kyfbk745p6h3ijn4l42vm6g9q82406-glitchtip-6.2.6 \
  /nix/store/srnvpbjaidds1ilahvns13gdsvxrixzq-python3.13-django-organizations-2.6.0-dist \
  /nix/store/lc81dqfxnm37x2wq193r6jzh4w198krm-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/2izyl1i40kinz3w75jzcgi2nykflz33l-python3.13-types-pytz-2026.5.0.20261006 \
  /nix/store/h6w9j6gbsvjr5hds3si3x0siz6hi8q1l-python3.13-swh-auth-0.10.2 \
  /nix/store/vmjbj5492sfjfi0772776c073337akvr-python3.14-swh-auth-0.10.2 \
  /nix/store/hxi4c885ip607vmjgmc74d1kck8cc0hg-python3.14-swh-storage-4.2.0 \
  /nix/store/s0m809rswslr32pfr696l2zvyir2v67a-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/wl152n2ivjiv59gbbqd0lzp90zhv0r2s-python3.13-swh-storage-4.2.0 \
  /nix/store/q5fzs5y6i5pk9yv2ljq4p74bvak5c7lw-python3.14-swh-storage-4.2.0-dist \
  /nix/store/lg2bavx3ry0yqk5dq8apyxam7kcyv8kc-python3.14-types-pytz-2026.5.0.20261006 \
  /nix/store/cwgg8ihkl1agapx02i2a2xmrxvrga9al-python3.13-pyngo-2.5.0 \
  /nix/store/2xncfra387z09sbkf9hlq9lq3jan3qgb-python3.13-swh-journal-2.0.0 \
  /nix/store/x65zgj280fiwj5hp4dfiv6a8pjch7321-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/w4v2d6l6bgj486avzz628qdxmcnlag4c-python3.13-swh-scanner-0.8.3 \
  /nix/store/gcwdfi10wxsq3k471w2l7mfsnx69lfhw-python3.14-django-organizations-2.6.0 \
  /nix/store/phrgk631hbqrspz9svlkql4a4g8i5yz3-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/3ir4n4mjmv2qh9ml22w37kqss4gracr4-python3.13-pydriller-2.12 \
  /nix/store/pzhjqnkaf6d4fspab2s2lnx2zbi9rlcc-python3.13-simplisafe-python-2026.09.0-dist \
  /nix/store/9xnzq68fz744kzasfkpis8b2q4n5xgs4-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/hxh3nx266nvbbqgrmz9hrrlzqmqiricw-python3.13-swh-storage-4.2.0-dist \
  /nix/store/6rnwbkdq6nn41v8dlnz3jxyibdjmf6vl-python3.13-aioridwell-2025.09.0 \
  /nix/store/r5dyg6qha05c6ykzbrzph79qz9qlr961-python3.13-swh-export-1.11.8-dist \
  /nix/store/zfhszvcg07n9ikwajrmp3920x7ndpkhn-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/2mqx6a69pzhq9z19h8s60vnhaahrl8z9-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/23iwyxbl0fibfh0h1qwckhmvvkgz6fip-python3.14-swh-scheduler-3.3.2 \
  /nix/store/50gy0gwcj35ibsy53hf1f35nb4qi4m9f-python3.13-swh-scheduler-3.3.2 \
  /nix/store/vj67d3x8vm8rqfyb30rpjjvp6qafgx7k-python3.14-simplisafe-python-2026.09.0 \
  /nix/store/pk5c0cpsnkd8qvvjwqci4w01369zyhsd-python3.13-swh-journal-2.0.0-dist \
  /nix/store/w126irwlpr9skyaxjwx90ph00lag76fg-python3.14-django-stubs-5.2.9-dist \
  /nix/store/gca9wwfkrhl7qyf43s2kmym585dvrlji-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/bdibpdpg1ky781kykhsrgm9r5r7zgjsl-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/0x8l98apc1ajmqg8s5jqm51bh7psyq25-python3.13-swh-model-8.4.1-dist \
  /nix/store/nzmzrh5bp6k5xxwcbikfrwigvpfmq6ig-python3.14-pyngo-2.5.0-dist \
  /nix/store/schgxcj1wzhajp9pyqxi591z78kk62hk-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/pcrmk8l7sry11mbv76qh0wv33ismwlhd-python3.13-django-organizations-2.6.0 \
  /nix/store/bblwjlz0zqrs8k5dfsclvqzzpc5cxrfp-python3.13-swh-core-4.6.2-dist \
  /nix/store/4j095gnv2sg271wc6kink4lpybmrh2bs-python3.13-swh-core-4.6.2 \
  /nix/store/kpj2dhl4xd3hjghq0x1fji7dmjas7mmi-python3.14-swh-model-8.4.1 \
  /nix/store/96k1366a0p9zdqmr0g2jg2jbgviwmmxs-python3.14-swh-web-client-0.9.2 \
  /nix/store/kzrhzgv238cbxb99p1kykmlkrlpm51z0-python3.13-swh-objstorage-5.1.0 \
  /nix/store/4qdqqd3ghpidm928vl1mpi4xbfhqs4xb-python3.13-swh-model-8.4.1 \
  /nix/store/gqgr5yg1afx597bfs0wvr1l4p96fg748-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/gia0c8b1b9dhj0sal4gfjbg329ndfq5m-python3.14-django-autoslug-1.9.9 \
  /nix/store/j3cigfd9drwz9c9b2x4n5b8jil4s89m3-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/0v5js1ql7dwniyfjx042cgy1rj82ji9a-python3.14-swh-auth-0.10.2-dist \
  /nix/store/44iz8prccck3613yg04rpdyc2apjwx1b-python3.13-swh-auth-0.10.2-dist \
  /nix/store/gs1xcl186qqlcr2crpsyrn4680fqdall-python3.13-pyngo-2.5.0-dist \
  /nix/store/zrhx3n5m0av3ybjxhq072xh18wdqbx4c-python3.14-swh-objstorage-5.1.0 \
  /nix/store/mbcayvg4xx3j7a0apflpsnnf83lai9v6-python3.13-django-stubs-5.2.9-dist \
  /nix/store/00szz573w7b6yrbydkx0q1nqgkylv58m-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/1g19kh65jy2hd23619vnlhdzp0s9akf8-python3.13-django-stubs-5.2.9 \
  /nix/store/gb9x2gf096w8f37777aphbfpdq0rkvd7-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/5pp5ychil89006g1ihyh6phfiwvh3gnc-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/3cymga6bmn7fkrcxjrybpyyq999d9i1m-python3.14-django-stubs-5.2.9 \
  /nix/store/3vd1i7aqw349i0lxxqinvhhhqksrfamw-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/nqxgf2nwr8jd8vkwygb3n7xycx95y2nr-python3.14-swh-export-1.11.8 \
  /nix/store/aaglrmsbr9pns4rvfna46kx6wr3x1j1r-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/yqkw9000cahdiwvqhcj1k3hyyycrlv45-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/scw4zb1dvcl8gcx53d9hbimlnfdnqvxg-python3.14-pydriller-2.12 \
  /nix/store/jj4mx9aj6kxf31nyhd6xrjs8kvz1fniz-python3.13-swh-export-1.11.8 \
  /nix/store/15jwz1sp82gjzg0adsd1xf9xdffg2b8v-swh \
  /nix/store/j1rpdi4sfk9fdpy502vhdki7f3n3046q-python3.14-swh-journal-2.0.0 \
  /nix/store/w9vcl07s3pbwxvjgk82fq2nv2hiqy3jy-python3.13-simplisafe-python-2026.09.0 \
  /nix/store/yxlxpmhgj3k2dv7i0l4l43q26qn3zk07-python3.13-swh-web-client-0.9.2 \
  /nix/store/1brhd7j262q5gf3vqlx54an1v29hpsh0-python3.13-types-pytz-2026.5.0.20261006-dist \
  /nix/store/zzr740a9m9pqchjla62crc5lajyj20yv-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/4iaag3ixikh5dz1mi9am9jgzfdf4pkxq-python3.14-pydriller-2.12-dist \
  /nix/store/jd37g582h4jdndi018r7v58g2dk94aph-python3.14-aioridwell-2025.09.0-dist \
  /nix/store/0zxhmr79vjbai39f7m14w7p4yqc7rniy-python3.13-pydriller-2.12-dist \
  /nix/store/zaslgj4abci4n20c1l7niiqvfkawnj91-python3.14-swh-core-4.6.2 \
  /nix/store/5qbmjh1h2a47dwxd2vhryn31k35c7rgb-python3.14-simplisafe-python-2026.09.0-dist \
  /nix/store/mckzc3hccxld0qfbayzzjfhj0zzgrv7l-python3.14-aioridwell-2025.09.0 \
  /nix/store/flp7290zw7bgp2dlrb2zlnvgd0dpqgr7-python3.14-types-pytz-2026.5.0.20261006-dist \
  /nix/store/n2gs1vxrf0zmfs3rkl13d0vw13g31nw2-python3.14-pyngo-2.5.0 \
  /nix/store/pynl94mb9rvdzf8zjq0d8lb735kx8mip-python3.14-swh-export-1.11.8-dist \
  /nix/store/8n93mawdd5z70csx8m6wbxw1vl55ncw4-homeassistant-test-simplisafe-2026.10.4 \
  /nix/store/d79xxfbrrhcvrmsbkilyzrd8zbf6h2z7-python3.13-aioridwell-2025.09.0-dist \
  /nix/store/l905dh8myd08bp7qbajh9d7x5ia5zlya-python3.14-swh-core-4.6.2-dist \
  /nix/store/vz3hszbfnrdkxp8z5wrvll8zcfdq3wnx-python3.14-swh-scanner-0.8.3 \
  /nix/store/7kvxbj7rc9cip4fnxai1maiw6wp2xbiv-python3.14-django-organizations-2.6.0-dist \
  /nix/store/gj2gh807xbdqdz8sscqig4ik8ir15cpl-homeassistant-test-ridwell-2026.10.4 \
  /nix/store/rb40rfcddy1qklslqq3f1nnx0ish9rxc-python3.13-django-autoslug-1.9.9 \
  /nix/store/x9axp69isqyzf84mf1gfyvdsp6jp7jpb-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/xnzjqa2wnmi3b199qlrd50b4gw4p8k3n-python3.14-swh-model-8.4.1-dist \
  /nix/store/q87xjrc0h9lxx52k4nygndf1h7pdahrn-python3.14-swh-journal-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wpvj64g7hpqbfr08zfqichdal3mlxm1-python3.14-pyngo-2.5.0 \
  /nix/store/mi8xa6hhkh1x6imk3927c5sg93jivbfj-python3.14-swh-model-8.4.1 \
  /nix/store/40im34c8l90g8qws43j7h30h2gqmzbvl-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/1ccqslrprllw5g7r0djnzf0d0wg0yxkv-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/pvszrfd6vh359j7kgcfqmg6a4jgvdklp-python3.13-swh-auth-0.10.2 \
  /nix/store/y5a70sh7gi1s1bmqlhac0fijdga60y0s-glitchtip-6.2.6 \
  /nix/store/0px6pjfx85x2xc5r7bddyrqxsv54740l-python3.14-swh-auth-0.10.2-dist \
  /nix/store/ldxazxxllqxh5q9vcc0wh8kagzva2hy3-homeassistant-test-simplisafe-2026.10.4 \
  /nix/store/vpp0vc28jpz5iigwmxcnzwq541zc5vd1-python3.13-django-stubs-5.2.9 \
  /nix/store/zyv52f72j1fg630h2mix0459qvfkg2ci-python3.13-simplisafe-python-2026.09.0-dist \
  /nix/store/39ysiinm6l87gf0gcawsrb4rxpdgnxd5-python3.14-types-pytz-2026.5.0.20261006-dist \
  /nix/store/vg9i8bzs699rjlzz96cndyfasana00il-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/jdirp6zqs9b6mp533nrys2snx3855mxc-python3.13-swh-export-1.11.8-dist \
  /nix/store/b65a76dr4cdvxa0z9n25ipsjgnqyvh3f-python3.14-swh-web-client-0.9.2 \
  /nix/store/3x071x5jfv69q95fn05cwsaagrl3863m-python3.13-swh-model-8.4.1-dist \
  /nix/store/z9jgb3lqpflrpc0m7z5llmmq5wd03573-python3.13-swh-scheduler-3.3.2 \
  /nix/store/512kmb1a5b2yrspmw47bd5zalcqwi4bw-python3.13-pyngo-2.5.0-dist \
  /nix/store/n1d8xl8kgqpdss2hdm271q1hlls81dz2-python3.13-simplisafe-python-2026.09.0 \
  /nix/store/b5g7bj83n0vzyihv9vgizskjg1py6mfy-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/il647nb76vam60l1lfsbq6x8xslchkc8-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/al2n4cik97jfr4f96z52cpjysghqgzys-python3.13-aioridwell-2025.09.0-dist \
  /nix/store/4db0iqzm3jqx7qk2cx1dbyq9nnq92sdb-python3.14-swh-export-1.11.8-dist \
  /nix/store/w3yxfqq4gpwj0cl972y7s77knik6n4nr-homeassistant-test-ridwell-2026.10.4 \
  /nix/store/1drcyz6h1aij1qi0nq2ih1y261hhchg1-python3.13-swh-core-4.6.2-dist \
  /nix/store/5jfmzs7nppylngfczv5736phw5gfplv3-python3.14-pydriller-2.12 \
  /nix/store/i82mfcghgariahjnbcpbaq0f2b1kb1j0-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/i93vi0jrf8467zfcixpfwlx1l85lvfh2-python3.14-django-stubs-5.2.9 \
  /nix/store/idbl27gpadrsq8f9b4ylcxchx870wqqb-python3.14-types-pytz-2026.5.0.20261006 \
  /nix/store/22gv8fqizxzy8x1xbd4755d4404a7p95-swh \
  /nix/store/36v1m5zzsw4lk50h9g6qgg8rhsk03nfm-python3.14-swh-journal-2.0.0 \
  /nix/store/kd7pcdlsjqz6qsnzh3ygbzilj09b2hri-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/7rcv46y25swxqrm473lv8xyh3kbdqpcd-python3.13-swh-core-4.6.2 \
  /nix/store/n37q2v23syg6csmnx870b3hm1a2jkfn4-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/hva7d2sd5fwfh3zcwg6w0wi1fisk1xxk-python3.13-swh-scanner-0.8.3 \
  /nix/store/8riapahmgjzsbpdiqdp38pk9jj0dq3mg-python3.14-swh-model-8.4.1-dist \
  /nix/store/z09hh6pzwisygszxp9ybpymr88hxfj9b-python3.13-django-organizations-2.6.0 \
  /nix/store/hvag1f5bddlxv6p2605rfcd1y92f5qhl-python3.14-swh-storage-4.2.0 \
  /nix/store/7vqmhx7qqgcrxlkbzlg0nmm04i55vbv3-python3.13-django-stubs-5.2.9-dist \
  /nix/store/s7fyij07s8dm4naic9b923pz39mm9n1v-python3.13-swh-web-client-0.9.2 \
  /nix/store/1kbrw3zzy1z05qb9116nng0jkclbg5sw-python3.14-simplisafe-python-2026.09.0-dist \
  /nix/store/z02ck6k5lald9wmxfvljvfj00wvrs46s-python3.14-swh-export-1.11.8 \
  /nix/store/zkg97q9hpbmjdxn3wc1vfmh74jg12qsi-python3.14-pyngo-2.5.0-dist \
  /nix/store/kaz9ch6h1g81fnphcfqskhy60ys73caw-python3.13-aioridwell-2025.09.0 \
  /nix/store/2lq495gcj7w2w43p933xcp4l9kvrdmmc-python3.14-django-autoslug-1.9.9 \
  /nix/store/h28g09h2b677sns84lkp6zq7phnqm0gy-python3.14-django-stubs-5.2.9-dist \
  /nix/store/3v61q1yr4hyqwck7mclb7az7gs3yk7ch-python3.13-swh-storage-4.2.0-dist \
  /nix/store/vkfdriw9kfn1a93mvwvhfd2d95nrd2i4-python3.13-swh-journal-2.0.0 \
  /nix/store/5ghg7cwwb4pn6nckhah575l0mzn271rs-python3.14-pydriller-2.12-dist \
  /nix/store/hj09cxibylv6dm6ajnacs96648yyjf5d-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/pw5s71fldfgksafdwmgasmv63xwayfrg-python3.13-swh-auth-0.10.2-dist \
  /nix/store/8yzcb430gywm7h657y2m8vfm5h5qia2x-python3.13-pyngo-2.5.0 \
  /nix/store/yym95ii1zmn6m8ixh1fkzkrz4vizymv9-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/gb3xkyq3whxsr9l34n81c47ydh7kriyn-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/km0sygllciijv7gw6qax9dmk4srvgdq1-python3.13-pydriller-2.12 \
  /nix/store/c06j9cchjqxqf7nmcisykmly64rz6zri-python3.14-django-organizations-2.6.0 \
  /nix/store/pdzp6fcp2f5qhryn19nk66adm30jbry9-python3.13-swh-journal-2.0.0-dist \
  /nix/store/3jbbgk9nlbj58vin8rwd804vc7h2vjwv-python3.14-swh-storage-4.2.0-dist \
  /nix/store/l2y5rmvn0gsa73ymwf10n9i5h5108c11-python3.13-types-pytz-2026.5.0.20261006-dist \
  /nix/store/4pih04igcbrgvzkx4wrigybnr2db3na6-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/s99hg67vvpvprylk9nqmqx2yl612r2j0-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/n6p61vmmia73z1ras1ay74m23lnnhlc0-python3.14-aioridwell-2025.09.0-dist \
  /nix/store/fvm448rzj7wlw6s33wqynnizldyd4y68-python3.13-django-autoslug-1.9.9 \
  /nix/store/pkv5fwwcrs92a2a93iwn5mwa4hnwq5gb-python3.13-django-organizations-2.6.0-dist \
  /nix/store/l0izg2cww0jkg5hwixf79mfr90y1varh-python3.13-swh-export-1.11.8 \
  /nix/store/53nbacmg8vpcyb71yzvzli1l483kkav8-python3.14-django-organizations-2.6.0-dist \
  /nix/store/p6ga6lagzlblhwixhq56ajz6hc1p0vpy-python3.14-swh-scheduler-3.3.2 \
  /nix/store/hmgqdx8yxd92ck9wfpjar36kxq6rxsmi-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/lc9h8qsmrmq4pzpf3wi36khjb41lmz56-python3.13-swh-model-8.4.1 \
  /nix/store/zvpa6g4yvvg8hab6x2ckcgavlvv8hk9h-python3.13-swh-storage-4.2.0 \
  /nix/store/l5xakpwkrw2x2h0n79nb5gxlvqz63his-python3.14-swh-scanner-0.8.3 \
  /nix/store/r1cn2w66226jq7r1nm5c4v4n2czvr24l-python3.14-swh-journal-2.0.0-dist \
  /nix/store/afazc5zlh6171b71v16br8jpq4a5jldi-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/sraslb6fsifmg4a6mcgy7kmrjgkb736w-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/zj5p0x936zw9537c2ix65715fn18ahdc-python3.14-aioridwell-2025.09.0 \
  /nix/store/s3z2wdmyqw49pb6njar9511nwi5zrl9r-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/wjd7vr1xlwn4jyrd9cwnzn9kvyz82c9r-python3.14-swh-core-4.6.2-dist \
  /nix/store/kr05563yhv1l661lj98w0rb2mfqdvgp6-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/9fs3mfls7xjsdp2wd5wypiw2an8hsjiy-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/0j5bz0rq1z978xw277jn7d32pfvb2d5p-python3.13-swh-objstorage-5.1.0 \
  /nix/store/pzxx7d3v4vvzyad8j01c7mndw5pc7dh4-python3.14-simplisafe-python-2026.09.0 \
  /nix/store/r5rpvfjdpsjzm2rag33xm765ifpc3xvb-python3.14-swh-auth-0.10.2 \
  /nix/store/6whgzindv79rwcaggchj96s4i8fzlsfx-python3.14-swh-objstorage-5.1.0 \
  /nix/store/rr1mmqnzhniz9la3494b1wl1ad8jn5gz-python3.13-pydriller-2.12-dist \
  /nix/store/ydynm3ci6fw4mdda7q0a7b0qfas50x4l-python3.14-swh-core-4.6.2 \
  /nix/store/nz4khshwfgwna11wsb09qza2kzjr9zan-python3.13-types-pytz-2026.5.0.20261006 \
  /nix/store/xj93bj87nm9mp0ic87vf4wfd7irqdhkv-python3.14-django-autoslug-1.9.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9vclnww7qb497zs9pdgjxcjrzpbypp9m-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/rwnhrjwcr8x10kpg6aa0dmr7jaxxj79i-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/a9bqnvk1j2n2f763iambnv5hmd256ly1-python3.13-django-stubs-5.2.9 \
  /nix/store/npxpdc76mda567lzmgj0zfx36a7jb508-python3.13-swh-scanner-0.8.3 \
  /nix/store/ixpxz55lj19arin9cms0slfa7friln9l-python3.14-pyngo-2.5.0-dist \
  /nix/store/8yg5wz1xixg9k36driarq1qqq4cix224-python3.13-swh-storage-4.2.0 \
  /nix/store/mz4xsl9yxsnjxcjig1h2iz7648l3i3w6-python3.13-swh-export-1.11.8 \
  /nix/store/qr21l3n94xj68nd49imb8r62360h6f8a-python3.14-pydriller-2.12 \
  /nix/store/v4nnalh3wy7rin86f09wz0s88dzp1bir-python3.13-aioridwell-2025.09.0 \
  /nix/store/85wq4xxl97ls68zn7f1kpf5zpnr25xvl-python3.13-types-pytz-2026.5.0.20261006 \
  /nix/store/rxmrnncqwglknf64qzns6skfh79p8zhn-python3.13-swh-export-1.11.8-dist \
  /nix/store/gfyp5giciyvkzv8hh6ccrq9a2rqhj4bv-python3.14-aioridwell-2025.09.0-dist \
  /nix/store/f0balla2s1m4wp604jcifh052wwfsgmf-python3.13-types-pytz-2026.5.0.20261006-dist \
  /nix/store/px1m7l6hvyp249dw6f0cc4yjr9cspciw-python3.14-simplisafe-python-2026.09.0 \
  /nix/store/lkg4hfaj7m66xf9asc5iah3hihwqf5n4-swh \
  /nix/store/c4gsdci75hqw1i9gp820s2i6n31wd7l5-python3.13-swh-storage-4.2.0-dist \
  /nix/store/l0r8905hridqjfc5r3ljq6khwri1177m-python3.13-simplisafe-python-2026.09.0-dist \
  /nix/store/52kk4rpmglbwb11z0l5ll4ld5yqzfvwq-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/hk7mz6whbnqnvpwx21250cw1rgzzi0la-python3.13-django-autoslug-1.9.9 \
  /nix/store/33dfli0z9iawqjm74jdzyx888vil0xkj-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/lgn6pf83ycfncsjw82mhwwmmzjm64gx2-python3.13-simplisafe-python-2026.09.0 \
  /nix/store/dm5y4ji22f0h50wy7vjzlarb9xdfxxgg-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/kvci13hmxiykqcrpj5rhm60qy0hw856q-python3.14-django-organizations-2.6.0-dist \
  /nix/store/knv461rh4fknbmysfcr2g8r5a3xd6nw7-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/04bhpic97mmdp8shrjsby3rh89bc1ycl-python3.13-swh-scheduler-3.3.2 \
  /nix/store/rjwlmknpml5g4vcsyqwhwp3mbc0fzh1a-python3.14-django-organizations-2.6.0 \
  /nix/store/k69wzlc98lvp19bv8mlmzfsf5ywl0vfl-python3.14-swh-scheduler-3.3.2 \
  /nix/store/81cq4h54akwc0mvp91mn16b3y9jnwdhv-python3.13-pyngo-2.5.0 \
  /nix/store/6zzg3j75vdyn0nav2wazz28fr1n0xj40-python3.13-pydriller-2.12 \
  /nix/store/23bm4xwqiyi2kjkn49m5mdp1pf5vgp4q-python3.14-swh-storage-4.2.0 \
  /nix/store/0p3kpr8l9fqih4s33mp5ch5q5h9ik0vl-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/mxzpfx5w132s35dpqg774g44qwn9x51y-python3.14-swh-storage-4.2.0-dist \
  /nix/store/pqlhp4viqshxcf1aphf7wh1lx44rnsyj-python3.14-swh-scanner-0.8.3 \
  /nix/store/dv231l1pyxx0bgvgllkr1dr70h5zl089-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/qc0ibfxvza0dknzml08q898j7zj2vgmc-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/8m58mgl91zpsrnd2qgzsn59wl9s9axjh-python3.14-django-autoslug-1.9.9 \
  /nix/store/lnlimwm7jkmac7qz17dazsddvk5jfw77-python3.13-swh-journal-2.0.0-dist \
  /nix/store/83fqx2nnawmkq3yxw7wizhmsr2znpdnx-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/xwgisfyyk22y1cdf7mn35fb2yz8swg0f-python3.14-swh-web-client-0.9.2 \
  /nix/store/x8477rysx2sizhg4p6kf2x54h749mf12-python3.14-swh-model-8.4.1 \
  /nix/store/5gkcw0q5an59yi1xzawp8m7ppwv6ysb1-python3.13-swh-journal-2.0.0 \
  /nix/store/vi9dwghqa2zpf4h57yinm0nahcm3x6vy-python3.14-django-stubs-5.2.9-dist \
  /nix/store/dq8205jz4hqisgfbpmz7grcz3a9qypgy-python3.13-django-organizations-2.6.0 \
  /nix/store/ayb32dwv1hh41iknl8ahl4cmpdgarr9n-python3.14-types-pytz-2026.5.0.20261006 \
  /nix/store/h7lvcx25mjdrkfl569z11c6xr0yq5ixr-python3.13-swh-web-client-0.9.2 \
  /nix/store/r2c5p4phh4k4lsahcx3cyncxnzvn68gr-python3.14-swh-model-8.4.1-dist \
  /nix/store/aj62l3py0j0j8a6cnggz631xdq80qdcq-python3.13-pyngo-2.5.0-dist \
  /nix/store/mc0mrck4ajpvfpsa9caq9lj6hyxxgqmp-python3.14-swh-export-1.11.8 \
  /nix/store/6mkr0nqpqqfmlql7d3bpf8z0s3ignbxz-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/jl4ssng26nbr0n13pvhcis67jdr0d3cz-python3.14-aioridwell-2025.09.0 \
  /nix/store/mqmlx8z6822pmdgyx2lw005820z4x693-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/4bflphgcr3bkldrikvp75kp5z29qkf9b-python3.13-swh-model-8.4.1-dist \
  /nix/store/9gbs6mmlhp1a3w7mw2nivgbbc5dkiny6-python3.14-simplisafe-python-2026.09.0-dist \
  /nix/store/njwwllm5la0aqljq62k8zzyvsl7jpxrb-python3.14-django-stubs-5.2.9 \
  /nix/store/lkbri2fkbx6xsvqwqh97xpcmb53vh2qp-python3.13-pydriller-2.12-dist \
  /nix/store/h4m5kz6vakf4dqh4gkv7mcxjyxhsvnak-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/a2lpcdqc95s6zrfaaic2pqk6426jfqi1-python3.14-swh-objstorage-5.1.0 \
  /nix/store/6y6jfh29qsnik2nzg8spv8aqgb3bzm77-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/xwm5njz7lyr9b790fji9a4c4pc92wjcg-python3.14-swh-journal-2.0.0-dist \
  /nix/store/rspskxrnb8bbbipv8frg0qm3w1778acv-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/wl3sj7nv0dm4izkvha9ld3c8f96sn1gs-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/k81w04w45wd17b5hqm1817vpc02n0abl-python3.13-swh-objstorage-5.1.0 \
  /nix/store/57hl8dg7xf3is91mc38ql3rgbz3wwlma-python3.14-pydriller-2.12-dist \
  /nix/store/k6m4kf37c6krswwl7m2kg4439g30xiac-python3.14-pyngo-2.5.0 \
  /nix/store/gz7d2hjbhynr5frj09mrcd87yylqjkdh-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/2cnvkgv2gl541pbd5r1v9igm211v27qd-python3.13-django-organizations-2.6.0-dist \
  /nix/store/dj2258r41fs477cfrlzq6rz9yid8p1gk-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/b07lpy61ya941jaz767vrcl39n5v0g9z-python3.14-swh-export-1.11.8-dist \
  /nix/store/nfh0py4x9gd34p201na0cs583bi0wkpx-python3.13-aioridwell-2025.09.0-dist \
  /nix/store/5yhiz7ndmqgkscj8c1whaw37r8vmi1j1-python3.14-swh-journal-2.0.0 \
  /nix/store/93jyjz1g7p8k5h9lmvwln1y9564421ix-python3.14-types-pytz-2026.5.0.20261006-dist \
  /nix/store/6skllfhhc4kvsqhs9xlznn6js09m8hga-python3.13-swh-model-8.4.1 \
  /nix/store/r1l93x71iqfbkhmn9k0k1jr3wjirs8jg-python3.13-django-stubs-5.2.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 45 packages built:

- python313Packages.aioridwell
- python313Packages.django-autoslug
- python313Packages.django-modeltranslation
- python313Packages.django-organizations
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.pydriller
- python313Packages.pyngo
- python313Packages.simplisafe-python
- python313Packages.swh-auth
- python313Packages.swh-core
- glitchtip
- python313Packages.swh-export
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.types-pytz
- python313Packages.swh-journal
- python314Packages.aioridwell
- python314Packages.django-modeltranslation
- python314Packages.django-autoslug
- python314Packages.django-stubs
- python314Packages.django-organizations
- python314Packages.pydriller
- python314Packages.pyngo
- python314Packages.simplisafe-python
- python314Packages.djangorestframework-stubs
- python314Packages.swh-core
- python314Packages.swh-auth
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-export
- python314Packages.swh-scanner
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.types-pytz
- python314Packages.swh-scheduler
- swh
- netboxPlugins.netbox-config-backup
- tests.home-assistant-components.ridwell
- tests.home-assistant-components.simplisafe

---
### `aarch64-linux`

  :white_check_mark: 45 packages built:

- python313Packages.aioridwell
- python313Packages.django-autoslug
- python313Packages.django-modeltranslation
- python313Packages.django-organizations
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.pydriller
- python313Packages.pyngo
- python313Packages.simplisafe-python
- glitchtip
- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-export
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.types-pytz
- python313Packages.swh-scheduler
- python314Packages.aioridwell
- python314Packages.django-modeltranslation
- python314Packages.django-autoslug
- python314Packages.django-stubs
- python314Packages.django-organizations
- python314Packages.pydriller
- python314Packages.pyngo
- python314Packages.simplisafe-python
- netboxPlugins.netbox-config-backup
- python314Packages.djangorestframework-stubs
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-model
- python314Packages.swh-journal
- python314Packages.swh-scanner
- python314Packages.swh-export
- python314Packages.swh-storage
- python314Packages.swh-objstorage
- python314Packages.types-pytz
- python314Packages.swh-web-client
- python314Packages.swh-scheduler
- swh
- tests.home-assistant-components.ridwell
- tests.home-assistant-components.simplisafe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 37 packages built:

- python313Packages.aioridwell
- python313Packages.django-autoslug
- python313Packages.django-modeltranslation
- python313Packages.django-organizations
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.pydriller
- python313Packages.pyngo
- python313Packages.simplisafe-python
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.types-pytz
- python314Packages.aioridwell
- python314Packages.django-autoslug
- python314Packages.django-modeltranslation
- python314Packages.django-organizations
- python314Packages.django-stubs
- python314Packages.djangorestframework-stubs
- python314Packages.pydriller
- python314Packages.pyngo
- python314Packages.simplisafe-python
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.types-pytz
- swh
