From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urwid: 4.0.11 -> 5.2.1
Date: Sat, 07 Nov 2026 13:15:55 +0000
Message-ID: <506794.c6707426295@nixpkgs.nixlore.dev>
In-Reply-To: <506794@nixpkgs.nixlore.dev>
References: <506794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506794#issuecomment-6707426295
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 506794`
Commit: [`b98bde7e25fe2893909bdbefdcdb9d57880035ed`](https://github.com/NixOS/nixpkgs/commit/b98bde7e25fe2893909bdbefdcdb9d57880035ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b98bde7e25fe2893909bdbefdcdb9d57880035ed..pull/506794/head))
Merge: [`34225bb944a3018164f55b2f7f1cfb2bb6dd2369`](https://github.com/NixOS/nixpkgs/commit/34225bb944a3018164f55b2f7f1cfb2bb6dd2369)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42371497204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgrcizpc8f7r7dgnvzg6lk1g2zs8n0m8-python3.13-pijuice-1.8 \
  /nix/store/znn2yg64jr5m8ihzfzk1syqqy8p54fpb-python3.14-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/vhd6glgdiv9vzvsj0qah8lapgzjb8m1h-mitmproxy2swagger-0.15.0-dist \
  /nix/store/jn9d9bjn70g2jpv64yjzy7pi491qmyi2-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/yf9wp7nzk3y80xdf7744m1bg96a09pq4-vit-2.3.4 \
  /nix/store/121m7cchybmbp938lxvbnji5ax6gs9b8-python3.13-urwidtrees-1.0.4 \
  /nix/store/lrcg3jipqd6n76sxjzmar0dcr1kxqjml-python3.13-urwidgets-0.2.1 \
  /nix/store/cycy4vn94pr6rb3h829xfan6920hb92i-python3.13-http-tools-6.0.1 \
  /nix/store/649gyafpy69h33rbnjkslwr26p5cnz1q-pq-cli-1.0.4 \
  /nix/store/yyq16v7iq72y3jwib2yc8hgy2z8pqam5-python3.14-urwidtrees-1.0.4-dist \
  /nix/store/imzaj5d3gzjzyrdkkfycpylg42mrg66g-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/38ggy2d12r8n4p31pimyd05hsxxrlcx7-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/kxaly99nzplr08fy6bb1jw0q5pxbmclq-todoman-4.7.0-dist \
  /nix/store/axd6w58yhlk0p23wyvr10slnsnv2zpf1-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/fd5zd2r2imafxiga2jmrb9q91kp25n9l-python3.14-hachoir-3.4.0 \
  /nix/store/dq7pwbwfg09wnxis1ij55i1d0yyb8vzs-wikicurses-1.4-dist \
  /nix/store/001jqi12fblsqshx5771qzfcrhnfgavw-python3.13-http-tools-6.0.1-dist \
  /nix/store/170rc69khr2ayla6qwwwxzl7pqy6qiah-python3.14-pijuice-1.8-dist \
  /nix/store/88vzg439j43hfz9pq3sady26b86ns4cz-wikicurses-1.4 \
  /nix/store/6nndmk0mkbbnsy87lpwp5ijvvrlmhcw6-trackma-0.10.3-dist \
  /nix/store/75s9wd6gp68dik15758wszxkq1c2ic06-python3.14-s-tui-1.5.0-dist \
  /nix/store/dx2awvv69ysxf3c3vdyj3apcc8mpyh12-python3.13-urwid-5.0.1-dist \
  /nix/store/7af07kqdjwm2bmdz682mr782dxxsc6h9-python3.13-nomadnet-1.4.4-dist \
  /nix/store/q21w3gky7hf4l6xbf4iibry3f53igm5d-python3.14-pudb-2025.1.5-dist \
  /nix/store/r0mb60dild13dmjdf5dlkks71g82m0ha-python3.13-pijuice-1.8-dist \
  /nix/store/8q4izkklip9kk7wvrzm3rmalkixpfkaq-stig-0.14.2a0 \
  /nix/store/5ia21110fxwkq8y0bs2bazihn0r8v5mc-wapiti-3.3.2-dist \
  /nix/store/69yz2mvl9p7v1rw45lpffgfl4yp5kb4a-scriv-1.7.0-dist \
  /nix/store/l30vpgsp853j7nmdajigipswcxqadpj5-python3.13-pudb-2025.1.5 \
  /nix/store/gkd264ppfq6hifrk40g81vfvak3hl21v-python3.14-urwid-5.0.1-dist \
  /nix/store/4m3sa6vmr5d34pr92llf0nbg5jpha5i0-wapiti-3.3.2 \
  /nix/store/8sd8hr1810kzi2kxr5sj5j1d9y30xspl-mongoaudit-0.1.1 \
  /nix/store/srxcaxacfd8zbjgqr0xxw72p5xf9n4rs-urlscan-1.0.9-dist \
  /nix/store/03kf48avzzs7yffpzyfdn5xns87q4ar2-python3.14-term-image-0.7.2 \
  /nix/store/0i4v7i3k4bdjddwhsrl33x0f8pviv7yk-python3.13-recline-2026.5 \
  /nix/store/a4n2c2npwx1aw26bxjacy16g6r6wbdzn-arcanechat-tui-0.12.0-dist \
  /nix/store/sl7zqjz83fq3nw6s62kqwldqlsq9pk5n-python3.13-mitmproxy-12.3.0 \
  /nix/store/8pmlf8pgynkwrr5d5ddi0bgdh1823qc4-urlscan-1.0.9 \
  /nix/store/0hx07b2fgvhr0gpda1w3p5s9y4p8r6b0-python3.14-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/v7mkbvrshcv47xqh19mri2jw8qgdcfhm-mongoaudit-0.1.1-dist \
  /nix/store/9dj3w1in02qdq2dp401cm4gl13xy12lm-scli-0.7.5 \
  /nix/store/phx0433x8r41y7j4rjgrk5xk20gr7ii7-python3.14-pudb-2025.1.5 \
  /nix/store/hr9lq2vd4h3zn7dgzgzdr4prac414l99-toot-0.52.1 \
  /nix/store/6xmyhcj6vfgk0q1rj91cavncq77nz8ng-python3.14-urwid-readline-0.15.1-dist \
  /nix/store/0i5az6l22haarc8xd3dfcrdpf9b000y4-alot-0.12-dist \
  /nix/store/afb8s16xkjfhx4i206lq0dmxs8la8jfi-python3.13-urwid-readline-0.15.1 \
  /nix/store/62bjmbnm07h88qlkk6ii1r6gqg55mcgw-python3.14-nomadnet-1.4.4-dist \
  /nix/store/ap6lxas6b5s9r6qwfqcjxaz4dhhh1riz-python3.13-hachoir-3.4.0 \
  /nix/store/nvfmracpk450d1a639v4j3n30nsf360r-python3.13-hachoir-3.4.0-dist \
  /nix/store/xyv79v3lwylqk7x94xfsrj30gh0xqbmx-stig-0.14.2a0-dist \
  /nix/store/gcr2fbc1mphpxppcqlrizas3pbnsywd0-python3.13-urwidgets-0.2.1-dist \
  /nix/store/6cv1xinrfj9j69s0cbsmi3y665ljv82a-python3.14-urwidgets-0.2.1-dist \
  /nix/store/aqxy0whxzg0hhs2imljsr6wpdz7hmydx-python3.14-nomadnet-1.4.4 \
  /nix/store/fifcif19dr5dq7q3vf6fqxiwggyw57ak-arcanechat-tui-0.12.0 \
  /nix/store/bdbbsy6dksa01vhbmchdck9lwh5kcs5d-python3.14-mitmproxy-12.3.0 \
  /nix/store/s5y4cygpqizpfyj223jgjcia1dgxr41d-sabnzbd-5.1.3 \
  /nix/store/ri9ghh4a474y6fkj5snid39hvn2r4byq-python3.13-bpython-0.26-dist \
  /nix/store/hj76493k7f82x2zs8rps7cr87fzhmgxj-python3.13-urwid-5.0.1 \
  /nix/store/3h9ffaakscxlwkwbjbilj08wyia859fl-python3.14-bpython-0.26-dist \
  /nix/store/l513pr1d8vabb7sbysnffcckq75323ik-python3.14-bpython-0.26 \
  /nix/store/r3v74xavhipgvl2s9x63dc8fq2q1bvjd-python3.14-auto-cpufreq-3.1.0-dist \
  /nix/store/3qzivf0yfq7ip19wwrdw0prcrilz1ly0-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/5pmjb1llwwxf0fmc561blraaih3az99h-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/9hl8w9did4l9qwjbjx8lkkl1rg2wa1f5-python3.14-pijuice-1.8 \
  /nix/store/9ckmc0dyf7n2ilsvj7qg3877vfliwawr-python3.13-recline-2026.5-dist \
  /nix/store/rz2j9j08ncdci2gs46c5ismr7j2ympna-python3.14-urwidtrees-1.0.4 \
  /nix/store/nph381msjis3g9i7c5hih57dgzkahgig-alot-0.12 \
  /nix/store/m5nhclyfx426gwslwp7qipr3abdp7ydx-python3.14-urwid-readline-0.15.1 \
  /nix/store/4wzmn88chs5g3jcnjiy4p0ld372hpjdx-wikicurses-1.4-man \
  /nix/store/478bq9svfijfm5lvdhfym0bp2ifswyh4-python3.13-nomadnet-1.4.4 \
  /nix/store/6xy3wip699708jcphyvpg7l8vxqms4qh-mitmproxy2swagger-0.15.0 \
  /nix/store/mg5bjym6nx1wdsi65rnz73s0z1lvw42d-python3.13-term-image-0.7.2-dist \
  /nix/store/pfkfag8rwjmn8qlfrsq97ibiycngxvll-scriv-1.7.0 \
  /nix/store/awqmqba8bvxxrd8s9nf8md03nc8nw18q-python3.14-recline-2026.5 \
  /nix/store/rdf24b2532mcx1f6hfrwqwmfra6hj390-upsies-2026.10.14 \
  /nix/store/ri96fj303jhpagp6lhb0p1lbgzg4k63d-upsies-2026.10.14-dist \
  /nix/store/clbp55567qrwdi2a214snrr27dbq9abw-python3.14-nomadnet-1.4.4 \
  /nix/store/6pys1mw5mjprq22ybmhjqi1gbac4p9ma-vit-2.3.4-dist \
  /nix/store/r8r8iw2griwf7r0blbczvfy0vpjyvmz5-python3.13-pudb-2025.1.5-dist \
  /nix/store/a090nmzrj2hmbxsyyvsvv9ylifm7acq4-python3.14-http-tools-6.0.1-dist \
  /nix/store/pmpdppp3xzwlljjmsk7kvc9x9pfhsn07-python3.14-auto-cpufreq-3.1.0 \
  /nix/store/h6a5rhklf9lzkwa3xyib8awrcfs7325b-python3.13-term-image-0.7.2 \
  /nix/store/rx5xlrp3nas5x6zqjrvq3mn5xywgzh4w-python3.14-recline-2026.5-dist \
  /nix/store/czxhx7ncklcyf5l7r7z81lvzcxqqxqsq-python3.13-bpython-0.26 \
  /nix/store/dz42m0ypzdj079lp4m0ypmxia0hlqvg6-pq-cli-1.0.4-dist \
  /nix/store/d0binqq85130yyz1ilp7f4hr8ph9zqsy-trackma-0.10.3 \
  /nix/store/brxay43ygmlfn4vw488b54jj8hpz3piz-toot-0.52.1-dist \
  /nix/store/fj4kncpdrxd67sjzhfv96acyc5l6h3xx-python3.14-nomadnet-1.4.4-dist \
  /nix/store/ikqiky5g5jqsfn7f277rkkg51h3jvkx3-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/1v2yikx8dwhkpi07fxb9nfjim3ha4hp9-python3.14-hachoir-3.4.0-dist \
  /nix/store/5mpxsav6ifa96sn7y3jxcg4m815ssqjg-python3.14-urwidgets-0.2.1 \
  /nix/store/amrkrnc82rypzaid8ka00g99k31bvwm2-python3.14-term-image-0.7.2-dist \
  /nix/store/cbxv01f47i34knc6iibfip748k60h100-todoman-4.7.0 \
  /nix/store/d27rn2nvynaydl7l7d29i9n9ikykilzb-todoman-4.7.0-man \
  /nix/store/31lhn16m5k6lfi36z4zb8kr3946h6iaj-todoman-4.7.0-doc \
  /nix/store/7mcccrvgb7bjc81l74rky4xzbaq64x0j-topydo-0.16 \
  /nix/store/p4lrp9b6m97g04k5d85c5ia4vbra145s-python3.14-mitmproxy-12.3.0 \
  /nix/store/50w40drp3smhxd7kq6xdfrp0ln0gnzwn-python3.14-urwid-5.0.1 \
  /nix/store/zpiv2dqqm1bmls71451hlkq1dw6zkldb-python3.14-http-tools-6.0.1 \
  /nix/store/8ypg150xvjpvniwsi3zlpv541qm1zppa-topydo-0.16-dist \
  /nix/store/w8i4l37648cw03czb21106scvsz2v57p-python3.14-s-tui-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngi2908zw0zfx0xcqzfq6kmarybamnlw-python3.13-hachoir-3.4.0 \
  /nix/store/w2lby0dp2hkp9xi0xa072212s09bilpd-toot-0.52.1 \
  /nix/store/y99gpd0mw8q8gc8b7g2f9fp7rcrnl665-python3.13-urwidtrees-1.0.4 \
  /nix/store/iaqsi2sph2qbjbxnna39mhkm2ml16iq8-wikicurses-1.4-man \
  /nix/store/m7wifgiw27gy8yhycl5y035ndn84krpr-python3.13-mitmproxy-12.3.0 \
  /nix/store/pi6gb1svai1jhkyjs04vdh0k6w5vrk11-python3.14-http-tools-6.0.1-dist \
  /nix/store/1qspcwndn4mapsn7wdk5c5pi92mrqaqs-wapiti-3.3.2-dist \
  /nix/store/p5jq0ksp1ndf6arns1sjgqxii9j9v7xw-python3.14-mitmproxy-12.3.0 \
  /nix/store/a7kkiad1rkr0a99bj6zp3i61qbv1zd16-upsies-2026.10.14 \
  /nix/store/gywlyw0b3ir7cd9869f15kbnj5idhkj0-python3.13-http-tools-6.0.1 \
  /nix/store/xvf20mck7snxi1qf365xj5s8715k6vg1-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/hj0pbliqffqfm94pifxr2zcfczkmcd80-python3.14-recline-2026.5-dist \
  /nix/store/dn3lyyygzg0sb7i3i19bpa1vy1xjfwiq-arcanechat-tui-0.12.0-dist \
  /nix/store/dgvzfqf3yjr5aliviv2h29n0h7z1faym-mongoaudit-0.1.1 \
  /nix/store/s48dj6xxfnbx72lii9l4mpqrpyyi9gfj-python3.13-recline-2026.5-dist \
  /nix/store/j5hk0q0dc8dnlrjyp7l5ykzx41l3ciw2-khal-0.14.1-dist \
  /nix/store/r7j88b99wxmk5rq6ps4m7f6hrx0an5v0-python3.14-auto-cpufreq-3.1.0 \
  /nix/store/wvffb467rl6p6np4z2181c7vmwc2vvd5-python3.14-urwidtrees-1.0.4-dist \
  /nix/store/hsb33ci05mhpiiv964jb03nn7kchyzq1-alot-0.12 \
  /nix/store/jv77a5xj25skba7h2hhadaj04lpzaxk7-python3.14-hachoir-3.4.0 \
  /nix/store/b405sfl3jlavqs2zr1kir05vvq5hwzvm-urlscan-1.0.9 \
  /nix/store/p9lfyyy7ldlnlbhaik5wnjhqmkvafisa-pq-cli-1.0.4 \
  /nix/store/pk4nmarpmdlng0qgdgix1d53ipggxmlz-python3.14-nomadnet-1.4.4 \
  /nix/store/s26gnwnrh7473jlndjc0kidz68kvm1xi-python3.13-pudb-2025.1.5-dist \
  /nix/store/q014rbgzf9d19gqr9lgv5sgcsk238hqn-python3.13-term-image-0.7.2 \
  /nix/store/cajkpp92nkak8d7yrhl765z320afvlar-python3.13-pijuice-1.8 \
  /nix/store/33qxpyr9hkcc7zsw8mpfcv0sfw28hr4c-python3.14-term-image-0.7.2 \
  /nix/store/9pw3xs1slh5mi6f94307ksl73s4zwlhz-python3.14-urwid-5.0.1 \
  /nix/store/q6yqnhrx4pp9ganv842y1y7c7a5ny1qp-python3.13-http-tools-6.0.1-dist \
  /nix/store/shv63gz0b7n6vsxdkcxwc838ji5rqals-sabnzbd-5.1.3 \
  /nix/store/n6x1za4pqsbb3ag5h1zizq0s0d7ashxq-python3.13-nomadnet-1.4.4 \
  /nix/store/qxqsrjr0kgc7wq4zbcmh3paapkd7fc26-python3.14-nomadnet-1.4.4-dist \
  /nix/store/fcwkipvv3p19bvynpv6hkjkcyid2wm8f-alot-0.12-dist \
  /nix/store/djbxa0z83ksjznic4p9krbl6sfh0js4a-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/7mf3pc8x1dsa32lz91pqd9wai82n16vx-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/5qzv6iqf2n46ri2q84dz3kp7h6q72325-python3.13-bpython-0.26-dist \
  /nix/store/rcblk76c9wv5vx79kicxrlpqnadcsrp9-python3.13-hachoir-3.4.0-dist \
  /nix/store/z2p5pi6n654s0h72fk9w2rqckwj027dj-mongoaudit-0.1.1-dist \
  /nix/store/csdix97rrmwqjcvfax8rbc7pwf8p5fv0-stig-0.14.2a0 \
  /nix/store/x3vayn1n9r6kvkpiiyr2yzmsq09s5jrf-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/j9n5q34jsg65437vigpf2kb7hirg7dyj-scriv-1.7.0 \
  /nix/store/7lkscylw81y14c7sgik1kiiy3kky4zi4-urlscan-1.0.9-dist \
  /nix/store/58dxx03pcv9dq2260h1f9vqc2lqv8bvs-trackma-0.10.3-dist \
  /nix/store/49ng2jxalm5lkzmygd4gk749s3hj2b7s-python3.14-recline-2026.5 \
  /nix/store/d3vkk2dbw1frr6p9ggmfn4sv4jam6w3z-trackma-0.10.3 \
  /nix/store/ywbz0nnq3q23h7hiqk53wwi3yc0jsbc7-todoman-4.7.0 \
  /nix/store/0z559xxmpaw3qp5k3hra7njrxig2276j-python3.13-pijuice-1.8-dist \
  /nix/store/skdykfk4zkqpqnbzyg381lzr1ba1ayp9-todoman-4.7.0-man \
  /nix/store/z19r2nvbg1gkrvvpdn1x0h05ym6h24b3-arcanechat-tui-0.12.0 \
  /nix/store/6j58r3w9sznd1803g8vm02825yxyi98w-python3.14-urwidtrees-1.0.4 \
  /nix/store/bkbgc9zq0blmvh329z2acgb336yvsw5b-toot-0.52.1-dist \
  /nix/store/2xyg0hng0b0h1w5yfvcp2lcgjh6pw76d-python3.14-term-image-0.7.2-dist \
  /nix/store/8p4g6d8qsmx53qpr69md0yngz549gh3z-python3.14-pijuice-1.8-dist \
  /nix/store/672m0yh5zsnkrlbjpwqiyqszmvbhllgr-python3.14-hachoir-3.4.0-dist \
  /nix/store/swf7yzgddcblfvi21p4wkkz252vyb310-khal-0.14.1-doc \
  /nix/store/a6w0kmp8w6a4nppk18j3klqpdjy3y2pw-wikicurses-1.4-dist \
  /nix/store/acgfzbs24cdglgi4k9gh8jgn85ppvp22-python3.14-bpython-0.26-dist \
  /nix/store/3n0s35qv6vjrv99imdaix1ba6ic0zyic-upsies-2026.10.14-dist \
  /nix/store/d6c6ksdqiws4yk4bs8wlknjxzz21rdyg-python3.14-urwidgets-0.2.1-dist \
  /nix/store/wzggcsm45pajw8f98zyn7rzf8rp03gac-python3.13-urwidgets-0.2.1-dist \
  /nix/store/jrl27a3hjpq240ill4qb3i63p8dvig38-python3.13-urwid-readline-0.15.1 \
  /nix/store/i2blrinm5wan2ky352npmwvi6nj3d9ri-python3.14-s-tui-1.5.0-dist \
  /nix/store/62pfy2wg3gm0dxn6allkifsig1h7dz8v-python3.14-pijuice-1.8 \
  /nix/store/fz3sddw223zvwx384c9mqnkdnb6ng3h0-python3.14-auto-cpufreq-3.1.0-dist \
  /nix/store/yvyk7cwc66mkvhvk922nmmnqi175rrzq-todoman-4.7.0-dist \
  /nix/store/mg048piqdw0gz07l0cb92rsvsmras179-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/g6pwmzsyx0fq5pcrd4racvlhvjjw7r5m-topydo-0.16-dist \
  /nix/store/172zvq5z1fv1s5brrf697hd6zjqhpnam-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/1wg3bpkql4pva2616alkr7b03jxmfgf9-scli-0.7.5 \
  /nix/store/6iyc0xp7vzyh0qrmg82nv0ffdslsizfa-python3.14-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/7im5ymlqc9v0bya97lb9srqqajx8h761-python3.14-urwidgets-0.2.1 \
  /nix/store/87ffaxvxcrs87fzilp6i64gr70rfnlkr-python3.14-pudb-2025.1.5-dist \
  /nix/store/g7fyvwcfdf5qcmm38ihh13b3619ikc4g-python3.13-nomadnet-1.4.4-dist \
  /nix/store/v51c1inrkipfg337xhfivfnh9994qa3d-khal-0.14.1-man \
  /nix/store/fn9jfyi16r1923n4vp3mkg3mihaz3bvj-wapiti-3.3.2 \
  /nix/store/rwi7b1377dpv5cz7z4nj447hpqb23di7-python3.14-bpython-0.26 \
  /nix/store/5m0kaaz21b3qbkwhmxbp1sz76s5d20qr-topydo-0.16 \
  /nix/store/wqsm199lvh45haqnz803c0s5f8lqd4bv-python3.13-urwid-5.0.1-dist \
  /nix/store/lkp1c8wwnk7mys0xckhp6ws4wysbkqjz-python3.13-bpython-0.26 \
  /nix/store/jakx92r5ar0dcjvkp4pd09vnvw0aabkz-python3.14-mitmproxy-12.3.0 \
  /nix/store/za8qwq54y1wbpw135i3qr0rri0jplj10-python3.14-pudb-2025.1.5 \
  /nix/store/mmp1lf379aap1jrf3i9xx40r88hniqgl-python3.14-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/r1lrmaqc3rgwk69nlr7ppsjqxr0s2227-python3.14-nomadnet-1.4.4 \
  /nix/store/iyksnnxp8ch95qm882m3pd7gf7bb84ip-python3.14-urwid-readline-0.15.1 \
  /nix/store/y1ik16q204i73k3g5czypfp6c9fvhjxr-wikicurses-1.4 \
  /nix/store/g3kfb27v7ws2vhirbk16aq1g7jlk501k-python3.14-urwid-5.0.1-dist \
  /nix/store/58csj5rbz7g0mqxsia73r89rwzph12mc-khal-0.14.1 \
  /nix/store/cq5j89rbjvn9i70fc3caksrr6k39qlsg-pq-cli-1.0.4-dist \
  /nix/store/babjv59c8sm8radmnj8qwz2r3qsn9zgy-python3.14-http-tools-6.0.1 \
  /nix/store/ms7a1fy9fkgydh9vfmjvjv7x4qnsyx2v-mitmproxy2swagger-0.15.0-dist \
  /nix/store/azsvgvn10zhni4m3f4a2z0hkk8762jd4-mitmproxy2swagger-0.15.0 \
  /nix/store/k7nipc4gcsrlx9324nwm2cp8c9h14c52-python3.13-term-image-0.7.2-dist \
  /nix/store/wk9nlbm7bp6nr7ln3hr16ca9qizrj6la-python3.13-urwid-5.0.1 \
  /nix/store/2bkxm1amcgjwjp2cq0fwbyxwrrd24mrp-vit-2.3.4 \
  /nix/store/x528gw229fyci8xl11iy00vyv99cc7y2-stig-0.14.2a0-dist \
  /nix/store/pm0cxxxdw42qb8yrmj59k2s6kh6smgfl-python3.14-urwid-readline-0.15.1-dist \
  /nix/store/pvv7s2qd6dmd3qvlalhgbhbvmylkbafx-python3.13-pudb-2025.1.5 \
  /nix/store/i0dmpk6031iy179ijsfiy4vib6qkjg01-python3.13-urwidgets-0.2.1 \
  /nix/store/g29la69mbknzfy3z98s6hz71scizg9s5-todoman-4.7.0-doc \
  /nix/store/myg7r89ry8d851fx1cksp29gmdggzqfv-python3.14-nomadnet-1.4.4-dist \
  /nix/store/cs714xnvw9b7m3v8mi6caxhizh97igjb-vit-2.3.4-dist \
  /nix/store/5qlmyn16f14kc7izpwidiz9fi039gfn6-python3.14-s-tui-1.5.0 \
  /nix/store/p9lvizzxc6s4zl4w1hrgpwq17pifiy5b-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/xh14znlqvcn4ya2mq34ahzacnzbpbayi-scriv-1.7.0-dist \
  /nix/store/dydaxqgvs1mbyqh667r8c29h2ymw6sfk-python3.13-recline-2026.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wjc7wbyxfd7cxixrs2fy4a3snhp3pgis-python3.13-pudb-2025.1.5 \
  /nix/store/7qldqhgj61syzr4a9mr0zpsv2kkd3g82-python3.13-urwid-readline-0.15.1 \
  /nix/store/s3cnms92x98yjl86aa5q2gh63w4fni6p-python3.13-http-tools-6.0.1 \
  /nix/store/b0g5lc2na3lcy4j8n9ilvdcj4zdqmpy8-python3.13-http-tools-6.0.1-dist \
  /nix/store/d4mylhyni8fy6n0xl1q5nd5p2a841b60-python3.13-nomadnet-1.4.4 \
  /nix/store/v7zgzqbf29akizz3pgr2vgzj9a79d1l3-python3.13-recline-2026.5 \
  /nix/store/qmkc3f7sljrhf2andaj5dpn2njzlxc0l-python3.13-urwid-5.0.1 \
  /nix/store/wqyiq6yz57fgnrdc2xrnjxnma9455l1n-python3.13-term-image-0.7.2 \
  /nix/store/8n214g11fqvikq5v75x5y9bi0jqjrwjq-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/mc6dvifqblkhmplrfrsngb6lxcv12ydx-python3.13-term-image-0.7.2-dist \
  /nix/store/29mrbn1xygpgdhr73p7p4rsf64vyfa4w-python3.13-urwid-5.0.1-dist \
  /nix/store/64x6h0c7kyp2s4mcpxladg4jmbal8bf2-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/34f1msxswlsss7bb0ggn3x1qsgmqqfqg-python3.13-urwidgets-0.2.1-dist \
  /nix/store/29x6ql19zjgbrv0d206zvyhdq4j73cmh-python3.13-python-fx-0.4.0 \
  /nix/store/kzg3w5bgrvl4nkjp24vhi1wag3gj44gl-python3.13-nomadnet-1.4.4-dist \
  /nix/store/r45hcnnj1lc6rx2clag13z2swgigkw6d-python3.13-hachoir-3.4.0 \
  /nix/store/6g2s73qlj2z5mxl10ybf2wk7axq3x0m7-python3.13-python-fx-0.4.0-dist \
  /nix/store/dzasbf2092fyv67k81bcp18ybaccm6ws-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/ijf1qgjf7wmm5j1gzh1szpkb9x1myq6f-python3.13-pudb-2025.1.5-dist \
  /nix/store/8cg8r8z6zn92xn1m05cwgk5amdy3vw34-python3.13-recline-2026.5-dist \
  /nix/store/4wxwcii86vf4aj2qqcq6v3kg5j1r0vdy-python3.13-hachoir-3.4.0-dist \
  /nix/store/bs8x7aii99j69ilqvkhw6hl32xkc7ycv-python3.13-urwidtrees-1.0.4 \
  /nix/store/67ibf2x5qgaxslhzy6pa4vpir25779ym-python3.13-urwidgets-0.2.1 \
  /nix/store/pffrhq0z0d994iqk54q3cqh4gg4hhbax-python3.13-mitmproxy-12.3.0 \
  /nix/store/y05vmxgy531pizcfjryb68ygxg38php9-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/qriciik3x09sy5lqzcqcvihydp35cmd7-python3.13-urwidtrees-1.0.4-dist
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- khal
- python313Packages.upass
- python313Packages.python-fx
- python314Packages.upass
- world-wall-clock
- mobsf

  :white_check_mark: 50 packages built:

- arcanechat-tui
- hachoir (python314Packages.hachoir)
- auto-cpufreq
- mitmproxy
- mitmproxy2swagger
- alot
- mongoaudit
- pijuice (python314Packages.pijuice)
- pq-cli
- nomadnet
- python313Packages.bpython
- python313Packages.hachoir
- python313Packages.mitmproxy
- python313Packages.http-tools
- python313Packages.pijuice
- python313Packages.pudb
- python313Packages.nomadnet
- python313Packages.recline
- python313Packages.term-image
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-satext
- python313Packages.urwidgets
- python313Packages.urwidtrees
- python314Packages.bpython
- python314Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.nomadnet
- python314Packages.pudb
- python314Packages.recline
- python314Packages.urwid
- python314Packages.urwid-readline
- python314Packages.urwid-satext
- python314Packages.urwidgets
- python314Packages.urwidtrees
- s-tui
- python314Packages.term-image
- sabnzbd
- scli
- stig
- todoman
- toot
- topydo
- trackma-curses
- scriv
- urlscan
- upsies
- vit
- wikicurses
- wapiti

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.python-fx
- python313Packages.upass
- python314Packages.upass
- world-wall-clock
- mobsf

  :white_check_mark: 51 packages built:

- arcanechat-tui
- hachoir (python314Packages.hachoir)
- auto-cpufreq
- mitmproxy
- mitmproxy2swagger
- khal
- mongoaudit
- alot
- pijuice (python314Packages.pijuice)
- pq-cli
- nomadnet
- python313Packages.bpython
- python313Packages.hachoir
- python313Packages.http-tools
- python313Packages.mitmproxy
- python313Packages.pijuice
- python313Packages.pudb
- python313Packages.recline
- python313Packages.term-image
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-satext
- python313Packages.urwidgets
- python313Packages.urwidtrees
- python314Packages.bpython
- python314Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.nomadnet
- python314Packages.pudb
- python314Packages.recline
- python314Packages.term-image
- python314Packages.urwid
- python314Packages.urwid-readline
- python314Packages.urwid-satext
- python314Packages.urwidgets
- python314Packages.urwidtrees
- s-tui
- python313Packages.nomadnet
- sabnzbd
- scriv
- stig
- todoman
- toot
- topydo
- trackma-curses
- scli
- urlscan
- upsies
- vit
- wikicurses
- wapiti

---
### `aarch64-darwin` (sandbox = true)

  :x: 33 packages failed to build:

- arcanechat-tui
- hachoir (python314Packages.hachoir)
- khal
- mitmproxy
- mitmproxy2swagger
- mongoaudit
- nomadnet
- pq-cli
- python313Packages.upass
- python314Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.nomadnet
- python314Packages.pudb
- python314Packages.recline
- python314Packages.term-image
- python314Packages.upass
- python314Packages.urwid
- python314Packages.urwid-readline
- python314Packages.urwid-satext
- python314Packages.urwidgets
- python314Packages.urwidtrees
- scli
- scriv
- stig
- todoman
- toot
- topydo
- upsies
- urlscan
- vit
- wapiti
- wikicurses
- world-wall-clock

  :white_check_mark: 13 packages built:

- python313Packages.hachoir
- python313Packages.http-tools
- python313Packages.mitmproxy
- python313Packages.nomadnet
- python313Packages.pudb
- python313Packages.python-fx
- python313Packages.recline
- python313Packages.term-image
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-satext
- python313Packages.urwidgets
- python313Packages.urwidtrees
