From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.urwid: 3.0.2 -> 3.0.3
Date: Sun, 23 Nov 2025 05:22:02 +0000
Message-ID: <464070.c3567500471@nixpkgs.nixlore.dev>
In-Reply-To: <464070@nixpkgs.nixlore.dev>
References: <464070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464070#issuecomment-3567500471
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464070`
Commit: [`5b9bfb458c1d170c1c13106fdd84c79e36b3acfd`](https://github.com/NixOS/nixpkgs/commit/5b9bfb458c1d170c1c13106fdd84c79e36b3acfd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b9bfb458c1d170c1c13106fdd84c79e36b3acfd..pull/464070/head))
Merge: [`3eda4e8e30d39ed191451c1b14dac2102b354524`](https://github.com/NixOS/nixpkgs/commit/3eda4e8e30d39ed191451c1b14dac2102b354524)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19605989280

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464070-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/94zvdpp3a0k7h7vlaixs6m3nj1i5wh33-alot-0.11 \
  /nix/store/mpdkgy1c5xv5ryd4vdmkgr5ac3gpax91-alot-0.11-dist \
  /nix/store/d7m8sxpifx0risir4pi4f2mh66sqvrk2-arcanechat-tui-0.11.1 \
  /nix/store/li279rmzjp7dszp1c3gwj175bfhi1qzx-arcanechat-tui-0.11.1-dist \
  /nix/store/jxbq94hpz9dw18npz58y9ps5js7wyiiz-python3.13-auto-cpufreq-2.6.0 \
  /nix/store/91bmvj03wqhqkcwslq21p5l8jhpc3ky2-python3.13-auto-cpufreq-2.6.0-dist \
  /nix/store/pw6n6aj0q2l8j63qq5w389k9wxjx6ljj-python3.13-hachoir-3.3.0 \
  /nix/store/s47rznl35hf5wzbzv69m97cqnldxqq5j-python3.13-hachoir-3.3.0-dist \
  /nix/store/59gfsdbg148p4lyx5160bqjpkxzw4ss5-khal-0.13.0 \
  /nix/store/9zvcnnykqm9rn53qbwiwvdlvhrpycnlj-khal-0.13.0-dist \
  /nix/store/3ci34x4m5232ka0jx8ys734hiq0a3zd7-khal-0.13.0-doc \
  /nix/store/yy3lnfkacnw4dysr2dj174gpbwkci2wv-khal-0.13.0-man \
  /nix/store/la28kkxqji0fr7xsqzsm3m4as9n4svhc-python3.13-mitmproxy-12.2.0 \
  /nix/store/q0xx2hlgcnnkb9m6c5wl5ikdq1c36nwz-python3.13-mitmproxy-12.2.0-dist \
  /nix/store/wyiryyp4cd4dbnjkhg206hcm6fhwbnp7-mitmproxy2swagger-0.14.0 \
  /nix/store/5mkdyzl71ifcxw2qk577jvb9vyvqgfrb-mitmproxy2swagger-0.14.0-dist \
  /nix/store/x9w735pnyxzzraz7qqm3z0psb5avh639-mongoaudit-0.1.1 \
  /nix/store/828dak12a4aj87dywxvyx6yi4fnhp5mk-mongoaudit-0.1.1-dist \
  /nix/store/p1kvcsxspscbb43jb2znlzk47jvrmvgr-python3.13-pijuice-1.7 \
  /nix/store/fxkyk2qlvz14r4kaa2c79h7c37dpf7ay-python3.13-pijuice-1.7-dist \
  /nix/store/sqrp7fjpxkyf05i0nzf078n7f914ga3x-python3.12-bpython-0.26 \
  /nix/store/1mmv199sz12rx63mz1hqmp62wbqxbrb1-python3.12-bpython-0.26-dist \
  /nix/store/0jmz88g9iqxm1vgvsbq756y2jr9xxy7c-python3.12-hachoir-3.3.0 \
  /nix/store/54737yn67i6qa1jsjiy2s39y8d8bsm6s-python3.12-hachoir-3.3.0-dist \
  /nix/store/66bvg8y5szzranndmqxrffvrk5n52hh0-python3.12-mitmproxy-12.2.0 \
  /nix/store/arxb2fnf6acwx6zxbjgpw3rrg7fcjaz2-python3.12-mitmproxy-12.2.0-dist \
  /nix/store/fyn7w4jxs8n5aimk923xrsxq7fq5yb7j-python3.12-nomadnet-0.9.1 \
  /nix/store/pbxmwzchkff46dajd4mh05m600lpi0b2-python3.12-nomadnet-0.9.1-dist \
  /nix/store/gg8gdc887rii74dwlr1lyhw2x9j9a9hi-python3.12-pijuice-1.7 \
  /nix/store/igfg53x033kpd6483ib9haaqh3hrmygz-python3.12-pijuice-1.7-dist \
  /nix/store/1hja2j6hk3l4ig7mjzxg3dgrdpzfhixn-python3.12-pudb-2025.1.2 \
  /nix/store/8d6fjn3ylwm5z7c0zzg87fw6mqf5qf91-python3.12-pudb-2025.1.2-dist \
  /nix/store/20m5k205jf2881qsmnghiiwgz44sfqn0-python3.12-python-openzwave-0.4.19 \
  /nix/store/gxl5ry4vlaz3v4j0yvr3byrfnh5hlnzs-python3.12-python-openzwave-0.4.19-dist \
  /nix/store/khgjdy5bhbjndmv6y1aiqlxy4bp4f6ks-python3.12-recline-2025.6 \
  /nix/store/xb6jwlgfivmcw2gxw1h4025p1p0azcsl-python3.12-recline-2025.6-dist \
  /nix/store/qq6a239kcpwsl3vn9hj7z11rgcmayvpy-python3.12-term-image-0.7.2 \
  /nix/store/a172hcr93kpyg1a7rl3fydxpinjar7xb-python3.12-term-image-0.7.2-dist \
  /nix/store/6gaaingxmkfx7apqhjldv537fjx2zzil-python3.12-upass-0.3.0 \
  /nix/store/pzf0fx7fnra3csv0g2sldfl415ggjjh1-python3.12-upass-0.3.0-dist \
  /nix/store/8qhfdpmacr8qlw4mlcs17lr7xkw8wd8r-python3.12-urwid-readline-0.15.1 \
  /nix/store/iwvwag6gqbri16d4zjhxmz4k00gga5p2-python3.12-urwid-readline-0.15.1-dist \
  /nix/store/73nswkxglqjp0704j7rzdmyisjalp5kc-python3.12-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/k15qq050ql1cc16pcd5k71hw5g2nyg7q-python3.12-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/998pn56vxmkkhi9xqg4s9nh0yxl9hs1d-python3.12-urwid-3.0.3 \
  /nix/store/64qhqk5qwhj8zycp93p4sw2q29z4mpvj-python3.12-urwid-3.0.3-dist \
  /nix/store/7ziypl8xr57h521jigchj69n6xkc810w-python3.12-urwidgets-0.2.1 \
  /nix/store/5a6b8phpjm79v16q6syxjjh1zsdkdbw8-python3.12-urwidgets-0.2.1-dist \
  /nix/store/d3qcd72ba1j1r0h4lynfs9kx0y7b2pwf-python3.12-urwidtrees-1.0.4 \
  /nix/store/k180v04ycx5ijws9dbi57pi64fg4r2jb-python3.12-urwidtrees-1.0.4-dist \
  /nix/store/9qzj7zry0g9i0rbh3p54p4pwp705ci8v-python3.13-bpython-0.26 \
  /nix/store/bqkviirxkypxlsnz1gh7my4fpwrs29as-python3.13-bpython-0.26-dist \
  /nix/store/63jahm2dqzbgfjkw23hsg040hkvyngrv-python3.13-nomadnet-0.9.1 \
  /nix/store/h3k3b4wf3m8935sfnqi1hdb6x1v77dxn-python3.13-nomadnet-0.9.1-dist \
  /nix/store/l6lj4is5mdh51jx50gbvf35lyscf41yf-python3.13-pudb-2025.1.2 \
  /nix/store/s6msdcgrqpqwdi4h4r8wcpxqb6zn9ahh-python3.13-pudb-2025.1.2-dist \
  /nix/store/arhzwwx0j0iai4yg986r5pkig4nvg2fd-python3.13-python-openzwave-0.4.19 \
  /nix/store/hsa6y3bk2d3lm5mbj9pyyj6fj9ai19mh-python3.13-python-openzwave-0.4.19-dist \
  /nix/store/7h9zisrgcc3f0fg14y5f9rf904bcgx1c-python3.13-recline-2025.6 \
  /nix/store/l7d1xmmwsvlwpfikhrjj9bsi9821b2rd-python3.13-recline-2025.6-dist \
  /nix/store/afw7zc6s68kbb33ma3vn81kzrhwvg3im-python3.13-term-image-0.7.2 \
  /nix/store/gnf0jpvzr4blx8ayhm4ma3i1yjg3f2dc-python3.13-term-image-0.7.2-dist \
  /nix/store/kna3nlr2qyi1k76dlk95zr1mns8p3vrp-python3.13-upass-0.3.0 \
  /nix/store/0nc7zwwfmrz0jr5l8yabckz3rx96yjxj-python3.13-upass-0.3.0-dist \
  /nix/store/h4z1bqm83qxrcvcpy5glhl2xnafkbq5m-python3.13-urwid-readline-0.15.1 \
  /nix/store/mwiazlqkqsj39yhxwqhxz83phw8krc7b-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/4ndqlq2zlbv4n1xs7n1q451s6bcpkm96-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/7xrvgflr76pifsd0md26nllpgr43mhj3-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/iqj378hz0q662ixrji0kn5lh0vdc9lj9-python3.13-urwid-3.0.3 \
  /nix/store/f9k7l0vqw8wwvniqs4y1nrfvdwr3vd3n-python3.13-urwid-3.0.3-dist \
  /nix/store/43rvljqm96cwp98mfriqyff6vkv8rx0v-python3.13-urwidgets-0.2.1 \
  /nix/store/lkphqr61hs5wx3rwzqlkhhd6sb71jiqx-python3.13-urwidgets-0.2.1-dist \
  /nix/store/ahpjczyxqgwd4899qaw5yf30l4idr3hh-python3.13-urwidtrees-1.0.4 \
  /nix/store/iia7sy783vpxvbqn2c9bhxpa9hs86g8n-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/r4f41c22scmmf38l5xlsja1xx8fglw0c-python3.13-qemu-0.6.1.0a1 \
  /nix/store/74nsa7ivagyqxfsg4gkq7791a29ivjhj-python3.13-qemu-0.6.1.0a1-dist \
  /nix/store/cnki4rjh3vxpgbzbq8f65lbdkyrl082j-python3.13-s-tui-1.2.0 \
  /nix/store/sa3l6j4x1jhp25qy2rrw8k5w9scw2702-python3.13-s-tui-1.2.0-dist \
  /nix/store/741nrksw0qyzs7bz78i8bjv32bgi5k04-scli-0.7.5 \
  /nix/store/4hb69bp2qsw5pbzsv4lhrnfx1jrhy4hg-stig-0.14.0a0 \
  /nix/store/z19379d9cqm1kcrybh8ndpjxw8qairaj-stig-0.14.0a0-dist \
  /nix/store/6p7aicjxz8n171kbbv0qgk7m5zl53znn-todoman-4.6.0 \
  /nix/store/2vs35zsgbqc7ibgh71k4lll9gg8wvck0-todoman-4.6.0-dist \
  /nix/store/qxzz358prd0pb84n94gqdq23cnij7lsp-todoman-4.6.0-doc \
  /nix/store/z5wznrsqfsi3igy2s41isi9m5r7yl5vw-todoman-4.6.0-man \
  /nix/store/qnajv1lppnlnrh9py2pnn2qzdc0nlp9s-toot-0.51.0 \
  /nix/store/w1hkrd5ias7c1cfwm57jh2fcwr4ajy1z-toot-0.51.0-dist \
  /nix/store/0aq3r32qsndqc3fq417y8hdby2whk2c5-topydo-0.14 \
  /nix/store/yghxqpciyib8f32y94izk1kdfd1sk7zc-topydo-0.14-dist \
  /nix/store/463dva27lv1s7fdbcmq72s8d2inah04h-trackma-0.9 \
  /nix/store/nnj2v9y8v1lsc4p9sgnif2fbs086mc3p-trackma-0.9-dist \
  /nix/store/mlbmsz308ar3qksw16ryi0pfn8q1fm75-upsies-2025.10.09 \
  /nix/store/7wqfb6xbi2903q7n8pxk2kpysc30rwmq-upsies-2025.10.09-dist \
  /nix/store/abfs92c88qqrdz63xl3iyffgs96i343w-urlscan-1.0.7 \
  /nix/store/rppyn4lfghdl096qmmxx6npd9i3v1fbg-urlscan-1.0.7-dist \
  /nix/store/28cjvhy95v2zqqq2wimggm8glsz4bzlh-vit-2.3.3 \
  /nix/store/a0anyah26wx3gzxgprwjpb8wv5am54ci-vit-2.3.3-dist \
  /nix/store/20c8xc93zclajxzlgar9px8mknm8352f-wapiti-3.2.10 \
  /nix/store/4s7a1wl00gkg02ihfd6xjpfxkqqb0a36-wapiti-3.2.10-dist \
  /nix/store/ihc4831451zhs6fbfm9vdb13d75wc2r9-wikicurses-1.4 \
  /nix/store/x56kjgia679xs48zxj8bj44pcjn4z1mh-wikicurses-1.4-dist \
  /nix/store/9yr2hks1m4p168isp15570nlsgcn1m94-wikicurses-1.4-man \
  /nix/store/qgnb12py4kfiqkfqz0agx7x3p2m39f50-world-wall-clock-0.1.5 \
  /nix/store/08czpxd8yd35g2m7lgnmzbzxhna6qvz2-world-wall-clock-0.1.5-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464070-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2cyjz7fp9vfv0xvd7cbkzg5r1ih1y6h4-alot-0.11 \
  /nix/store/vjf7zv4smvdrl4cgh6fld0wln6ghjkr8-alot-0.11-dist \
  /nix/store/dm06djdb32akkzgszfis4g3z6nsyzx2k-arcanechat-tui-0.11.1 \
  /nix/store/2rkbrpj7gbb90sasrghrfjysyiv0zpzy-arcanechat-tui-0.11.1-dist \
  /nix/store/bqv29jz9dbw2lbrjak59p7yk1d9i732d-python3.13-auto-cpufreq-2.6.0 \
  /nix/store/76jgx45xbzwka0212x8aqf8nivlashw4-python3.13-auto-cpufreq-2.6.0-dist \
  /nix/store/gc7ikz3spbj4zl90793a6k21j4lx9brd-python3.13-hachoir-3.3.0 \
  /nix/store/kbvjl90y66zwbfg8g5xlyg6dbxkmskqg-python3.13-hachoir-3.3.0-dist \
  /nix/store/kcsxfvnwcp6r18rq3ji1jmzm1v256bry-khal-0.13.0 \
  /nix/store/87czfgd923k2zz5nh8kxz17w2v81zklr-khal-0.13.0-dist \
  /nix/store/b32s1rx739kyz2072lpqzq5418lkkg3i-khal-0.13.0-doc \
  /nix/store/9jlsa1szpygyag280ppi54vdxc2mc858-khal-0.13.0-man \
  /nix/store/yrpk3ca0kyp5vchb60jngznwjdnghy5z-python3.13-mitmproxy-12.2.0 \
  /nix/store/z1hh6hh61ma7ldyvr93k2ijvh4zfi4y8-python3.13-mitmproxy-12.2.0-dist \
  /nix/store/dgkis9dmslm84gd2qq5yr0icl8v824vk-mitmproxy2swagger-0.14.0 \
  /nix/store/nf7iayr5j2x1hlpa6k1c554370irc789-mitmproxy2swagger-0.14.0-dist \
  /nix/store/gzzz00jd93vspixl8vdka2q8qkjn4drs-mongoaudit-0.1.1 \
  /nix/store/appnic6mmiyi4yqsw93x9229xw93m23p-mongoaudit-0.1.1-dist \
  /nix/store/layzr87iwwkjvcq0sdi7dwvs3sc087s9-python3.13-pijuice-1.7 \
  /nix/store/8f8cjb45bakkpkqamggh9z0xvixac8mc-python3.13-pijuice-1.7-dist \
  /nix/store/0h5w0iidsm7aqdpzvd2w2gqjmdhw7wd2-python3.12-bpython-0.26 \
  /nix/store/1w0609a931q9z8z3xb384rv97yajmx7p-python3.12-bpython-0.26-dist \
  /nix/store/866qslqagwnkk9x4bixi1jiwdbxiy5nr-python3.12-hachoir-3.3.0 \
  /nix/store/mjggs0cws2spkm2a55sqnlzvsbjfk5g3-python3.12-hachoir-3.3.0-dist \
  /nix/store/40m90scafhl8s9h757fr49lxip46b7d8-python3.12-mitmproxy-12.2.0 \
  /nix/store/hss6n2yiljrdkq36lq3j1ws42r1q33an-python3.12-mitmproxy-12.2.0-dist \
  /nix/store/jhwbxyn0ahqsml0yf729xdnm956fw98c-python3.12-nomadnet-0.9.1 \
  /nix/store/qk1x9s0d7bv0zcsllx4jwlnf9x832m4y-python3.12-nomadnet-0.9.1-dist \
  /nix/store/q1gfgccsj8ci21008ajx69yvf6614ay3-python3.12-pijuice-1.7 \
  /nix/store/fi4sfj9v0kfn97gwkqc3v38xn42wpkcc-python3.12-pijuice-1.7-dist \
  /nix/store/qyxd5jcjz9zcq5bbrj3df7sj7snyswva-python3.12-pudb-2025.1.2 \
  /nix/store/6hx46g6krjks8mzxdbq83fq0irpmhm4p-python3.12-pudb-2025.1.2-dist \
  /nix/store/cyl5brv7a044bjk4fkhndx4fk28wk65b-python3.12-python-openzwave-0.4.19 \
  /nix/store/ni9h8ci5ndfd9fhw8aaxfjpa8jaqbavv-python3.12-python-openzwave-0.4.19-dist \
  /nix/store/z87d3a2fxz5x29gn97xqbjljbmm1p8fr-python3.12-recline-2025.6 \
  /nix/store/8xj7i40lksdzclxn4gm646kdj7x9ab1c-python3.12-recline-2025.6-dist \
  /nix/store/lkfrs050xihpgl6kjy4w533cp1l6nx4w-python3.12-term-image-0.7.2 \
  /nix/store/r1v9r09ygdh08b40m7mmq0i4g740ybax-python3.12-term-image-0.7.2-dist \
  /nix/store/hjnv19ngz0whwn39676grk1rcn1vic7p-python3.12-upass-0.3.0 \
  /nix/store/l9v4q5zyzq0nb2vc2izpa6387sx7l2g5-python3.12-upass-0.3.0-dist \
  /nix/store/mnzj2a7016hz4vfwdwg0s8sipjqz8q2b-python3.12-urwid-3.0.3 \
  /nix/store/c7jjaq49k0fnfyhgh2zaxvmhi6by5lam-python3.12-urwid-readline-0.15.1 \
  /nix/store/5jv17p7pxmrkzmv0x5s5lvsnzyalgqiv-python3.12-urwid-readline-0.15.1-dist \
  /nix/store/whn7kl38frhqfa3dxz8s4dr8vq6s2cxk-python3.12-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/s0pq8cx9igfx53z5dpljprmkds7rijxd-python3.12-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/j9928la2zyy23aq71v3avhyvvf6lkzsl-python3.12-urwid-3.0.3-dist \
  /nix/store/sqm9ng06cx1qz408cv5hkq8r0m2y50fm-python3.12-urwidgets-0.2.1 \
  /nix/store/4pvchxx39glbvr87wzaj4hrzg5bf3k56-python3.12-urwidgets-0.2.1-dist \
  /nix/store/d0drm7knf66x4g2bmhlhdkcs913chgrs-python3.12-urwidtrees-1.0.4 \
  /nix/store/3m7x54y52yqxkxqkqcsfw9qkwl6yxzw0-python3.12-urwidtrees-1.0.4-dist \
  /nix/store/6j2zgq5syl6adnwmgfagwp9zsishwxwk-python3.13-bpython-0.26 \
  /nix/store/in93s2i0rjc8m5cnn1nlvw5cz80fd0cf-python3.13-bpython-0.26-dist \
  /nix/store/mjabnc8c1kqf68lgql0d0k59s64b8479-python3.13-nomadnet-0.9.1 \
  /nix/store/067qs4hbvp3fkf7wpml65ra5b9g4rq4i-python3.13-nomadnet-0.9.1-dist \
  /nix/store/pns57rm4vpx8z77n6cl56zwvh518s4sv-python3.13-pudb-2025.1.2 \
  /nix/store/8y9sady0ga3plr4zmklqdkz5zgh8hcpr-python3.13-pudb-2025.1.2-dist \
  /nix/store/a5dp3xz70yzqvz3ih6a6rdivg1a2n0fh-python3.13-python-openzwave-0.4.19 \
  /nix/store/58q8zn914i1m1a30zw6qxan07xcpj7ip-python3.13-python-openzwave-0.4.19-dist \
  /nix/store/lxlkpy72zmnbx44hra1f9hq3m1f7v8m6-python3.13-recline-2025.6 \
  /nix/store/gvjp8p7kjjgzrc0nfv0vv4zsyqx5vzhk-python3.13-recline-2025.6-dist \
  /nix/store/kr4zsal4bvabm3jidlz9cr74yzqgxhyj-python3.13-term-image-0.7.2 \
  /nix/store/d4qc8pyynn528n727v4x0nrniql4fdks-python3.13-term-image-0.7.2-dist \
  /nix/store/js1jd9h05k99nm46g9hwry4lbhw8snfy-python3.13-upass-0.3.0 \
  /nix/store/5pj6p7b7w0qp8fjlz4v4sr5bm3wvf6qf-python3.13-upass-0.3.0-dist \
  /nix/store/1vx36sbdp38bx2flwi9ma43hisw8iza3-python3.13-urwid-3.0.3 \
  /nix/store/rlqbv9a5rrv2gl7y5fh48qdg1ng3vy04-python3.13-urwid-readline-0.15.1 \
  /nix/store/wvdg15i1drs7540dfkcg7h1na643qxvm-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/zc27n2val2ag9bsvjaa6h0clw0xb9vrk-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/vs536znhgw82iaj2vyjw5bpb2y75jmqs-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/3hvjnpycshm1wfw8238ials01lqz3jqy-python3.13-urwid-3.0.3-dist \
  /nix/store/sfjvj89wz54w9bypjbz1hwb084zdan9q-python3.13-urwidgets-0.2.1 \
  /nix/store/q4avfdhmdmkfxxv603gw93ap6592lknq-python3.13-urwidgets-0.2.1-dist \
  /nix/store/6ag5rnnn9vb1ydp3pk1z9cbgnww3k6yh-python3.13-urwidtrees-1.0.4 \
  /nix/store/mb3drlwjigqr9dim6cs3wr5avg8zajl0-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/0mdfjnjzvkppwg97j6002mp41yp15jgv-python3.13-qemu-0.6.1.0a1 \
  /nix/store/zqcjj31srdgkxaqa4kzwvrwkyhfc6jz7-python3.13-qemu-0.6.1.0a1-dist \
  /nix/store/5paf7cc339p26fdqdynrnafqkfaz0yl5-python3.13-s-tui-1.2.0 \
  /nix/store/cb6q36zidzagm2cwm5wnaxvlyh6gg673-python3.13-s-tui-1.2.0-dist \
  /nix/store/n2q1pi4xxmm9nw1dx88qv39qrlxsqq7d-scli-0.7.5 \
  /nix/store/vp9zi4b1gk7cjnjkf49a5k0vpz80qx1a-stig-0.14.0a0 \
  /nix/store/zc3k8mp8zn50p63ryh4isrhn0j16ziaw-stig-0.14.0a0-dist \
  /nix/store/05ys484nvgkpn092ri126z80jm063adh-todoman-4.6.0 \
  /nix/store/nw7r5b2ihwx8nhwswpdmrdziplpqf07f-todoman-4.6.0-dist \
  /nix/store/jxa4mysgxn67i1ccigh97n48lxc8c1dh-todoman-4.6.0-doc \
  /nix/store/agxj43k0z1jrv7w2n274l7wajwwpnphm-todoman-4.6.0-man \
  /nix/store/80058c451lwbdqcpwxfnandgjniyn87y-toot-0.51.0 \
  /nix/store/7yhrbs8z7dmxwidya3i7a1dd6jc5j76q-toot-0.51.0-dist \
  /nix/store/j5h99f0mzn23c1a65xbrwxffk7grjsdm-topydo-0.14 \
  /nix/store/gd5y9bk4affy30xga9r8s9ammp6ryw29-topydo-0.14-dist \
  /nix/store/vmzy8qacg4xjmr78xxxzrq0zg28k511j-trackma-0.9 \
  /nix/store/3snp22sdjlhlrn0q5xyalch1rg3yyz34-trackma-0.9-dist \
  /nix/store/323y9vwzlal940lnna2wr379mdygdzfc-upsies-2025.10.09 \
  /nix/store/vvw6ayb99fddr2izrjxwx058d7gl7hq6-upsies-2025.10.09-dist \
  /nix/store/kmlii7al1r0njvwrs7danykraz30sl73-urlscan-1.0.7 \
  /nix/store/1ab9a9h57sba267xr83ka924l5y9dn88-urlscan-1.0.7-dist \
  /nix/store/bqwa2v6zhmazg2vp02k6yfqmb7ac81jp-vit-2.3.3 \
  /nix/store/9hvxpyxjhjqlijabxqbiva4m947xns19-vit-2.3.3-dist \
  /nix/store/xn43wslvknppgfmhnw6rfb5gi7vmbk3y-wapiti-3.2.10 \
  /nix/store/cgmpddinyskjxlg8n8al73wabsn63f1y-wapiti-3.2.10-dist \
  /nix/store/f5yjs50qsjbq1i7ypyvnqy73n1bkk0pg-wikicurses-1.4 \
  /nix/store/vm3h2b60z43n2fii6j1miiwxfwdl6fn2-wikicurses-1.4-dist \
  /nix/store/drldgay8b88w9h623vw09grxdmxnlnbz-wikicurses-1.4-man \
  /nix/store/4r4bl1zjvkzs39misi6sfjv6spww13w2-world-wall-clock-0.1.5 \
  /nix/store/5j6lw59v44qq4a1aw6nni508v9hagjw6-world-wall-clock-0.1.5-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464070-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gkhf3dv5mdmqb8j9iqcfkvn31r26fk0d-arcanechat-tui-0.11.1 \
  /nix/store/b2xg09qi8pz43fmj561cqqf8cx785jxz-arcanechat-tui-0.11.1-dist \
  /nix/store/z66sr0kr2x4pxbk4m9p27jm6svmnvf6w-python3.13-hachoir-3.3.0 \
  /nix/store/1ai7hv4brhrvmw3w6bg9zjlz52y1mwb5-python3.13-hachoir-3.3.0-dist \
  /nix/store/rw127702i4y65fnls8lxhxkij28p11qm-khal-0.13.0 \
  /nix/store/cvfq9zx5j35li5bij9lmq18268isgp1m-khal-0.13.0-dist \
  /nix/store/3321a60wkysfvdpa8mhyfk8vhwxav37x-khal-0.13.0-doc \
  /nix/store/8v2bbj224jrvx8jkbf9xxqswsygf5j9m-khal-0.13.0-man \
  /nix/store/gycdrxkav21kg7mnxqg0df6xrxh31gax-python3.13-mitmproxy-12.2.0 \
  /nix/store/v8gpj554js32x37fjzmm3gk34j01bvcr-python3.13-mitmproxy-12.2.0-dist \
  /nix/store/v5k8bb914k1lsw12c2d14bv3x20v2727-mitmproxy2swagger-0.14.0 \
  /nix/store/74f3dgkpx95a777wrsgv5vqdngdh96ai-mitmproxy2swagger-0.14.0-dist \
  /nix/store/rk3hr9r8xymqq0wzwx876g72gg8hhzd6-mongoaudit-0.1.1 \
  /nix/store/za08g3d1ii8rwddxar65m0dng3i7wijd-mongoaudit-0.1.1-dist \
  /nix/store/ylzzc1bgajgf1v2kj2zz9mnnxcs0v7zp-python3.12-hachoir-3.3.0 \
  /nix/store/mn9yv1jdzb305bmd2fldkcnh2dk92829-python3.12-hachoir-3.3.0-dist \
  /nix/store/ph2k1ksipc1l2m3qs9shg4bbdpdc578b-python3.12-mitmproxy-12.2.0 \
  /nix/store/1vr5ava9w9m3ach19ik6psxrdvyydhr4-python3.12-mitmproxy-12.2.0-dist \
  /nix/store/bfyzsjj4dij6gzdpmk5v379r0i5x60kb-python3.12-pudb-2025.1.2 \
  /nix/store/9lmjrz945hca0kfkwzak36wrk1hrg1x5-python3.12-pudb-2025.1.2-dist \
  /nix/store/7qfvn49x59szrcmkfgp51qplniia0aya-python3.12-python-fx-0.3.2 \
  /nix/store/27vsakxdmmphabyrdhdc77yjb5a7rnk3-python3.12-python-fx-0.3.2-dist \
  /nix/store/113d26p0v7ic3dg3hi4n6a0zd9vvdn02-python3.12-recline-2025.6 \
  /nix/store/m66bv12zwd0rskimmcd292y1agkfk06a-python3.12-recline-2025.6-dist \
  /nix/store/2r8g0dg548ngi7pfvslhavhafl4451ml-python3.12-term-image-0.7.2 \
  /nix/store/qygxf0r83gma1hivgjx0fjj9kd1id3qg-python3.12-term-image-0.7.2-dist \
  /nix/store/d5has6j64a634fikgcylgkpq6rxg9yh1-python3.12-upass-0.3.0 \
  /nix/store/kg96jndywnglcz4dfh5xd2xnlyip34cx-python3.12-upass-0.3.0-dist \
  /nix/store/jjxcm689j7876zwwfdwgwkixyq755v3p-python3.12-urwid-readline-0.15.1 \
  /nix/store/jh51kwl0lqpphw7hnji704xnlbgchvwr-python3.12-urwid-readline-0.15.1-dist \
  /nix/store/0x4bksk37bxgfyac9ykjrhd4ypsldla5-python3.12-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/q6c12v4dxw84ymw8wi47y56743svf1cw-python3.12-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/nd2jxpdd231350lcaqvhazmg3jya7g6d-python3.12-urwid-3.0.3 \
  /nix/store/13d10nshzdwa797k0vkif6sfi8pympb2-python3.12-urwid-3.0.3-dist \
  /nix/store/s7fj6la8yp8xw07qpqnmh4mlyqd2nlby-python3.12-urwidgets-0.2.1 \
  /nix/store/yf83hzyy4z9aw2v7jxqn9nylfc8dmv9d-python3.12-urwidgets-0.2.1-dist \
  /nix/store/l8vrl60n57m5fqhkzkdgl9cklv40ycv2-python3.12-urwidtrees-1.0.4 \
  /nix/store/1af5pprgz4zjmfmynih41n7bkaipfzhr-python3.12-urwidtrees-1.0.4-dist \
  /nix/store/ssd93hz2wvd8k2wnzx55x33crh4pkb48-python3.13-pudb-2025.1.2 \
  /nix/store/b4cxmm1mfi42lmrkn4vs9760mmmfqy18-python3.13-pudb-2025.1.2-dist \
  /nix/store/854678zgzh1p1nqlkf7nkbhhi7by65qr-python3.13-python-fx-0.3.2 \
  /nix/store/1jsqzlwbsdgvzrg4fd9fpjxr4mzb663j-python3.13-python-fx-0.3.2-dist \
  /nix/store/lsspvzva1ym7hjj1zs40br0c66x4w7nj-python3.13-recline-2025.6 \
  /nix/store/r3zvpg6plnx4kn4nw14v4dv59v6f1s44-python3.13-recline-2025.6-dist \
  /nix/store/0w7p4dwjk6kygrayxgrbigsir8rib9hp-python3.13-term-image-0.7.2 \
  /nix/store/gn9q4afi7gp1yldbnkcwkxb3cj5n7ifa-python3.13-term-image-0.7.2-dist \
  /nix/store/y2nrr0pnhnd72r7knnsaazd7951x7y34-python3.13-upass-0.3.0 \
  /nix/store/vjq6jhcdn1501y919c0pp2bcvf6kqy5w-python3.13-upass-0.3.0-dist \
  /nix/store/92fy3q8q91lni89bphv7ja9ki4k8c0s0-python3.13-urwid-readline-0.15.1 \
  /nix/store/whm36g5dw8h7fms61w1plyvv80d8lvgv-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/kks3f6kyxmc3hrsy5xziiabqcqiirg30-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/c7048mdyvg691xk2zj8yaj94r6aga757-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/ahsywaxla4n82rxdp2ll4y1ib59ywxj1-python3.13-urwid-3.0.3 \
  /nix/store/pahbk3547956ibyvd50h0lqnlx0a0r9c-python3.13-urwid-3.0.3-dist \
  /nix/store/7q97a8vk2yx1w4z9vzdvnz0p6ipbdl5l-python3.13-urwidgets-0.2.1 \
  /nix/store/q5dwrkzqqmq9659yih4gz301dxybi0bl-python3.13-urwidgets-0.2.1-dist \
  /nix/store/m2q38bans1q998j1m6qfv4lgbwvnzp5l-python3.13-urwidtrees-1.0.4 \
  /nix/store/aqnfk5jbyk4xnzzpgadak6jwxk7gr38f-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/3yd4v1zqznjfznjr06fpxhvp5pm8d5yr-scli-0.7.5 \
  /nix/store/pz31zadn3xv60lgzcs6iyhq4zc9pm31c-stig-0.14.0a0 \
  /nix/store/xir5rs2w4zp059s2cg5prlp6gm037xi9-stig-0.14.0a0-dist \
  /nix/store/isi4ryz5zcpfdg528yrma4g6m2674xqi-todoman-4.6.0 \
  /nix/store/ipvhvpgzf5kk2vsrmhc0lh3nw88vgnfk-todoman-4.6.0-dist \
  /nix/store/814dpiimkgcrz392d2hd35h0z5cqar6d-todoman-4.6.0-doc \
  /nix/store/k8sv85390w44n42rklrk061v3b3w2xvk-todoman-4.6.0-man \
  /nix/store/r2d02aaigr64y507hbra6mwi3rxj8dg8-toot-0.51.0 \
  /nix/store/6cd38an40mkbgsa5ad4k17iizz41nacx-toot-0.51.0-dist \
  /nix/store/ivrxbg3xi591hr3sx2wpga2ma0d4lyyi-topydo-0.14 \
  /nix/store/0s2hjc502gza33nadhkphphs268dwvj5-topydo-0.14-dist \
  /nix/store/kibgjcbn0c5dr182n5ijhqyglms4955b-upsies-2025.10.09 \
  /nix/store/fk6lzxbl313x07kbmgsbgvz2gl13c6i8-upsies-2025.10.09-dist \
  /nix/store/zdivda948hfpfdjilbpnjaiv5j9jvbnm-urlscan-1.0.7 \
  /nix/store/ng8yjfdvrp76zvdxdhxji32c0b0npknn-urlscan-1.0.7-dist \
  /nix/store/wzikq57ah3dj37h91v16x6fgfz3zmg5r-vit-2.3.3 \
  /nix/store/7a9kmff64zbylsnn9wfdmr74r4n0kzbg-vit-2.3.3-dist \
  /nix/store/gyvzbrllwmbqyiisfr1kfxbg5cn4h4xc-wapiti-3.2.10 \
  /nix/store/rj4ss80kmz96559phgd7jczyp9ssx1s0-wapiti-3.2.10-dist \
  /nix/store/hrqdipym8ryy072m1d8zwrym1jww01p6-wikicurses-1.4 \
  /nix/store/yii0kw9pid79z0q0xvr5xzi3a752whis-wikicurses-1.4-dist \
  /nix/store/21rcnj2fk7k0461i3dw65jpm1lqqi0zg-wikicurses-1.4-man \
  /nix/store/nsrhy7w05b3kqx9xzbk7p4glqvwhr5br-world-wall-clock-0.1.5 \
  /nix/store/9sx98c3m1zcvq1r49m8vkwa515p41gbx-world-wall-clock-0.1.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464070-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vwjxivg9mgi72f2d4b09s5c84bg6n2l7-arcanechat-tui-0.11.1 \
  /nix/store/0blpbhdgzhv1rkhpkv6y22gabganrd5x-arcanechat-tui-0.11.1-dist \
  /nix/store/9x6187yqdaqxl96bs18qazipxcir82xh-python3.13-hachoir-3.3.0 \
  /nix/store/d8jm4pfhvm3yjrg37n6j6d3yyhwd6c73-python3.13-hachoir-3.3.0-dist \
  /nix/store/l3vg8xkvcwmdx2npwn1hv74vg4fjgzhs-khal-0.13.0 \
  /nix/store/4p03by0v5h1czjif4aih7z9y6lmyyc8r-khal-0.13.0-dist \
  /nix/store/g87ds13dhavm4dwn7944340qdcdfs91n-khal-0.13.0-doc \
  /nix/store/2iyj5fcfk207fxzh2l69szjilxsz30hz-khal-0.13.0-man \
  /nix/store/9hlg8473hy9sdslvka0sy74vzbzsq9aq-python3.13-mitmproxy-12.2.0 \
  /nix/store/wz7z0vpz62y8k78ifgksr7c32kpy6nxx-python3.13-mitmproxy-12.2.0-dist \
  /nix/store/kh3fq8biiy3r6rfi359b7wf3ig1f5amx-mitmproxy2swagger-0.14.0 \
  /nix/store/dgk5xayx3g97yyh9vnjqavnwqkjpi5al-mitmproxy2swagger-0.14.0-dist \
  /nix/store/nbvd9qf2k1ibddwbm8819rcw46rxsq4i-mongoaudit-0.1.1 \
  /nix/store/hraa60whpm6rgg5hmhfprw2ygdvrnmwz-mongoaudit-0.1.1-dist \
  /nix/store/56phs6wv9k5cldi1gl8ih1hn0487wqsb-python3.12-hachoir-3.3.0 \
  /nix/store/hnmnkgg2907h5bfj7dcvasr8xzadmwd3-python3.12-hachoir-3.3.0-dist \
  /nix/store/gzv50gpmd1f05szyzvaxbvm1kivh6k8z-python3.12-mitmproxy-12.2.0 \
  /nix/store/by16cfbhd7dz88as3cd47caifag3fjw4-python3.12-mitmproxy-12.2.0-dist \
  /nix/store/09vglf14ydgs8kfkayplqkjgy5ba4bg4-python3.12-pudb-2025.1.2 \
  /nix/store/f47pkzncfbipbpwag2vp744d9yapzp8k-python3.12-pudb-2025.1.2-dist \
  /nix/store/bkcld66sqwdhwgz2y83z0ajk955hlld3-python3.12-python-fx-0.3.2 \
  /nix/store/pdi96br7km97rkhkqjb1z9dvvzg0gng1-python3.12-python-fx-0.3.2-dist \
  /nix/store/i4zwpq23ls6k6hf9bpbjb6vbg1gqg0s5-python3.12-recline-2025.6 \
  /nix/store/9ca0l43fp0zfq4xp18immxnizqv3pj33-python3.12-recline-2025.6-dist \
  /nix/store/dms5g0mnx4mcav6qi7dlak6jyzf991wc-python3.12-term-image-0.7.2 \
  /nix/store/3vbzgddj8nwnrvg3a7182qk1yi7k8vqw-python3.12-term-image-0.7.2-dist \
  /nix/store/cavxyjhq6irjbxbwg2d8z6hccp7na652-python3.12-upass-0.3.0 \
  /nix/store/6wprxqfi2c5x062plqcxp9af18ckmpbv-python3.12-upass-0.3.0-dist \
  /nix/store/dzmjc5d0a5nmlyk9gvrm8jsilyjclbb3-python3.12-urwid-3.0.3 \
  /nix/store/xwa4q1hlcx0gvas82msrzlrixms33v7w-python3.12-urwid-readline-0.15.1 \
  /nix/store/3bigsyjz7dz3ciy33ypr42k3s9q33csz-python3.12-urwid-readline-0.15.1-dist \
  /nix/store/212byf1dy9sgdb6w5jzrawcra39v4cyx-python3.12-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/xl4sadhk40mw092hsm9kxji9lpf5mzpb-python3.12-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/pbafkh3c2gqxyzgh5j5yjibksx5cfd6a-python3.12-urwid-3.0.3-dist \
  /nix/store/zx68vvsg6kddfiqwij7s34sbc2bdbjyf-python3.12-urwidgets-0.2.1 \
  /nix/store/rc4zkxyhj4kgq5c6j7xh3fw9yqnphv0j-python3.12-urwidgets-0.2.1-dist \
  /nix/store/y1k3nn38abi57cjzm1ac5fi339bpfsn5-python3.12-urwidtrees-1.0.4 \
  /nix/store/lfbqazzbp9di2knm2a9si3ap95v0rmzi-python3.12-urwidtrees-1.0.4-dist \
  /nix/store/zrssv2l68z8fcpx660cr7acxgw9x5vh3-python3.13-pudb-2025.1.2 \
  /nix/store/pdr2h8g4g98xigq3g24x7p4ab3ik7q86-python3.13-pudb-2025.1.2-dist \
  /nix/store/kvdwlkp3bsa8qanhibwrcli76cz5v7c6-python3.13-python-fx-0.3.2 \
  /nix/store/6cvi3qwc0vm0zfmq3ix1bhdk0fgyqlcd-python3.13-python-fx-0.3.2-dist \
  /nix/store/b3kasad1hcjbxlx9jlg75i7a9waa9lqr-python3.13-recline-2025.6 \
  /nix/store/xgdcgfysr0xm8yvfbpsfscl5nf26nvc3-python3.13-recline-2025.6-dist \
  /nix/store/ac207475wypnmfij7l250ilz66wsgyzb-python3.13-term-image-0.7.2 \
  /nix/store/yfwgq9gg8vymn4v18mfk4gs7arpqp9c4-python3.13-term-image-0.7.2-dist \
  /nix/store/mg6sdmgzivsm4ygv081mxg3ba9ckl3gr-python3.13-upass-0.3.0 \
  /nix/store/6whlpvwhav4zrcax22js83g4ax9cix86-python3.13-upass-0.3.0-dist \
  /nix/store/b20w58l854y3by0dclsamcm2bnjrcghg-python3.13-urwid-3.0.3 \
  /nix/store/wxlq3bdyq8cl3zmgj9g724zhwj2qwifn-python3.13-urwid-readline-0.15.1 \
  /nix/store/g3j7bgk3kc54ixw6rkwchlfip70fx0g4-python3.13-urwid-readline-0.15.1-dist \
  /nix/store/jbs2md6y5xi5mw6a2q2v0lf5j9s85m0a-python3.13-urwid-satext-0.8.0-unstable-2023-04-08 \
  /nix/store/rrv8vd2ysdikxi78zkczbi1cmaa2apl6-python3.13-urwid-satext-0.8.0-unstable-2023-04-08-dist \
  /nix/store/vid5jjmpw8f514qj659aa0x2y2qkf2jg-python3.13-urwid-3.0.3-dist \
  /nix/store/5yrry1y66h8y04dg6d658iqahiqpxbcy-python3.13-urwidgets-0.2.1 \
  /nix/store/g7qmsk5g3izkk59g6w1y7vg17jfmnk7c-python3.13-urwidgets-0.2.1-dist \
  /nix/store/51zd679i7sp2235gk8jhil72i3n9i11r-python3.13-urwidtrees-1.0.4 \
  /nix/store/2wvzcgzl360kh7p3yii05f70glr9af18-python3.13-urwidtrees-1.0.4-dist \
  /nix/store/i2w63nm5dc3y86qyn2k15hl1gcgk0lsg-scli-0.7.5 \
  /nix/store/f2wqhwjgdlxq4gab43r4c41zbw1zbm7g-stig-0.14.0a0 \
  /nix/store/fwzg1gw99jk0m07726lglby06ba7ynjp-stig-0.14.0a0-dist \
  /nix/store/hxsfvgwlzgn47gqwvq9fb24k7z5mnbnn-todoman-4.6.0 \
  /nix/store/gdyfv423szcysqn2lnnk5fpwihnbqbn6-todoman-4.6.0-dist \
  /nix/store/skwszrkz2dvacsfznb9pf32fxwi4gasl-todoman-4.6.0-doc \
  /nix/store/zbzi3vp4wrz45rgfjfbxwi0796sxg521-todoman-4.6.0-man \
  /nix/store/z6hrcd9cls27bvnfpgxfh41nncjm69k3-toot-0.51.0 \
  /nix/store/2l0dwzdf10vr1yqhzcv1n9wnn14scvxv-toot-0.51.0-dist \
  /nix/store/xfbxdgaa2gg85ck9iprmp41pf64rf6jx-topydo-0.14 \
  /nix/store/b4h77h1yisz5mvvwihmwjgfpxlns2gkq-topydo-0.14-dist \
  /nix/store/d4zymajxf7ymm17n8gix6lrm9a6jqsk7-urlscan-1.0.7 \
  /nix/store/gk6dkzr2snwqkdkqnaz2anc9s6cvfydz-urlscan-1.0.7-dist \
  /nix/store/6xir8his7mhj3vx82cw8dba6931637y5-vit-2.3.3 \
  /nix/store/8a3appvx8idhfcr5m5xq8hcsjd249msy-vit-2.3.3-dist \
  /nix/store/86kimbny4ib6q195p4b7vx07d3n3hz4f-wapiti-3.2.10 \
  /nix/store/jqyllrk938ywrq79m53k9vgmh8bqsnb3-wapiti-3.2.10-dist \
  /nix/store/bsp3flbr6jrslr13y59q3gag1c5bv0y6-wikicurses-1.4 \
  /nix/store/wa6axzpvvmg297l5cs4xgjga77wyv9r5-wikicurses-1.4-dist \
  /nix/store/fnqpb5ry0zjn1ys6brv72pnbyvfbb5lg-wikicurses-1.4-man \
  /nix/store/xj993k8pfjj9blnx95cscqni0bdh1q3l-world-wall-clock-0.1.5 \
  /nix/store/gb2l3a300m47736fn0m1aqpk3qif0m49-world-wall-clock-0.1.5-dist
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- pq-cli
- pq-cli.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- python313Packages.python-fx
- python313Packages.python-fx.dist
- scriv
- scriv.dist

  :white_check_mark: 104 packages built:

- alot
- alot.dist
- arcanechat-tui
- arcanechat-tui.dist
- auto-cpufreq
- auto-cpufreq.dist
- hachoir (python313Packages.hachoir)
- hachoir.dist (python313Packages.hachoir.dist)
- khal
- khal.dist
- khal.doc
- khal.man
- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- mongoaudit
- mongoaudit.dist
- pijuice (python313Packages.pijuice)
- pijuice.dist (python313Packages.pijuice.dist)
- python312Packages.bpython
- python312Packages.bpython.dist
- python312Packages.hachoir
- python312Packages.hachoir.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- python312Packages.pijuice
- python312Packages.pijuice.dist
- python312Packages.pudb
- python312Packages.pudb.dist
- python312Packages.python-openzwave
- python312Packages.python-openzwave.dist
- python312Packages.recline
- python312Packages.recline.dist
- python312Packages.term-image
- python312Packages.term-image.dist
- python312Packages.upass
- python312Packages.upass.dist
- python312Packages.urwid
- python312Packages.urwid-readline
- python312Packages.urwid-readline.dist
- python312Packages.urwid-satext
- python312Packages.urwid-satext.dist
- python312Packages.urwid.dist
- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python312Packages.urwidtrees
- python312Packages.urwidtrees.dist
- python313Packages.bpython
- python313Packages.bpython.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.pudb
- python313Packages.pudb.dist
- python313Packages.python-openzwave
- python313Packages.python-openzwave.dist
- python313Packages.recline
- python313Packages.recline.dist
- python313Packages.term-image
- python313Packages.term-image.dist
- python313Packages.upass
- python313Packages.upass.dist
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-readline.dist
- python313Packages.urwid-satext
- python313Packages.urwid-satext.dist
- python313Packages.urwid.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist
- python313Packages.urwidtrees
- python313Packages.urwidtrees.dist
- qemu-python-utils
- qemu-python-utils.dist
- s-tui
- s-tui.dist
- scli
- stig
- stig.dist
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- toot
- toot.dist
- topydo
- topydo.dist
- trackma-curses
- trackma-curses.dist
- upsies
- upsies.dist
- urlscan
- urlscan.dist
- vit
- vit.dist
- wapiti
- wapiti.dist
- wikicurses
- wikicurses.dist
- wikicurses.man
- world-wall-clock
- world-wall-clock.dist

---

Error logs: `x86_64-linux`

pq-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
Successfully built pqcli-1.0.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pqcli-1.0.2...OK
Repacking wheel as ./pqcli-1.0.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pqcli-1.0.2-py3-none-any.whl
  - urwid&lt;3.0.0,&gt;=2.1.2 not satisfied by version 3.0.3</pre>

python312Packages.python-fx
<pre>tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:52: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:53: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:26: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:27: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/e2e_tests/test_cli.py::CliTest::test_start - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
================== 1 failed, 121 passed, 94 warnings in 2.96s ==================</pre>

python313Packages.python-fx
<pre>tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:52: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:53: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:26: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:27: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/e2e_tests/test_cli.py::CliTest::test_start - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
================== 1 failed, 121 passed, 94 warnings in 2.91s ==================</pre>

scriv
<pre>FAILED tests/test_ghrel.py::test_check_links - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_default_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run_debug - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_no_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_no_clear_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_with_template - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_github.py::test_create_release - AssertionError: assert [] == [(&#x27;scriv.gith...lease v3.14&#x27;)]
FAILED tests/test_github.py::test_update_release - AssertionError: assert [] == [(&#x27;scriv.gith...lease v3.14&#x27;)]
FAILED tests/test_print.py::test_print_fragment[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_no_fragments - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_version_not_in_changelog - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
================= 61 failed, 190 passed, 3 deselected in 3.37s =================</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- pq-cli
- pq-cli.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- python313Packages.python-fx
- python313Packages.python-fx.dist
- scriv
- scriv.dist

  :white_check_mark: 104 packages built:

- alot
- alot.dist
- arcanechat-tui
- arcanechat-tui.dist
- auto-cpufreq
- auto-cpufreq.dist
- hachoir (python313Packages.hachoir)
- hachoir.dist (python313Packages.hachoir.dist)
- khal
- khal.dist
- khal.doc
- khal.man
- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- mongoaudit
- mongoaudit.dist
- pijuice (python313Packages.pijuice)
- pijuice.dist (python313Packages.pijuice.dist)
- python312Packages.bpython
- python312Packages.bpython.dist
- python312Packages.hachoir
- python312Packages.hachoir.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- python312Packages.pijuice
- python312Packages.pijuice.dist
- python312Packages.pudb
- python312Packages.pudb.dist
- python312Packages.python-openzwave
- python312Packages.python-openzwave.dist
- python312Packages.recline
- python312Packages.recline.dist
- python312Packages.term-image
- python312Packages.term-image.dist
- python312Packages.upass
- python312Packages.upass.dist
- python312Packages.urwid
- python312Packages.urwid-readline
- python312Packages.urwid-readline.dist
- python312Packages.urwid-satext
- python312Packages.urwid-satext.dist
- python312Packages.urwid.dist
- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python312Packages.urwidtrees
- python312Packages.urwidtrees.dist
- python313Packages.bpython
- python313Packages.bpython.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.pudb
- python313Packages.pudb.dist
- python313Packages.python-openzwave
- python313Packages.python-openzwave.dist
- python313Packages.recline
- python313Packages.recline.dist
- python313Packages.term-image
- python313Packages.term-image.dist
- python313Packages.upass
- python313Packages.upass.dist
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-readline.dist
- python313Packages.urwid-satext
- python313Packages.urwid-satext.dist
- python313Packages.urwid.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist
- python313Packages.urwidtrees
- python313Packages.urwidtrees.dist
- qemu-python-utils
- qemu-python-utils.dist
- s-tui
- s-tui.dist
- scli
- stig
- stig.dist
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- toot
- toot.dist
- topydo
- topydo.dist
- trackma-curses
- trackma-curses.dist
- upsies
- upsies.dist
- urlscan
- urlscan.dist
- vit
- vit.dist
- wapiti
- wapiti.dist
- wikicurses
- wikicurses.dist
- wikicurses.man
- world-wall-clock
- world-wall-clock.dist

---

Error logs: `aarch64-linux`

pq-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
Successfully built pqcli-1.0.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pqcli-1.0.2...OK
Repacking wheel as ./pqcli-1.0.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pqcli-1.0.2-py3-none-any.whl
  - urwid&lt;3.0.0,&gt;=2.1.2 not satisfied by version 3.0.3</pre>

python312Packages.python-fx
<pre>tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:52: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:53: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:26: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:27: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/e2e_tests/test_cli.py::CliTest::test_start - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
================== 1 failed, 121 passed, 94 warnings in 1.33s ==================</pre>

python313Packages.python-fx
<pre>tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:52: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:53: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:26: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    listbox.set_focus(listbox.get_focus()[1].get_end_node())

tests/unit_tests/view/json-lib/test_json_listbox.py::JSONListBoxTest::test_toggle_expanded_on_end_widget_mouse
  /build/source/tests/unit_tests/view/json-lib/test_json_listbox.py:27: DeprecationWarning: only for backwards compatibility.You may also use the new standard container property `focus` to get the focus and property `focus_position` to read these values.API will be removed in version 5.0.
    _, cur_node = listbox.get_focus()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/e2e_tests/test_cli.py::CliTest::test_start - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
================== 1 failed, 121 passed, 94 warnings in 1.11s ==================</pre>

scriv
<pre>FAILED tests/test_ghrel.py::test_check_links - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_default_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run_debug - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_no_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_no_clear_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_with_template - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_github.py::test_create_release - AssertionError: assert [] == [(&#x27;scriv.gith...lease v3.14&#x27;)]
FAILED tests/test_github.py::test_update_release - AssertionError: assert [] == [(&#x27;scriv.gith...lease v3.14&#x27;)]
FAILED tests/test_print.py::test_print_fragment[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_no_fragments - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_version_not_in_changelog - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
================= 61 failed, 190 passed, 3 deselected in 2.63s =================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- pq-cli
- pq-cli.dist
- qemu-python-utils
- qemu-python-utils.dist
- scriv
- scriv.dist

  :white_check_mark: 82 packages built:

- arcanechat-tui
- arcanechat-tui.dist
- hachoir (python313Packages.hachoir)
- hachoir.dist (python313Packages.hachoir.dist)
- khal
- khal.dist
- khal.doc
- khal.man
- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- mongoaudit
- mongoaudit.dist
- python312Packages.hachoir
- python312Packages.hachoir.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- python312Packages.pudb
- python312Packages.pudb.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- python312Packages.recline
- python312Packages.recline.dist
- python312Packages.term-image
- python312Packages.term-image.dist
- python312Packages.upass
- python312Packages.upass.dist
- python312Packages.urwid
- python312Packages.urwid-readline
- python312Packages.urwid-readline.dist
- python312Packages.urwid-satext
- python312Packages.urwid-satext.dist
- python312Packages.urwid.dist
- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python312Packages.urwidtrees
- python312Packages.urwidtrees.dist
- python313Packages.pudb
- python313Packages.pudb.dist
- python313Packages.python-fx
- python313Packages.python-fx.dist
- python313Packages.recline
- python313Packages.recline.dist
- python313Packages.term-image
- python313Packages.term-image.dist
- python313Packages.upass
- python313Packages.upass.dist
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-readline.dist
- python313Packages.urwid-satext
- python313Packages.urwid-satext.dist
- python313Packages.urwid.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist
- python313Packages.urwidtrees
- python313Packages.urwidtrees.dist
- scli
- stig
- stig.dist
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- toot
- toot.dist
- topydo
- topydo.dist
- upsies
- upsies.dist
- urlscan
- urlscan.dist
- vit
- vit.dist
- wapiti
- wapiti.dist
- wikicurses
- wikicurses.dist
- wikicurses.man
- world-wall-clock
- world-wall-clock.dist

---

Error logs: `x86_64-darwin`

pq-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
Successfully built pqcli-1.0.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-37221-2203926354/source/dist /nix/build/nix-37221-2203926354/source
Unpacking to: unpacked/pqcli-1.0.2...OK
Repacking wheel as ./pqcli-1.0.2-py3-none-any.whl...OK
/nix/build/nix-37221-2203926354/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pqcli-1.0.2-py3-none-any.whl
  - urwid&lt;3.0.0,&gt;=2.1.2 not satisfied by version 3.0.3</pre>

qemu-python-utils
<pre>                        Number of times to reconnect before giving up.
  --retry-delay RETRY_DELAY
                        Time(s) to wait before next retry. Default action is
                        to wait 2s between each retry.
  --log-file LOG_FILE   The Log file name
  --log-level LOG_LEVEL
                        Log level &lt;CRITICAL|ERROR|WARNING|INFO|DEBUG|&gt;
  --asyncio-debug       Enable debug mode for asyncio loop. Generates lot of
                        output, makes TUI unusable when logs are logged in the
                        TUI. Use only when logging to a file.
Traceback (most recent call last):
  File &quot;/nix/store/4krn2bvl571kvblh2yqj8k7hgs86p7p7-python3.13-qemu-0.6.1.0a1/bin/.qom-wrapped&quot;, line 6, in &lt;module&gt;
    from qemu.utils.qom import main
  File &quot;/nix/store/4krn2bvl571kvblh2yqj8k7hgs86p7p7-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom.py&quot;, line 40, in &lt;module&gt;
    from .qom_fuse import QOMFuse
  File &quot;/nix/store/4krn2bvl571kvblh2yqj8k7hgs86p7p7-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom_fuse.py&quot;, line 48, in &lt;module&gt;
    import fuse
  File &quot;/nix/store/1xsz66lxzbsbyl1zkq80g4gy764ac0ha-python3.13-fusepy-3.0.1/lib/python3.13/site-packages/fuse.py&quot;, line 115, in &lt;module&gt;
    raise EnvironmentError(&#x27;Unable to find libfuse&#x27;)
OSError: Unable to find libfuse</pre>

scriv
<pre>FAILED tests/test_ghrel.py::test_check_links - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_default_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run_debug - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_no_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_no_clear_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_with_template - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_github.py::test_create_release - AssertionError: assert [] == [(&#x27;scriv.gith...lease v3.14&#x27;)]
FAILED tests/test_github.py::test_update_release - AssertionError: assert [] == [(&#x27;scriv.gith...lease v3.14&#x27;)]
FAILED tests/test_print.py::test_print_fragment[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_no_fragments - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_version_not_in_changelog - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
================ 61 failed, 190 passed, 3 deselected in 27.46s =================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- pq-cli
- pq-cli.dist
- qemu-python-utils
- qemu-python-utils.dist
- scriv
- scriv.dist
- upsies
- upsies.dist

  :white_check_mark: 80 packages built:

- arcanechat-tui
- arcanechat-tui.dist
- hachoir (python313Packages.hachoir)
- hachoir.dist (python313Packages.hachoir.dist)
- khal
- khal.dist
- khal.doc
- khal.man
- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- mongoaudit
- mongoaudit.dist
- python312Packages.hachoir
- python312Packages.hachoir.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- python312Packages.pudb
- python312Packages.pudb.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- python312Packages.recline
- python312Packages.recline.dist
- python312Packages.term-image
- python312Packages.term-image.dist
- python312Packages.upass
- python312Packages.upass.dist
- python312Packages.urwid
- python312Packages.urwid-readline
- python312Packages.urwid-readline.dist
- python312Packages.urwid-satext
- python312Packages.urwid-satext.dist
- python312Packages.urwid.dist
- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python312Packages.urwidtrees
- python312Packages.urwidtrees.dist
- python313Packages.pudb
- python313Packages.pudb.dist
- python313Packages.python-fx
- python313Packages.python-fx.dist
- python313Packages.recline
- python313Packages.recline.dist
- python313Packages.term-image
- python313Packages.term-image.dist
- python313Packages.upass
- python313Packages.upass.dist
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-readline.dist
- python313Packages.urwid-satext
- python313Packages.urwid-satext.dist
- python313Packages.urwid.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist
- python313Packages.urwidtrees
- python313Packages.urwidtrees.dist
- scli
- stig
- stig.dist
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- toot
- toot.dist
- topydo
- topydo.dist
- urlscan
- urlscan.dist
- vit
- vit.dist
- wapiti
- wapiti.dist
- wikicurses
- wikicurses.dist
- wikicurses.man
- world-wall-clock
- world-wall-clock.dist

---

Error logs: `aarch64-darwin`

pq-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
Successfully built pqcli-1.0.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-3995-2292597444/source/dist /nix/build/nix-3995-2292597444/source
Unpacking to: unpacked/pqcli-1.0.2...OK
Repacking wheel as ./pqcli-1.0.2-py3-none-any.whl...OK
/nix/build/nix-3995-2292597444/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pqcli-1.0.2-py3-none-any.whl
  - urwid&lt;3.0.0,&gt;=2.1.2 not satisfied by version 3.0.3</pre>

qemu-python-utils
<pre>                        Number of times to reconnect before giving up.
  --retry-delay RETRY_DELAY
                        Time(s) to wait before next retry. Default action is
                        to wait 2s between each retry.
  --log-file LOG_FILE   The Log file name
  --log-level LOG_LEVEL
                        Log level &lt;CRITICAL|ERROR|WARNING|INFO|DEBUG|&gt;
  --asyncio-debug       Enable debug mode for asyncio loop. Generates lot of
                        output, makes TUI unusable when logs are logged in the
                        TUI. Use only when logging to a file.
Traceback (most recent call last):
  File &quot;/nix/store/lssnbm5k6jw626siir55fgxdy0fsm1hn-python3.13-qemu-0.6.1.0a1/bin/.qom-wrapped&quot;, line 6, in &lt;module&gt;
    from qemu.utils.qom import main
  File &quot;/nix/store/lssnbm5k6jw626siir55fgxdy0fsm1hn-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom.py&quot;, line 40, in &lt;module&gt;
    from .qom_fuse import QOMFuse
  File &quot;/nix/store/lssnbm5k6jw626siir55fgxdy0fsm1hn-python3.13-qemu-0.6.1.0a1/lib/python3.13/site-packages/qemu/utils/qom_fuse.py&quot;, line 48, in &lt;module&gt;
    import fuse
  File &quot;/nix/store/wjn3n0m2lvyk3n9fk0nd9nf80xfcpc6p-python3.13-fusepy-3.0.1/lib/python3.13/site-packages/fuse.py&quot;, line 115, in &lt;module&gt;
    raise EnvironmentError(&#x27;Unable to find libfuse&#x27;)
OSError: Unable to find libfuse</pre>

scriv
<pre>FAILED tests/test_ghrel.py::test_check_links - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_default_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_dash_all_dry_run_debug - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_no_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_no_clear_github_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_ghrel.py::test_with_template - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_github.py::test_create_release - AssertionError: assert [] == [(&#x27;scriv.gith...lease v3.14&#x27;)]
FAILED tests/test_github.py::test_update_release - AssertionError: assert [] == [(&#x27;scriv.gith...lease v3.14&#x27;)]
FAILED tests/test_print.py::test_print_fragment[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_fragment_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\r\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_changelog_output[\n] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_no_fragments - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
FAILED tests/test_print.py::test_print_version_not_in_changelog - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
================= 61 failed, 190 passed, 3 deselected in 3.73s =================</pre>

upsies
<pre>E       AssertionError: assert &#x27;X.S01.Episod...Rip.x264-ASDF&#x27; == &#x27;X.S01.German...Rip.x264-ASDF&#x27;
E
E         - X.S01.German.DL.DVDRip.x264-ASDF
E         + X.S01.Episode.Title.German.DL.DVDRip.x264-ASDF
E         ?      ++++++++++++++

tests/utils_test/predbs_test/predbs_common_test.py:144: AssertionError
=========================== short test summary info ============================
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.1080p.BluRay.x264-ASDF-X.S01.1080p.BluRay.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Ray.x264-ASDF&#x27; == &#x27;X.S01.1080p.BluRa...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.1080i.BluRay.x264-ASDF-X.S01.1080i.BluRay.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Ray.x264-ASDF&#x27; == &#x27;X.S01.1080i.BluRa...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.DVDRip.x264-ASDF-X.S01.DVDRip.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Rip.x264-ASDF&#x27; == &#x27;X.S01.DVDRip.x264...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.REPACK.720p.BluRay.x264-ASDF-X.S01.REPACK.720p.BluRay.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Ray.x264-ASDF&#x27; == &#x27;X.S01.REPACK...Ra...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.PROPER.720p.BluRay.x264-ASDF-X.S01.PROPER.720p.BluRay.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Ray.x264-ASDF&#x27; == &#x27;X.S01.PROPER...Ra...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.DUTCH.DVDRip.x264-ASDF-X.S01.DUTCH.DVDRip.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Rip.x264-ASDF&#x27; == &#x27;X.S01.DUTCH.DVDRi...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.iNTERNAL.DVDRip.x264-ASDF-X.S01.iNTERNAL.DVDRip.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Rip.x264-ASDF&#x27; == &#x27;X.S01.iNTERN...Ri...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.REAL.DVDRip.x264-ASDF-X.S01.REAL.DVDRip.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Rip.x264-ASDF&#x27; == &#x27;X.S01.REAL.DVDRip...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01.Episode.Title.German.DL.DVDRip.x264-ASDF-X.S01.German.DL.DVDRip.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Rip.x264-ASDF&#x27; == &#x27;X.S01.German...Ri...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E01E02.Episode.Title.German.DL.DVDRip.x264-ASDF-X.S01.German.DL.DVDRip.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Rip.x264-ASDF&#x27; == &#x27;X.S01.German...Ri...
FAILED tests/utils_test/predbs_test/predbs_common_test.py::test_get_season_pack_name[X.S01E03-E04.Episode.Title.German.DL.DVDRip.x264-ASDF-X.S01.German.DL.DVDRip.x264-ASDF] - AssertionError: assert &#x27;X.S01.Episod...Rip.x264-ASDF&#x27; == &#x27;X.S01.German...Ri...
=============== 11 failed, 8606 passed, 226 deselected in 47.35s ===============</pre>
