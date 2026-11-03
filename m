From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistletoe: 1.5.1 -> 1.6.0
Date: Tue, 03 Nov 2026 19:16:08 +0000
Message-ID: <454774.c6613194198@nixpkgs.nixlore.dev>
In-Reply-To: <454774@nixpkgs.nixlore.dev>
References: <454774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454774#issuecomment-6613194198
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 454774 --eval local`
Commit: [`236ee270d5ee08ce823cc3a7c9c0da2310e4a944`](https://github.com/NixOS/nixpkgs/commit/236ee270d5ee08ce823cc3a7c9c0da2310e4a944) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/236ee270d5ee08ce823cc3a7c9c0da2310e4a944..pull/454774/head))
Merge: [`b7de807899249a7ae7231fdd769ddf2ad87d3de3`](https://github.com/NixOS/nixpkgs/commit/b7de807899249a7ae7231fdd769ddf2ad87d3de3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41669843699/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fxnhgk0pxiyzspzsmbby0822sy7xxdd-python3.14-whey-0.1.1-dist \
  /nix/store/h1rnsf3fczvh40qrz46275i2dny3r2ld-python3.13-whey-pth-0.0.6 \
  /nix/store/08y036fv1hcxjpnkqx3a9qryhl17xa29-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/c9b657s8157cri4nwzyigp9jpan0hz3m-python3.14-translation-finder-3.4.0 \
  /nix/store/b7wszk4fsb3r8krqc86056isrvijnhi8-python3.14-enum-tools-0.13.0-dist \
  /nix/store/a2l9a2wbw2lmm2qfmpx03xq9qkxapqyc-python3.14-dict2css-0.6.0-dist \
  /nix/store/bqiqyandjc2swnrlzv9pbbj82mz1h5rg-python3.13-whey-0.1.1 \
  /nix/store/rgay456mr14rx3x6adixdxn0iybqsm86-python3.13-dict2css-0.6.0 \
  /nix/store/f53c3ilpxl4z20brlcxp9i69l6gzc8ik-python3.14-translation-finder-3.4.0-dist \
  /nix/store/fngmpz7nnzrd3p4r2vihv7vlpajdq2dc-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/ik0vxnnzhi2snpw7gz0sn13s1g5jyk41-python3.13-translate-toolkit-3.19.19 \
  /nix/store/5mzral801x9a5ylcn02yzjh4kixan4vd-python3.13-sdjson-0.5.0-dist \
  /nix/store/57p3kymfqirb1rb6vimnwxya7v9z7cy2-python3.14-mistletoe-1.6.0-dist \
  /nix/store/wyfqh8cy5zx0b36h36dajqncb57pk55m-python3.13-consolekit-1.13.0-dist \
  /nix/store/970v3bqc3gf0ij74c18dxm1prz2dfplv-python3.13-mistletoe-1.6.0 \
  /nix/store/1g7jb1zlx4cll2988hj51pbnvdyvsb9z-python3.13-translation-finder-3.4.0-dist \
  /nix/store/6jwr9v38b3jdkcq54i6qafnzdlnvpwwq-python3.14-whey-pth-0.0.6 \
  /nix/store/pln7f767zqb1fan1yxpzzkxr0d4x8ia7-glasgow-0-unstable-2025-07-25 \
  /nix/store/9z8xmsxj0garljfvb812bbn0kjn6krd2-python3.14-coincidence-0.6.6-dist \
  /nix/store/6qdl9sjil39przsnl8s1hfa4bkc4rf0w-python3.14-whey-0.1.1 \
  /nix/store/6sarpi052j6mf1q349vgzdnzkgq9g1m3-python3.14-sdjson-0.5.0 \
  /nix/store/6l3s8jbbvh2jyys9sjmi53lv68wmc5xf-python3.13-weblate-language-data-2026.10 \
  /nix/store/hqwrzvkd0jh8bxmmvwsq99f9lscfc16d-python3.13-translation-finder-3.4.0 \
  /nix/store/2d85k20kkqvbagyp2mqg3dci2j3012w4-python3.13-coincidence-0.6.6 \
  /nix/store/dz4vy6h5b2mlrwyyl9p8wy2n9ip5f13f-python3.13-coincidence-0.6.6-dist \
  /nix/store/c9f91v5lv16m762xwg7r0lmqbiscs08c-python3.14-dict2css-0.6.0 \
  /nix/store/ga3hldmj3a9cm6m9s5r35vpjnw0p29gi-python3.14-consolekit-1.13.0 \
  /nix/store/hbmxvvydqbpb3a4bnvlhxwabwq3p4vgm-python3.14-sdjson-0.5.0-dist \
  /nix/store/yn6ig7mlwvgzg0gp8w3ihwjfdw96fapk-katvan-0.14.0 \
  /nix/store/443ldma5rqbrab68rbr9066xxn8zlcwv-weblate-2026.9.1-static \
  /nix/store/ngya8zv8binlbs7v1ab66pg54pmizjr3-python3.13-dict2css-0.6.0-dist \
  /nix/store/fwk89wrmjvqyc6jks04qpbihii710hq7-python3.14-mistletoe-1.6.0 \
  /nix/store/d3d4ffk41i7gr5fvb0d2zvhkyryrdbal-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/yrcd2pvlazgap08f7mjasmggc8i8d5dg-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/q6hijvsk38cx5hic482x4cv8b9cswkkp-weblate-2026.9.1-dist \
  /nix/store/r0p2wa6ndn87kqq2bnqai89rg6b4mzyv-python3.14-enum-tools-0.13.0 \
  /nix/store/fc4d0bjpqn2iy01q7j1jxszaa2pr1111-python3.13-consolekit-1.13.0 \
  /nix/store/vbzgf7wmw9rmakflf172jdmsmmal9ca5-gearlever-3.4.7 \
  /nix/store/lgpgqn47six352ch5ck1s5ary0nxgp26-python3.13-enum-tools-0.13.0 \
  /nix/store/lhqjy3jjb0bprf589a9pma8d46d5rrrd-weblate-2026.9.1 \
  /nix/store/prw55xs756yrc466qd2x8mdhlazz9yk6-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/5p99bxsf3v8qgg5j744l16fyg25nb67f-python3.13-sdjson-0.5.0 \
  /nix/store/jxnf3d3025q8lafpyg753nx6nbj84vhy-python3.14-translate-toolkit-3.19.19 \
  /nix/store/d8a82grs2rg9dpvakmb72gi4cl4n9sf7-python3.13-whey-0.1.1-dist \
  /nix/store/zbgxg0m9b6h94p8bhlraxksv54p9wybj-python3.14-coincidence-0.6.6 \
  /nix/store/0m9dz7947rxsj0b350iyplx60iklw81d-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/akfdncicss2865yv9nq535invq40ljmd-python3.14-whey-pth-0.0.6-dist \
  /nix/store/9j7gs7c63kq0zgb2q2a9v75kmxa814bl-python3.13-whey-pth-0.0.6-dist \
  /nix/store/yr3ivf03wikan6a51kyi84ccsbramfvh-python3.13-enum-tools-0.13.0-dist \
  /nix/store/19zlysnsgmdw4hlf25fvhqgw4zra4qvd-python3.13-mistletoe-1.6.0-dist \
  /nix/store/jd1hv0brq83zbrw9zrbw9g4fr6wwjbkj-python3.14-weblate-language-data-2026.10 \
  /nix/store/6908yl1nyy5brxqqirpf82f6531mz7ka-python3.13-translate-toolkit-3.19.19-dist \
  /nix/store/17mm8hvby5q7vlvbvgjgc0as02vd8yi9-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/4z0ii61dflynnlxmcnsyznxwaflmf486-python3.14-translate-toolkit-3.19.19-dist \
  /nix/store/k0p71jj6918fgsbdz7lg369zm67bjy16-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/qsbcmqcy67w43k3k3bririy5w4dmj9q5-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/kz4dk6gd2h5c0l7k9lkxxjlr7gigci7k-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/x4d4agkhnin7p1ixvg0iw88m7zwrmf5y-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/bxg8pljxnvw1lfdvnqrbgh399i8y7895-python3.14-consolekit-1.13.0-dist \
  /nix/store/wfb8m1nybg6izdwy63sh6my9vdw28m3l-dwarfs-0.15.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/va23ilqqvknkifasz2rm8mxk6wy3z5sf-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/n47l8gzdbhr8b18bhw8sjdw7fy7jw21h-python3.14-mistletoe-1.6.0 \
  /nix/store/xsnf3xcaw5nx59zzq29by2rlf2x5m36c-python3.14-sdjson-0.5.0-dist \
  /nix/store/4qqinmcym1jdm66cmnvaljybapmfd3lw-python3.13-whey-0.1.1 \
  /nix/store/yb80xy38y9kw55m4zn8cj1l9hiilfja1-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/7jf1sgxmg4nj6yahqazxi5fd9svh3ayz-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/b25zy8mnypgjcwbx2fpprx4kq1bhi73w-python3.14-whey-pth-0.0.6 \
  /nix/store/2f1ybil1wi95fnf4ivx8s2l80lxivc1i-python3.13-translation-finder-3.4.0 \
  /nix/store/xybbyg5hc28r2697rjd88qilf21af6gg-python3.14-coincidence-0.6.6-dist \
  /nix/store/d5vvbad9szcfa9zjdyj9wz8kpfr28q9a-dwarfs-0.15.8 \
  /nix/store/63c12fi5lx6skp76y8dn840q3k1l3zly-python3.13-enum-tools-0.13.0 \
  /nix/store/ww0wlki1l5bibjl8848if7l6fpggajhy-python3.13-enum-tools-0.13.0-dist \
  /nix/store/kbz7v077q9k9yjm1z8mcaq0k4mkgxxjy-gearlever-3.4.7 \
  /nix/store/ag1l9lxd4girwfnd5xak6zwq47gsy0ip-python3.14-translation-finder-3.4.0 \
  /nix/store/q4zrbljrjq053jnja118hslwr269di2k-python3.14-enum-tools-0.13.0 \
  /nix/store/6mvgic69p7wnkahhhzazf5flipgcp60a-python3.14-consolekit-1.13.0 \
  /nix/store/p529f7xr8q0y3b9gkdbz6vrmw9bn5p6s-python3.13-translate-toolkit-3.19.19-dist \
  /nix/store/h6jd5plwghxp3v5scxsr2h0jkcc7cmk7-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/63466ldn5j9h71w1xyvfj146b7z424x0-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/x69whpkx20b3lnjis5l4nxv1mx0mwv1x-weblate-2026.9.1-static \
  /nix/store/nf7fszq34bbv0rkklk44p9m5zka65kza-python3.13-dict2css-0.6.0-dist \
  /nix/store/wi4jw3bvxrqmlwg2cpnfc05f1mngwdl8-weblate-2026.9.1-dist \
  /nix/store/jm2k6xidcrai62zcfxav9qf014zxbhfl-python3.14-whey-pth-0.0.6-dist \
  /nix/store/csmnnlzwr2dmrcpjwfl34wmlm2h8nhbn-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/lqvhrkgf840mffq748g7gwvhcjifdyqj-python3.13-mistletoe-1.6.0-dist \
  /nix/store/0h3w5wmgn26kxnz6hwb01f5cq7yazxkf-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/1d7jzqs7wmrl6bs1p6y17ld8vgkpn6ih-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/8jdgmbrzfwr7k1qbfhib5ggk9pvv64jg-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/zcix3ndqypc1lra24prw22wkc89x7ngb-python3.14-whey-0.1.1-dist \
  /nix/store/nmky8qhzyv8rj2m54wxk5hyqs5kg1i27-python3.14-sdjson-0.5.0 \
  /nix/store/qss18cks5v4bha0dhryblhfz3qczsjng-python3.13-consolekit-1.13.0-dist \
  /nix/store/42lc0n8n1955f3qmld977084rh0q4qmv-python3.14-weblate-language-data-2026.10 \
  /nix/store/gz9ff1c680jzi2d7r0ccymm1b88wwi7z-weblate-2026.9.1 \
  /nix/store/px7x68wxbcvnc6gqniv8z0fhrgcanwxx-python3.13-translation-finder-3.4.0-dist \
  /nix/store/1j19qavx995lx3x4dyd9aps6xz8f2vjm-python3.13-whey-0.1.1-dist \
  /nix/store/v342fr9qacsjz0q50pkylg0bih6ks3b6-python3.14-whey-0.1.1 \
  /nix/store/ackxhjv2ccg5rssf6jqaj1n39rjg7fvg-python3.14-translate-toolkit-3.19.19-dist \
  /nix/store/4f15hj22sy7iz8j7hc83nfr76m5vs7m3-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/2bk055v9cfbrpa1ry41mdhh9rk0ms4wj-python3.13-dict2css-0.6.0 \
  /nix/store/ydj77v3nmy2n3y1n5vsnymnsinwvh9g4-python3.13-sdjson-0.5.0-dist \
  /nix/store/hx6kidw67r9gga067wv11m8rcr0phaj3-python3.13-whey-pth-0.0.6 \
  /nix/store/2kbr5bshys1n1arawfbfy3rmy004j7zy-python3.14-translate-toolkit-3.19.19 \
  /nix/store/0js1pvc3ji0ggcbhakhzip9zim2i0a5q-python3.13-weblate-language-data-2026.10 \
  /nix/store/vgaxv6n48zgiliqad1zb60jrj6cfx25l-katvan-0.14.0 \
  /nix/store/dfk1gclrd45ycmkra6mfmb5pn87nw8gj-python3.14-mistletoe-1.6.0-dist \
  /nix/store/28qihh94cf70p8g7v2pskdmr4ahqrf4n-python3.13-whey-pth-0.0.6-dist \
  /nix/store/g0c15w4gj50gj2g2q8mv87xvzbifd86x-python3.13-consolekit-1.13.0 \
  /nix/store/jb59bxi6mkf4lgripi2axrar5pzgvfqa-python3.13-translate-toolkit-3.19.19 \
  /nix/store/q8jli9vf629r6g6bzq0p945ynqr8bv1f-python3.13-mistletoe-1.6.0 \
  /nix/store/1l63ww0wbj12a2z5z9ilgrhbqgkjm6gs-python3.13-sdjson-0.5.0 \
  /nix/store/3fdpxfs20kal53al0jay9cnh6hkzccv7-python3.14-dict2css-0.6.0-dist \
  /nix/store/ya54329fm91wjc3266qndap007xi1rai-python3.14-dict2css-0.6.0 \
  /nix/store/apm9cxclxmwcda81i6c8li69jphp1psc-glasgow-0-unstable-2025-07-25 \
  /nix/store/ix0y4ki7nmp9qsfikddfx5va3yvcz772-python3.14-enum-tools-0.13.0-dist \
  /nix/store/fk40bgj2hqk79q6fmryr9g96arghzrqz-python3.14-coincidence-0.6.6 \
  /nix/store/l0ir6cf48px2widvw1r6n77hpfara53c-python3.13-coincidence-0.6.6 \
  /nix/store/5whal3iiw8y977bh321m1pswkys6yidn-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/j3sbnzani2fxk0wvmgp49mnc2h55piq1-python3.14-consolekit-1.13.0-dist \
  /nix/store/fxr1djicnxp32hrihm5fldn674vly6ii-python3.13-coincidence-0.6.6-dist \
  /nix/store/wg6wnxxwc97djjjjgvz2z77z5gxj1q3s-python3.14-translation-finder-3.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0r1lhp5b48ljrjc9hjqcmiw9hywzpmvd-python3.13-enum-tools-0.13.0 \
  /nix/store/0qpnh6hmk440v5ygxaprxp41h626g1vs-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/g7ncjaic9llm32pvq9zmb9awsa7npkwq-python3.14-sdjson-0.5.0 \
  /nix/store/1fzi6cwkmg7r1aam6zvfhg7bgsp47fkb-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/cd3jig6mybg474lf92qdd2jxd3p7l2m3-python3.13-enum-tools-0.13.0-dist \
  /nix/store/m950a9a6x1q4fpsirhpyyzv06ha51mzr-python3.14-weblate-language-data-2026.10 \
  /nix/store/1z36n7m8qx8l80fmvg69kpr1zcbxr05q-python3.13-translate-toolkit-3.19.19-dist \
  /nix/store/gjc7h7j20x230zvcyfknvcj51ik6f7zi-python3.13-translation-finder-3.4.0-dist \
  /nix/store/pvv7khjk5yddpy1d8bzvn7x36br7ajvv-python3.13-consolekit-1.13.0-dist \
  /nix/store/6nf14qsbxs20r91bv2r3kirv0yf9j6yq-python3.13-sdjson-0.5.0 \
  /nix/store/0smdrzicjbmfvv3fnj354nbgkc0kqx21-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/9gc2dwr4k5rvn13a30cfwiki7x58mz6d-python3.14-coincidence-0.6.6 \
  /nix/store/gpqsanvmxdkvfg68vynxipw9lsgrhasb-python3.13-translate-toolkit-3.19.19 \
  /nix/store/ci8zrlinbmskgqp0zzmsv8qpfzcg70k9-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/gcd1rc72sp95843d7c7wmlzbwi3xqhg7-python3.13-whey-pth-0.0.6-dist \
  /nix/store/l0bqqj0fixdf9xjg8ipl0qc30i8ha52f-python3.14-whey-pth-0.0.6 \
  /nix/store/60jprrlxixvcrrflm09x7k48l7dnqw9d-python3.14-whey-pth-0.0.6-dist \
  /nix/store/qyz2hshs73pxm0jlyx2xzln51sz5c63j-python3.14-translate-toolkit-3.19.19 \
  /nix/store/rzml9kic83ghlylg0p91a2vd3gk8nvlc-katvan-0.14.0 \
  /nix/store/91mm2a2mavqdn1ckzj4hxjzhdza8qqxk-python3.13-coincidence-0.6.6 \
  /nix/store/65zrq04sx49h68r685z5zmfws4z5k082-python3.13-whey-0.1.1 \
  /nix/store/9n2wp7lrz8lvlshqvhaw8qr323zi8g8y-python3.13-weblate-language-data-2026.10 \
  /nix/store/a6rj84iicaw18lwcgp3cqmnzcfv9vb26-python3.14-dict2css-0.6.0-dist \
  /nix/store/8damb316sprabci21g4439c01qrwc4wi-python3.13-weblate-language-data-2026.10-dist \
  /nix/store/yijxgm6d9c3mzhs723dhaqazmwwrsw4h-python3.13-dict2css-0.6.0-dist \
  /nix/store/q3sykjp92s9lpbchjifc475ab9p5caqw-python3.14-consolekit-1.13.0 \
  /nix/store/kf2i9k3g8b4whcv1pjn8hlgb22ka0zw5-python3.14-dict2css-0.6.0 \
  /nix/store/y2pxrlisz26swk2xv07cyi82c9qh7kns-python3.14-translation-finder-3.4.0-dist \
  /nix/store/5prc63c4abxjpv5q7hdsgyn15gwghyqx-glasgow-0-unstable-2025-07-25 \
  /nix/store/7ibpdwm08pgkihp755lw4cprqs01qn08-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/m8aq0aqcnrm7x7gl96j3abfrdqsivjnj-python3.14-mistletoe-1.6.0-dist \
  /nix/store/xca87wqd65r8yx173r56dfg7sg2wcnxs-python3.13-mistletoe-1.6.0 \
  /nix/store/fq8p7y6ixbn44jaa82akpydsniag595j-python3.13-mistletoe-1.6.0-dist \
  /nix/store/i2bzgwzb0x2sk9j6afrgwm5rwyk3scxy-python3.13-whey-pth-0.0.6 \
  /nix/store/wzm6760kfx2vkxags4z29d9hn4hdmnbf-python3.13-coincidence-0.6.6-dist \
  /nix/store/w6j6f1brv56p5sh43rjq8n9b22wxikk4-python3.14-weblate-language-data-2026.10-dist \
  /nix/store/88nl92wczf9gbn7n7f1bnsj8385isk4j-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/n2rwh9y3dzh2cl4fvm9x0vmxx095cq5s-python3.14-whey-0.1.1-dist \
  /nix/store/bzziqlb75ji4f7kyy78cjlsmf37z3m7c-python3.14-sdjson-0.5.0-dist \
  /nix/store/xa0f2vg1y9dh5sm48la5rq1ijg1b3mvy-python3.14-enum-tools-0.13.0 \
  /nix/store/im84av2a6vps1360m6gw8pwv6l31kkcs-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/kich71aiqvwwqy0chbd59s6kcwgcabf5-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/134nvkwc907x8rlz1612ry54ps3n7l37-python3.14-translation-finder-3.4.0 \
  /nix/store/06hnq2dy9cx22fc7c0bixyqqxkldz6qp-python3.13-dict2css-0.6.0 \
  /nix/store/6bfgm1wvvsls128nd3dvmxjjsidap31r-python3.14-enum-tools-0.13.0-dist \
  /nix/store/4pndcc9xcryzz34yyaypdypxx0p3bl49-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/jd5b7r0pywd5y6yy9r0g2ny1dhqyaqcz-python3.13-whey-0.1.1-dist \
  /nix/store/p5nxb53mrzricn4zjcj65yyc1shicpll-python3.13-consolekit-1.13.0 \
  /nix/store/sqbh0526xsvq36lvy238dqi9s0hrd8kw-python3.13-sdjson-0.5.0-dist \
  /nix/store/k9083khlhg7rn13rwcxzxxrl8pi39ks6-python3.14-whey-0.1.1 \
  /nix/store/4cvqsa4mlkjh0cjxlwqgbyz3mljpayjn-python3.14-translate-toolkit-3.19.19-dist \
  /nix/store/hi70gq9sp0icnva9m89jp9qhfacyqfs0-python3.14-consolekit-1.13.0-dist \
  /nix/store/aqzz5lm7hffm9rajk73z95n20kfvrbp0-python3.13-translation-finder-3.4.0 \
  /nix/store/mr2cbjxlqqdccx02xx633qla3q4rfq9c-python3.14-mistletoe-1.6.0 \
  /nix/store/6f8js74ycv46xhxwinvl6gg0cb166r0i-python3.14-coincidence-0.6.6-dist
```
---
### `x86_64-linux`

  :x: 30 packages failed to build:

