From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chalice: 1.33.0 -> 1.34.0
Date: Fri, 30 Oct 2026 06:02:05 +0000
Message-ID: <580471.c6516150735@nixpkgs.nixlore.dev>
In-Reply-To: <580471@nixpkgs.nixlore.dev>
References: <580471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580471#issuecomment-6516150735
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580471`
Commit: [`ab011839a51d568974a7f0fad625166c8f085c97`](https://github.com/NixOS/nixpkgs/commit/ab011839a51d568974a7f0fad625166c8f085c97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab011839a51d568974a7f0fad625166c8f085c97..pull/580471/head))
Merge: [`c2044355bb14985c5be8cecc71481b4c591a32c5`](https://github.com/NixOS/nixpkgs/commit/c2044355bb14985c5be8cecc71481b4c591a32c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010687255/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f088qdq05z7jr5g2gxmvxs9hxxdh74h4-python3.13-chalice-1.34.0-dist \
  /nix/store/zzf1k27mbiwvxcj9wjmssc84p01sxjym-python3.13-slack-bolt-1.30.0-dist \
  /nix/store/8wmzr3yvzwdh2bbial3p12yxaxizh2sw-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/298gwmrrysq4iihm8g7n91drrdvn8ncw-python3.14-aioboto3-15.5.0 \
  /nix/store/qjilkhvwjfg2dlbgwm89xnhcm76wz17h-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/clkqxqjfvjvw1ccnv5811zd9k0fvqmy4-python3.13-karton-dashboard-1.7.0-dist \
  /nix/store/0iyqn0hilf0r99baklpxmybjqdb3g1pl-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/zvabmvshl01mw7kf2305mmic2kywdh8w-python3.14-karton-dashboard-1.7.0-dist \
  /nix/store/pwq57yw1y92f3m7cyn8jjqc9ll1jmdv1-python3.14-netbox-documents-0.8.5 \
  /nix/store/b1qgb5xdljvz53gx60ga66ygbyrymcy0-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/n83d92fa1hv0c14ragbdgva43ww0sj3i-python3.14-karton-mwdb-reporter-1.3.0 \
  /nix/store/6hkn2352mxxbqia8837kc8sgs2q3iw5b-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/gzqg4jinfrv8n6h020szd17rjb2775wz-python3.14-karton-dashboard-1.7.0 \
  /nix/store/6y4vyh0qig8vp9d1z3w8k7yw62v1jhdz-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/5jcv0yndrg90cvnhyipc2hm9gg1xbb4z-python3.13-karton-mwdb-reporter-1.3.0 \
  /nix/store/v08b7jn3w5632zhfbq6qnhbkgymv9kzd-python3.14-netbox-routing-0.5.0 \
  /nix/store/krg914bk6na5aza5crrwqchqh4rbp78k-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/mh9fr4jzhymqb5qmxlli9ghdba6h3b8d-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/x1crw723cdz4fr54d5nwrdb97ys351nl-python3.13-karton-autoit-ripper-1.2.0 \
  /nix/store/qabkz4sw8k95n7f9nq6yhicl3qkxvqsl-python3.14-karton-mwdb-reporter-1.3.0-dist \
  /nix/store/ajzfwxvk1fgbrc8id4y6vgaalmi4njk1-python3.13-karton-asciimagic-1.2.0-dist \
  /nix/store/5k3bqcz0m5zfa054f71m9jm3vdlsic61-python3.13-karton-config-extractor-2.3.2-dist \
  /nix/store/hsdszrjskxfl6zx0y2p2q6rn6nwzrwb4-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/1l3j62nv2p05drcv8z3b5y33v0zm64ks-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/ihk2d8p3iw0bi264c3b7f47rqdpn8354-python3.14-karton-autoit-ripper-1.2.0 \
  /nix/store/503f8dl8wyxnb2ms71b5hidc0n1cgn2w-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/3lb9b9qwq70d9l3hpcibf7y3107aifn3-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/fa8izb2qnihv69ybh627f48grb1mmabc-python3.13-snowflake-core-1.13.1-dist \
  /nix/store/a6637mlbfprmrd28jpq0s050m7lk52mb-python3.13-karton-core-5.9.1-dist \
  /nix/store/kfljqn8z6jpxzn2kwgvvh2i0fk36sd8m-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/vyixh0y2bmannqrif1xyyr6z6q9srgzz-python3.14-aiohttp-client-cache-0.15.0 \
  /nix/store/kil1zx4wrd86ydbsbck15fsx6fna5c4f-python3.14-netbox-inventory-2.7.1 \
  /nix/store/v301nyqizpwj3b52sfkgivb22lf2izc3-python3.14-netbox-security-1.6.9-dist \
  /nix/store/r45c4mqpgs2szs5ib2f8agkgg0i4sann-python3.14-karton-yaramatcher-1.3.0-dist \
  /nix/store/b96db6qxw4h27zpicjjxcdqiqfy2jjwd-python3.14-cross-web-0.7.0-dist \
  /nix/store/mw3zfpncqdq0sqkkqvbrp177c62vbph3-instawow-7.2.4 \
  /nix/store/239y5j1x5iv7nxwnmbzif20nkhjf6sl3-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/0ffisk7a6i5n5mnsjh3pc0vc9v2idv56-python3.14-netbox-wdm-0.3.0 \
  /nix/store/w48xcgc93bhs2sfn94h5ppvjhm42pflx-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/rqrkl0q6wirkdfxxia31n1mi67pw5cya-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/927p939bf43byfkrbzz4simzclx7gkla-python3.14-karton-autoit-ripper-1.2.0-dist \
  /nix/store/ala912h99ph8w985xhry0nxkkqfghryq-python3.14-netbox-bgp-0.20.2 \
  /nix/store/lxjl4s2yabiir66cw45bvf3wip3930k5-python3.14-karton-config-extractor-2.3.2-dist \
  /nix/store/j6dakczxqqqh4l6lrvy50rd7wkl6ymli-python3.13-snowflake-connector-python-4.3.0 \
  /nix/store/w5jhc9byky0ypfmmmwrxdi7gx1bcxqk3-python3.14-chalice-1.34.0-dist \
  /nix/store/p8xiwqhp8y5yhdz9ww2csanq9zkmj4yk-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/69wzkii5dgb82c75mp8s648zws1ms0nl-python3.14-netbox-facts-0.1.1 \
  /nix/store/ydry5v8vlxs7gaqvmijigfwvi0b8b0bd-python3.14-karton-classifier-2.2.0-dist \
  /nix/store/8l2w41i99x1ja1nx7wfkcafs6xcjp5f6-python3.13-snowflake-sqlalchemy-1.8.2-dist \
  /nix/store/yacazvh1dzj0y04pphra4gzdchac12vg-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/xl7fmnpisy027xhc6ank54a9qwnc3098-python3.13-snowflake-sqlalchemy-1.8.2 \
  /nix/store/495z4kdq5kl8nqaay1jpskw3j6j79z3n-python3.13-strawberry-graphql-django-0.86.5 \
  /nix/store/plb6i6f0m08swwm8kqlf2fkh3mqx9yyj-python3.13-strawberry-graphql-0.319.0-dist \
  /nix/store/pn97lrpvpyz5in55hgs1iw4gdjwj06cn-python3.14-slack-bolt-1.30.0 \
  /nix/store/gdg2xhgw2hnv59ac83gcbr6a8amrk9jq-python3.14-netbox-notices-1.3.0 \
  /nix/store/5pv1rd7cbybvvhplff9frbw1sps61n0g-python3.14-netbox-notices-1.3.0-dist \
  /nix/store/wf55q4bl1pzz3iv7dqlb3fscsd9vfblz-python3.14-karton-config-extractor-2.3.2 \
  /nix/store/6j09j2p5yzcnwyn0ggikqbka6kwi7bv0-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/108br49gm7qvn0vds2lm6j0r0sgsrhx5-python3.14-karton-core-5.9.1-dist \
  /nix/store/6phymwsjmx3ylsj46mvr76pn430xsx4l-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/6dx53zfylqikm331za1xa6icww4596xy-python3.13-karton-config-extractor-2.3.2 \
  /nix/store/73wydj7bpzixhk4q4145y99ycisl2ygh-python3.13-aiohttp-client-cache-0.15.0-dist \
  /nix/store/4l3anhbfw5238awc0yjx55cphiwmqjkx-python3.14-karton-asciimagic-1.2.0 \
  /nix/store/f6jwwgrs0017r554adcc1pj6dhaxd54d-python3.14-strawberry-graphql-0.319.0 \
  /nix/store/l7fri6shq1f2wxn7vggjqa9fx6y2nakv-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/7h8szdhdd1xz44w9aj1gimvms1n46v7v-python3.13-chalice-1.34.0 \
  /nix/store/0sjhbazsvns65yqwd4dfsp50ms9vj9ly-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/wwyyrqx4njhycmsxv329cn6da0ipn081-python3.13-karton-yaramatcher-1.3.0-dist \
  /nix/store/1m7kkxy1ki43p6gayfm4glhfs1aca4jw-python3.14-karton-classifier-2.2.0 \
  /nix/store/dqr5sgnddiap6xrvpr821izd1g7ia0jx-python3.13-karton-autoit-ripper-1.2.0-dist \
  /nix/store/yk33zsnfymrlajz693a5i2j4mrcqpyrc-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/k4adczmh6la3scrlzy6i2gx0i1yj2k7p-python3.14-netbox-secrets-3.1.2 \
  /nix/store/hl740zdp23pxyvdl4jc119x3fihrx364-python3.13-aioboto3-15.5.0-dist \
  /nix/store/3xszw8321l0z8xgaj22j2mg46l3ijzjp-python3.14-netbox-lists-4.0.4 \
  /nix/store/16g455zkkdfpj5y0p20855x55japxqlw-python3.13-karton-yaramatcher-1.3.0 \
  /nix/store/2zs1spb5zc7v0dz4zkv77jy2xs0ryg96-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/3rqg1vrfhyw63mk5y1p02pl1667m7f39-python3.13-aioboto3-15.5.0 \
  /nix/store/m85mpwbs7nxjpb0fnf1s67ajksbxb0q3-python3.13-aiohttp-client-cache-0.15.0 \
  /nix/store/svsq185gk8lfh09c8a3hr50cili3y9hh-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/jn5691n4zac57xdl3l8xyqhr5b62sbmg-python3.14-netbox-security-1.6.9 \
  /nix/store/0wni8cp1050q9mxlx3q6nnssnwr9kvwl-python3.14-strawberry-graphql-django-0.86.5-dist \
  /nix/store/1pwbj1ssw36rjfskil7zjz2v6bg7yyn2-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/24bxvwi29jflsifb5hy2a08qdgn5d0n0-python3.14-aioboto3-15.5.0-dist \
  /nix/store/pdr5lqv28d3sq7hxz5w5f7vvmahncsnc-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/zqjv77bhb850k2bwhg71rm9l6s2s8rv7-python3.13-karton-asciimagic-1.2.0 \
  /nix/store/khrx4zwx8423yxgmgfbvck25agsbv95l-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/i0n6ajszfn43k7qfjz2554p5rjzrs5y6-python3.13-strawberry-graphql-django-0.86.5-dist \
  /nix/store/3yc075df3pl4mpfgw6kp5j3bfxm9awi3-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/cbsdvv1fq0b2s4rx4jnw4yw2xv087035-python3.14-slack-bolt-1.30.0-dist \
  /nix/store/558v0a00n2isjn1pd273icx6ihw1ni1f-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/cxv1r56imhsmvsg8pyxsq1p9axqw9ba7-python3.13-karton-dashboard-1.7.0 \
  /nix/store/a9p6rnskp4ww7pgpvs2ripf8bgb28b0b-python3.14-netbox-sqids-0.3.0 \
  /nix/store/gf4s8jnd8vxz2yrfgz3xi13nhnbz1yq8-python3.14-netbox-fms-0.5.1 \
  /nix/store/6p785b35rx99y7kqqv2b3qyqizvwpjiy-python3.13-cross-web-0.7.0 \
  /nix/store/awnalnjrqbpc9cgch3qgnxn3jvgk4ab2-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/gdg4kf8qf12bh1nkxdp3rwf5m0hzwkyf-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/f9i8wbw0af7xzg02v24pxp492br1514v-python3.14-chalice-1.34.0 \
  /nix/store/vzr06pikwv4mgnx45m569bg2pqk0pwpc-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/8wb4pwqxng9y4iy2z1c02vfwmlqm9pa2-python3.13-karton-classifier-2.2.0-dist \
  /nix/store/aaxj1s5ya9csfn5mw4am52s5vsa6f65f-netbox-4.7.3 \
  /nix/store/2flc0bkhd629k0avp9j0xridssil13xa-instawow-7.2.4-dist \
  /nix/store/8ballic2qp5wappjz87p4v0vcc7xfxb3-python3.13-strawberry-graphql-0.319.0 \
  /nix/store/j4yb92hny5ahwman69v9xhgfb9k7s37l-python3.13-snowflake-core-1.13.1 \
  /nix/store/id6w3phmla0xybvbx6gymyqjpdq8d2km-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/sbiq9zxssy0f5zdbd7hjwp3f9h3ac5kf-python3.14-netbox-attachments-12.0.0 \
  /nix/store/nsdasa28qyai44m6sk2vrc8xi8qsk2bw-python3.13-karton-classifier-2.2.0 \
  /nix/store/mc11p4hmnh6ql2mhs0g81ph95h84l18f-python3.14-aiohttp-client-cache-0.15.0-dist \
  /nix/store/7x6mnnn75shsd2hlhplz1apjkkdf00s3-python3.13-snowflake-connector-python-4.3.0-dist \
  /nix/store/dxr7qb893fjywy7mcbdmpc2xkfa9lv8h-python3.14-karton-yaramatcher-1.3.0 \
  /nix/store/i9bfr555wcb2izdvgj8f5dhdq2cskbbm-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/yqbicgq9wlxrv79b6kd53pxhfdqnbx7k-python3.13-cross-web-0.7.0-dist \
  /nix/store/qi3az7id196r8dd3gjcb0cyvrq0wjbck-python3.14-cross-web-0.7.0 \
  /nix/store/rz46p1mak9yyv05z76vfmaspai4w0v8k-python3.14-karton-asciimagic-1.2.0-dist \
  /nix/store/6r4gc6qvnvyxij10vw2kc3wvzx2jqsbd-python3.14-netbox-contract-2.5.0 \
  /nix/store/k3nyxr6mzyjg4xnv75llnkcjldsydamx-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/dz804scfqgqy5hxwg61ih4wkdxcj0l4q-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/1gj0r3vs9fg1ip29l8r9w32qj8lsgmyw-python3.13-slack-bolt-1.30.0 \
  /nix/store/cl54wv2rlylhm9gcw4fzhicxcx82zy9h-python3.14-strawberry-graphql-django-0.86.5 \
  /nix/store/mk15yfcpkzqsvi6lhwhwwkbbwjyfbchh-python3.13-karton-mwdb-reporter-1.3.0-dist \
  /nix/store/3adz6pxx7nn707g6wq0pgcd86zcfj7kr-python3.14-strawberry-graphql-0.319.0-dist \
  /nix/store/rx8zx1pj555l85y3mn10x7m6k74y5xhb-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/xc8i0wmxpfhh0v4i203fnj48z1c6qpvf-python3.13-karton-core-5.9.1 \
  /nix/store/dr96xbnl8d94xy2ny0xrihvhd2j2an27-python3.14-karton-core-5.9.1 \
  /nix/store/qpdd4a4xmd1zyvpri747rwxjn94zsm8f-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/b80f6krz16w3xzsm1awwncd0vypp4glj-python3.14-netbox-lists-4.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gg3clajjmj8fw1ckagcxf1mfzh86kmym-python3.14-karton-config-extractor-2.3.2-dist \
  /nix/store/8fayw2shgniznm8b5hp5pq6jry4nca7z-python3.13-cross-web-0.7.0-dist \
  /nix/store/3lk1a9rfgxgrjns4kypjjgi98jd6jg1w-python3.13-snowflake-sqlalchemy-1.8.2-dist \
  /nix/store/r0nhz8crl5l82z936bzksakm7kifyzbc-python3.13-karton-config-extractor-2.3.2 \
  /nix/store/9c20i46j1bsf5c4b08hd1py0wynfx327-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/j40k00v83l9nybb4qh8sq8b91pfdbj67-python3.14-strawberry-graphql-0.319.0-dist \
  /nix/store/rx7zp96zbzzcl71q94hxga35m48ig7xq-python3.13-karton-classifier-2.2.0-dist \
  /nix/store/yw7llw16528zd79bbqrmnmv50hl074b9-python3.14-netbox-lists-4.0.4 \
  /nix/store/plcaf8aqayg5dywyz9ig5vd9g7jxh08y-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/hw9c8p22lyms7b3f026rxir48jj477i6-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/84m6bcfdz836nk42sw6gb58mfy7sl6kq-python3.13-strawberry-graphql-0.319.0 \
  /nix/store/vxcgzdsbpldi3rvrsgkhr7zqjymnwjc2-python3.14-netbox-routing-0.5.0 \
  /nix/store/s97k3y86ya1g9q1rnxrnnmqmlr2wy23d-python3.14-netbox-notices-1.3.0-dist \
  /nix/store/b7w556sghhynff269i9bdqglbzisjgqr-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/0bahwfh2axr2qk5l1q0pslvz4darjhz4-python3.13-snowflake-connector-python-4.3.0-dist \
  /nix/store/85igdgc06m9fw2ryd037fnmffbfzbqh9-python3.14-slack-bolt-1.30.0 \
  /nix/store/4082znnsp1pf9sfk24zd4y0x5sh8xf9b-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/by58crmhrbbxiq1dh1waa4fcwqi13cfg-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/zn4sr87hh6rn875v6znhnbv1kq2a6ws8-python3.14-aiohttp-client-cache-0.15.0-dist \
  /nix/store/m05hsh7rn6h82iw5mjwk8wdhxw4q3hkx-python3.13-karton-yaramatcher-1.3.0 \
  /nix/store/2vs9rfc50rvxc1g3vm1ljqfxxhhw79a0-python3.14-cross-web-0.7.0-dist \
  /nix/store/zk7pi01q3iygas7r1jmjcz3bkpzcihi0-python3.13-strawberry-graphql-0.319.0-dist \
  /nix/store/mcxlfyls7kab6jkzn5n9kjx1lw6si9mc-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/43544bxkn6k8m208l4jb8izsp4afr2nd-python3.14-karton-yaramatcher-1.3.0-dist \
  /nix/store/7fqhr8vnhviybrdfykz1v9j2rm7rf1g7-python3.13-karton-asciimagic-1.2.0-dist \
  /nix/store/x41wsd0sv6d3rzsxhrnf9qsl0i58cxal-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/vikvd9izi88fcx0dyqaah26jybxzxrdm-python3.14-karton-yaramatcher-1.3.0 \
  /nix/store/6m6skq3jxs7cabfgj7ilj0k5rd5fhlwi-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/nkwwdx8fxc9vhslv18v2k6p4j7ihhyx9-python3.14-slack-bolt-1.30.0-dist \
  /nix/store/5a4wk86bxs08rp4pcaw78h862zy6hr2r-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/98sfmpxkaiszr6kfcm51bwn4qnyinh1p-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/hhvhp14ibr6lnriz9imz1vn1wlfryzj0-python3.14-strawberry-graphql-django-0.86.5 \
  /nix/store/5x5nrn24n5rgihgabck67yq51064mqyh-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/znvs7jvgg9vzg0s6m7a0lgbvmmcjmpv9-python3.13-karton-core-5.9.1-dist \
  /nix/store/66229l1m8abmg92235a2y2k8wvq5i2jm-python3.14-karton-mwdb-reporter-1.3.0 \
  /nix/store/70ifhm0qiq5i9dl68hmmv5pifgz6rlb2-netbox-4.7.3 \
  /nix/store/63iqmp1rmw2arxpznrjnnv5j8gsrl3pi-python3.13-aioboto3-15.5.0 \
  /nix/store/97dxnzcgijwdrb6y4qyc8v87379kryyb-python3.13-strawberry-graphql-django-0.86.5-dist \
  /nix/store/2lkivmfbhlnh4y836zac80rd2lg0g6yp-python3.13-snowflake-core-1.13.1 \
  /nix/store/gfz1fvc7xwqj7r8cdq81li7vmqh5i8nh-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/gzm95nsiqgqzqddp1cvx0gdbfd5c3qr5-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/57v99ky7wpm3h8mnlwyxqmx3b085csj0-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/ahi6nc3c83xic240js16cq404n8cw44k-python3.13-karton-mwdb-reporter-1.3.0-dist \
  /nix/store/0az8xp3vc4m4xddxq45y4p7r2nii9w7r-python3.14-karton-classifier-2.2.0-dist \
  /nix/store/zwhxrjdsacpaz573d8hsr3n3fk60hn09-python3.14-karton-asciimagic-1.2.0 \
  /nix/store/0vh6rjqdrdx9833n3s507wya4sz670p8-python3.14-karton-core-5.9.1 \
  /nix/store/j11vbb001m8wnkkzvdjri4b22kdf3k82-python3.13-slack-bolt-1.30.0-dist \
  /nix/store/gr97nhzpk2jjx3qqsp3iqkkbniy8zy8y-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/gsbbfs8xblssd6axhp1wwcyf4rr65ak8-python3.14-netbox-sqids-0.3.0 \
  /nix/store/dmyyrxl1hpkqk30g401z04vywa6nh6ci-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/5vzqmgwq5laxhgflr2y5y3gnr9s9567q-python3.14-netbox-inventory-2.7.1 \
  /nix/store/2hwca0gf50i2h3h2iwad8mbvap71h5jf-python3.14-karton-asciimagic-1.2.0-dist \
  /nix/store/iz8jcbli5l9pv3a4h1xhi8l112w37x8a-python3.13-karton-mwdb-reporter-1.3.0 \
  /nix/store/iv1z8fcg3awxnx9vga1ckm3bj2q0h2a2-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/7ny2v12hvjdnzy4wc7mmag7kwql75zqb-python3.13-cross-web-0.7.0 \
  /nix/store/ncagc4a28xch9y9lal8qxg89r5jjhq1c-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/88iqcrc4jfpxmii6dl0x1y0fynynczrl-python3.13-karton-classifier-2.2.0 \
  /nix/store/hkqgj1jspa91acpm0iwqjhz3d274rscg-python3.14-karton-dashboard-1.7.0 \
  /nix/store/43a29lbccik0ysj1gyw2q4w4m5qrq7w9-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/d4vmp42afydl45gg9j0dnaq7r84f6gpx-python3.14-netbox-security-1.6.9-dist \
  /nix/store/94vc3i7cs6blxnd5q5dmp89rv0lgpjws-python3.14-netbox-fms-0.5.1 \
  /nix/store/q7k2h8bbpb2f9am8awnysw2wvq0m33bk-python3.14-netbox-documents-0.8.5 \
  /nix/store/ha18kz2pwgl9lwj6a6dv443g6xmrmnlq-python3.13-karton-core-5.9.1 \
  /nix/store/s6pcdyqbbmv5qyz5v5xqavm6jzzmclq3-python3.13-chalice-1.34.0 \
  /nix/store/sa09b5kwzz5fqw8672dyr12v0j7plig1-python3.13-karton-asciimagic-1.2.0 \
  /nix/store/ypg27vv881sj6misyi2vjvncqra26wmb-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/w77ljcb0r1iypjja8g309dym7d6qnlmg-python3.13-karton-dashboard-1.7.0 \
  /nix/store/2jjpmvlil4kf3jvklw2vjlnarh4g8axa-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/4m07gxsdc0hg85z7j2l9ksira73r174x-python3.14-karton-autoit-ripper-1.2.0-dist \
  /nix/store/lrwkqm13v9gfb3szl6xlaxj42rkzpv0g-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/v60w1ssymd02rrzq0l27wgqdjj43ysz3-python3.14-netbox-notices-1.3.0 \
  /nix/store/0fdc9agh8ak0ygp2mmp6gd8gj513gxgl-python3.13-slack-bolt-1.30.0 \
  /nix/store/d8frbd3nzgdkzay2mf6cwm826k4ndkpr-python3.14-netbox-wdm-0.3.0 \
  /nix/store/c1z5c7s9ak88qh8mvk2r68m8692rmi7w-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/h98xk2v49a9s8s7l9n05kh5a86h0zwwg-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/sfmbjgbk0nvqwgfp0ndwxr71yjyd7x4w-python3.13-snowflake-core-1.13.1-dist \
  /nix/store/0m2a8psna5c1amnsa4mmirfprw9wp8ji-python3.13-snowflake-connector-python-4.3.0 \
  /nix/store/8jlhwjvaii1jv091hynhmdbyc9y7fpmb-python3.13-karton-autoit-ripper-1.2.0 \
  /nix/store/r4gfr6j2kxn0pk3x9a7y7gaizlxg2rxf-python3.13-karton-dashboard-1.7.0-dist \
  /nix/store/l3frg8zg0piklkmqv6ddvg1m7jp3maqv-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/r4c509zg9wnfzizwrjkpfgji0dwhgrg1-python3.14-karton-core-5.9.1-dist \
  /nix/store/hqingk6v9sz5sfpnf1lqlmxxjmiqdh3q-python3.14-strawberry-graphql-django-0.86.5-dist \
  /nix/store/ljbyb0cwfs1fndhayl0qii27pyfnbayc-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/ncjwdddghpgsb8p65mfa7g977f3idn6l-python3.14-karton-classifier-2.2.0 \
  /nix/store/6d24627rj26p4mhfx1x93fg1g2k36lif-python3.14-aiohttp-client-cache-0.15.0 \
  /nix/store/lsnvnxdagf7wbvpgysskg7kdvi1j81qw-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/a653k56qf40lkclmhm0bdhmxsb8f2p0h-python3.14-netbox-facts-0.1.1 \
  /nix/store/r5sy8zal5maywy4ryy23drvcza5mzqza-python3.14-aioboto3-15.5.0 \
  /nix/store/0lvp6sxbkx70p8mczyi5qij9mi4i37fi-python3.14-karton-mwdb-reporter-1.3.0-dist \
  /nix/store/a7ridj4hzpw3vw278w47hn7fh7jp34qc-python3.14-karton-dashboard-1.7.0-dist \
  /nix/store/x5haqxrsccqbg95xw0mc5gj1m8yb1xjw-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/640nn5mmplxmc5gg18hwls8wm3xfgzrm-python3.14-netbox-contract-2.5.0 \
  /nix/store/xgn7iycb3s83y7bhw8c8cyxdvcqyjbhg-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/s3192h30anp7l2wq4my17mx89j7wpmwd-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/w6nzs3ykd66ih94sg19jn5x49yxazhpw-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/jh8d30np008hqx609mvyl58qbp1cqsnp-python3.14-netbox-secrets-3.1.2 \
  /nix/store/4ngnff0z4ipdfyparzckflcgqh7zgdyl-python3.13-aioboto3-15.5.0-dist \
  /nix/store/lsyggpxmx6q051l5zf93a0gq03rwg5y8-python3.13-aiohttp-client-cache-0.15.0-dist \
  /nix/store/pw3hr6snj7ch04v2wk6d9mr0sdczymfq-instawow-7.2.4-dist \
  /nix/store/9fif0gs3656ghlhjh83gbchha85nmxrp-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/sncc8n0xlkpmcf3qpbq3f3aj39zvn2dw-python3.13-snowflake-sqlalchemy-1.8.2 \
  /nix/store/8l1z6799vrfv2jpzrkyl0ryg09557w4m-python3.14-cross-web-0.7.0 \
  /nix/store/ccpkr6yyq63n80wl2bbhif0cxn0kgwkh-python3.14-aioboto3-15.5.0-dist \
  /nix/store/r9pkv6xg7arc1b9w1x2n6nykxhv3z2gg-python3.14-karton-config-extractor-2.3.2 \
  /nix/store/psbz9zx0v8dypgbflpr582r2gd1z00mq-python3.13-strawberry-graphql-django-0.86.5 \
  /nix/store/gb2rldzx0yys8ss7clm28w0idlk5gm9g-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/ylqlj0zd53iakjr62l7b1zx26pgkfq94-python3.14-netbox-security-1.6.9 \
  /nix/store/fpy0562i4d1a0xnyg9vpvs2gb1hiwa11-python3.14-netbox-bgp-0.20.2 \
  /nix/store/wkqfxkj07c0xh1a6hh87wrm13jyg0z0m-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/r989jacpadj0q25ildg88z9zic7lpvm8-python3.14-strawberry-graphql-0.319.0 \
  /nix/store/cai2dipq01xidkkw2lk0lb5md69141pk-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/9ijm10wa80yf081g9msw5sf7gi83pc92-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/h2kgn2zjbayxvqijc1b7h6wixb2dgsv5-python3.14-chalice-1.34.0 \
  /nix/store/8wajwygrqx4cvjvfs5s9mimkbcl0fqr1-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/kqm8ysknbnirbcmngi7sn6bgqyxgc863-python3.13-chalice-1.34.0-dist \
  /nix/store/mfq04n4mbd6qfgs8asyhz2a9apqbp4ap-python3.13-aiohttp-client-cache-0.15.0 \
  /nix/store/v1pp8lfqsrbxlvc57vffqgf5narlyp9m-python3.14-karton-autoit-ripper-1.2.0 \
  /nix/store/f0m12529jxhin9pw7k9xx0wgk4cx0l8s-python3.14-chalice-1.34.0-dist \
  /nix/store/4jg5m2rgaxqa0yqcvga79cw0a9cx14b2-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/7b4pdsj36nkg2ya8mba0jxx8izx16hxh-python3.14-netbox-attachments-12.0.0 \
  /nix/store/qi71rsvhm8h7lha33p5cpry12v1mwwlk-python3.13-karton-yaramatcher-1.3.0-dist \
  /nix/store/z7222pkakabsh8sihj7y31i7f3z86s67-python3.13-karton-autoit-ripper-1.2.0-dist \
  /nix/store/hqsvcj7a1khmi369dafv4g1g4wpzyvg6-instawow-7.2.4 \
  /nix/store/qgj4a86p90k8c2crbdnf61icz2n0nh6i-python3.13-karton-config-extractor-2.3.2-dist \
  /nix/store/yxqbb558lig6i6d19j6dnailclv18v73-python3.14-netbox-data-flows-1.6.0
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- pacu
- python313Packages.dbt-snowflake
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-sqlalchemy
- python314Packages.snowflake-core
- snowflake-cli

  :white_check_mark: 63 packages built:

- instawow
- netbox (netbox_4_7)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-documents
- python313Packages.chalice
- python313Packages.aioboto3
- python313Packages.aiohttp-client-cache
- python313Packages.karton-asciimagic
- python313Packages.karton-autoit-ripper
- python313Packages.karton-classifier
- python313Packages.karton-config-extractor
- python313Packages.karton-core
- python313Packages.cross-web
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-yaramatcher
- python313Packages.karton-dashboard
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-sqlalchemy
- python313Packages.snowflake-core
- python313Packages.strawberry-graphql
- python314Packages.aioboto3
- python314Packages.aiohttp-client-cache
- python314Packages.chalice
- python313Packages.strawberry-graphql-django
- python314Packages.karton-asciimagic
- python314Packages.karton-autoit-ripper
- python314Packages.cross-web
- python314Packages.karton-config-extractor
- python314Packages.karton-core
- python314Packages.karton-dashboard
- python314Packages.karton-mwdb-reporter
- python314Packages.karton-yaramatcher
- python314Packages.karton-classifier
- python313Packages.slack-bolt
- python314Packages.slack-bolt
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- pacu
- python313Packages.dbt-snowflake
- python314Packages.snowflake-core
- python314Packages.snowflake-sqlalchemy
- python314Packages.snowflake-connector-python
- snowflake-cli

  :white_check_mark: 63 packages built:

- instawow
- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-documents
- python313Packages.chalice
- python313Packages.aioboto3
- python313Packages.aiohttp-client-cache
- python313Packages.karton-asciimagic
- python313Packages.cross-web
- python313Packages.karton-autoit-ripper
- python313Packages.karton-config-extractor
- python313Packages.karton-core
- python313Packages.karton-classifier
- python313Packages.karton-dashboard
- python313Packages.karton-yaramatcher
- python313Packages.karton-mwdb-reporter
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-sqlalchemy
- python313Packages.snowflake-core
- python313Packages.strawberry-graphql
- python314Packages.aioboto3
- python314Packages.aiohttp-client-cache
- python314Packages.chalice
- python314Packages.cross-web
- python314Packages.karton-asciimagic
- python314Packages.karton-autoit-ripper
- python314Packages.karton-classifier
- python314Packages.karton-config-extractor
- python314Packages.karton-core
- python313Packages.strawberry-graphql-django
- python314Packages.karton-dashboard
- python314Packages.karton-yaramatcher
- python313Packages.slack-bolt
- python314Packages.karton-mwdb-reporter
- python314Packages.slack-bolt
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django

---
### `aarch64-darwin` (sandbox = true)

  :x: 38 packages failed to build:

- instawow
- pacu
- python313Packages.aioboto3
- python313Packages.aiohttp-client-cache
- python313Packages.chalice
- python313Packages.cross-web
- python313Packages.dbt-snowflake
- python313Packages.karton-asciimagic
- python313Packages.karton-autoit-ripper
- python313Packages.karton-classifier
- python313Packages.karton-config-extractor
- python313Packages.karton-core
- python313Packages.karton-dashboard
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-yaramatcher
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-core
- python313Packages.snowflake-sqlalchemy
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python314Packages.aioboto3
- python314Packages.aiohttp-client-cache
- python314Packages.chalice
- python314Packages.cross-web
- python314Packages.karton-asciimagic
- python314Packages.karton-autoit-ripper
- python314Packages.karton-classifier
- python314Packages.karton-config-extractor
- python314Packages.karton-core
- python314Packages.karton-dashboard
- python314Packages.karton-mwdb-reporter
- python314Packages.karton-yaramatcher
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-core
- python314Packages.snowflake-sqlalchemy
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django
- snowflake-cli
