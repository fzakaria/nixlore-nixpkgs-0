From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urwid: 4.0.11 -> 5.2.1
Date: Sat, 31 Oct 2026 08:45:54 +0000
Message-ID: <506794.c6541308187@nixpkgs.nixlore.dev>
In-Reply-To: <506794@nixpkgs.nixlore.dev>
References: <506794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506794#issuecomment-6541308187
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 506794`
Commit: [`58c6dbc464984034dac0f2cc19283f2dfcc55b1e`](https://github.com/NixOS/nixpkgs/commit/58c6dbc464984034dac0f2cc19283f2dfcc55b1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58c6dbc464984034dac0f2cc19283f2dfcc55b1e..pull/506794/head))
Merge: [`cefbb2a22d12c74742ba2213b39f24e2f393b162`](https://github.com/NixOS/nixpkgs/commit/cefbb2a22d12c74742ba2213b39f24e2f393b162)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41182070991/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04m3814nsgj4mnswia9wmhphv8pjkllc-python3.14-pudb-2025.1.5 \
  /nix/store/s6pwx2jx3q0nlvls5fm7p428lk044jl7-todoman-4.7.0-man \
  /nix/store/566v80dmk176sp61vcqy05j0fxfw3drd-toot-0.52.1 \
  /nix/store/d0il64q43sjl9pdphqxmf1bkwfql4d5j-mongoaudit-0.1.1-dist \
  /nix/store/ygnpkpvl6p51j79xb7i10kszrzlzi9rj-scriv-1.7.0-dist \
  /nix/store/5r9pifls26pn4d0hzyj7sdp99rmv151s-python3.14-mitmproxy-12.3.0 \
  /nix/store/8cpl3a9717ba362l9bbqnv9iiw0xawdn-python3.14-mitmproxy-12.3.0 \
  /nix/store/1bk9s1l9m4a9wm59skl4sk7yjizj2cj7-python3.14-urwidgets-0.2.1 \
  /nix/store/l4hdkvxzk74a0srg8q5yf3ppk8hid1b7-python3.14-bpython-0.26 \
  /nix/store/gdkcm0ah7z6ja4ywn6zkbl1l91w32kwp-wikicurses-1.4 \
  /nix/store/v5lix8x3ndj62g1rwzzcrcky0x20jx27-stig-0.14.2a0 \
  /nix/store/adnazwv9b9yngikqhn7cqhkclv83pgdi-upsies-2026.10.14-dist \
  /nix/store/w7x7gb3f197fz7d82v2a1048ncd42m4j-python3.14-term-image-0.7.2-dist \
  /nix/store/292lyis32wjgm24m7q3z856akkjh6lwr-python3.14-nomadnet-1.4.4-dist \
  /nix/store/67c4sqi7h45y6vid0ynxga925wv2aa3g-wikicurses-1.4-man \
  /nix/store/zmjgzfyy36rhpk1wilx52n32254byf6r-pq-cli-1.0.4-dist \
  /nix/store/hi69zimsffbgbxaad3mbczvz2x1wl4zs-python3.14-http-tools-6.0.1-dist \
  /nix/store/cyrpi55i46f89p4hfjcbyql28qjaj3gl-python3.14-recline-2026.5 \
  /nix/store/hwv6yg49lhv66kfdy89pm9a5538d31i0-python3.13-recline-2026.5 \
  /nix/store/7j1l8jh0m9zkj3xbnh0hfk50ridq4s74-python3.13-urwidgets-0.2.1-dist \
  /nix/store/4qmh6zkw7iqc33jd913wp0qg8p50nd5q-python3.14-bpython-0.26-dist \
  /nix/store/mnjrkksp5qkk102c7hg6s34k7g4rp0md-python3.14-urwid-readline-0.15.1-dist \
  /nix/store/d40n74hjri3bww1sjp2gd4mmf6gq48kk-python3.13-http-tools-6.0.1 \
  /nix/store/2j8h5k2azw5rdw6c9a0fpiz751mg3ihh-scriv-1.7.0 \
  /nix/store/wj04bbz2dc4fj2mvm64bv30ai7zd74cf-upsies-2026.10.14 \
  /nix/store/ghk08r8dkhv13allv1q2579m5wa6r602-python3.14-auto-cpufreq-3.1.0-dist \
  /nix/store/gw5blprz38d1328xlbl1w4a6w04m3zwd-vit-2.3.4-dist \
  /nix/store/435szk9i0qqikrv76gm2vdmf7a429rhq-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/l8igm15gv18x3i5sabkfwvakmh2lr8fc-python3.14-pijuice-1.8-dist \
  /nix/store/gdivkxcj4ww9dr4yk00pvwf7gnw5qfn3-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/f42mr43wl7sy85dl4c8zjlqlhdp1b2h3-sabnzbd-5.1.3 \
  /nix/store/idsf5ngpxjwq11478n6chjp4hn87vgc8-python3.13-pijuice-1.8 \
  /nix/store/85d9qnvixlpz4x6cr3332kaxj55sz3wi-python3.13-term-image-0.7.2 \
  /nix/store/3ym53dvp7vjzqhrcylrxzv56kjc05d1v-python3.13-nomadnet-1.4.4 \
  /nix/store/vm2wrybww94swcf7i0qcvgqm9227xhlm-python3.13-urwidtrees-1.0.4 \
  /nix/store/2k5cj7hy7yfg1qp8l8gdy5n594fxh0qk-python3.13-bpython-0.26 \
  /nix/store/gb68clp7cm43iw656kcpmamrlsbhavw7-python3.14-http-tools-6.0.1 \
  /nix/store/hqlbnvdrr8jcvmrbxc4pinwv2s4kxvzs-python3.13-mitmproxy-12.3.0 \
  /nix/store/v3sd6kcvyhgy6p03l1fb4qfngi6s3jp5-python3.13-pudb-2025.1.5 \
  /nix/store/568p0dcq3wy8i9a9x7rsgrd76m7sx039-python3.14-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/syrwbiffnnj0xbli0lj72fb9sl26qyjd-mitmproxy2swagger-0.15.0-dist \
  /nix/store/wsf36v7zbnkxcawjsxjghpssrljwnyz8-python3.14-s-tui-1.5.0-dist \
  /nix/store/0zkyja86pwfyb18h6qks4pw7clkg201i-python3.14-hachoir-3.4.0-dist \
  /nix/store/lv4161yil159bd1jcpin8gk7kdcslmkj-python3.13-nomadnet-1.4.4-dist \
  /nix/store/3g76sh1aa4sgxixrqs84h2s8qvmm49dg-python3.14-recline-2026.5-dist \
  /nix/store/ai1mpsrr4sv7i9xnck3gp2a64pz9yxn8-python3.14-urwid-4.2.5-dist \
  /nix/store/64wlglf70wqg8q9c9xgfp5zcjd5k5al6-alot-0.12 \
  /nix/store/sm29vjdxh5cs3l2pvz1fjfm1d7byh70m-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/pa7zk3idxpcj6r77rn9sa4ymm72pf4di-arcanechat-tui-0.12.0-dist \
  /nix/store/sykp7wjbvf0x80rk26yawvc2wsysk2fl-python3.13-bpython-0.26-dist \
  /nix/store/n07npp079rk6l6w581vvqzc46cj2sxma-python3.14-nomadnet-1.4.4 \
  /nix/store/wa888kyky17qniqqlcvxa8ddqp4ibwnw-python3.14-pudb-2025.1.5-dist \
  /nix/store/wfppp4bg7ziddd2mjdr11bdy2l7z38gk-stig-0.14.2a0-dist \
  /nix/store/xdi44q57czc7q8xzmr2w297xcmvp52jr-python3.13-recline-2026.5-dist \
  /nix/store/09pmv8433qj0xvcalbapj2al3bbwwp2i-python3.14-hachoir-3.4.0 \
  /nix/store/y6g6wyrrh4hgqqxgvnidvbqzviqzhspj-python3.13-urwidgets-0.2.1 \
  /nix/store/8jqyn5jn14g6jdf6fc55qwnks8fwrbp0-python3.14-term-image-0.7.2 \
  /nix/store/09w8lcz9yjnh21cvvnyhhgy6kgr7nin6-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/k1hspcdagi6vzindkgxk94xzz8ibxg2a-scli-0.7.5 \
  /nix/store/msdk0grlwz0q31p2vn4pqcq4jxgwbw66-python3.13-hachoir-3.4.0 \
  /nix/store/z4b2xlji1j30arjafna2vcixy6xqa26i-python3.14-urwidtrees-1.0.4 \
  /nix/store/av1njz98iidfk6fvhbj479zwa7xncs9b-python3.13-term-image-0.7.2-dist \
  /nix/store/g7gwkckqln663l95apk5rhazmpr9mcc2-python3.14-pijuice-1.8 \
  /nix/store/j5v5w4pgs0r4dm3xppshd0r5dxs4p8yc-python3.13-urwid-4.2.5 \
  /nix/store/lf50ngcp19my7jxi0p0bga79v0n0cip1-todoman-4.7.0-dist \
  /nix/store/92ap55646fv3d1hnvhzd250hyqhq84xn-trackma-0.10.3 \
  /nix/store/i2vgk1pl9jaz379597w6k626r6i89h8b-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/m55sy9nq9zdvjlc3fr4xb5c7qq61rjnk-python3.14-urwidgets-0.2.1-dist \
  /nix/store/kpbrx88pzk7xlxvibc56idksvd9wyk3z-python3.14-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/dm0vknf8kbz8cmaahaz4rzh4pzwacgw5-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/kyp4zyynz95llgby73n7bs2h6yzc5jan-python3.14-urwid-readline-0.15.1 \
  /nix/store/pwm01vc8pznvllsxxliajcm3vmwgmqf2-arcanechat-tui-0.12.0 \
  /nix/store/6s3vdgk48xqvv4pxqx7a6nipqsfdaip2-vit-2.3.4 \
  /nix/store/zz814kkd0k4sg4fdr8ybx3sqadywjkrd-python3.14-urwid-4.2.5 \
  /nix/store/8ls2zyd03qgbc4xz0w9h2ma4qa3p42wk-topydo-0.16 \
  /nix/store/z0rxjcg3mgvwsqi121axbfk65gjjil1m-todoman-4.7.0 \
  /nix/store/kgw55gb063wpbqjb4bpi0x8q38hlaywj-python3.14-auto-cpufreq-3.1.0 \
  /nix/store/impj9nqq1hq7iyw1bbrf181qf2n7i2nd-pq-cli-1.0.4 \
  /nix/store/c0gy74qqzbvxjp0wsnrx3vhijdd6xphg-urlscan-1.0.9 \
  /nix/store/i53w7vvcyh8y4jrliqhqsgfasppm0hfy-urlscan-1.0.9-dist \
  /nix/store/p9zidvswxfj1i8cnyjv7kmhf8kgls9rw-trackma-0.10.3-dist \
  /nix/store/q48pz9csldbz41c9nw6kna8kjcsrw8pv-python3.13-urwid-4.2.5-dist \
  /nix/store/rgrm2l7z8gm698fvpf9n56z2fghfg19z-python3.14-nomadnet-1.4.4-dist \
  /nix/store/x9vrpavrjz14vz603cc2ns0cy3ihp1a4-wikicurses-1.4-dist \
  /nix/store/27ya0px3h8ix7z3k2ii9imlfbzkdii7c-python3.13-hachoir-3.4.0-dist \
  /nix/store/z1aixjymawjr0xrs5q5z0kvg1dm16f12-python3.13-pijuice-1.8-dist \
  /nix/store/mgfjiqxmqncyfprp67ky22q1j09s1bhz-topydo-0.16-dist \
  /nix/store/f4pljg1li2z7hy75zbh1xmc5sfjq9k22-wapiti-3.3.2 \
  /nix/store/1ii1gw9csg9h1zr60r6jax81xfm01ddv-toot-0.52.1-dist \
  /nix/store/26v9hlf9savvsfn9zd9lqq604b9jkn6i-python3.14-urwidtrees-1.0.4-dist \
  /nix/store/vipb4zwvpmnsa77jipmh6gnnsvmqrx36-alot-0.12-dist \
  /nix/store/5c2y9amn3ymncca32pi825czba9x7wg2-python3.14-nomadnet-1.4.4 \
  /nix/store/1d76421vi08z09qsas0xx0s1s2770431-python3.13-urwid-readline-0.15.1 \
  /nix/store/5ibfx3zbcxhynr4jk07wy64zx6774gy9-mitmproxy2swagger-0.15.0 \
  /nix/store/hgcrcxlcx5j21b6sfpfr3lxdf6qdhp4z-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/8c8a0iwi6xvj0s5grx2742pxz98xqrzv-wapiti-3.3.2-dist \
  /nix/store/3rmi46pzvzyimljn2295il3s9xjsky2i-mongoaudit-0.1.1 \
  /nix/store/58198wcxrl2v2z542fgb70fyx7kfgqj0-python3.13-pudb-2025.1.5-dist \
  /nix/store/8f33a8r3dn0pq5njqhgsjy4yvl5ziz86-python3.14-s-tui-1.5.0 \
  /nix/store/b5izimz86fl07ki5yf22xd2sb592zf5q-todoman-4.7.0-doc \
  /nix/store/bz2412q8six2qlx9l59nsyi2h08l9wnh-python3.13-http-tools-6.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2n5xg4skkpmpw307w6cs65975srwx3c-python3.13-hachoir-3.4.0 \
  /nix/store/qw23cf745dal9qmgv92y4ssgy6pgdfhy-toot-0.52.1 \
  /nix/store/3vhrj7wxjq5h2apimqdgzbigqkyqrwwz-python3.13-urwidtrees-1.0.4 \
  /nix/store/6msj8c6ffq9r7k1vzqzw1hgafxxwlmhl-wikicurses-1.4-man \
  /nix/store/ir9hg95mnan82qzafvc4minsw3zggkgj-python3.13-mitmproxy-12.3.0 \
  /nix/store/0v1nxhvf557450zmjwgxdr470bnqaxv3-python3.14-http-tools-6.0.1-dist \
  /nix/store/idvhsr024zjhv7ybdkmgya33f99xdlc5-wapiti-3.3.2-dist \
  /nix/store/0ivf97wnnhapvsdwqvclgv355gxzv2v7-python3.14-mitmproxy-12.3.0 \
  /nix/store/5pmyg38s0gacl1fiia4639z6hrqqxsxv-upsies-2026.10.14 \
  /nix/store/hhhldx6ywfbc2bx4knpkvlc60r65f09d-python3.13-http-tools-6.0.1 \
  /nix/store/7daxs9ixgd00mn89gnsgla5dlz1z4ang-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/pdwhd684r8nr9hvvbhjka0xkm6k6yx5x-python3.14-recline-2026.5-dist \
  /nix/store/2by7zmxyffh2c6plnklq5gmagmq31qfl-arcanechat-tui-0.12.0-dist \
  /nix/store/rhrigc96laknflhijj149vd8yjiaznwd-mongoaudit-0.1.1 \
  /nix/store/fpwr7rk1y9lpvqc7chy9fvdbg82xqay7-python3.13-recline-2026.5-dist \
  /nix/store/lbr7js2f0w2wjx3hyf6h3r9krsja9g9a-khal-0.14.1-dist \
  /nix/store/4c52khkw0i6bn6g2pppd8r44yp8cgary-python3.14-auto-cpufreq-3.1.0 \
  /nix/store/0q30p0kh33c011wxhcb8ndbhsfp5cpw4-python3.14-urwidtrees-1.0.4-dist \
  /nix/store/smlf8smd024yjxszgrdvcvk2pn2b7py4-alot-0.12 \
  /nix/store/jhb3abjhybgpw1a5c4lg92i1zl67fbaw-python3.14-hachoir-3.4.0 \
  /nix/store/3spjcnbsk69zaw768mkrca2c4r7gnvgy-urlscan-1.0.9 \
  /nix/store/0wjbz8vh6m90l7yw9gr458hi05pmcpd9-pq-cli-1.0.4 \
  /nix/store/dz0wwrsklxvvnwpv9fdqmmvnjadg7zrs-python3.14-nomadnet-1.4.4 \
  /nix/store/v5l7x0df0zawv9j6anx0aiga8d6nhhkf-python3.13-pudb-2025.1.5-dist \
  /nix/store/yg2f668j1jyxdr1abdlrd88ybsbpn3nz-python3.13-term-image-0.7.2 \
  /nix/store/3l4w8i4j2iykqgcixxc2kx8awlwiyan6-python3.13-pijuice-1.8 \
  /nix/store/mhnzyf6a5dp3nap6pqkjdzd7m5g6kwkv-python3.14-term-image-0.7.2 \
  /nix/store/8iym4zq7knnwxb1gwanqc3mkg081r4bx-python3.14-urwid-4.2.5 \
  /nix/store/az9afhnvqwclrch5vlaama96c1sw5q3v-python3.13-http-tools-6.0.1-dist \
  /nix/store/lyldp8b0mlwbrf11jcpaymf8v25phg3c-sabnzbd-5.1.3 \
  /nix/store/vwik4yr67i7wsabliyv11743kxa8cq6k-python3.13-nomadnet-1.4.4 \
  /nix/store/0a22ifq66gjx5540kzpj07i8akz50xhi-python3.14-nomadnet-1.4.4-dist \
  /nix/store/zl0afplkilqv4yjvd3x3h9kacm3y515i-alot-0.12-dist \
  /nix/store/95hi9c7pw099gsc4n5zk0rjwbyfy8bf0-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/6a7lah9p6hbq08chrb2hb5lj3ias96kw-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/v5px49qc5gd73vkgrpj5zgf6p3c748yd-python3.13-bpython-0.26-dist \
  /nix/store/xh33g43kqqklv5rq03xyqyqaijxjhgaz-python3.13-hachoir-3.4.0-dist \
  /nix/store/m1h89wz9yjd4cmkb6xlldfig4dbsc9bg-mongoaudit-0.1.1-dist \
  /nix/store/v5y3s0p4nh4yyli5z5jq25c01gqlsry4-stig-0.14.2a0 \
  /nix/store/0zcr96mp7lrljzr9zcrc77plvng706g1-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/kaqkjxq6ksdb35x11jf71zql3b8ndmnc-scriv-1.7.0 \
  /nix/store/g62m37nw7rh9fa8dni53rklqycak6rkl-urlscan-1.0.9-dist \
  /nix/store/xr6vgq452d2ncdvbgpw5mq4ppr22ks2c-trackma-0.10.3-dist \
  /nix/store/k1kfvs7xcfmawlx8yqkqjphr47zbzjim-python3.14-recline-2026.5 \
  /nix/store/aix00nxn5wbzr8rxkc5vrhmajklc56lq-trackma-0.10.3 \
  /nix/store/3yjdkapkz7zb1kwa4hygjsxjjdw8k3i9-todoman-4.7.0 \
  /nix/store/nwl9nzjann3g76x3x1dzqhn91riim2x5-python3.13-pijuice-1.8-dist \
  /nix/store/89f1wpqkfr1fs1r2zimrf772r09hrkx4-todoman-4.7.0-man \
  /nix/store/m2pjc2l74769z3w5m2q7mk5aljp9s48d-arcanechat-tui-0.12.0 \
  /nix/store/nvqqpqyrjhi2bxnnc988dh7lhjcs0683-python3.14-urwidtrees-1.0.4 \
  /nix/store/cy5xkiqmkh69s5pbi7fzclf00m7n32mj-toot-0.52.1-dist \
  /nix/store/bbp2m2mwnwrnr1s06lr5xfs91igdkr3n-python3.14-term-image-0.7.2-dist \
  /nix/store/3ka3jng35w16hg98az6a9g1mgm8d8ysf-python3.14-pijuice-1.8-dist \
  /nix/store/a08mz2g19bh5bx5x3h5mps120n2s2na5-python3.14-hachoir-3.4.0-dist \
  /nix/store/1rvwrqzc9czv2wak153gbz70nns9fmpj-khal-0.14.1-doc \
  /nix/store/lphgq615h0dl4wyghrcpb4y2haq927nh-wikicurses-1.4-dist \
  /nix/store/nphcw8xf2m5ang0v64k8scc94l71zj6b-python3.14-bpython-0.26-dist \
  /nix/store/jfj5dx1xda9c2qwyh0hkc6amx5f4nxm5-upsies-2026.10.14-dist \
  /nix/store/3dy1kcnl433jh124pn3d4ilr2pbirr28-python3.14-urwidgets-0.2.1-dist \
  /nix/store/75alz6ixcj1y4ij5lgny2hw726mjb0j9-python3.13-urwidgets-0.2.1-dist \
  /nix/store/0zixlrpa644kkgzkps62fpxb2ycgknpj-python3.13-urwid-readline-0.15.1 \
  /nix/store/5kzdnk8772mh5lamagjvh0cq0763qxbn-python3.14-s-tui-1.5.0-dist \
  /nix/store/9akzzdjaww1ivagph72h6wbb6knbi6lp-python3.14-pijuice-1.8 \
  /nix/store/gfdzd2s8i92zsldvc4fgdkam9qq2ywzl-python3.14-auto-cpufreq-3.1.0-dist \
  /nix/store/aa3xp6s59pwglxr4k2wk5hw15w6dknah-todoman-4.7.0-dist \
  /nix/store/l2jmbkiaw1pk5pqs8dd971vs3ajyq590-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/163f9gyvysckx230vp1xrfiqg72jsmxl-topydo-0.16-dist \
  /nix/store/jqlk29wb5fnix6bzaa7iwfwbr6r7dp4d-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/dd8iv8v20gng0a5j0ygidx13rs0b27i6-scli-0.7.5 \
  /nix/store/cq1lz616y4d6h91a51a50fqbpma7h7wc-python3.14-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/m69khc1wqpadqjdppi7c2a0c7cipxd82-python3.14-urwidgets-0.2.1 \
  /nix/store/z5fmjpcsmcl23aj43a9i2bf72z9m2xhi-python3.14-pudb-2025.1.5-dist \
  /nix/store/lhk4w331fkg3p920wrigbnd3lpnv8v7m-python3.13-nomadnet-1.4.4-dist \
  /nix/store/d1mrn7vpssnr4dchrfpmv2c6mmcgi51p-khal-0.14.1-man \
  /nix/store/s5ij6bx4avqx6gx4z03g3jqc4r2phsdi-wapiti-3.3.2 \
  /nix/store/0mdh37643cl66zfnfz6dcqxbc9kbxzm6-python3.14-bpython-0.26 \
  /nix/store/53h6ash878sj12665hfqdk7sshk1c99w-topydo-0.16 \
  /nix/store/zfzx82amq6g50jn5ks9ivnh32dsx9c9z-python3.13-urwid-4.2.5-dist \
  /nix/store/whfd0h8s3n6kyfyb4vdxl3isf9c574bk-python3.13-bpython-0.26 \
  /nix/store/4a704rjizv4k6k39477fygw14msd98v3-python3.14-mitmproxy-12.3.0 \
  /nix/store/dds0ayb801g6r62bfhbxfg6sdxhj24ac-python3.14-pudb-2025.1.5 \
  /nix/store/kv6hap2zjmzzm950wm3inb3740z37sc7-python3.14-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/5q63k4gng5zrki7bsxz37w6ia5a8fx5g-python3.14-nomadnet-1.4.4 \
  /nix/store/dw2sxcdv1vn5dfylfqk50vf48x6n9fww-python3.14-urwid-readline-0.15.1 \
  /nix/store/q8yci923hcbrs1y2f6qq4cv9w7an5k07-wikicurses-1.4 \
  /nix/store/89f0d6lsc4dhvnvkxvn6sh03m9hdysfh-python3.14-urwid-4.2.5-dist \
  /nix/store/bii93fi4hs8sacan359wwjhm35y9r99s-khal-0.14.1 \
  /nix/store/g2mgpz3ifcxzyr3cwagvhw2jfhw25x17-pq-cli-1.0.4-dist \
  /nix/store/2hjhdki0yymmd7jwnjjv781pmcyabyx9-python3.14-http-tools-6.0.1 \
  /nix/store/n1w571s6y7cfmi8zxl2q8pgcx43cans0-mitmproxy2swagger-0.15.0-dist \
  /nix/store/9m7hwz1cj6xv8akwx2c55bb6xa8bizl3-mitmproxy2swagger-0.15.0 \
  /nix/store/78kqssm0wg75w5q3fj240x82b8r7ssr9-python3.13-term-image-0.7.2-dist \
  /nix/store/gxhcl0xhwvfgyzqq8pi5jddar1wmw5ih-python3.13-urwid-4.2.5 \
  /nix/store/i0i3hnlyzxrx0xgpdfwzfjn3z8pqj0d3-vit-2.3.4 \
  /nix/store/m2kxx6v7sj2kl4myns7z450g47613sd1-stig-0.14.2a0-dist \
  /nix/store/kvjw16dz0drlgg5wjvsca79ciksvkvxd-python3.14-urwid-readline-0.15.1-dist \
  /nix/store/rx0pq994zxxw6a0rn4caxls3pki2l90j-python3.13-pudb-2025.1.5 \
  /nix/store/qng8arph7dqmkmk6q7firdadx5zh2nj7-python3.13-urwidgets-0.2.1 \
  /nix/store/6rmwvsq74323nd6knw43nmxr7rmvya8d-todoman-4.7.0-doc \
  /nix/store/15vpw6h3xn3b8234c2d78iza268vijih-python3.14-nomadnet-1.4.4-dist \
  /nix/store/n3qkrr8vvvfpj5v37ykyyagcpr5mw8dz-vit-2.3.4-dist \
  /nix/store/8nvyk72cmvi98a0kadzyikg66azlwpn5-python3.14-s-tui-1.5.0 \
  /nix/store/wxmq1kd4h27mykw5g4j3dw54cb5891fg-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/fiyw34l3fn3pbmr1581v5f34fjnjmjn8-scriv-1.7.0-dist \
  /nix/store/41mpmdn4r33nlplqkz2drla13vyybrxj-python3.13-recline-2026.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6y4z79ax1qbsfc3wy375pvrhfwr4r7c5-python3.13-pudb-2025.1.5 \
  /nix/store/si2qb2hqcf57hmw00frzjj7ixjf52q49-wapiti-3.3.2 \
  /nix/store/cpk779mm4adcfw337ii556644yp62ckv-python3.13-urwid-readline-0.15.1 \
  /nix/store/q4d0svn53f3l8rvxk172awrcz1r5z1hk-python3.13-http-tools-6.0.1 \
  /nix/store/d5d4w36mjjgw3k3q6allz0k4sm342y94-python3.13-http-tools-6.0.1-dist \
  /nix/store/x1p8w81rwzmg4k1ylbf6jkmlh5k85j85-python3.13-nomadnet-1.4.4 \
  /nix/store/5s72w7h3vnfgsn8syfl06ip857ny70nk-urlscan-1.0.9 \
  /nix/store/iaa53i57x950qkzicc3w1hb29jhc8gyi-python3.14-urwid-readline-0.15.1 \
  /nix/store/0h3739cv2frs9mrdwdqvzlv9in22ny8m-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/m8640ckqx3gsljlzjz5m0dc9ylf9iqpa-python3.13-recline-2026.5 \
  /nix/store/7nrbl6aw5l552qx0zln01m9say5k2ikp-python3.14-nomadnet-1.4.4 \
  /nix/store/8z63xivc2ylyg868hzqwxqmy4p0b67fj-python3.13-urwid-4.2.5 \
  /nix/store/1vvzy3kg359byhh5llcm3dv82dyms5k7-python3.14-hachoir-3.4.0 \
  /nix/store/q4y03sfyv8w4x4x302pdpibpwclaqndq-python3.13-term-image-0.7.2 \
  /nix/store/zlwpv76dc1xn18fqslh3fgpg6pqg5gir-python3.14-urwidtrees-1.0.4-dist \
  /nix/store/hmx9xrw1x0wvab4vl1x88x30vz1y52gs-mongoaudit-0.1.1 \
  /nix/store/0aairbx29yi52p7d0xi64x1ilda1dsx2-pq-cli-1.0.4 \
  /nix/store/qf6h043czbmi80qwv2gdrn3yzxf90cvi-vit-2.3.4 \
  /nix/store/9pwk7s1nlj9n5343zg7sb9zpqbccfbm9-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/yvdpnc0qhpjxawxlrx15zw5qi2hm17k8-scli-0.7.5 \
  /nix/store/83gl6c63rzka60lffjnkmkx633fmkm3k-wapiti-3.3.2-dist \
  /nix/store/y05ni71pzy3vkgdaxqy39xcvl1cgn3rq-python3.14-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/pmhm6faad2kypfa1h1zsy83mf5rg9yjg-stig-0.14.2a0 \
  /nix/store/qbyrk35kdizx6cvnza1j621xaqzan46f-khal-0.14.1-man \
  /nix/store/i8dyq7cwnpn2py6v02mlpiipz84l5mc2-arcanechat-tui-0.12.0-dist \
  /nix/store/279gwk53dbygs6scq32r08c8f009b0n3-python3.13-term-image-0.7.2-dist \
  /nix/store/4jyl0nd8gfgjl4aqw5fxij78zvxa68r7-python3.14-recline-2026.5-dist \
  /nix/store/795arj7l8fgl6ksyp08i6mw39rr5p45b-todoman-4.7.0 \
  /nix/store/sa95amqmafaaxydlb3icjjvhmswmvdlf-python3.13-urwid-4.2.5-dist \
  /nix/store/x9b7sc9ah5j89fp0yf2xcy0d7mfx241m-toot-0.52.1-dist \
  /nix/store/dr6qzig4blpg179chfjcmwmrf92i96hp-khal-0.14.1-dist \
  /nix/store/jd2w5kvrr4j0sc82g2wli9qhhlch1005-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/cw2w929ysvr51h666cjws2qmxqiqml0a-python3.13-urwidgets-0.2.1-dist \
  /nix/store/62rbixzkywvidm3pc01djbnk7f4xhryj-python3.14-nomadnet-1.4.4-dist \
  /nix/store/8i0kqnyc31j3g27lykd45rqrpmvg89qn-python3.14-recline-2026.5 \
  /nix/store/n576yha8q8hscpg1z1prrcfkzjmjpqr9-python3.13-python-fx-0.4.0 \
  /nix/store/shp78nniajn1qlbwhv90dqvl1y7xrkka-python3.14-urwidtrees-1.0.4 \
  /nix/store/ayihb84cnzjrqgpm1fywacsx3b8mpx3n-python3.13-nomadnet-1.4.4-dist \
  /nix/store/5wf92fnmyzcl436j92ql6ddxp7hxhxhc-python3.14-nomadnet-1.4.4-dist \
  /nix/store/l6dvld6626psbzicqa1v1ccz57gvw6mr-scriv-1.7.0-dist \
  /nix/store/kwq0zcd68yylm3w9ygp9cp04fkg94873-python3.13-hachoir-3.4.0 \
  /nix/store/zj630z8dqzbv44mc4pz98p32cgr1sylz-todoman-4.7.0-man \
  /nix/store/66jyp3qzwikqhxs709xbby9bqim48838-wikicurses-1.4-dist \
  /nix/store/ki46iznph8f4pd62bj366z2q8siwa813-python3.14-urwidgets-0.2.1-dist \
  /nix/store/mjjr4ci899j054c076h8kqwzfj6ss3hi-python3.13-python-fx-0.4.0-dist \
  /nix/store/rrm00bgbmawmch79jx80a6k3996yyvd7-python3.14-term-image-0.7.2 \
  /nix/store/x6kzj4fm31264v2ljq74328hwzg13a3a-mitmproxy2swagger-0.15.0 \
  /nix/store/81lzaz0pr2c1h0fqgq5wypva1xc6df4k-toot-0.52.1 \
  /nix/store/yy71cklrb8bh1yz5xrlk6n33i8475nzw-wikicurses-1.4 \
  /nix/store/qrlf8w9biin55gs3jm41qv4cgcpassxw-arcanechat-tui-0.12.0 \
  /nix/store/wqrizgm0nfyscwrw00lcm6ifj40r8syk-python3.14-term-image-0.7.2-dist \
  /nix/store/mgyypg100aarlavfv3m2yzgl53bpjyil-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/48d1iv8smrgyczd40mm0b185kls8a4rv-stig-0.14.2a0-dist \
  /nix/store/0xih6gyqsfwchycpxi05s9rg45ph3a8r-python3.14-hachoir-3.4.0-dist \
  /nix/store/pq7bxlh7yfni7al5p6lh6l4f5hv55vp5-mitmproxy2swagger-0.15.0-dist \
  /nix/store/shn24vj9jhsdnl50b7wpj3bhgsxiyjl9-vit-2.3.4-dist \
  /nix/store/d8mfaf7n6yq05d09qghsj2hfgwwpff8q-python3.14-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/g9sh4fd5y4dhad76jlp2sj8lilmlissx-topydo-0.16-dist \
  /nix/store/arnyjzcs6igdk7awpsr6gc6sjl6hw56a-python3.13-pudb-2025.1.5-dist \
  /nix/store/qr8rh26v51g1sc2lmlffl4xn5q3jx798-python3.13-recline-2026.5-dist \
  /nix/store/i3qh25jirg7x5y355wcmac9xp1gwlpjw-python3.14-mitmproxy-12.3.0 \
  /nix/store/s7lw19w0cnarw7bvp6344vlhdsaa0j5k-khal-0.14.1 \
  /nix/store/k19gf0ilpdnjksvz2ggbaw1fsf6909hr-python3.14-urwid-4.2.5 \
  /nix/store/dr94z9imj2lpy15vkjqpccr5lvpxbvwc-urlscan-1.0.9-dist \
  /nix/store/nd81ncxxmgib6pl6jr5w8s0w93manyym-python3.13-hachoir-3.4.0-dist \
  /nix/store/n8hhizmgnxr5ws7f0g4n5jlrybh1302m-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/ys02xdcq97bcaa4wm5d4vsmmfysjqqyw-python3.14-pudb-2025.1.5 \
  /nix/store/k5khrjnmxd7ngh94bnqmxy3c0c7qhbdm-wikicurses-1.4-man \
  /nix/store/g27r4f7rr4wmr9l5sxw8n0jpdk0xmgq7-python3.14-http-tools-6.0.1 \
  /nix/store/xl7nndvl4db711big1v8rnz7ymj3qsnv-python3.14-urwidgets-0.2.1 \
  /nix/store/n519xfdd3c268gx0jswiq00c70sxbyh3-python3.14-nomadnet-1.4.4 \
  /nix/store/5qc3x2846xgpzc2z9lfykrdvpsj1a1fd-python3.13-urwidtrees-1.0.4 \
  /nix/store/0xd6nbknprakjwsvfw4a2wvz1xq9jfix-python3.13-urwidgets-0.2.1 \
  /nix/store/akxfmxa9yjfkgdi21fv27l9zcnm78gj7-python3.14-urwid-readline-0.15.1-dist \
  /nix/store/fv2b1ls2d3mkcsildbwczlzh7984gz4i-python3.14-http-tools-6.0.1-dist \
  /nix/store/n7n2ywkwqy9lbw0gax36wa7a07fj7ck9-topydo-0.16 \
  /nix/store/6137cs8s7k9xsfii14rdmh8mard2wr37-todoman-4.7.0-dist \
  /nix/store/krfr44lrnn9m16kq1srdsjz2c2lp6d2s-python3.14-mitmproxy-12.3.0 \
  /nix/store/79i804g1c67v2n2x5jwh60ggvav6n2c4-khal-0.14.1-doc \
  /nix/store/wqp0dxmia8gwwcsb9v0xbfxmsl12b5vr-python3.14-pudb-2025.1.5-dist \
  /nix/store/wzsg81bm7mmavzqmlshzmb1ckc8x7kvp-mongoaudit-0.1.1-dist \
  /nix/store/j2yw8zm2yc6gy7bdwvqdj69gi3f1h6am-python3.13-mitmproxy-12.3.0 \
  /nix/store/jw6saxsc0paiws2lbp3gphf72dpj1xdi-todoman-4.7.0-doc \
  /nix/store/nd7fa0m8hy8zyx6klh0bhhhzjxs7vx64-python3.14-urwid-4.2.5-dist \
  /nix/store/rwi960xvlig32ns6xi9bsglwrc6ac48z-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/sznirsac8k46xkms3yqzqk027ld5rnx6-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/p5jy3wg5i9npdcixqw8jn66z8la2pxhm-pq-cli-1.0.4-dist \
  /nix/store/pq7f0k6rksqz7d7l31jbkirfscshrzpv-scriv-1.7.0
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- khal
- python313Packages.python-fx
- python313Packages.upass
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
- python313Packages.http-tools
- python313Packages.mitmproxy
- python313Packages.hachoir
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
- sabnzbd
- python313Packages.nomadnet
- scli
- stig
- todoman
- toot
- topydo
- scriv
- trackma-curses
- urlscan
- vit
- upsies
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
- nomadnet
- pijuice (python314Packages.pijuice)
- pq-cli
- alot
- python313Packages.bpython
- python313Packages.hachoir
- python313Packages.mitmproxy
- python313Packages.http-tools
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
- sabnzbd
- python313Packages.nomadnet
- scriv
- stig
- todoman
- toot
- topydo
- trackma-curses
- upsies
- urlscan
- vit
- wapiti
- wikicurses
- scli

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.upass
- python314Packages.upass
- upsies
- world-wall-clock

  :white_check_mark: 42 packages built:

- arcanechat-tui
- hachoir (python314Packages.hachoir)
- khal
- mitmproxy
- mitmproxy2swagger
- mongoaudit
- nomadnet
- pq-cli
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
- scli
- scriv
- stig
- todoman
- toot
- topydo
- urlscan
- vit
- wapiti
- wikicurses