- lixPackageSets.git.lix
- lixPackageSets.git.colmena
- lixPackageSets.git.nil
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nurl
- lixPackageSets.lix_2_96.colmena
- lixPackageSets.lix_2_96.lix
- lixPackageSets.lix_2_96.nil
- lixPackageSets.lix_2_96.nix-direnv
- lixPackageSets.lix_2_96.nix-du
- lixPackageSets.lix_2_96.nix-eval-jobs
- lixPackageSets.lix_2_96.nix-fast-build
- lixPackageSets.lix_2_96.nix-init
- lixPackageSets.lix_2_96.nix-serve-ng
- lixPackageSets.lix_2_96.nix-update
- lixPackageSets.lix_2_96.nixos-anywhere
- lixPackageSets.lix_2_96.nixos-rebuild-ng
- lixPackageSets.lix_2_96.nixpkgs-review
- lixPackageSets.lix_2_96.nixpkgs-reviewFull
- lixPackageSets.lix_2_96.nurl
- lixPackageSets.git.nix-update

  :white_check_mark: 31 packages built:

- dwarfs
- katvan
- glasgow
- gearlever
- python313Packages.consolekit
- python313Packages.enum-tools
- python313Packages.mistletoe
- python313Packages.sdjson
- python313Packages.sphinx-jinja2-compat
- python313Packages.coincidence
- python313Packages.dict2css
- python313Packages.sphinx-toolbox
- python313Packages.weblate-language-data
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.translation-finder
- python314Packages.consolekit
- python314Packages.coincidence
- python314Packages.enum-tools
- python314Packages.mistletoe
- python314Packages.dict2css
- python314Packages.sphinx-jinja2-compat
- python313Packages.translate-toolkit
- python314Packages.sphinx-toolbox
- python314Packages.sdjson
- python314Packages.translate-toolkit
- python314Packages.whey
- python314Packages.weblate-language-data
- python314Packages.whey-pth
- python314Packages.translation-finder
- weblate

