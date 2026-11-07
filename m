From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-pytz: 2026.3.1.20260727 -> 2026.6.0.20261031
Date: Sat, 07 Nov 2026 12:07:32 +0000
Message-ID: <539693.c6706735209@nixpkgs.nixlore.dev>
In-Reply-To: <539693@nixpkgs.nixlore.dev>
References: <539693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539693#issuecomment-6706735209
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 539693`
Commit: [`64ada792aab8f4d6747a038d52740e675fd8bf4d`](https://github.com/NixOS/nixpkgs/commit/64ada792aab8f4d6747a038d52740e675fd8bf4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64ada792aab8f4d6747a038d52740e675fd8bf4d..pull/539693/head))
Merge: [`b39207ec3370f5f91dad9a1b85b52385bdf1460b`](https://github.com/NixOS/nixpkgs/commit/b39207ec3370f5f91dad9a1b85b52385bdf1460b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42368950284/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szl5ajipymg2251kjzffrmr9j931lm9b-python3.13-aioridwell-2025.09.0 \
  /nix/store/j5wai8jkydq7ay3rl8x76g03k8xiixmm-python3.13-aioridwell-2025.09.0-dist \
  /nix/store/rdd2164fpc4w8ihjsb2yg4jc5ghwyw7d-python3.13-pydriller-2.12-dist \
  /nix/store/vwdk3h81l6idj6h0yqvhjlixx4xb7pki-python3.13-swh-model-8.4.1-dist \
  /nix/store/vj9nzvkx6wl5mal8p26g67v6b2bwnxc3-python3.13-types-pytz-2026.6.0.20261031-dist \
  /nix/store/f4zdlj77fgywmhh50hzx8dapaw1gs488-python3.13-django-organizations-2.6.0-dist \
  /nix/store/7ma5zvh36wx3jwr2lggf0x3yr04bmh5s-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/94bqx44nqynmji3qayi5hsnpcvd5qcqw-python3.13-swh-export-1.11.8 \
  /nix/store/7hs68xl2sv2c2jsf9dg9mmzqj2s4nbd7-python3.14-types-pytz-2026.6.0.20261031-dist \
  /nix/store/b63vidd30cgh5pmbhdnj4xdh00gmig4s-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/sj9q793g05kfhgr2g62z0ll7dbhmcx92-python3.14-swh-export-1.11.8-dist \
  /nix/store/z8k6zk5myrf125gyrkibacm0zpbfr3y2-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/ikvsnf7gzfpj6166rjhq7mkzjsq2p4zl-python3.13-swh-objstorage-5.1.0 \
  /nix/store/v1a3fafc2kyc28xnl3wk4d974c1v2ry8-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/02kajq584lcxjii6xj566r8cw9lrw3k5-python3.13-swh-core-4.6.2 \
  /nix/store/dq06k00mi4aka86njqkrp4h80bwn098j-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/6nqi2szvyjf895hkx1jl5fh9qngxw8n6-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/baiz194q5qi1k7ah51xmm5afx40g9gw8-python3.14-swh-core-4.6.2 \
  /nix/store/926xn6gi146a6jk3rq1cgdvlsz2f4bq1-python3.14-swh-export-1.11.8 \
  /nix/store/nj6prys1532cd84asma2h87k9ph99r4m-python3.13-swh-storage-4.2.0-dist \
  /nix/store/mrz9wq81j4f97g3mgqm3b8xg1fnjp65x-python3.14-aioridwell-2025.09.0-dist \
  /nix/store/b95ndmgvfyxck60vigvvr42cym4w6rqp-python3.13-pyngo-2.5.0 \
  /nix/store/p974f7x3f9gm9iy0yhx09rwanqqbhfcj-homeassistant-test-ridwell-2026.10.4 \
  /nix/store/wiws52yfsafr3jdr0spdb699hqq9j1v0-python3.13-pydriller-2.12 \
  /nix/store/vxfhib7ivx4bk1g7w5qfhahbagwy8r9x-swh \
  /nix/store/ndahn93rlllwc7v69davavrsji7ms4mi-python3.13-django-stubs-5.2.9-dist \
  /nix/store/l7fbpp3v3hn5prl22899wb361z1fifvc-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/zqhczlln2s5q0kg8v2s88blpwyxvxsh7-python3.14-swh-scanner-0.8.3 \
  /nix/store/0f7x2xbw6xz1w2jy0cfcnf7s9l1hd9sp-python3.14-simplisafe-python-2026.09.0-dist \
  /nix/store/fca9khcymi50khgq28g5lif1gxg46lmx-python3.14-swh-auth-0.10.2 \
  /nix/store/8xamdxlgy734aan2cnz6lfzb7w6z5m2h-python3.14-types-pytz-2026.6.0.20261031 \
  /nix/store/109n7d030gmhlpank9ajqm6b1lskia60-python3.14-swh-storage-4.2.0-dist \
  /nix/store/xs466qlm2jp0acvnllhdh63gpslk5qxl-python3.14-swh-objstorage-5.1.0 \
  /nix/store/97dwmkf5sfzqh7l7xhrg5ffxzmbndx3g-python3.14-swh-model-8.4.1-dist \
  /nix/store/rn4wqmn38v6rwc0g2fj0v3bglhs79d1m-python3.14-swh-storage-4.2.0 \
  /nix/store/wfmbm3jkzjki1xbiazmrcwg73x25zbrw-python3.13-swh-core-4.6.2-dist \
  /nix/store/8xz5bpb6h29ni6f47wqkzvkdhb42nasv-python3.13-swh-scheduler-3.3.2 \
  /nix/store/9v7d91qs7r4kblpkadpa77c5c11n2lrv-python3.14-aioridwell-2025.09.0 \
  /nix/store/f14sqg7db5814v5l2idk4aph5axvkxk3-homeassistant-test-simplisafe-2026.10.4 \
  /nix/store/bif6vh6d5k3rndybmhjaci5xsyck3xnp-python3.14-swh-journal-2.0.0 \
  /nix/store/blk9szdwjmx16amqh0fakf9h9zzgxd6h-python3.14-simplisafe-python-2026.09.0 \
  /nix/store/675056c9a3x57cpkbf6ryr015d4hv9im-python3.13-swh-model-8.4.1 \
  /nix/store/4043wwy693i3yli2q83sn259kf6gm059-python3.13-simplisafe-python-2026.09.0-dist \
  /nix/store/9kna95kwahx3bqbcg9haiaxqvhxdw49g-python3.13-swh-journal-2.0.0-dist \
  /nix/store/b92pzd2bwmx6ni701g64k23cpkr7k6b7-python3.13-swh-storage-4.2.0 \
  /nix/store/4gd5kw5zlmgi9xskjh7mngjlg1mz0033-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/dy5x2q3ihgv4ylldi6q827yqkhk8mypy-python3.14-pydriller-2.12-dist \
  /nix/store/f7kg122w50lhbxqk3xqsd66p0yh0pgi7-python3.14-swh-auth-0.10.2-dist \
  /nix/store/bwjmn8pb610xi5bfvqvlirh4nl012h6p-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/a91filx1fcy1f099w7xzs7lq65kffk6m-python3.14-django-organizations-2.6.0 \
  /nix/store/fyv1bqcgd3nyqpx13s7dmi3h4q8666mj-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/mykzpa35w7xw0aqhhxyhradmrq1rbn4h-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/k0smxi00aalddz0zmd0dnf4gsbzjg48i-python3.14-django-autoslug-1.9.9 \
  /nix/store/spcrirhrk39942kfjiaznpa4v2xfanar-python3.14-swh-core-4.6.2-dist \
  /nix/store/zxf8y03gj2xlrb315p3j89c52r447b5f-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/zkqkgx1anyqgxif38hfgq0hv6sb6iawj-python3.13-pyngo-2.5.0-dist \
  /nix/store/6rh1xi1711d5wbivdrwym94wwgv9xrwd-python3.14-pyngo-2.5.0 \
  /nix/store/ycx2qp32nb5x26801zkc7rqyz1hp4mjg-python3.14-pyngo-2.5.0-dist \
  /nix/store/7qhlwrcjjsrhpqbsmphvn7pz0pi5902a-python3.13-types-pytz-2026.6.0.20261031 \
  /nix/store/6rqbgfb2g5jv66s6ry5285gm5ayy903i-python3.14-swh-scheduler-3.3.2 \
  /nix/store/c1xw7nnan63y5rhghpshalp9l91snz34-python3.13-swh-scanner-0.8.3 \
  /nix/store/a4szbvphdmvzx4qgz4nc0sfqdds3s6sm-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/5j4x36jzglmf8zkpaa44dfy2c4q27hbj-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/53s33lhk814d6qx6ipxj33vkb702bl71-python3.13-django-stubs-5.2.9 \
  /nix/store/a1zx886x4nykr9yjqxwj4alqzzj0k26c-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/d3sj69dxc8zxv288m0hayl01rgvcq7z7-python3.14-django-organizations-2.6.0-dist \
  /nix/store/rk33zg8a2493yckvnxg5xlsiqz2i5zh5-python3.13-simplisafe-python-2026.09.0 \
  /nix/store/s12cll06nii83bmrli399dhh3qxj97rh-python3.14-pydriller-2.12 \
  /nix/store/di4qhaw8x3mkk49p7h6bvs7vd40pvxg6-python3.13-swh-auth-0.10.2-dist \
  /nix/store/yyr6kspxk4w4jjfj1w7w8fr20z1xwxbp-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/hagydksy2bakam2n3qv4iq4y7fgy4j26-python3.14-django-stubs-5.2.9-dist \
  /nix/store/jqp73qnf6zrsryml0psydi1xi6ysh22i-python3.13-swh-export-1.11.8-dist \
  /nix/store/6hqkc07dwssz22pm07rvyirzvbwdqza1-python3.14-swh-web-client-0.9.2 \
  /nix/store/cmhf1rlrvp2f6alx124jynrqy849fq2b-python3.13-django-organizations-2.6.0 \
  /nix/store/pxvkqpnnajzhkxshd44gj64sl0s7xm65-python3.13-django-autoslug-1.9.9 \
  /nix/store/g0irmgw3yyh9yhjfffp0waldvcyayzjc-python3.14-swh-model-8.4.1 \
  /nix/store/yb9lk2sidy0jfsry2mp81djld28qcpxx-python3.14-django-stubs-5.2.9 \
  /nix/store/mgrj4cw8ni3v5vak4dyl5s2ybdr46a57-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/0bijpf56vv5n70cd43fx9kz832rm9024-python3.14-swh-journal-2.0.0-dist \
  /nix/store/sfp5jhgfbdnbxsmbh0k0hkm6ml4m1af1-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/hzri01xj8h4dsy42sgp7vxqryhirg8b8-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/diw3di1f60hywqgy86jrc9280b7qzzya-python3.13-swh-web-client-0.9.2 \
  /nix/store/s6scvjf6n4135fnmqjvlaqlfp19rjf8z-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/2vpyf669vadh46ym09cfcsvxd58n1gh5-python3.13-swh-auth-0.10.2 \
  /nix/store/vb0w3hvkxbi36f7v0xphbsb1hc6gifrz-python3.13-swh-journal-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2rmpifarcfhgh7jc8jini2ngy6i4j8z-python3.14-pyngo-2.5.0 \
  /nix/store/hcmhha43llp54yvplpiymc21j6fwagx3-python3.14-swh-model-8.4.1 \
  /nix/store/26j63dn01bkdkgw2i523rkcihfrxmkrn-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/hlzx478f5126apgy54sl0fvsim7gw422-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/zhc5n3vg7wayw6wa4c6m29y2vmpv02il-python3.13-swh-auth-0.10.2 \
  /nix/store/82vv8c98dkgfs4i6xw3m4h3a767wrzrb-python3.14-swh-auth-0.10.2-dist \
  /nix/store/81w1244wznv347zpjb38n5lkr5ndrn3k-homeassistant-test-simplisafe-2026.10.4 \
  /nix/store/mhbf7nkbjjyf6mmx5r7wb3wbnjlw4z3z-python3.13-django-stubs-5.2.9 \
  /nix/store/qz4p69mmyq9zss5bgm9pb9kf0jay7h13-python3.13-simplisafe-python-2026.09.0-dist \
  /nix/store/b4132pjfxa3f0y9y487h2s62gglcp8xg-python3.14-types-pytz-2026.6.0.20261031-dist \
  /nix/store/gxb8hxp2v5pppjhvnk62x366hhr9hhxh-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/9z7nlwv7vln0qjibw9arpvx99n5y908d-python3.13-swh-export-1.11.8-dist \
  /nix/store/f7va5dnkiz8khb77gjlpkqsyabj3lghp-python3.14-swh-web-client-0.9.2 \
  /nix/store/j9pb8xiq4aq4yyd6j8nyka7pn6miwwmv-python3.13-swh-model-8.4.1-dist \
  /nix/store/nvf2qqj3apbnin8mrjky4jca7dwlw8g8-python3.13-swh-scheduler-3.3.2 \
  /nix/store/y697x033b3si0jrcnw07xjgsl65pzym0-python3.13-pyngo-2.5.0-dist \
  /nix/store/fhj99c156570cx0m2zvbn9qwbncsidwm-python3.13-simplisafe-python-2026.09.0 \
  /nix/store/drgfkxx3f4zw57ysa0fph527a05dq6bs-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/zd55fp0g9jkiziywp707vrp8cyl1ywwk-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/1qhra6x46r4cqjsdpx678snpvphzclhn-python3.13-aioridwell-2025.09.0-dist \
  /nix/store/1fhk5vzwvnb6291cd3nvmb6xr2my0ag3-python3.14-swh-export-1.11.8-dist \
  /nix/store/zxdjdh0ixhq67pn12cmn9sywvqhiip82-homeassistant-test-ridwell-2026.10.4 \
  /nix/store/c191hfz3s8zikapsj751kqw8vr2d7v0w-python3.13-swh-core-4.6.2-dist \
  /nix/store/vicrbdywbgjdcwwyqnaf4ifdkrzqzqbg-python3.14-pydriller-2.12 \
  /nix/store/wybc40z27yw9zjp9wnqmlzl1czyqcj0r-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/d9d8zqm921m1ws905zlq8qyirfm486k2-python3.14-django-stubs-5.2.9 \
  /nix/store/m9cdck7nr4s7fmx4b6q7dn07d7yiwybq-python3.14-types-pytz-2026.6.0.20261031 \
  /nix/store/7s41dbwvghwv2zmzi6i4gmirw7fj3rwc-swh \
  /nix/store/180fprfiflk4q7fj22g9g4nxdlqahks6-python3.14-swh-journal-2.0.0 \
  /nix/store/5vv1n2h103ssgzn88jiyil50nxniri84-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/mlpydr8ks9lf4ylxzkgvzy93lm3k58j6-python3.13-swh-core-4.6.2 \
  /nix/store/xb4jij2v0za6ycvaaj7qwl6sbjpdqs94-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/fxbnv9acz29l2znn8anvlxb0hs4vrqmi-python3.13-swh-scanner-0.8.3 \
  /nix/store/5wfild7q8lb5pan6xjvrxpg4zdfhrqw8-python3.14-swh-model-8.4.1-dist \
  /nix/store/5ysx663y5mf0dsl9g1dj36rnhvb9bisq-python3.13-django-organizations-2.6.0 \
  /nix/store/z37py852cnamwb5djmkfl4cnbshfds4d-python3.14-swh-storage-4.2.0 \
  /nix/store/hd4vfvb8hsg20nyacvffxka85510cr28-python3.13-django-stubs-5.2.9-dist \
  /nix/store/bq8nlxxshrjkpa0p84pdm1bi3fnsxw5r-python3.13-swh-web-client-0.9.2 \
  /nix/store/g4nql5m13lyjcnmrmvr9cvaid5vrx88z-python3.14-simplisafe-python-2026.09.0-dist \
  /nix/store/1530mjnz79fgriiaai6m97bzrr8b43jh-python3.14-swh-export-1.11.8 \
  /nix/store/1wx3cqpc43glphw2csfg3fih744q7bmv-python3.14-pyngo-2.5.0-dist \
  /nix/store/k0pwcci7rmnww93w6blsr8mw5hcik85n-python3.13-aioridwell-2025.09.0 \
  /nix/store/1dnx1nrspqivapays57nqs5i9isj6d5z-python3.14-django-autoslug-1.9.9 \
  /nix/store/x538yhj4mvy2qjfyc4a940xwh79s3gpy-python3.14-django-stubs-5.2.9-dist \
  /nix/store/7i1sf8bax96v1643aj78ywgkxqy6kx8c-python3.13-swh-storage-4.2.0-dist \
  /nix/store/b5rzw4i6qfpng8zmmanxrw4swpd65y2y-python3.13-swh-journal-2.0.0 \
  /nix/store/fyi15fwg871g287fc2mshm6060zc7qax-python3.14-pydriller-2.12-dist \
  /nix/store/cj2v8h21vacy4vkvwr5qn353hpckr5px-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/b8y2wg5498qlkcs9hgwz1wxa2nb5bqg5-python3.13-swh-auth-0.10.2-dist \
  /nix/store/6dgj32vyb7bb7rfryyihb878y7y65r3r-python3.13-pyngo-2.5.0 \
  /nix/store/hba0fp87karh3isa22jlhrjxymij1znm-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/8si89qsaljmdx84xx2sibs7lmwmw0x5s-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/avril331hzfv77n8850znggmnq8d6g36-python3.13-pydriller-2.12 \
  /nix/store/5rxzpizpn2f1jj7axc2g7anskf4nb83m-python3.14-django-organizations-2.6.0 \
  /nix/store/q5s5hflkcmkwjpwdlhc45b6wn4i0bkiz-python3.13-swh-journal-2.0.0-dist \
  /nix/store/96156xg6ldl458877xrnb01rz9k01qhi-python3.14-swh-storage-4.2.0-dist \
  /nix/store/yhswk3dafj8c2yjir9ywk92pa9ymq496-python3.13-types-pytz-2026.6.0.20261031-dist \
  /nix/store/yvpjk6abmgm2z0sfgnww3j7aasws6hf0-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/j5sha287mdmcckw15x7j2qcsrlsd1z7c-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/chhwhg6x8fj5a2yccch8ci2zk6y53p0r-python3.14-aioridwell-2025.09.0-dist \
  /nix/store/3q73qcrnkjczr9qb0d2pdsaw32bvywm1-python3.13-django-autoslug-1.9.9 \
  /nix/store/32mi35rs37md5mglzqk3b1w9jr1x5qhv-python3.13-django-organizations-2.6.0-dist \
  /nix/store/xmvp50d0l5bfccyck9g4qmb5ys5lkavr-python3.13-swh-export-1.11.8 \
  /nix/store/9r9fjvdqddfvd493jqdrhg62fj2am725-python3.14-django-organizations-2.6.0-dist \
  /nix/store/qszjxia7zkxglpr1ydz76yydzqp8nmqx-python3.14-swh-scheduler-3.3.2 \
  /nix/store/38vmmshwvfp84knb9hc6jhgil20rh66g-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/59sx2hj0v83xxnrxsyky3ihp4jr4r8y9-python3.13-swh-model-8.4.1 \
  /nix/store/wy5471vh45v4ra5hqk946czd938xmhdy-python3.13-swh-storage-4.2.0 \
  /nix/store/79zw7pcb48dqfyxp6j9a7gllrndd1nr3-python3.14-swh-scanner-0.8.3 \
  /nix/store/6bxmcxkcvymj98fib7rfc17fyzg1rz29-python3.14-swh-journal-2.0.0-dist \
  /nix/store/1simvf6v384yvsyknvk4hjbn2mymrb8r-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/080bi43r39l14fzrp4c2daj5xqk1b1ib-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/5hvddg2zhmsnbj9d4rzc5fhi2y4wgsx1-python3.14-aioridwell-2025.09.0 \
  /nix/store/89zs5jixga7ypl9n9d6xyk4k1fhnzr62-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/cpn9mz7dnkib1ynq2lxa2yvlmbcz26sj-python3.14-swh-core-4.6.2-dist \
  /nix/store/xrzq3z63rkd00nsgmgibsb5llx6wx5nd-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/d786pa44b8x2y0ipjlcgqbq0p24xk66a-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/3q3gz6lbjf3ky8pd4191dyycmhwq02jr-python3.13-swh-objstorage-5.1.0 \
  /nix/store/3mxqrga8i69rx333mlyamskg4jfv3fpk-python3.14-simplisafe-python-2026.09.0 \
  /nix/store/22zkz85wqq1m650ijrg46ibqhw62sqx1-python3.14-swh-auth-0.10.2 \
  /nix/store/2y2avp5859i5ycfaz0p49icj18iv1rgn-python3.14-swh-objstorage-5.1.0 \
  /nix/store/sa5figdqv94qsalp3s7cf1pan00w47k4-python3.13-pydriller-2.12-dist \
  /nix/store/dwzyl4cfyv0d5gy7wrgxpda2sdip47sa-python3.14-swh-core-4.6.2 \
  /nix/store/8l17qachpmwq8a3nkhyk1k7rxa7r80yj-python3.13-types-pytz-2026.6.0.20261031 \
  /nix/store/ixlh57mkq73n63n2jmwq9gkwbp0r6zjf-python3.14-django-autoslug-1.9.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96rzfmyb0m3qkslmh3zq8xfvfwx6ab1g-python3.14-swh-web-client-0.9.2-dist \
  /nix/store/94wjkr54jm7w23yh0gz2ffrb40bwkf0j-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/qqf02l75h15ic39pr9vlh9iyyxq2pxqb-python3.13-django-stubs-5.2.9 \
  /nix/store/a3jyvjqnkb690bf2g03g6cnwd01p42s7-python3.13-swh-scanner-0.8.3 \
  /nix/store/ahjdcfy7ia6syqwryb3z9khr2qsfx9pq-python3.14-pyngo-2.5.0-dist \
  /nix/store/znpz6knv7h3bmymp8m74nwz9hw01wfqx-python3.13-swh-storage-4.2.0 \
  /nix/store/b45rdiwgb1mn3arz9j9an527z2hv686c-python3.13-swh-export-1.11.8 \
  /nix/store/2my73ppvs6arp2bsq4828dzj3ki9jjp6-python3.14-pydriller-2.12 \
  /nix/store/9kwpan4vmxxrndh8g3g2lvl19vg5sa90-python3.13-aioridwell-2025.09.0 \
  /nix/store/ndg82bqg6gz87r49b036ykdc055ak1w7-python3.13-types-pytz-2026.6.0.20261031 \
  /nix/store/xidkdbhh3djn4bvaz3wv5siwm6zp0dvn-python3.13-swh-export-1.11.8-dist \
  /nix/store/20yv5a16i95r2yhaqhpd3jdwhmzmadhj-python3.14-aioridwell-2025.09.0-dist \
  /nix/store/lj1p3vwskwm2pm5b3f0ylsmyq2cw2gvl-python3.13-types-pytz-2026.6.0.20261031-dist \
  /nix/store/r1ld5b8agmcxv31677gdkvg91mn34scr-python3.14-simplisafe-python-2026.09.0 \
  /nix/store/msbzgah3dk6f6cq6lcq3hj1avdvdsx9q-swh \
  /nix/store/wy08g0vxd7j8m6ss389zmjhwpwb7mn3y-python3.13-swh-storage-4.2.0-dist \
  /nix/store/c6iwqdm8phhgykrnswrv84nmd2crx3wf-python3.13-simplisafe-python-2026.09.0-dist \
  /nix/store/40b1fvw1jp740qd1vwincmca6ja9c3h4-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/dd0zvgrik95lrgi690gz90jvjk2z7ivs-python3.13-django-autoslug-1.9.9 \
  /nix/store/4bpriwipcg8fifh9yd6hrmzh2kjvwijz-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/7sxliv47996jc43wq5qmz0fprs4qi406-python3.13-simplisafe-python-2026.09.0 \
  /nix/store/0d7s6mhamx6yig1gnwvy13991mwm19wh-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/pmb649clcnp5c6v3sijxx1kb6g30bsv7-python3.14-django-organizations-2.6.0-dist \
  /nix/store/m04d728vs27cmdylp7vxqdnffccbfim1-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/lymq2cg36wvv4ydfmd3cprb2vgdx5cm5-python3.13-swh-scheduler-3.3.2 \
  /nix/store/3wqaydcc5zxs27kp28ky0m6117c3mx8m-python3.14-django-organizations-2.6.0 \
  /nix/store/k5v8v4j2l160y5yhdfvj6y9rqqcmgc36-python3.14-swh-scheduler-3.3.2 \
  /nix/store/wwg1smv34f8sm16w8i746lk8vyiqqf6y-python3.13-pyngo-2.5.0 \
  /nix/store/914hdmghayz5lj15p0isgg56hfz70m4h-python3.13-pydriller-2.12 \
  /nix/store/dj7jln40v7sfk3rf69vy8d3wnzmin1sd-python3.14-swh-storage-4.2.0 \
  /nix/store/j42l55cs1dhms429927lqlg720mcplrn-python3.14-swh-objstorage-5.1.0-dist \
  /nix/store/r6w0qmvcqc82lyv811ag3sibaxrgxarg-python3.14-swh-storage-4.2.0-dist \
  /nix/store/lc3cgfjz5zhxq05zihm0jfxi947rz1rk-python3.14-swh-scanner-0.8.3 \
  /nix/store/3vjh0gi02163ghdfiys9physigp8ysiy-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/z5nrabwm141v8ljwkiwvq11w1w7cz6xa-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/bhg5gjmgqr330f24249pvrv0q7316wmx-python3.14-django-autoslug-1.9.9 \
  /nix/store/6zpisdl1dz8hrwg2lwkyin74i9vi0sc6-python3.13-swh-journal-2.0.0-dist \
  /nix/store/256k0v4ai31a0lf75clasdb2fsrykxk1-python3.13-swh-scanner-0.8.3-dist \
  /nix/store/992lhd2yqih4ivfjpxzkhlqg9isibvr8-python3.14-swh-web-client-0.9.2 \
  /nix/store/6jffivi8y0w1bhyl9sf0sga1bq7mx9yb-python3.14-swh-model-8.4.1 \
  /nix/store/ia3wcdr7pzrf49wvwfqqz2bj8fghwd8g-python3.13-swh-journal-2.0.0 \
  /nix/store/wa9skdsrfy2cw5ffsncrw523yrl1z1zn-python3.14-django-stubs-5.2.9-dist \
  /nix/store/inqfr830dv2lvb6wvcrdrw0ajgskjih7-python3.13-django-organizations-2.6.0 \
  /nix/store/gsn1s5ffyr2b2hxzc5w194d4kwnsyh6i-python3.14-types-pytz-2026.6.0.20261031 \
  /nix/store/4f1k12yrsvd4zp1psm42q27v0pvl4ydh-python3.13-swh-web-client-0.9.2 \
  /nix/store/x79iag05y7kil91qb3jx4s4rz5gnbvfc-python3.14-swh-model-8.4.1-dist \
  /nix/store/9xz97r9615l83gr6sy31ls6cycfjfcw9-python3.13-pyngo-2.5.0-dist \
  /nix/store/gx05wp5a0bymd5854xmibfh6ssc5i0wz-python3.14-swh-export-1.11.8 \
  /nix/store/f3albs0i0ym2gv34zn47hg4ibjky6ccv-python3.13-swh-web-client-0.9.2-dist \
  /nix/store/z5lywsji5r64k5k4zs2s8mdwnc9vjc66-python3.14-aioridwell-2025.09.0 \
  /nix/store/dlj3528fn8zbmsfypsgm4fzj6q1jhgqx-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/9aanyqsv35cfsmlq5n3c8zn6yzbkyv5j-python3.13-swh-model-8.4.1-dist \
  /nix/store/7p98lffj6vbsdjqxx5qij0sjp8w2dkqf-python3.14-simplisafe-python-2026.09.0-dist \
  /nix/store/8r2dc9vy8wsvm53frv6321b86779ir8h-python3.14-django-stubs-5.2.9 \
  /nix/store/5plp98vdj7g6vd2vn2nw4hv8lp9g0qql-python3.13-pydriller-2.12-dist \
  /nix/store/lcrjakf5x25p45f22r290vwg51aywnjm-python3.13-swh-objstorage-5.1.0-dist \
  /nix/store/kp4aaypbb84rmd8a0qpypfqq1xs90hi1-python3.14-swh-objstorage-5.1.0 \
  /nix/store/cjff1ni6rww2gcqiinx6bzr600gr1rsf-python3.13-swh-scheduler-3.3.2-dist \
  /nix/store/dj8011r12xanx9bf5f4wqrc7dhi6ggvn-python3.14-swh-journal-2.0.0-dist \
  /nix/store/hcq0x3d86whk8a4y3drh7habgqczvksq-python3.14-swh-scanner-0.8.3-dist \
  /nix/store/qd7i18fdl5mq0jwc9zmmca2nqvb869ia-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/m57pl5l5m5giacb9cdi9cmw5y579cz64-python3.13-swh-objstorage-5.1.0 \
  /nix/store/nwfwhi47ps94xw05pr5wd0qah2hq58zx-python3.14-pydriller-2.12-dist \
  /nix/store/67q87lwfxzv84bn7awjp876x7p8d3i9v-python3.14-pyngo-2.5.0 \
  /nix/store/5jzjk9xl1xm3c1phqqqwpalsi4qsmw7q-python3.14-swh-scheduler-3.3.2-dist \
  /nix/store/ljhl8rmw2v8h774hi2sp6bz3ivfdl8ma-python3.13-django-organizations-2.6.0-dist \
  /nix/store/9s4jjax40hakzp17z5aw4i80b00knsdz-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/1q01wc09m3bn31gpgx18chd4a7hprchn-python3.14-swh-export-1.11.8-dist \
  /nix/store/97xgwn5yvva8pzlij1n8drqb4bj03wf2-python3.13-aioridwell-2025.09.0-dist \
  /nix/store/ab7pj4j857h89rz64q9brisagm2jns6c-python3.14-swh-journal-2.0.0 \
  /nix/store/z6ssk8ilrprl9civd56lbvxni5kkmzg1-python3.14-types-pytz-2026.6.0.20261031-dist \
  /nix/store/mnpka2gvhsa7dfx31zh91sixiz66s6ry-python3.13-swh-model-8.4.1 \
  /nix/store/13nys410s8lx603hqj2937vl12z4zl98-python3.13-django-stubs-5.2.9-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- glitchtip

  :white_check_mark: 44 packages built:

- python313Packages.aioridwell
- python313Packages.django-autoslug
- python313Packages.django-modeltranslation
- python313Packages.django-organizations
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.pydriller
- python313Packages.pyngo
- python313Packages.simplisafe-python
- python313Packages.swh-core
- python313Packages.swh-auth
- python313Packages.swh-journal
- python313Packages.swh-model
- netboxPlugins.netbox-config-backup
- python313Packages.swh-objstorage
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
- python314Packages.djangorestframework-stubs
- python313Packages.swh-scanner
- python314Packages.swh-core
- python314Packages.swh-auth
- python314Packages.swh-model
- python314Packages.swh-journal
- python314Packages.swh-scanner
- python314Packages.swh-objstorage
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.types-pytz
- python314Packages.swh-scheduler
- python314Packages.swh-export
- swh
- tests.home-assistant-components.simplisafe
- tests.home-assistant-components.ridwell

---
### `aarch64-linux`

  :x: 1 package failed to build:

- glitchtip

  :white_check_mark: 44 packages built:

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
- python313Packages.swh-export
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-journal
- python313Packages.swh-scanner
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
- python313Packages.swh-scheduler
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
