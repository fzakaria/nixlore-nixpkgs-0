From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.url-normalize: 3.0.0 -> 3.0.1
Date: Thu, 22 Oct 2026 05:00:40 +0000
Message-ID: <566418.c6333122707@nixpkgs.nixlore.dev>
In-Reply-To: <566418@nixpkgs.nixlore.dev>
References: <566418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566418#issuecomment-6333122707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566418`
Commit: [`7ec29dbde7894b1ad94bc3a0144f5aee6d42cca1`](https://github.com/NixOS/nixpkgs/commit/7ec29dbde7894b1ad94bc3a0144f5aee6d42cca1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ec29dbde7894b1ad94bc3a0144f5aee6d42cca1..pull/566418/head))
Merge: [`4d9020fffd0f821749da74dee0b16be5c7c27c8f`](https://github.com/NixOS/nixpkgs/commit/4d9020fffd0f821749da74dee0b16be5c7c27c8f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39713920559/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jlx5mjhlk4rqvcg7g1y6pc7lrih94yb-python3.13-plover-last-translation-0.0.2 \
  /nix/store/niysi21inrcpik9bw2g17bac2791pgxi-python3.14-requests-cache-1.3.3-dist \
  /nix/store/m0ciib750vc1i3m3nc9cadjpfdf437v0-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/hc9h7wszx9marwv3yaxykdy5yh31cz9l-piston-cli-1.5.0 \
  /nix/store/31d1manwwvzz460xwi8p4659ns2znbdx-python3.14-beets-ytimport-1.13.0 \
  /nix/store/blsf93fizygygmwcrhpr4v7vpn3bx36z-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/bcprvqxx5naagqc8ll6lvhnw43nwa358-python3.13-e3-core-22.10.0-dist \
  /nix/store/l59bcddhyrpfri3jvzhfaa1gqiaqr15a-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/kflkibwn8zwibgkisqc12yvxvgyn8f5w-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/g53w1q1yn28ix5rsr7d4p29wzx6a2dn8-python3.13-beetcamp-0.24.3-dist \
  /nix/store/i1dsjgk4j8ajhrniz34ngk3fgr00raad-python3.14-beetcamp-0.24.3 \
  /nix/store/qzzql9z29n3ji9hbjncbbqf5r4h956sm-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/kqmywzsi31dqchw97q9g0g3s66f1mhjy-python3.13-intersphinx-registry-0.2705.27 \
  /nix/store/xvv3v51x0ndhhq1hmzbh7c2yz623bfka-python3.13-beets-2.14.1 \
  /nix/store/1p90514l40l6xygjxlhwl3jv5a9fkmhq-python3.13-sphinx-gallery-0.21.0 \
  /nix/store/0q0z43ck804qzgs4iida070qi1szldra-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/grzqhalnjwwxqb11daxq8nrijizjij7z-python3.13-beets-2.14.1 \
  /nix/store/p328jb4hmpc6k1n501a0cp3wj8qilv15-python3.13-plover-stitching-0.1.0 \
  /nix/store/w2fsfxs2pf5lysab9flhx8nwiam6rkwa-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/kz7v8237asn7sq4q9pzkayd3cblj523r-python3.13-tvdb-api-3.2.0-beta-dist \
  /nix/store/s5yb0ai5pnjs80vvw60jg290r5818x1y-python3.14-plover-last-translation-0.0.2 \
  /nix/store/fx1vbqdbpqxc9h30i0vx0rw47qwl0rdx-python3.14-beets-2.14.1-dist \
  /nix/store/x375s4bc4fy4x1q7w6mjnl96g6fmz71y-redlist-0-unstable-2026-01-30 \
  /nix/store/s8xvs4m4jxjqlbpyrcdr4bmrfbl2q6cp-python3.14-e3-core-22.10.0 \
  /nix/store/2z9d8bqcp44ii15k9vjbbia97kja7387-python3.14-plover-5.4.0-dist \
  /nix/store/bfrlfpr5g6ny10pma8ipr7rydmiqa4f3-homeassistant-test-huawei_lte-2026.10.2 \
  /nix/store/m6dql67y7rndfb1045avpvn6hd9hsba5-python3.13-beets-alternatives-0.14.5 \
  /nix/store/w4j4fl4v5i8hrai6azl35czrnsrzn75z-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/la8a217z9dax8b5a2js5dg8w2gnyyrwm-python3.14-beets-2.14.1 \
  /nix/store/bja31v6ln6canv89cy84livjjws8l5lh-python3.14-pysychonaut-0.6.0-dist \
  /nix/store/vxrmakwcp0861h5camwd3xglrjkfkb7i-radio-active-2.9.1 \
  /nix/store/80c1mivkzrc08n1sb5qqlbqi8aslyz43-python3.13-plover-5.4.0-dist \
  /nix/store/4j3rp5q9igv6j4cgz0f2ssnhdicy79z7-python3.13-requests-ratelimiter-0.10.0 \
  /nix/store/ziaawrhby0bgn1yi6l7fgw6s83fvz0az-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/5sacb2z0qmhmggr11sdifcwwyi5anfdv-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/d30ci4awch5rczqagj9p63gjkd7dh73p-python3.13-aiohttp-client-cache-0.15.0 \
  /nix/store/h3jqf18qqqi53fl87npgd2vl7g3phi17-python3.14-beets-audible-1.6.0 \
  /nix/store/nly1r742iz35c5aas8ijkrqndbps3m4r-python3.14-tvdb-api-3.2.0-beta-dist \
  /nix/store/1jbhwpi93daibakdi7gvk5x828vrn8l0-python3.13-url-normalize-3.0.1 \
  /nix/store/zii186hxl9v31r60pp0ysllg8790v2mf-python3.14-beets-2.14.1-dist \
  /nix/store/x404q0sr2n6kd6cwg1r9ypg1jywc91r4-python3.14-requests-ratelimiter-0.10.0-dist \
  /nix/store/hzkdvb9s0c3dp3hi8wcxj3kfxq11rc6a-python3.13-beets-audible-1.6.0 \
  /nix/store/3m86fs4qf3xjcqqnhgfqgsywh6lrk74v-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/966xqwwdfhxw8bbx04gj741ybm3750vj-python3.14-url-normalize-3.0.1-dist \
  /nix/store/34gb3ff5lvgw6xymhyd4rix4dyp80ry8-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/vshjvkm56gknx7l56sd0m62zg3dghvh2-python3.14-url-normalize-3.0.1 \
  /nix/store/mp160pfzd292c5ccmw7vpi5d988x88w4-python3.13-sphinx-gallery-0.21.0-dist \
  /nix/store/rfs4kvaml83cy2zvlv1j7x9m821dmad9-python3.13-e3-core-22.10.0 \
  /nix/store/sji6l5gdnbqmmyb1j4pajjc9470i47jx-python3.14-intersphinx-registry-0.2705.27-dist \
  /nix/store/3llhr6r3xf7ss5ijs8fy6djl18d6q9qw-python3.14-intersphinx-registry-0.2705.27 \
  /nix/store/49x3xgzbgdqsi7icqz8c9gnrzfn7n1bg-python3.13-beets-importreplace-0.3-dist \
  /nix/store/w0cxpr0dwr878l3bgnjmg9gmcplixp5s-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/s5apk32xiy7bqjq4m9ws5s7mq7ll9cfd-lasuite-drive-0.19.0-dist \
  /nix/store/c84v2p9h0s61k3rllsf9f547d429f0n4-cryptop-0.2.0 \
  /nix/store/ykav6hk2kwqyz8yxcm1zhlqp2qqvqpdx-python3.14-beets-audible-1.6.0-dist \
  /nix/store/gym557kp0hcp3srpn8pikhcih0bsszrs-python3.13-pysychonaut-0.6.0-dist \
  /nix/store/s2i1gipkca29wiprsn4yng1vrdi918km-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/ysvbc2r1i0860n5alid1lnr6yxswixc9-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/sl5vrpw4jria737zdci7b93zrxxmpcgz-radio-active-2.9.1-dist \
  /nix/store/ppi9mrfby5l7sj94yxqkg22kllqgfyhb-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/rxz1bj34hl990ahvgbz56mmm6abqv76d-python3.13-url-normalize-3.0.1-dist \
  /nix/store/wahyab6j689w2gs7s6608i2mhc9rbdz2-python3.14-e3-testsuite-27.2-dist \
  /nix/store/l6ivcj47wjyyl8c78lwz0f5y6scg7x85-faraday-agent-dispatcher-3.9.2-dist \
  /nix/store/nf7ysxlzyihshzxwwlaxhh8bq0w2v2mj-python3.13-requests-cache-1.3.3 \
  /nix/store/4hg751ylr8il5qfk0rn1d0ilb3hfcq7w-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/z8nshj8039sbks9w389mda8hjhafbmwp-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/ffww8fpn8l6980ydl0nby1sl5spid5cq-pyfa-2.69.2 \
  /nix/store/1jh2kx3f1h0hghwjv0apdbkifnf0cgf1-python3.13-beets-importreplace-0.3 \
  /nix/store/ig2h096vk1rgzy6a3ds5bjm7ym55l2s0-python3.14-plover-5.4.0 \
  /nix/store/qj9nj8y75yprw5va8vxs4dpd4dd5bww9-redlist-0-unstable-2026-01-30-dist \
  /nix/store/nyzylmqbp9yk2q0s0wk8pr066yf6ins0-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/m907kzprjj0d8vj28mm0xi22k2c1h1gc-python3.14-requests-cache-1.3.3 \
  /nix/store/n2cd3b60p3k0lr9vq43nqmfknp4j0fjp-python3.14-beets-2.14.1-dist \
  /nix/store/j7znzwax659lbzzx946yx4d05qwdh1rn-lasuite-drive-0.19.0 \
  /nix/store/b1z6j1q9nf4j5cq94mwk8774z7mqxnkw-shira-1.8.5 \
  /nix/store/7ds1z7qhypwsbvpkwxy21b380xv62cvc-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/3nkifdwmjr1psj8xmrsas9mzdj2srzlq-supergee-0-unstable-2023-11-21 \
  /nix/store/x4n82kbldfnvjva8z97s1s3d0g9b3sx8-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/x5z8ff3z827yp7ijx9n6z35jkp971v5c-python3.14-beets-importreplace-0.3-dist \
  /nix/store/vm65n46mkvxnpnh9s5dq57idsf9ihdy7-python3.14-beetcamp-0.24.3-dist \
  /nix/store/kppv6z9in10wjm8ggb12imr9qaghp8z6-python3.13-beets-ytimport-1.13.0 \
  /nix/store/gymhmb9wx0frl35ylba5k46jag13wabh-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/nxf2klcfnxg2l3ak4m7xj7nnwaifzkbi-python3.14-plover-5.4.0-dist \
  /nix/store/9ljz0kgzdp1nv4d49yf3p8sp2mbgl3z5-instawow-7.0.0.post1-dist \
  /nix/store/mz77lji8lhd94wa11d4x9x5ih102a52w-mnamer-2.6.0 \
  /nix/store/b1rzd4q5ysyxmh9k4nd99nz21pxfavsj-python3.13-e3-testsuite-27.2 \
  /nix/store/ran1zw87il94q8iddz4ys7ggx4zqisk8-python3.14-aiohttp-client-cache-0.15.0 \
  /nix/store/gfxy8hn66a1vsjppp6sd8y996wb4v8l1-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/1ravy51a16zcslhz99crs65n5ylnijmv-python3.13-requests-ratelimiter-0.10.0-dist \
  /nix/store/l8a44nm45m8yzgkvajkf9a8v4fqclyxl-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/0dy4cyxfla4azfb801cqrn9slgf7fvc4-python3.13-pysychonaut-0.6.0 \
  /nix/store/wckm85m5yxhwbx0f64fn9ng6q9xp4k0q-python3.13-tvdb-api-3.2.0-beta \
  /nix/store/1q0xi0g1x8y6jb52625pvp54bl1zrwqa-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/504y2z3369l83r7ywijrvxkr8gripl6x-piston-cli-1.5.0-dist \
  /nix/store/ymkvvsdch9y164vy1phx3rybn434hgix-python3.14-beets-importreplace-0.3 \
  /nix/store/iazv93hiip3s82428pz289xw7h0jll69-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/zvc3vr1rdczdivxs729dyyi43h2j79cj-python3.14-intersphinx-registry-0.2705.27 \
  /nix/store/46dfxwvm8n09qx99nz5lhg2kzpb12jz9-python3.14-beets-2.14.1-dist \
  /nix/store/zhjndihgfv8n907vj3cnwx1r2x3z0ykb-python3.14-tvdb-api-3.2.0-beta \
  /nix/store/m2ygyq8kkg1963lyavx8xpbah8c6rpzg-python3.13-plover-5.4.0 \
  /nix/store/0a5ghisvbivnn12rdyccavvy1g64a6ms-python3.13-beets-audible-1.6.0-dist \
  /nix/store/1iyjzwfafhwz8kpkq9ivzp82j0id9lw1-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/4abn1n9rkkvprg7ywxalxzjvsn1igbxy-python3.13-beetcamp-0.24.3 \
  /nix/store/n6vpzv0pmjbkw6jy4b1ls2ylg9hcpk7m-python3.13-requests-cache-1.3.3-dist \
  /nix/store/0g3wizf3h4dp5sk319jh44c27vpj79ns-python3.13-aiohttp-client-cache-0.15.0-dist \
  /nix/store/9jbsll4p3pxr0c2kvx5svycjy9km1dah-python3.14-beets-2.14.1 \
  /nix/store/4kpvzqs2fqc00zhmf1g8lyki0h49jr8k-homeassistant-test-zwave_me-2026.10.2 \
  /nix/store/li25gq08vf6xy3drmh68vk9aadgnvphq-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/27apb641543f3yfg79mi7gzwpx5l1gb3-python3.14-pysychonaut-0.6.0 \
  /nix/store/fzz8w2csa6ldff7vapid19nj0gip2b4j-python3.13-e3-testsuite-27.2-dist \
  /nix/store/hk7c6wm8cj3y2zimx5nrygwp679bfh94-cryptop-0.2.0-dist \
  /nix/store/0q15i4d1pzlxjrq55pycbiksfvaqrlvj-shira-1.8.5-dist \
  /nix/store/skf80n7bizs1ai0dzxb1xl4cbh7h17db-instawow-7.0.0.post1 \
  /nix/store/zi9zbk8h4jnifh11djp7xkw8srdl8c1n-python3.14-requests-ratelimiter-0.10.0 \
  /nix/store/63dbb5nsfxwp0kgkjz34d6xz1f3gsch0-python3.14-beets-2.14.1 \
  /nix/store/ggb5m0nc0q5yf5f88c2dyqqihmci51sg-python3.13-beets-2.14.1-dist \
  /nix/store/2aqqnbyzqxa7xnqil3cf6nzn292rs3qv-python3.13-intersphinx-registry-0.2705.27-dist \
  /nix/store/l94nb534aifanhz3cl0bwpn52z80khlr-python3.14-e3-testsuite-27.2 \
  /nix/store/5famp4awi08zizhk1amaf5scv3i41h4m-python3.14-intersphinx-registry-0.2705.27-dist \
  /nix/store/fivkd9rldx6j3jhnnbkvcly72rhv7gkx-python3.14-beets-alternatives-0.14.5 \
  /nix/store/pm6j33f8syn3mv3parw19dvfbmkmlvaq-python3.14-beets-2.14.1 \
  /nix/store/bj3hcd8b5jc8d3mjn39bksz63ri0j5k4-faraday-agent-dispatcher-3.9.2 \
  /nix/store/bybhjw239zcv5a7wns14z8xi68rib25d-python3.13-beets-2.14.1-dist \
  /nix/store/kgdd4xzvy4k3km3q3s0n30iyqndsaw51-python3.14-aiohttp-client-cache-0.15.0-dist \
  /nix/store/zn3cpngpm4b8rc4vidqwy3s7r8sc79n0-mnamer-2.6.0-dist \
  /nix/store/0v9cgsn2a3qp4ijbz3cw5c7imc7ccz0c-python3.14-plover-stitching-0.1.0 \
  /nix/store/1nnwsmjq5j915q6fbl6rzhjq4zfpxlv9-python3.14-plover-5.4.0 \
  /nix/store/rmf4nxyipm57h7dbw1gr414cg22d5llp-python3.14-e3-core-22.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hwqbv744aaxgwyyz6120sg0690fl5ydw-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/h09srwiv58c4dvqa925ch6g106v5nkp2-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/4c9if4iifgfcd6i9kjw0rgnff4iq9am3-python3.13-requests-ratelimiter-0.10.0 \
  /nix/store/9b2p9g8rfbmn4xjxwdy8vxhydxxbf4ga-python3.14-intersphinx-registry-0.2705.27-dist \
  /nix/store/1pmc22mvhlr3jhjphqycnzdagawmknjk-python3.13-intersphinx-registry-0.2705.27 \
  /nix/store/2rq6f3dq9ibna3fj91x14avxcsxs3dk2-python3.13-sphinx-gallery-0.21.0 \
  /nix/store/6q7gl8nyc832rmshqx290q3qrhscspnh-instawow-7.0.0.post1-dist \
  /nix/store/0sajc8lq9llfkdyrdxy1yw4a0kxhagca-python3.13-requests-ratelimiter-0.10.0-dist \
  /nix/store/0qgbsdmv32wdm1fkr5yxp7lwzclh5zhn-python3.14-tvdb-api-3.2.0-beta \
  /nix/store/vi6czh3zy5zkp8s0p3xrxva4rgcn9jra-faraday-agent-dispatcher-3.9.2-dist \
  /nix/store/sdm4phrk4fywq0n2lqyy2h91as2yhabs-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/b6llv6lbcfm31mhg3gggq8h5di2ydayx-python3.14-beets-2.14.1 \
  /nix/store/mi19hn111rkd9rr5rsdghfs1vfddyfhb-pyfa-2.69.2 \
  /nix/store/akf317rxgp6bhzcsyjcpyglz2307p7b8-python3.13-plover-5.4.0 \
  /nix/store/lhqgpim83ha29b8bb17s6hflf2rm4zbx-mnamer-2.6.0-dist \
  /nix/store/s42arjia5bf47vpjn4rf6d3xx05h686p-python3.13-sphinx-gallery-0.21.0-dist \
  /nix/store/zfwvcbm9rpwfy8axx0bj96qp1cqmrq0s-python3.14-e3-testsuite-27.2 \
  /nix/store/4ci7011l27k2787hyk1i3gj05fvby4ba-python3.14-e3-core-22.10.0-dist \
  /nix/store/0sxpsqskc0xjvvbgrw7jyb9hrrvzny4s-python3.14-beets-2.14.1-dist \
  /nix/store/8qg2k5i2dliis1fzfq1iadq6qvnyb1kz-python3.13-intersphinx-registry-0.2705.27-dist \
  /nix/store/655hdsz46jdj4csh7ay3y33fqi9pi0gl-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/7s7f6s8b20lrygnrszwz3c3mjc21z2ll-python3.14-e3-testsuite-27.2-dist \
  /nix/store/04ldx7rl6z0kq9y9vjg8r7w51glmaffs-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/7f1l24jd2ixmwp5h2rlh22sy5caf0cvi-python3.13-pysychonaut-0.6.0-dist \
  /nix/store/ai3fm926vsylr4gmn1cxwl72h42l7hhp-python3.13-plover-5.4.0-dist \
  /nix/store/pv2h13zh253pbk579lnlbsqxlddx4fmb-python3.13-beets-2.14.1 \
  /nix/store/937gh59jqljngcq0lwaz6c11274imj6d-redlist-0-unstable-2026-01-30 \
  /nix/store/y35f1a80bigcvb0cgf90lvg6dwn4ia96-shira-1.8.5 \
  /nix/store/yr02bbnamyy52s0cmhq5fxn7a6jnnbh9-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/rsv4x7s9lydk6ym54xfv7y3mv1yp2ar2-python3.13-tvdb-api-3.2.0-beta-dist \
  /nix/store/xr0jrp1i8yr8c88vgcckc1mr14g4if9f-python3.13-tvdb-api-3.2.0-beta \
  /nix/store/afacr3f9qch9d467h4cspy3sk894yxf6-python3.14-beets-2.14.1-dist \
  /nix/store/68q5kg9xxzfczjkni8vzwmdqklf4zvas-lasuite-drive-0.19.0-dist \
  /nix/store/6rz96mxi63ngppvkhg0yrhh272c2wv20-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/g1iwwhbqwl0lvgjqshfkiwqnhjavvnxr-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/hdxlnwyaj1w30zy5nsjd3i22j07fsa98-python3.13-beets-audible-1.6.0 \
  /nix/store/8xzpj60ybi1mgni3s7r4hxrbkk8c6qmk-mnamer-2.6.0 \
  /nix/store/d0bc1j5zfir6bh5kfikm2ynna3437d9v-python3.13-beetcamp-0.24.3-dist \
  /nix/store/m5ml7lf57xcv1q4zb1v08wblcqd95lgw-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/cp176nak7pqzsy8ay2n61ln0d8g39d9b-python3.14-plover-5.4.0-dist \
  /nix/store/ri1ncj6p14wga6139nq685dnxlj8fglq-python3.14-beetcamp-0.24.3-dist \
  /nix/store/35x239w5dq5l90lzfbw82kff1xfbdpj9-python3.14-beets-2.14.1-dist \
  /nix/store/bwg1s8xvg68jc1z4yvgr650a9zb10l7g-python3.14-beets-2.14.1 \
  /nix/store/lyl2i13y57rdjynqpnp92z54rmpi8vni-python3.14-requests-cache-1.3.3 \
  /nix/store/wgwk5qwfh4m9rivd7449rvq0sr4ilf3d-python3.14-requests-ratelimiter-0.10.0 \
  /nix/store/0ld5kzpj5r58qv27rrcs4bi1f49vk37s-radio-active-2.9.1 \
  /nix/store/py1kgvaq2khpmzybkgk8q64djh5r98dp-redlist-0-unstable-2026-01-30-dist \
  /nix/store/a82lavs2zk3aik17n14imcyqyc4njfwd-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/a3hvsxg42ylvgj9h35wdyzm22qibf215-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/24f68nh4lccsn1qyv4ygxychf9xa1x3j-lasuite-drive-0.19.0 \
  /nix/store/yy6v0cpx0a984pqwn3bhxdxig38kysrg-instawow-7.0.0.post1 \
  /nix/store/mp8hd05dl6g24si5zicn84wxcfg43lx3-python3.14-intersphinx-registry-0.2705.27-dist \
  /nix/store/3frkjicclnxn7q1sm527b90cjbxn5w6s-python3.13-url-normalize-3.0.1 \
  /nix/store/6r598nmq7ls2ylqc3rwzwwikgl6nrhhx-python3.14-beets-2.14.1 \
  /nix/store/6q9xvr0fjsikq8hqpa0rna7yfryz6qih-python3.13-e3-testsuite-27.2-dist \
  /nix/store/xflb5a18a97nv9mi97msj78s9qb7grz3-python3.14-aiohttp-client-cache-0.15.0-dist \
  /nix/store/bqqy91nzghsq9879qs81wac6i2r735xf-python3.14-plover-5.4.0 \
  /nix/store/w435h2vfzdxqf23i1rmm3a31q7ymig7q-python3.14-e3-core-22.10.0 \
  /nix/store/zjkgh2jicpii8ldjsay283yfl1rrhab3-python3.14-beets-2.14.1 \
  /nix/store/0xjz90bfkhfgyzbwkz58g3ksyw1pbfqg-piston-cli-1.5.0-dist \
  /nix/store/yzl91gy2ql6s4c5cimvfa5iqiqd6msvw-python3.13-e3-testsuite-27.2 \
  /nix/store/d6yp8k87zqrdk2v76rix6aan1salhh2y-python3.13-beets-importreplace-0.3-dist \
  /nix/store/id8s318nwhk24i2nwzbc0n3d7cklcp04-python3.13-e3-core-22.10.0-dist \
  /nix/store/h21rirj0l0wwr04kxlhfxwv3hfk63f81-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/cb54k46rz21g6k2gsfvs5j42nncd2w81-python3.14-plover-5.4.0-dist \
  /nix/store/kf01899nbfzxgilz74b9k7g0x2mzn3yx-piston-cli-1.5.0 \
  /nix/store/ajs8alz2jjzbs3p19g24pwa0cgm8vnyx-python3.13-beets-importreplace-0.3 \
  /nix/store/k9bhyhma1abd0f9ap4p4f223k1s4yh6l-shira-1.8.5-dist \
  /nix/store/p0ncjxxcgs0ha1cdvbcv0ysrqcz6xd6f-python3.14-plover-stitching-0.1.0 \
  /nix/store/mp3xil8589n4c1jdgy8d5p70ng87iiq4-homeassistant-test-zwave_me-2026.10.2 \
  /nix/store/igds4y9ckpxi7mypd7m0sxw61cv3ajk7-python3.14-beetcamp-0.24.3 \
  /nix/store/0zyi00ialwyzlcy72vd0jhrxgzn9d5dj-python3.13-aiohttp-client-cache-0.15.0-dist \
  /nix/store/9b7hp3hhphf4ll9pij94sfwflc2nyrsc-python3.13-pysychonaut-0.6.0 \
  /nix/store/mdlb5c8pv70jwalwicfas8yi9nm52ffa-python3.13-requests-cache-1.3.3 \
  /nix/store/wngfqk6skr21k3wpnf0q6ncp6ljnzqpi-python3.14-beets-audible-1.6.0-dist \
  /nix/store/783fcbd0ll2z1814mbhyxh456hx3qa01-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/6n930xjd8mar4qbrfp5bs0hjhzvgkp8l-python3.13-beets-2.14.1-dist \
  /nix/store/zca7fiwz9df2763fj45ppkacdny7a9b9-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/p9ra5gnkbgpqk6283gr5sdik0bpvwdpc-python3.14-url-normalize-3.0.1-dist \
  /nix/store/mw1c2g1a1hcb8p96ip7sm58d5yxfb82f-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/y2aia1lp37xnj2bilcb3gs2fi57f6wh8-python3.14-tvdb-api-3.2.0-beta-dist \
  /nix/store/4mbcw7vsvjc89dzrvp08cqc5p4vqhxvc-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/1avkchx8inh375660vnadyjij05l8qlb-faraday-agent-dispatcher-3.9.2 \
  /nix/store/9qvipaprh9iw2ydwkhs0sm3f0aip57wh-python3.14-plover-5.4.0 \
  /nix/store/2560dlgxk590bvl4qyrai938ijhg0hsd-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/ns8bm27y6hpjrg4v9h1gzxzkr4ilqd9r-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/smkwyshhlb3ydm2k8zq15kd3rnns0a9b-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/xmf1hygpb5vyhvna94y42m3gm5w6v42g-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/aspvmir13bc2j89rqwcyskmldrmvnmxh-python3.14-intersphinx-registry-0.2705.27 \
  /nix/store/c291hcm0mc51v6lg2yrg2m5m8r7wvh1a-python3.13-e3-core-22.10.0 \
  /nix/store/6wkxw1zm7jxrhilsqmkcjnrklyv08q9s-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/8lzirw08x3jmmcqqyhv4wfp29inafjr6-python3.13-beets-audible-1.6.0-dist \
  /nix/store/3snvqxxha34p82n4d38h8xwm7dc0fa36-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/rabp988zh30i75jky9ag7vqcjs8j558h-python3.14-pysychonaut-0.6.0-dist \
  /nix/store/y2k6aapa40d74zqhac07gwiyj6mw7wxi-python3.14-beets-2.14.1-dist \
  /nix/store/ax4qi7ns2rmlviz9jl9h4nyza8r63vjg-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/qd4fa1bx0xgd1caalr8xnpgf8qwwrr5x-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/0hxvd88v6kc4dfzcawg76fhnmglpmilj-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/dg63z48pqra0zrx3142y83gg991kd9bc-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/sw9qvw9fpfkmds5rrzwb3hvmc0ssmb2m-supergee-0-unstable-2023-11-21 \
  /nix/store/sd7z70cxll03p5x0myv7wd1rcw329sz7-python3.14-plover-last-translation-0.0.2 \
  /nix/store/4c527w7v2dc56k75zn1bxwdyc9s78xfr-python3.14-aiohttp-client-cache-0.15.0 \
  /nix/store/ha9jvm84l507gydkyc0ii5qp1aagpqbg-python3.14-beets-importreplace-0.3-dist \
  /nix/store/w39906gkpsfp3gwg6wlj0662jh0766mb-python3.13-beets-alternatives-0.14.5 \
  /nix/store/vfy61x8liwkpq5zvppjdn1jkwr4vznzi-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/xn9sxq96cpr1nyc673as041kmlrb10wd-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/3pjf59hb8cql3gpdwypfx6pr9zshwmrw-python3.13-requests-cache-1.3.3-dist \
  /nix/store/wv2b91zh6kk6lhr7kzjdpz7vkw7kq8gs-python3.14-intersphinx-registry-0.2705.27 \
  /nix/store/drcdjnl20xajn3xbnyhrq6gsklr35aqj-python3.14-beets-alternatives-0.14.5 \
  /nix/store/wkhs4yfgn2yi45bwl4mnbsh9gvk2z9xh-python3.14-url-normalize-3.0.1 \
  /nix/store/k72c0gwz2r49ayhss95b33vgla9s9v43-python3.13-plover-last-translation-0.0.2 \
  /nix/store/hg3kyj6lzlzgv1ilbngaja576rva653d-cryptop-0.2.0 \
  /nix/store/1dzbdp9vwwn9adslm8ky148h81r93lg4-homeassistant-test-huawei_lte-2026.10.2 \
  /nix/store/g1b77jy5lnrcnl7khk15xqc95j6qrga9-python3.13-url-normalize-3.0.1-dist \
  /nix/store/q3rgppw6m19aa2m3j055x0sacc0yab1z-python3.13-beetcamp-0.24.3 \
  /nix/store/dfhr10pvg8jr365ar8mnv23i8n0pvlbl-radio-active-2.9.1-dist \
  /nix/store/kri1naj6g23lvmbag2qz7dzwaiql99ah-python3.13-beets-2.14.1 \
  /nix/store/3jdd2xms127wg1wznxi5lj2mv56195ja-python3.13-beets-ytimport-1.13.0 \
  /nix/store/84icr49y06d8p8znfi6ygbi08nzq4819-python3.14-beets-importreplace-0.3 \
  /nix/store/cm7iipx2j8xv6p9qnf3bvf8wikjz1mkm-python3.14-requests-cache-1.3.3-dist \
  /nix/store/7nmv6dk5mqbphb9rm970a2sj4qcxlpia-python3.13-plover-stitching-0.1.0 \
  /nix/store/288rzj0dgvflzykx118wgyyq6sfvlfch-python3.14-pysychonaut-0.6.0 \
  /nix/store/fw3fwr8cmjwhkiml9yw00yz6ik70y47k-python3.13-beets-2.14.1-dist \
  /nix/store/g797bny8a9llbkkhmkykxmikhxnhxhcm-python3.14-requests-ratelimiter-0.10.0-dist \
  /nix/store/wb7xz4nqwijinprdfp46msvf4m07fkwg-python3.14-beets-ytimport-1.13.0 \
  /nix/store/9sj1j7gbdq1gk2gwp6vmz1lnznwdaa3k-python3.13-aiohttp-client-cache-0.15.0 \
  /nix/store/6v1b0pdga35km6nkxig4wvhxwnqkm0w2-python3.14-beets-audible-1.6.0 \
  /nix/store/wfj7y5w0zyjcybgcqh0dafijjmslgj9b-cryptop-0.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xz5cnhi1p1r6kw6sf03yr6kfqsfcdsg8-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/vxxdpxlppa250w5g6sgjsd7zk2ydyz3h-python3.13-beets-ytimport-1.13.0 \
  /nix/store/bikmnzy4iz39v2mprlzw9wh8psgm5g24-python3.13-beets-2.14.1-dist \
  /nix/store/748cjl2my6im8r6mpi5lwggj564c87hz-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/m72hfgm03bkk4372xyrl5k2w88sbndxy-cryptop-0.2.0 \
  /nix/store/jyk3pfkh1xmrjwwcsr6x232lyylx4rbs-python3.13-plover-5.4.0 \
  /nix/store/nngb02dylv9xvkipad2pgyflngswd0y2-python3.13-sphinx-gallery-0.21.0-dist \
  /nix/store/dhywcs14d2s1d3n7jhzhx9idxjnqrcd8-python3.14-intersphinx-registry-0.2705.27 \
  /nix/store/5n6zjz3y3lzbmlfdayvdxlq4xb6khq65-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/33dqf76gi699pyq4sr199r924mh4r74p-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/drf29p40jr4b3ganglza96ypmgmc2mgl-instawow-7.0.0.post1 \
  /nix/store/zfmff1lf77sjcv4395kzm4d5350bwvw8-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/4flr50axnyxdp2fv2nhvwy69r6x2kj5y-piston-cli-1.5.0-dist \
  /nix/store/0qhdamh9c2liqv35rh4ds8hnfvkqwg0p-python3.14-intersphinx-registry-0.2705.27-dist \
  /nix/store/1vr0bs1cp6iw8bqc2cyl7j7p15zv9302-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/q8dh0b5mg47ap183d02kyyw8n697kphx-python3.14-plover-5.4.0 \
  /nix/store/m0hi7rfy4hbib12jd9y5q9i34jpgy4j0-python3.13-tvdb-api-3.2.0-beta \
  /nix/store/h4in98xipqxwacq533ff3fvz0gc9rmjf-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/qkiv3dc6skjhcyjpbck1d7qhqj1zs23l-instawow-7.0.0.post1-dist \
  /nix/store/zkfi65xskbg2wwb923szm6hlv5wl3k20-python3.13-beets-audible-1.6.0-dist \
  /nix/store/ka2si0rjiv81frvwswj7mbmiw4g35m2m-python3.14-intersphinx-registry-0.2705.27 \
  /nix/store/q8lz4kfc7vxc7zlwhyy54cghil1sj4fd-python3.13-beets-audible-1.6.0 \
  /nix/store/arj650xhljw09c97hq39nv57vy3p603k-shira-1.8.5-dist \
  /nix/store/2nssll6qg72pc1fadaz5a7156h8vd56g-python3.14-tvdb-api-3.2.0-beta-dist \
  /nix/store/k5kknvb2rrqbs3lhy82qackfkm2bkda8-python3.13-tvdb-api-3.2.0-beta-dist \
  /nix/store/4qb5qsw6w65c2gdhdy435p22ci111zfn-python3.13-beets-importreplace-0.3-dist \
  /nix/store/wmn0z8lf53g9vwz7fsxf248h5hh6z778-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/y060m23yaczf0ikf451amjiswmlp9h9p-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/80wmaa8nghzmnmd78gzrc0qka0jcirwq-mnamer-2.6.0 \
  /nix/store/v7j8wivqv5wgxf7365djn8pf5j1vbwj7-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/k8vcfab4sbfgqpv128wwkswjp8m0s86a-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/g2bwf83wrb4svpdk3v1dci0hdnrrssa4-python3.13-beets-2.14.1-dist \
  /nix/store/vk079n6k3wmijx0b5qll4s8f5245mrw1-python3.14-intersphinx-registry-0.2705.27-dist \
  /nix/store/nbpp10d43k7qya8qs19c26026x6gj524-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/fc7v7jwcmj1lxj4s31ic8ra99msmqg4q-python3.14-aiohttp-client-cache-0.15.0 \
  /nix/store/migc99kaa757k5cc7wkcq3ch8ig2aqqx-python3.13-beetcamp-0.24.3-dist \
  /nix/store/169vd694dng0097wnd5ysdm7vs2wbd1c-mnamer-2.6.0-dist \
  /nix/store/27prm9l299z0mlrf8kmlk6jamgjmzkcp-python3.13-requests-cache-1.3.3-dist \
  /nix/store/kiwbhyxb6lw9s703frgszm5bb1pi4qqw-python3.14-plover-5.4.0 \
  /nix/store/ainzppfmwlgil6gvmc4hvs9nrhylx6jm-cryptop-0.2.0-dist \
  /nix/store/fdn0p6xxlasacx5xz6anxn80lslqznbf-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/afyf23746hvl36fbjlixnwv91rlf5gzm-python3.14-tvdb-api-3.2.0-beta \
  /nix/store/kkcqnqsj767hcg0nafmdhwmnfmnp7p40-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/f6kv9vwjs3940kyf9csaknsy0671yb10-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/aqgs5vcfgrzpk37rvj2a902d2rlr5j5w-python3.14-requests-cache-1.3.3 \
  /nix/store/mk03bi70vgr2vhr6fxqrasx7wq7nw4m6-python3.13-requests-ratelimiter-0.10.0-dist \
  /nix/store/24bmrs4vj323i20sn7l54k17qr0gry9z-python3.13-sphinx-gallery-0.21.0 \
  /nix/store/l3hf3mmwr7mb9l79bki6jq5c0kszglw4-python3.13-requests-cache-1.3.3 \
  /nix/store/2qba7l1kcdp8vvbc761xk4ar6wyc5sgw-python3.14-sphinx-gallery-0.21.0 \
  /nix/store/vgrmn2bdv677akbqqcdlhq0j8xkw2n96-radio-active-2.9.1-dist \
  /nix/store/wjawlcpngzwklp741f7j2dazpnx2gyh1-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/395rr56b9k1d60nd47q7c7qy220f5ddi-python3.13-plover-last-translation-0.0.2 \
  /nix/store/90d5l93fk6444xcfnikkd9cqyvpszc4l-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/cgzj7ljppmnzaynr63jxk48kxfanayh0-radio-active-2.9.1 \
  /nix/store/xfg6qafgrn36bmf7sl60ychk5vflrh6v-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/yc7gf76x9blyazmq080798f88vhjpkfn-python3.14-aiohttp-client-cache-0.15.0-dist \
  /nix/store/bai2mx679hvi0cd75n0hz33r68zd79r0-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/mz7f5v1iph8pyiwk7wxwjnsxnch4lmkn-python3.14-pysychonaut-0.6.0-dist \
  /nix/store/r39h1b6a20862nl4ll2l7a93l2z7j14d-shira-1.8.5 \
  /nix/store/h9lqk0hs2l3cfnainf30y3cirms3z2zx-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/3b2nx2f0p3j7qqabz2yh273h84hf2rj5-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/l3vzh0lbnwcvql84zwn9bbiy3y2c65vh-python3.13-pysychonaut-0.6.0 \
  /nix/store/433326dqwjwavcz8kqvh739g3sskhyn2-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/wwqp41v0qbfkgqwajnbhyr0k63yym6xd-python3.13-requests-ratelimiter-0.10.0 \
  /nix/store/hwlcc2vxch3j5f1iryxf8p0s6i1mj79n-python3.14-plover-stitching-0.1.0 \
  /nix/store/sqydvq3pw5r40ma68zr1mvb117bahasd-python3.14-plover-5.4.0-dist \
  /nix/store/b4zs76jsfvi9ycgzk5r5wrfysdab5dmn-python3.13-url-normalize-3.0.1 \
  /nix/store/jn3d82qp11f84779jgbxij0q8hv86gnx-python3.14-url-normalize-3.0.1 \
  /nix/store/zcn3ydfsf5fapi4ijd3pj5n6nqbl8w7a-python3.13-url-normalize-3.0.1-dist \
  /nix/store/12nj9ziy5r6kv12cnc2fyp3p19b1q2sq-python3.13-intersphinx-registry-0.2705.27 \
  /nix/store/kw0b7id8gnpw61q6r48yn9w25aajzn7l-python3.13-plover-5.4.0-dist \
  /nix/store/r9s29frhbb3cfyisafg08ghx53xn6ci2-python3.13-beetcamp-0.24.3 \
  /nix/store/jjv8vjk0x3lxl4nlj4glmafb9c01lab7-python3.14-pysychonaut-0.6.0 \
  /nix/store/v190f106qd3njvjf7d21yw0fpidcq715-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/c8p4zamvc13h512lmxcnkkqchvk0cj9q-python3.13-intersphinx-registry-0.2705.27-dist \
  /nix/store/rjybvddq9idw943391cpzawiy8fsi09r-python3.13-beets-alternatives-0.14.5 \
  /nix/store/hlgq8zfgd2ln2cnab4a8lj0c9pzqp094-python3.14-requests-cache-1.3.3-dist \
  /nix/store/k5q0ws6j10r8ikj4snhjnk7w7h02n0vs-python3.14-plover-last-translation-0.0.2 \
  /nix/store/h7wmdw9qhzlwmbilna0wq9jjv5ii3mm2-python3.13-beets-importreplace-0.3 \
  /nix/store/aw3vlsrddzwc94i5d5s7wmzzklzmgjrc-python3.13-beets-2.14.1 \
  /nix/store/x4qc0l9zy50f3rkhi90xvng63z0pbvag-python3.13-plover-stitching-0.1.0 \
  /nix/store/22xc8z46wgjdp37ka8c4kp1x6r1nzdg4-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/bzivlkcqs9vqr9d1wdih8zynpbs5qmgj-python3.14-url-normalize-3.0.1-dist \
  /nix/store/psvh14cn5qfs4k2a9qa9d4hqr6h9dd68-python3.13-beets-2.14.1 \
  /nix/store/frvn437kghbgbbb8jbpjlp2n4211dcvs-piston-cli-1.5.0 \
  /nix/store/241df67mjq9v0zpndbsbn82fn9gn5yy1-python3.14-sphinx-gallery-0.21.0-dist \
  /nix/store/fk6x908vawbyf2af82alvphl47h3fbsp-python3.13-pysychonaut-0.6.0-dist \
  /nix/store/drnh6zjx1dbzr3l28mjxf0f0bf4yc9gn-python3.14-plover-5.4.0-dist
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- conkeyscan
- open-web-calendar
- python313Packages.plover-combo
- python314Packages.plover-combo
- sbomnix
- tests.home-assistant-components.syncthru
- tvnamer

  :white_check_mark: 66 packages built:

- cryptop
- faraday-agent-dispatcher
- instawow
- intersphinx-registry
- beets-minimal
- mnamer
- piston-cli
- lasuite-drive
- beets
- plover (plover_5)
- pyfa
- python313Packages.aiohttp-client-cache
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets
- python313Packages.beets-ytimport
- python313Packages.beetcamp
- python313Packages.intersphinx-registry
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.e3-core
- python313Packages.e3-testsuite
- python313Packages.plover-dict-commands
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.pysychonaut
- python313Packages.requests-cache
- python313Packages.requests-ratelimiter
- python313Packages.plover-last-translation
- python313Packages.tvdb-api
- python313Packages.url-normalize
- python313Packages.plover-lapwing-aio
- python314Packages.aiohttp-client-cache
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.e3-core
- python314Packages.e3-testsuite
- python314Packages.intersphinx-registry
- python314Packages.beetcamp
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-dict-commands
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.plover-lapwing-aio
- python314Packages.requests-cache
- python314Packages.requests-ratelimiter
- python314Packages.pysychonaut
- python314Packages.tvdb-api
- python314Packages.url-normalize
- radio-active
- redlist
- shira
- python313Packages.sphinx-gallery
- sphinx-gallery
- python314Packages.sphinx-gallery
- supergee
- tests.home-assistant-components.zwave_me
- tests.home-assistant-components.huawei_lte

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- conkeyscan
- open-web-calendar
- python313Packages.plover-combo
- python314Packages.plover-combo
- sbomnix
- tests.home-assistant-components.syncthru
- tvnamer

  :white_check_mark: 66 packages built:

- cryptop
- faraday-agent-dispatcher
- instawow
- intersphinx-registry
- beets-minimal
- mnamer
- piston-cli
- plover (plover_5)
- pyfa
- lasuite-drive
- beets
- python313Packages.aiohttp-client-cache
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets
- python313Packages.e3-core
- python313Packages.e3-testsuite
- python313Packages.intersphinx-registry
- python313Packages.beets-ytimport
- python313Packages.beetcamp
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-dict-commands
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.requests-cache
- python313Packages.requests-ratelimiter
- python313Packages.pysychonaut
- python313Packages.url-normalize
- python314Packages.aiohttp-client-cache
- python313Packages.tvdb-api
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.e3-core
- python314Packages.e3-testsuite
- python314Packages.intersphinx-registry
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.pysychonaut
- python314Packages.requests-cache
- python314Packages.requests-ratelimiter
- python314Packages.beetcamp
- python314Packages.tvdb-api
- python314Packages.url-normalize
- radio-active
- redlist
- python313Packages.sphinx-gallery
- shira
- supergee
- python314Packages.sphinx-gallery
- sphinx-gallery
- tests.home-assistant-components.huawei_lte
- tests.home-assistant-components.zwave_me

---
### `aarch64-darwin` (sandbox = true)

  :x: 18 packages failed to build:

- beets
- beets-minimal
- conkeyscan
- faraday-agent-dispatcher
- python313Packages.aiohttp-client-cache
- python313Packages.plover-combo
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.plover-combo
- python314Packages.requests-ratelimiter
- redlist
- sbomnix
- tvnamer

  :white_check_mark: 44 packages built:

- cryptop
- instawow
- intersphinx-registry
- mnamer
- piston-cli
- plover (plover_5)
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.intersphinx-registry
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-dict-commands
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.pysychonaut
- python313Packages.requests-cache
- python313Packages.requests-ratelimiter
- python313Packages.sphinx-gallery
- python313Packages.tvdb-api
- python313Packages.url-normalize
- python314Packages.aiohttp-client-cache
- python314Packages.intersphinx-registry
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.pysychonaut
- python314Packages.requests-cache
- python314Packages.sphinx-gallery
- python314Packages.tvdb-api
- python314Packages.url-normalize
- radio-active
- shira
- sphinx-gallery
