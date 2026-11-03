From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yangson: 1.7.8 -> 1.7.9
Date: Tue, 03 Nov 2026 10:37:06 +0000
Message-ID: <581287.c6601361261@nixpkgs.nixlore.dev>
In-Reply-To: <581287@nixpkgs.nixlore.dev>
References: <581287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581287#issuecomment-6601361261
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581287`
Commit: [`5a2add34b386433624aef8c8974a96cb3dba46c3`](https://github.com/NixOS/nixpkgs/commit/5a2add34b386433624aef8c8974a96cb3dba46c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a2add34b386433624aef8c8974a96cb3dba46c3..pull/581287/head))
Merge: [`837a9909761b81c8e0a2e463b8febe1944123b6e`](https://github.com/NixOS/nixpkgs/commit/837a9909761b81c8e0a2e463b8febe1944123b6e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41617138888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a629vp24pij0jrd9910jdk99wn5w3n4j-python3.14-ttp-0.10.1-dist \
  /nix/store/ggid2crqv9l5fdmczs916qdjmkpnmjpj-tft-cli-0.0.38 \
  /nix/store/5b8zh9sg78yxz3ig2b2icz1qa91g0nsg-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/5i6j7q1ybsbkj1gkr33n8kgc7ga84xcb-python3.14-pytest-ansible-26.6.0 \
  /nix/store/3s6lfxxk3kkny9mjpp1h5z46yhcv37f2-python3.13-napalm-5.1.0 \
  /nix/store/blykgdv0fsg2qx3g46m70bg3qbq90651-python3.14-napalm-procurve-0.7.0 \
  /nix/store/sh89r7j5bpz2q05dv5d0g86j4a1nkp7m-python3.14-napalm-5.1.0 \
  /nix/store/7bqphsphzik6gxk91hp6zm8hfmdnm7x2-python3.14-ansible-core-2.21.5 \
  /nix/store/0jv7mzv0vn4jblghwyqi3nycm0snrjb8-python3.14-ansible-14.4.0-dist \
  /nix/store/l6rk59xdqy5fx2n63cyc3jab26n0b79l-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/603vm8sxivx3cz0gl51h9vs24w1xrbg9-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/s53865s813kv2ncf5a6qvnm72lzzn7jg-python3.14-ansible-compat-26.10.0 \
  /nix/store/z3nnribwxdbp1w3f2ciw71571jcbmfsz-tft-cli-0.0.38-dist \
  /nix/store/iyrzhnpii2mk1yj4hfkc3pb143pdy1m7-python3.14-molecule-26.8.0-dist \
  /nix/store/3q9dv7w9rn5c2pv1g0xdzgwphwxplcx5-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/zmw2pkdrjz7ai7jhgv4h340kkbacvdl1-python3.13-ansible-14.4.0-dist \
  /nix/store/0n57rlg6vj5z57m9bzn4p7rkjdwb9mvv-python3.13-yangson-1.7.9 \
  /nix/store/6h0i9bs5rrx0yy6xymdyvzkpsblm6bgz-python3.14-dynaconf-3.2.13-dist \
  /nix/store/l6g4d5vzmwx1dhz3vcyf0jzz2gzxwg4h-python3.13-napalm-ros-1.2.6 \
  /nix/store/5rhhrs6ahyhzk438xfpbkw4cblcfvjsn-python3.13-pyinfra-3.9.2 \
  /nix/store/gs5ph1v9hc2h8jl7wd3r1rvw8i0fwpdp-ansible-lint-25.8.2-dist \
  /nix/store/swkikvvcip1lxadb0kiv7inagfmb6nc3-python3.14-pyinfra-3.9.2 \
  /nix/store/sc95nbfzsvfzq5p8vavh4pk4xph7w4y1-python3.14-pyinfra-3.9.2-dist \
  /nix/store/xympk8y21i29i73pw9bss0nslr7gxcv8-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/nmws83p0v4fc05rh22lmlh8imxrwrxl1-python3.14-molecule-26.8.0-dist \
  /nix/store/dbc0nsa3xwlha24rhpx7c8nkns1kjxbi-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/6dsmx4ix6dbdxif7i7s4p14c0xi1zc9p-python3.14-ansible-core-2.21.5-dist \
  /nix/store/l1md4z4v8zc5545za425pdw26v0f5rha-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/39ybjs2qvn3vqc1i9lg9banba0vd00sd-python3.13-pytest-ansible-26.6.0 \
  /nix/store/4yv3scyf14pf7ygw9l3kwbjn2yw6k1ya-python3.13-ansible-kernel-1.0.0 \
  /nix/store/x96fbkgk5zxmk0w9s0za8mgxcr9shxby-python3.13-dynaconf-3.2.13-dist \
  /nix/store/m20jwywx5f6lslh60x9j3zc1mdghczid-python3.14-ansible-core-2.21.5-dist \
  /nix/store/xcmnc3v5pay6gl7zb8sqgj33rnz1m75j-python3.14-ttp-0.10.1 \
  /nix/store/0k79d8y6lfp38s2g8rgd9a9abckj7a1f-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/695zq8s95nkvmxb3mxahkx1lshkxdnqp-python3.14-napalm-5.1.0 \
  /nix/store/86xkgwbqy6ga2pjsla6v8vl5yj77n96d-python3.14-pyinfra-3.9.2 \
  /nix/store/c559f8bh12jg7g88j2wii103mpfly0mq-python3.14-napalm-5.1.0-dist \
  /nix/store/g83ncynzm320gqsk8xqipnw2h7jdc16s-ansible-doctor-8.4.3-dist \
  /nix/store/16gjssb7yx29v470rzcjp35q9h8xc553-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/kdn4946vcm9r87k17mz39c29fi1n6sgw-python3.14-yangson-1.7.9 \
  /nix/store/9ww6qw30cw24wk8kq4g26mj79jxwy9v4-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/f0kmrl46vkfa4vyl2l3m1d8y9qiixl1j-python3.14-ansible-runner-2.4.3 \
  /nix/store/6cfl8ii7c2q9w1cnl88zy8jm3gr9k808-ansible-lint-25.8.2 \
  /nix/store/chhndba4ssngik8s9z15v8csp38xl6vi-python3.14-netbox-facts-0.1.1 \
  /nix/store/2d3xzn6ylhl65yrpbhqq2rkilp7lj74m-python3.13-ansible-core-2.21.5 \
  /nix/store/7y2rjmc7p2dpm77zvahwnc3pl6acwql9-bbot-3.0.2 \
  /nix/store/110z02m5kwsl1jp0a380iar46kc3cm9p-python3.13-dynaconf-3.2.13 \
  /nix/store/dwwcidnab7y1ldcyqz6b822hz8g80rfv-python3.13-ttp-0.10.1 \
  /nix/store/p5dxsaa18pq328f52pnl0n12zrk06gib-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/rqb8vmlnvbqbay8br4xfhsmvmhh8a8gq-python3.13-ansible-14.4.0 \
  /nix/store/z2ykrfaramvz9mfmxdfxc20sgc6lz3cb-python3.13-ttp-0.10.1-dist \
  /nix/store/7qwsl1d1a5c24lhc5lac1asxpdks71c6-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/7qdm22winqygkydvqwkjx8rn3rm1zach-python3.14-molecule-26.8.0 \
  /nix/store/681mhbbnlwj0gj75aghz55r0bsxazbhy-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/6kwd371ac2h99zkar1pm3hvix7zricca-python3.13-ansible-vault-4.1.0 \
  /nix/store/5ndx6p43qd1lv6kkv1jzp74lwgmzb93f-python3.14-molecule-26.8.0 \
  /nix/store/yi8kd0jry1c10dqc8mjlzlqb3q4p6kj7-ansible-doctor-8.4.3 \
  /nix/store/1v8s8rq29izq74siav7jcv1s84745f8w-python3.14-yangson-1.7.9-dist \
  /nix/store/zmznjf91mpdbfpxc7085iw1g7hm788wf-python3.14-ansible-14.4.0 \
  /nix/store/s11nshlwm6v99a7j3f8rjqwzlkakjdad-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/jib28k8lf4qkfpzma0v98v2qchxjlyqh-python3.13-molecule-26.8.0-dist \
  /nix/store/xg5ym5dxgdykvks3p8ib2abr21n8bfwy-python3.13-yangson-1.7.9-dist \
  /nix/store/n94kjp9wdhdlsv45a86z08lcsm1yx5hz-ansible-navigator-26.10.0 \
  /nix/store/svvhngyyfd8zrphxl0a5r8mdfl0ckbb5-python3.13-napalm-5.1.0-dist \
  /nix/store/lm603nj4qp08m8f48mfrs2j1abr5ay0v-python3.13-molecule-26.8.0 \
  /nix/store/mcv0h61cah7sbsl14lis50xj6dbxzk59-python3.14-netutils-1.19.2-dist \
  /nix/store/zvhrj3qbscxdg1gzxw2mqqpwhs9xpspb-python3.14-pyinfra-3.9.2-dist \
  /nix/store/wmxdpkqprjj7ld22mwzxqzlr0gkmkvm7-python3.14-napalm-5.1.0-dist \
  /nix/store/snlrq7qx7gbvdxa93fgagsgqqrcxij2q-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/mx92vps079j580rkxb897k1b1py5gvhf-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/h6hy8cw72l516awkglrrvyjbqd3d3rg2-python3.13-ansible-compat-26.10.0 \
  /nix/store/38sdqpa2k88v23csqjjjbk0r8incskq9-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/ywfhdi3c2dsryl3mfyqb7vvs32afh2zr-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/58vc8fc8sxhfxj8qsxwc18n70bqzb5jk-python3.13-pyinfra-3.9.2-dist \
  /nix/store/59k05i9mx7wxl28i302qspm3cjgjak1d-peering-manager-1.10.4 \
  /nix/store/q1wpcw2jlqamzm1r0w9v1iri7h8a12nb-scap-security-guide-0.1.82 \
  /nix/store/zc1hjrqpkgxgraxlncv9q2pq69sr07q8-python3.13-ansible-core-2.21.5-dist \
  /nix/store/6z61k1hq2cgv04nrcyxrpc32lrgxi79k-python3.14-ansible-vault-4.1.0 \
  /nix/store/1dw5m3bfqmg1gwppwfl3mmvynm0rk05x-bbot-3.0.2-dist \
  /nix/store/fc6ckc1xdir852xvchq8kzm79r0bjwjb-python3.14-dynaconf-3.2.13 \
  /nix/store/qad80lkbs1r47gfnlgvjyr7f3vmslxqk-python3.14-ansible-kernel-1.0.0 \
  /nix/store/s96pf00rw4l39nxq8fn9zfdynk7a1s9v-python3.13-netutils-1.19.2 \
  /nix/store/bxi8m22bi8xx9sah712kqv91lvi16n22-python3.13-netutils-1.19.2-dist \
  /nix/store/zkwcmapxa72vkzywhflamnmjryni5fav-python3.13-ansible-runner-2.4.3 \
  /nix/store/arrcrgi7dr1qn3gsdan0wb4yq8l7z7wn-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/c5sidllq0l1mgy131z96pby724ka5ysp-python3.14-netutils-1.19.2 \
  /nix/store/dc87hgs3qviwj9xvc1zqjvlggkws57xm-python3.14-napalm-ros-1.2.6 \
  /nix/store/yyb5qinwmriyrsakvjfkqmrcsjgkkh8f-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/8y7fiflk3pq3g94xvvyhhrdfb4hpalg4-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/z1hfgrbk8f4h6sa08lnhf2xjsj6c9gyi-python3.13-napalm-procurve-0.7.0 \
  /nix/store/blfdm4kd2a9q5nv5rrw7qn58df8jab6v-python3.14-ttp-0.10.1 \
  /nix/store/3qly8rnzl8q8kagyw7cvwip8hw4sy4w5-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/x7wqmr6xgahijs07p02c5vcqbmn5bkra-python3.14-ansible-core-2.21.5 \
  /nix/store/mbjlfg78q087h89dglfslzprv88fq2g9-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/j7kdfk0pr9y5l230vy44yb1wz2ydjm1z-python3.14-ttp-0.10.1-dist \
  /nix/store/9lj4zz18jsavc00ddi1z7g7nmwdr9v3y-ansible-navigator-26.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gdq0agb2yl5739887v2kwkb9c4m4wak4-python3.14-napalm-5.1.0-dist \
  /nix/store/04kj0nj6021hcdkaq7hxldn41h25ixnn-python3.14-ttp-0.10.1-dist \
  /nix/store/y1z78x6h66xqy0hq4lkv8wxfzhd2hv6m-python3.14-ttp-0.10.1 \
  /nix/store/326yci82zcjlhbbmvpgcskpr74dm626c-python3.13-pytest-ansible-26.6.0 \
  /nix/store/96bf4v93yplgw861d1m7g2020r0h983b-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/lffaqhi9amz772q11pz9rn7hifsqfx0m-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/2finbrawmag53sn1i4z0jyqyfc3zw4k1-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/6imwnfh03xm33zz7x0r3ymrhdmpxrr48-python3.14-napalm-5.1.0 \
  /nix/store/26dazm0fn23jilkqfqy2gpj6r907arsy-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/2fvrn2n781ip8hy61md9kgpa7yhm94ls-tft-cli-0.0.38 \
  /nix/store/x52sfmvr8hwqrga7a54lg4j4a7wv062x-python3.14-ansible-core-2.21.5 \
  /nix/store/3j99az57klc7b774qpc12iz6wds44chj-python3.13-dynaconf-3.2.13-dist \
  /nix/store/5r11xmdn4nk6y28ja20mhxjk83z2vxqv-bbot-3.0.2-dist \
  /nix/store/ixd2dg17wlvibhj6zba108w9hvmmzwdh-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/a0shr5f3yi2p17ycspv66mjc0y6scpy7-python3.14-napalm-5.1.0 \
  /nix/store/rvkkgmbwkk6fqhqz1pf5pfjc9m9nl1h9-python3.13-ansible-14.4.0 \
  /nix/store/5gfkg6hqg1i1nv1ykvrac7diiasyws0p-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/69gyzzg44xkzclnb4lzflhjx3bahv7zi-python3.14-ansible-core-2.21.5-dist \
  /nix/store/v14rbk5raaybv7vdbf09c3ilwa3c4iza-ansible-doctor-8.4.3-dist \
  /nix/store/jv95xq1d98q3153m9fcymjckh6plb07w-python3.14-ttp-0.10.1 \
  /nix/store/lcdnb8kilm4pjhlq0fr10ppq0fmd13pb-python3.13-napalm-procurve-0.7.0 \
  /nix/store/30rldsna7z42kzfk93wklid5c12dmdki-python3.14-napalm-5.1.0-dist \
  /nix/store/giy9pn9d6r6ipfw0zb525bdpisawrr4n-python3.13-ansible-kernel-1.0.0 \
  /nix/store/ipd009652z1yfhd9zmd1sqjjkxdmbp1c-python3.13-molecule-26.8.0-dist \
  /nix/store/2740avaz0iahf72dzw4fx2b7rm2vyvxm-python3.14-molecule-26.8.0 \
  /nix/store/y372njjmmmzgbi6c4ik1q34x8mih21qk-python3.14-ansible-compat-26.10.0 \
  /nix/store/jr6v9l0bxiiynmarckhknfmy4fwqrdia-python3.14-pyinfra-3.9.2 \
  /nix/store/k2c8qxa67g4cymyiry2h2hzzdhchsv96-python3.14-ansible-core-2.21.5 \
  /nix/store/h54nhfch4nawwap6wdf43g80xlkfw890-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/rlay3lzp0jf3q3nhgh6b33bdvy7cnjjb-python3.14-netutils-1.19.2-dist \
  /nix/store/lg4vx471h9jhv3y55yjk3nlw57ivrpc5-python3.13-netutils-1.19.2 \
  /nix/store/68lr03f1f8did84388vl4l7cx596zj0z-ansible-navigator-26.10.0-dist \
  /nix/store/isgw41l5r1snhszm56ii44k7giv04pxk-python3.14-molecule-26.8.0-dist \
  /nix/store/88azmif6qfah7v4nac7zqw482b9y688i-python3.13-netutils-1.19.2-dist \
  /nix/store/c08hnp71y1jwm043ia8fa932hqngiyik-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/f3ma01g8j4x0xwizhmp1dhfd418x8rz4-ansible-doctor-8.4.3 \
  /nix/store/c5x26wiyzf7km9jdbp7dblns59n4bal3-python3.13-molecule-26.8.0 \
  /nix/store/b28dgvrnbza7h5camf6g6ydh9sffhjkp-python3.13-napalm-ros-1.2.6 \
  /nix/store/4iy1dxvvqp81705i125mjvbkf8qmwsw7-ansible-lint-25.8.2-dist \
  /nix/store/lw9mvfcf5bpa8w68c4lahclxlkm8x5xv-python3.14-ansible-14.4.0-dist \
  /nix/store/50jpk7kf60s0si7y5vb6p2s80zfcbk44-python3.14-ansible-core-2.21.5-dist \
  /nix/store/3w7hsijawjr6x2grrr32hqa69zp56s5a-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/5wvp2vdpq96226lbpgdsvkhyx4h94jqq-python3.13-pyinfra-3.9.2 \
  /nix/store/9w8s3zbxjz6kbk4dn4y3zjag09y823m8-python3.14-napalm-ros-1.2.6 \
  /nix/store/j5cr4av0v9pgj15kkvl4lv7p5z9qyy1h-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/p7gg6ycwcxygn223qhll0xv33amjb82n-tft-cli-0.0.38-dist \
  /nix/store/wirb1z71knx6h6f5kfpy7r80kz2f348d-bbot-3.0.2 \
  /nix/store/x8vmw5yp3h3dgllfqzg1qdyj2fsl0378-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/ai7ds120pscfxx9s7pyl62bwig8gn67n-python3.14-ansible-14.4.0 \
  /nix/store/m8l4p9n27c45z4xcs2s4rhvh5cxa9cq6-python3.14-ansible-kernel-1.0.0 \
  /nix/store/ah9whaq31pj91dh52jn35x4lnij3lshy-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/vzp3rqvx50zcf2i76fgfg6x24098bkw1-python3.14-dynaconf-3.2.13 \
  /nix/store/cnk3nlw88x9iyn67grfq691h2a38v4zb-python3.13-napalm-5.1.0 \
  /nix/store/lzldgd04aj0nmc12y1gzqsygx3f6ji85-python3.14-netutils-1.19.2 \
  /nix/store/0xfpyrcfzppraz0xg4fghih8351b294f-python3.13-ansible-vault-4.1.0 \
  /nix/store/zl0k7821jkkp817dzkh50yazy6d69yxy-ansible-lint-25.8.2 \
  /nix/store/fjbxwqy41dy2lkv5bsh7d02kwqpnw6dj-python3.14-yangson-1.7.9 \
  /nix/store/11vhr7ymggp7nj60rw3ybaqbp9xrqwbj-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/5xshvki0cvqpvrnq5c0qjrjd9pwyjsl7-python3.13-dynaconf-3.2.13 \
  /nix/store/hf3sfrn861fxgxxxs3vmza59r3gry36s-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/78y7c0blq1y6h6b6bgmw93lnf59rfg98-python3.14-ansible-vault-4.1.0 \
  /nix/store/53pzza03n6h2phqv2x4rmm16pmrjff53-python3.14-ansible-runner-2.4.3 \
  /nix/store/sijsr7bqqbwr88aiv1sfwcnacrf5yjg3-python3.14-pytest-ansible-26.6.0 \
  /nix/store/63kpx6b2xw07m3h1skh906mz9wvpbc6z-python3.13-ttp-0.10.1 \
  /nix/store/fhkc0bw4fwahhw4hza976q7p2gfw504q-python3.14-ttp-0.10.1-dist \
  /nix/store/8yw289i8dn463h510lqg9z0k8292asdx-python3.13-ansible-compat-26.10.0 \
  /nix/store/admijvpla06lx0nkw43rb9f2fp3a8agr-python3.14-yangson-1.7.9-dist \
  /nix/store/znzdql5grm8qqg0x2jxfgq62sifxp0b2-scap-security-guide-0.1.82 \
  /nix/store/js6xmwcsmaldr1bnp7q27x3mizfhqz1i-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/w6r8qydfwdpdlw80gqirravz11w3d1c9-python3.14-netbox-facts-0.1.1 \
  /nix/store/f6j976f7qvi57gakjp4v60a8livqb3xq-python3.13-yangson-1.7.9 \
  /nix/store/a4c5f8375f8mdwxb41d36nm649b6g051-peering-manager-1.10.4 \
  /nix/store/sswiclljn4n726qs0825l6564f58wvsw-python3.14-pyinfra-3.9.2-dist \
  /nix/store/6nvnb3sk4pvqxklwm7yxsk9b1dqjc3zw-python3.13-ttp-0.10.1-dist \
  /nix/store/9327zswlxcn2d17rs5ainn0w5r7qb7l8-python3.14-molecule-26.8.0 \
  /nix/store/zgbzj24mr998rfdlpxvc53c2p4n3ajc5-ansible-navigator-26.10.0 \
  /nix/store/i30bsalk4zak7ifc3095r3hvzzprhkx2-python3.13-yangson-1.7.9-dist \
  /nix/store/g2hp2xxlxb5bzhgrd5mrfx8sna4nvb28-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/lb9863g78h3h51xmp7z2gmhg5mnq6lpm-python3.13-pyinfra-3.9.2-dist \
  /nix/store/njprxs671vxznh76n5g0vd3gvbj8pqzn-python3.14-napalm-procurve-0.7.0 \
  /nix/store/fy1irivd3f0ycqjs85lr31hh7gqmz0y1-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/c6z1g6il951nzb5fxl0zczspny2b19ss-python3.14-dynaconf-3.2.13-dist \
  /nix/store/pzjz7ag1zh02nfmy9h907x9ax2vgbq2b-python3.13-napalm-5.1.0-dist \
  /nix/store/s2cn6d8ipsw38hbfynri21fxvs64i1fj-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/saakax9agdx833gnk5md2gxksss3sjfl-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/5s9gjv7s1m7gx79j3yw1bm41fcbmf8zp-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/lgqrqr67xjr6765p0r9lk75pib1x89wb-python3.14-molecule-26.8.0-dist \
  /nix/store/ba993n004hcfj3nsykixm2n0b4q398ns-python3.14-pyinfra-3.9.2-dist \
  /nix/store/7lwshr6zcj6vhx8g4la27c0pcx5yx5s2-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/7smbcznpiywi43cl52qclfpn9mypziw7-python3.13-ansible-core-2.21.5-dist \
  /nix/store/gqs4r6wnv19zqzfwmqar7m6729wi32kb-python3.13-ansible-core-2.21.5 \
  /nix/store/c3r41g8vmwvq54zvi6s9q2gkmc57wjx3-python3.13-ansible-runner-2.4.3 \
  /nix/store/1mb8k1bbwnhl1jgyz4fvxigsw8j7qdzs-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/mrq3gwpbrlm2wmibl0q6fv95mh7ik7lw-python3.14-pyinfra-3.9.2 \
  /nix/store/fynwai29x55kiq8ygg0abmjnidm59kxr-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/sbxrqyw5ql26zhhy621hci59vgcgm5cr-python3.13-ansible-14.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ryg1s56jcbalsv95i92mcrgrydclal4f-python3.14-molecule-26.8.0 \
  /nix/store/rn1l73slgbylkhdrmscspxr66wg921jl-tft-cli-0.0.38 \
  /nix/store/0pcpbpg0c0jahkafkkxl0asx7axp88h8-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/g551pzdfg0v245ggvv8lnfq6l084xzkg-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/wxxa26xphl83in6na7gpzycwm67n63xp-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/x19bmisl7b2px3wxnrn9zd5b3dcy9hci-python3.14-napalm-5.1.0 \
  /nix/store/qx3kx3j5kpzzn8wajw33w47grxz7xgwi-python3.14-ansible-14.4.0-dist \
  /nix/store/prl5bmr8kn889brjnafgcmgax6abqlws-python3.14-ansible-core-2.21.5 \
  /nix/store/hncqczir3ds3hfzfiimycm3dqjdvqp6c-python3.13-yangson-1.7.9-dist \
  /nix/store/qwybb845lqp0kir21pzv3p5sjvc5a31k-python3.14-dynaconf-3.2.13-dist \
  /nix/store/fh2bhdv7fqb6h5zrj7idzafnks59nxzd-python3.13-dynaconf-3.2.13-dist \
  /nix/store/sjnvy0lriyg2kbl9j3r6kgg08rcspl8l-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/4inmgm446l8b2yax549b72z1fdv37yy2-ansible-lint-25.8.2 \
  /nix/store/1dyqmq5mbf64w5vv1pgd9rzzhh6cqkcn-python3.14-napalm-procurve-0.7.0 \
  /nix/store/6p1ipw44i820ahxri0hmxnki8c9a45fv-python3.14-napalm-5.1.0 \
  /nix/store/s1dqfx2j4xpvna27v57kxix1b7259s7p-python3.13-ansible-kernel-1.0.0 \
  /nix/store/1qxwlh2kjyas093szbyhnrcfp3ks8z2v-python3.14-molecule-26.8.0-dist \
  /nix/store/6vbq8s2yjk84hcfmb6hw5pdld30yy4ch-python3.14-netutils-1.19.2-dist \
  /nix/store/a5x739j20lgm696wxnjqywb04b4jl9qc-python3.13-netutils-1.19.2-dist \
  /nix/store/3kna0phw8ma0mz2q70dswxl56zvmhv21-python3.13-ansible-runner-2.4.3 \
  /nix/store/fn0mvbqqs3virxv3rw5ahpp0mlpbmm05-python3.14-dynaconf-3.2.13 \
  /nix/store/ldfmm47cimna3jlbsx6vq7wy2vpipfcy-python3.14-ttp-0.10.1-dist \
  /nix/store/di9z4vvmy7ss9g10phhfq6x22lx85ifk-python3.14-ansible-runner-2.4.3 \
  /nix/store/p3xmsixnq2m8j6yz3acwl05794sp1l5d-python3.14-molecule-26.8.0-dist \
  /nix/store/fncvc9dim0qpqgbpsmn28074xkl0xaih-python3.13-molecule-26.8.0-dist \
  /nix/store/vmmcswlk25fa7qvdjlsw4zfbggj0yzk2-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/67klx4amqh4yy3104h9f4z6rjax3b3zx-python3.14-ansible-kernel-1.0.0 \
  /nix/store/hyvcby7jxnnn86rzd9aw02lh2fca12x5-python3.13-napalm-5.1.0 \
  /nix/store/96k13y2lpi5a26177x880aqg03vsnqbb-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/797ckp26ccvhxhqk4miwgpdlaw33zkch-ansible-navigator-26.10.0 \
  /nix/store/by6zsacr4ikp3gi510kvmnn2c9s6ac8p-python3.13-ttp-0.10.1-dist \
  /nix/store/7irzppg8pqab40ml7y50454lnaclp0ja-python3.13-napalm-procurve-0.7.0 \
  /nix/store/ch4968h92bwklc4f9rqq3lb1bf4xn54j-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/l7h2sw1mm55j3a7d9cbsmdfzxkv6h95n-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/mvgn07mx44lsr89bb10fdcwvs8bvdaxd-bbot-3.0.2-dist \
  /nix/store/mi31y3syr38jk7bjy8m7808f34mwk5hf-python3.13-netutils-1.19.2 \
  /nix/store/r5hbv9wgdzz184m9akg2d6vf8rzjixaq-tft-cli-0.0.38-dist \
  /nix/store/wb1s6m1b2vyjp0nlzax438hplbpy6jwm-python3.13-ttp-0.10.1 \
  /nix/store/jm5xxhsn987ss8c9clris1w0m12ksf0v-python3.13-ansible-core-2.21.5-dist \
  /nix/store/kpknrlpznvjry5qz8rfcc728vnjck8lg-python3.14-molecule-26.8.0 \
  /nix/store/0vfk9yvr5mhyyda7hvfk9qhs8gi02w30-python3.14-ansible-vault-4.1.0 \
  /nix/store/ss67p0nzrryv9c58xyli8h069mz1qhd4-python3.14-napalm-5.1.0-dist \
  /nix/store/ndzdq9i1skk5p8vcwkrak7f07hvcm18g-python3.13-ansible-vault-4.1.0 \
  /nix/store/a38fhykbl1mg1g3gmpbc0b6gb5g9zvns-python3.13-molecule-26.8.0 \
  /nix/store/zia9vm1n122d010nbgxskl7mwi34izkn-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/6bfd25rmsl1whwwnf1v8hkbd7q7kgv74-ansible-doctor-8.4.3 \
  /nix/store/qwbspilhln407b3g9629xp825iaymgsk-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/3ln6xrw33rdbwmic9sc6mqipaxc0rgs8-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/4nvda7kqx12c0k1x8zm97qxdgnjxrq9f-python3.14-ttp-0.10.1 \
  /nix/store/dn8kkzfjy29314g9kizkalkqiap59sil-python3.13-ansible-14.4.0 \
  /nix/store/84vcs82rbv4d1nm6b0ys6hhc3d67v2kg-python3.13-yangson-1.7.9 \
  /nix/store/my9fdi56zah04ljav8fq1aici8hm5kjj-python3.14-ttp-0.10.1-dist \
  /nix/store/b5iznxw3dg1mgg88k3m4va26kya3bb4f-python3.13-ansible-compat-26.10.0 \
  /nix/store/8ymwdngd8n6lmy3p33bk95d5j8ccgysa-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/c37bf58a0dkcgfqirpfddblrg2y8jxr4-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/04pmkv6z9yrv50da665l0r4rkfizrjx9-python3.14-netutils-1.19.2 \
  /nix/store/znp74rnk3drfiajji297grf1407iiy7n-python3.14-ttp-0.10.1 \
  /nix/store/3ga6p9gyfr2gzrmv2hvbgi34yx16753k-python3.13-ansible-14.4.0-dist \
  /nix/store/611pqxi8wl94kgqb7hwpzzqgzxmsjh8w-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/ipa602gv2b6wwd26lqij1f1ws7bsgn3k-ansible-lint-25.8.2-dist \
  /nix/store/s8k8l51brashzbkdc095krhnginzv3hx-python3.14-ansible-compat-26.10.0 \
  /nix/store/zkk5vy1521mgip13hgy14pl590hlaxrj-python3.13-napalm-5.1.0-dist \
  /nix/store/6pf5m1fbksyxcalnr0sxfz3gjrwc8y6y-python3.14-yangson-1.7.9-dist \
  /nix/store/jp1h6dcs84g9dmrrbfml0a6c36ba7fpy-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/zjasqhzp1cy5d7q2sm4l16ry8i946xy3-ansible-navigator-26.10.0-dist \
  /nix/store/25kys9xraq3vvhdpz22k6hhxpwrgh7fa-python3.14-ansible-core-2.21.5 \
  /nix/store/r4ppk25y4syvf112r50jk85iz7l3w2sv-python3.14-napalm-5.1.0-dist \
  /nix/store/fjl2swy1w2jnh2kzzygnlagr1waqimr8-python3.13-ansible-core-2.21.5 \
  /nix/store/fyscc2gh2zx8qamlbilmbvflqgqpib6m-python3.13-pytest-ansible-26.6.0 \
  /nix/store/lpxg2jkl1m3smwymm3pqyl8gkz2r9g4b-bbot-3.0.2 \
  /nix/store/8q4gdzx77qbqy3094smdsn8j9y35iyml-python3.14-ansible-core-2.21.5-dist \
  /nix/store/sp4yfz68mi3f5li4sl7iy8jfy4i7w34i-ansible-doctor-8.4.3-dist \
  /nix/store/98b83ys9ngkrgg8101wmj3n6m56vbqzj-python3.14-pytest-ansible-26.6.0 \
  /nix/store/kzgk223m21lhrsy8vmby6gkl77qyfkj6-python3.13-dynaconf-3.2.13 \
  /nix/store/vvzxcqp2ks2zihc89f7lz0ngzynkgb4y-python3.14-ansible-core-2.21.5-dist \
  /nix/store/lz345bici9r0m0nn35ddfvlwf9p9bs68-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/z8yayxgzrzhnijwgll8aj85iwgrjg0yy-python3.14-ansible-14.4.0 \
  /nix/store/5883ak5g9l39hpjjpl2xvw7ca6fn9z6r-python3.14-yangson-1.7.9
```
---
### `x86_64-linux`

  :white_check_mark: 49 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- bbot
- ansible-navigator
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-napalm-plugin
- pyinfra
- netboxPlugins.netbox-facts
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.ansible-compat
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.netutils
- python313Packages.dynaconf
- python313Packages.pytest-ansible
- python313Packages.pyinfra
- python313Packages.ttp
- python313Packages.yangson
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pytest-testinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.yangson
- scap-security-guide
- tft-cli
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-linux`

  :white_check_mark: 49 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- bbot
- napalm
- ansible-navigator
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-napalm-plugin
- pyinfra
- netboxPlugins.netbox-config-backup
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-vault
- python313Packages.ansible-runner
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.netutils
- python313Packages.dynaconf
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.yangson
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pyinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.yangson
- scap-security-guide
- tft-cli
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- pyinfra
- python313Packages.pyinfra
- python314Packages.pyinfra

  :white_check_mark: 39 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- bbot
- molecule
- napalm
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netutils
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.yangson
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.netutils
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.yangson
- tft-cli
- ttp