---
### `aarch64-linux`

  :x: 30 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.nil
- lixPackageSets.git.lix
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nurl
- lixPackageSets.lix_2_96.colmena
- lixPackageSets.lix_2_96.lix
- lixPackageSets.lix_2_96.nil
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.lix_2_96.nix-direnv
- lixPackageSets.lix_2_96.nix-eval-jobs
- lixPackageSets.lix_2_96.nix-fast-build
- lixPackageSets.lix_2_96.nix-du
- lixPackageSets.lix_2_96.nix-serve-ng
- lixPackageSets.lix_2_96.nix-update
- lixPackageSets.lix_2_96.nixos-anywhere
- lixPackageSets.lix_2_96.nixos-rebuild-ng
- lixPackageSets.lix_2_96.nixpkgs-review
- lixPackageSets.lix_2_96.nixpkgs-reviewFull
- lixPackageSets.lix_2_96.nurl
- lixPackageSets.lix_2_96.nix-init

  :white_check_mark: 31 packages built:

- dwarfs
- katvan
- glasgow
- python313Packages.consolekit
- python313Packages.coincidence
- python313Packages.dict2css
- python313Packages.mistletoe
- python313Packages.sdjson
- python313Packages.sphinx-jinja2-compat
- python313Packages.enum-tools
- gearlever
- python313Packages.sphinx-toolbox
- python313Packages.translate-toolkit
- python313Packages.whey
- python313Packages.whey-pth
- python313Packages.translation-finder
- python314Packages.consolekit
- python314Packages.coincidence
- python314Packages.enum-tools
- python314Packages.mistletoe
- python314Packages.sdjson
- python314Packages.dict2css
- python313Packages.weblate-language-data
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-toolbox
- python314Packages.translate-toolkit
- python314Packages.whey
- python314Packages.whey-pth
- python314Packages.weblate-language-data
- python314Packages.translation-finder
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :x: 30 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixos-anywhere
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nurl
- lixPackageSets.lix_2_96.colmena
- lixPackageSets.lix_2_96.lix
- lixPackageSets.lix_2_96.nil
- lixPackageSets.lix_2_96.nix-direnv
- lixPackageSets.lix_2_96.nix-du
- lixPackageSets.lix_2_96.nix-eval-jobs
- lixPackageSets.lix_2_96.nix-fast-build
- lixPackageSets.lix_2_96.nix-init
- lixPackageSets.lix_2_96.nix-serve-ng
- lixPackageSets.lix_2_96.nix-update
- lixPackageSets.lix_2_96.nixos-anywhere
- lixPackageSets.lix_2_96.nixos-rebuild-ng
- lixPackageSets.lix_2_96.nixpkgs-review
- lixPackageSets.lix_2_96.nixpkgs-reviewFull
- lixPackageSets.lix_2_96.nurl

  :white_check_mark: 28 packages built:

- glasgow
- katvan
- python313Packages.coincidence
- python313Packages.consolekit
- python313Packages.dict2css
- python313Packages.enum-tools
- python313Packages.mistletoe
- python313Packages.sdjson
- python313Packages.sphinx-jinja2-compat
- python313Packages.sphinx-toolbox
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.weblate-language-data
- python313Packages.whey
- python313Packages.whey-pth
- python314Packages.coincidence
- python314Packages.consolekit
- python314Packages.dict2css
- python314Packages.enum-tools
- python314Packages.mistletoe
- python314Packages.sdjson
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-toolbox
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.weblate-language-data
- python314Packages.whey
- python314Packages.whey-pth
