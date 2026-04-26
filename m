From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: 2.24.4 -> 2.26.0
Date: Sun, 26 Apr 2026 16:02:06 +0000
Message-ID: <513713.c4322428773@nixpkgs.nixlore.dev>
In-Reply-To: <513713@nixpkgs.nixlore.dev>
References: <513713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513713#issuecomment-4322428773
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513713`
Commit: [`26e31d199ba0f62320320cb94d185ee209616918`](https://github.com/NixOS/nixpkgs/commit/26e31d199ba0f62320320cb94d185ee209616918) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26e31d199ba0f62320320cb94d185ee209616918..pull/513713/head))
Merge: [`d603b4197fd8d9b2d73060dba5262c4c8ffcce12`](https://github.com/NixOS/nixpkgs/commit/d603b4197fd8d9b2d73060dba5262c4c8ffcce12)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24960381890

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513713-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/47shzs67iq5byfpbyrmxn976q22hqhfy-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/gz1192hrjfma6vm5czps0np579fjx4ly-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/d4qxjrjxv5p4lvgkp6jrxfgm495hx2fm-asciidoc-full-10.2.1 \
  /nix/store/j35xz19mywxmyh2msnksxicyadbj65im-asciidoc-full-10.2.1-dist \
  /nix/store/h97wknbrf8ymwqx8sfd5a1cwfjxm05la-clevis-22 \
  /nix/store/3w2hpyxy15rl41n4jg09kq8vy560apis-clevis-22-man \
  /nix/store/hw7ydn1lrfy2d5b3ygzzfw0mapy8q27l-denemo-2.6.49 \
  /nix/store/za7y5z1i1py0sw81lnibvhd3nw139bhr-disorderfs-0.6.2 \
  /nix/store/0w25wxh5kaxdry1kkivd05fwfcvk2kl5-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/0zf0qf7jrf7gjlyk2m43x623w34p8gha-lilypond-2.26.0 \
  /nix/store/nlb0sl9iqpvs6zls0fn57fgzl2sk851c-lilypond-2.26.0-man \
  /nix/store/mn1pq2na5rax760aj5jd5b3dv7pa08nd-lilypond-2.26.0 \
  /nix/store/nlb0sl9iqpvs6zls0fn57fgzl2sk851c-lilypond-2.26.0-man \
  /nix/store/sdjwazs4axlj4kzpba3jp3b0mywljay4-luksmeta-10 \
  /nix/store/n5rriw4ibkrs3kh9rnqljs9ma3vmpzwm-openlilypond-font-beethoven-669f400 \
  /nix/store/pyzbs447172sqanp74krssz4ck3gchia-openlilypond-font-bravura-53c7744 \
  /nix/store/d2r77rilh3ryfl214i6fzngbq06f2k8l-openlilypond-font-cadence-1cc0fb7 \
  /nix/store/vrx4dy0k0z9yh75qfkz5gk91sd7d6z7b-openlilypond-font-gonville-a638bc9 \
  /nix/store/k7m0n5m6jk456rdclfyvwm9g4v889b2y-openlilypond-font-gutenberg1939-2316a35 \
  /nix/store/nij2xqq71cxbpnasqb8ixb00iayy0hs4-openlilypond-font-haydn-9e7de8b \
  /nix/store/s0rvhx8p9nlf9pw4013iscjwbszz3lza-openlilypond-font-improviso-0753f5a \
  /nix/store/mjy8zkl03b15b19p47v4zsbbh4ddm43x-openlilypond-font-lilyboulez-e8455fc \
  /nix/store/xrxh8by7gs0mkkbiv6mrfj7r0dhfyjps-openlilypond-font-lilyjazz-8fa7d554 \
  /nix/store/byy8m9f0p2limas157jkc8r8ggpx4rks-openlilypond-font-lv-goldenage-8a92fd3 \
  /nix/store/5sf5zij4932frd4pczvgr3zkf7nlhnpn-openlilypond-font-paganini-8e4e55a \
  /nix/store/hnq2ksw3jxqii3fp32qzwscw3gnn46ip-openlilypond-font-profondo-8cfb668 \
  /nix/store/gagqiyilpzrrxkkq9ry53s55zwjx61ga-openlilypond-font-ross-aa8127f \
  /nix/store/jzpcdzsgkgrjxfs78q0fcy38dxr65r5w-openlilypond-font-scorlatti-1db87da \
  /nix/store/6g8z0h21v14ljg3k7r97f5vydjyfx18h-openlilypond-font-sebastiano-44bf262 \
  /nix/store/mhcmzd645rdh05j9b927ng8vz2misklg-python3.13-jianpu-ly-1.866 \
  /nix/store/0yy6dli9y2r8cz754szxlh75nr62iyca-python3.13-jianpu-ly-1.866-dist \
  /nix/store/c51lm365ginmrmpm12alw2kliz983bq1-python3.14-jianpu-ly-1.866 \
  /nix/store/glvi05qbwq1cr4ndsn0hz0rk2kbms9c3-python3.14-jianpu-ly-1.866-dist \
  /nix/store/97si2g4xzh9s6nvx45diqzd0vgsg563j-rep-0.2.2 \
  /nix/store/hhnl7w327zi8a7lsp5m5l9l65ma3pjsd-solfege-3.23.4 \
  /nix/store/mka9ngsj6y1ycry9d5mccligqfchw3ww-tang-15 \
  /nix/store/wfwz0rybk20xfgis5r5mjsx49fq6bbkx-tang-15-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513713-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2i9hpd5mrayhpi4d5k16q9ijhg8dv75l-asciidoc-full-10.2.1 \
  /nix/store/5vs13pq4vmyf1lbsqhvs08gd3xd95sn0-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/j1rnjxq0h0cy8wl2d626n93hprfc45dh-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/ffbgg8lniarn3ma9lgxpn65yvdlacwgr-asciidoc-full-10.2.1-dist \
  /nix/store/gqc1vqpiv9gh4hnw4h9106bllv79vnjj-clevis-22 \
  /nix/store/k2rj8b1wh4jbab2r9a86nphybv779yk3-clevis-22-man \
  /nix/store/q5cmrn8b5yd56jlpndf36w6xw9k30mb2-denemo-2.6.49 \
  /nix/store/kg4pahhipccwjl2rfwzkbfx4rqlcc9fc-disorderfs-0.6.2 \
  /nix/store/hkxjc78lgx376spayxbkhsfq6sppzymy-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/0wm4fqv07apk0q6qp7gi5vpjy7pzn095-lilypond-2.26.0 \
  /nix/store/vs4lr2br696kgp4vlm48va9amck28ng7-lilypond-2.26.0 \
  /nix/store/1kqvgn32jv5vi743sffyj2cnwy1ys047-lilypond-2.26.0-man \
  /nix/store/1kqvgn32jv5vi743sffyj2cnwy1ys047-lilypond-2.26.0-man \
  /nix/store/8f2fjfflrq8jwaxcn9wphy5jsqq5nqil-luksmeta-10 \
  /nix/store/n5cjl83fc03ck4y7mfbdldn9d7746nws-openlilypond-font-beethoven-669f400 \
  /nix/store/g0ivb0jkb4a9ghqysfxb0a0x8ij1n1gw-openlilypond-font-bravura-53c7744 \
  /nix/store/laspa3c5rpvxya1g3kmjjjcxr6r639ma-openlilypond-font-cadence-1cc0fb7 \
  /nix/store/rl8pyfbw4v8a925m1p4174r83dkdd4dl-openlilypond-font-gonville-a638bc9 \
  /nix/store/h0zpvms4wdvnx2dvpwa6lj3df94zbxa6-openlilypond-font-gutenberg1939-2316a35 \
  /nix/store/46yzgrjs34z8nkvga6ypllwkabhfrxax-openlilypond-font-haydn-9e7de8b \
  /nix/store/z56w2alwlxxvgyimdlhyv83nxgs5ap6l-openlilypond-font-improviso-0753f5a \
  /nix/store/d5f1isa2lqw86a7baxmxswv3fq5ikcvh-openlilypond-font-lilyboulez-e8455fc \
  /nix/store/css1nfnxvii2larqjxx6q49klblrd0yb-openlilypond-font-lilyjazz-8fa7d554 \
  /nix/store/8n113qx06aycahg22sgp6wq7wn8x4f4l-openlilypond-font-lv-goldenage-8a92fd3 \
  /nix/store/j3hvvra9fx0jjig1liyzim14lv2biimz-openlilypond-font-paganini-8e4e55a \
  /nix/store/dsblv8d9dymadd7yj8nrngi1525dh0sw-openlilypond-font-profondo-8cfb668 \
  /nix/store/vlwqqp2306nwckssr9f5flfnqhwwdgj4-openlilypond-font-ross-aa8127f \
  /nix/store/y8gbp1n8ixym08cpbxz7ia7snb3icnmf-openlilypond-font-scorlatti-1db87da \
  /nix/store/6nf1sx50xhmmlbzxr5273x89hbgcyw36-openlilypond-font-sebastiano-44bf262 \
  /nix/store/5gyqqg929z1kbyphjnjrzhzx66677qkc-python3.13-jianpu-ly-1.866 \
  /nix/store/27wjm791pz2z2v0ppj1j9v09r96p5snf-python3.13-jianpu-ly-1.866-dist \
  /nix/store/40pvqsmajjh89fcp983gb5mhakrg0dn9-python3.14-jianpu-ly-1.866 \
  /nix/store/niah8lw10nrj9jzk6yrcspxmzg9xxp5b-python3.14-jianpu-ly-1.866-dist \
  /nix/store/d2x0hdlknzg19hwmcb4dsr4v6qlk09h2-rep-0.2.2 \
  /nix/store/1vnmc2hlnilshianmdpl5bnpmppbdzy1-solfege-3.23.4 \
  /nix/store/zq7jlrz9958hwn5pl952q2zl8hhkncdz-tang-15 \
  /nix/store/8b3p4bz3pydasxyabfbbghym6k90fcv1-tang-15-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513713-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8yn0jdlcm617331crgq30a7syvn7nxif-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/63fil1xlpns86fslrmq5z9kncw9wck1y-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/5n3scybz3kfam20px46njli99p3mbp76-asciidoc-full-10.2.1 \
  /nix/store/ncpjf46ccbzc3zk1nal3iyrry4mp893y-asciidoc-full-10.2.1-dist \
  /nix/store/xsx00b9j92lbpvfiwinw5w1ic4z9c176-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/4ha9fsn0f2cqff7crg7cp6dpw8iixgdx-lilypond-2.26.0 \
  /nix/store/qml0k8yl0zsrnf6sw463rs7i0fgjbr4j-lilypond-2.26.0-man \
  /nix/store/6gb0wkxc8bcyx5g8yfphibg4604xw24p-lilypond-2.26.0 \
  /nix/store/qml0k8yl0zsrnf6sw463rs7i0fgjbr4j-lilypond-2.26.0-man \
  /nix/store/cfkxiapm70l3nr4w1laki822glffzq0l-openlilypond-font-beethoven-669f400 \
  /nix/store/pc1n9zg3av2g9d6vfhl2hqa7rx5y06kq-openlilypond-font-bravura-53c7744 \
  /nix/store/fi6z16fl4f6n1gqqbs5px0hx7j1w9qh9-openlilypond-font-cadence-1cc0fb7 \
  /nix/store/sdlyr094b6d2wms1drmm7x741ch1zh44-openlilypond-font-gonville-a638bc9 \
  /nix/store/shv2znnn3s7h9vbr2zpfqzss80g5bhpw-openlilypond-font-gutenberg1939-2316a35 \
  /nix/store/bxrrjl5sr2lp1ni0mhpamc1wi6r6sf8l-openlilypond-font-haydn-9e7de8b \
  /nix/store/579mj5440njrhvysdzklq7bg11h862lv-openlilypond-font-improviso-0753f5a \
  /nix/store/2nb9cd4pdbvl9yy70yy1h4w1ar4s25n9-openlilypond-font-lilyboulez-e8455fc \
  /nix/store/qhxivjpgf1izln0b74si4yld4adr8297-openlilypond-font-lilyjazz-8fa7d554 \
  /nix/store/1sw6dzflka1l5yas0agkafrhz4c04xq7-openlilypond-font-lv-goldenage-8a92fd3 \
  /nix/store/1h18zjqdwr95ia84fdp5q08g1hfy3ssl-openlilypond-font-paganini-8e4e55a \
  /nix/store/m8nmlyrda3n2r8v4v0hbygv51v88bz48-openlilypond-font-profondo-8cfb668 \
  /nix/store/jwmab13k1f3i7xhma9504yfbfhy1qkng-openlilypond-font-ross-aa8127f \
  /nix/store/5qdayh79gx6ml26lznv392zfngzfs20h-openlilypond-font-scorlatti-1db87da \
  /nix/store/6hnfr5rrv91w9lzv1ri5q63w5irj3k33-openlilypond-font-sebastiano-44bf262 \
  /nix/store/xcsxmg4l7m8j2v2hsir0xkyaqw7w8jar-python3.13-jianpu-ly-1.866 \
  /nix/store/3yva94dipr8g5bqvd7jqlrya641rqyqv-python3.13-jianpu-ly-1.866-dist \
  /nix/store/wvgvsr8n62p15f91w9409xp7l3a25cgx-python3.14-jianpu-ly-1.866 \
  /nix/store/ilbikdxy0iahziy6alzcx1adk5ris1ss-python3.14-jianpu-ly-1.866-dist \
  /nix/store/qg4ara75zjlx85qsqdb35x6ksbz23vcw-rep-0.2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513713-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/r4m9ivbr7yvs97xiy5yy1z3r0wlzngah-asciidoc-full-10.2.1 \
  /nix/store/qxw8h0rig8j033dzq5cif60yclqfg5xa-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/lyg7v3vndgbhl520mr1ii10xyjqq3qyf-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/ib85fb410gfr23h3xc1z25i8bgmlgp7y-asciidoc-full-10.2.1-dist \
  /nix/store/6cpn9dibw926pzgn9mnxnarajvykm1d4-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/w4znhv406c9x4jdhng32vy1h7lhjd7xx-lilypond-2.26.0 \
  /nix/store/vmrgnkqmilip1hdndgwsr3cpql572as3-lilypond-2.26.0 \
  /nix/store/5zwy2gr7y9s0hs4b6g7b3n67lb5nsv4n-lilypond-2.26.0-man \
  /nix/store/5zwy2gr7y9s0hs4b6g7b3n67lb5nsv4n-lilypond-2.26.0-man \
  /nix/store/5nqf21v5r798m6lm8dq6ckhb6rq5zgpd-openlilypond-font-beethoven-669f400 \
  /nix/store/xy89hxisr7kc7bbsc23p595nqlxnrskz-openlilypond-font-bravura-53c7744 \
  /nix/store/jsp51x9cn9kpvrmlq604ji4bxyv0n4cq-openlilypond-font-cadence-1cc0fb7 \
  /nix/store/70n252cvw4a9m1dsa8rq8l5mfb0xj8yf-openlilypond-font-gonville-a638bc9 \
  /nix/store/pm0dp1k8kvpc8cd45l6ibj9yz4yl194l-openlilypond-font-gutenberg1939-2316a35 \
  /nix/store/hnaqzyhs3syxywklv2gbimdzzz6paf2r-openlilypond-font-haydn-9e7de8b \
  /nix/store/73g4b61mzhxxd4fbzf6mqbya12ac4k1z-openlilypond-font-improviso-0753f5a \
  /nix/store/lmggjb4kap6pq7gf3pl06s8dql3s4crl-openlilypond-font-lilyboulez-e8455fc \
  /nix/store/dq6qagfkdvrjh1r914b8z0pzv8sib023-openlilypond-font-lilyjazz-8fa7d554 \
  /nix/store/a218z0nn2334f2g1w5xafhhhjpa48if4-openlilypond-font-lv-goldenage-8a92fd3 \
  /nix/store/lqsq27zrbvcwpnjg2dvd90hwyr371hw7-openlilypond-font-paganini-8e4e55a \
  /nix/store/9ayg4ysvd2c2wghkrkx1c90rjd19bn2n-openlilypond-font-profondo-8cfb668 \
  /nix/store/pfhvrj8xr4ky6v1w2558mqwxqd2wvj66-openlilypond-font-ross-aa8127f \
  /nix/store/630p87g3svg52gw7rk93nph63z899xyg-openlilypond-font-scorlatti-1db87da \
  /nix/store/mkpi4frki7f9rd8km6fjwpd4rnpgcpq8-openlilypond-font-sebastiano-44bf262 \
  /nix/store/av0slvwbz6xx3j4pvqijrjlwa5a5lcwj-python3.13-jianpu-ly-1.866 \
  /nix/store/2fi0vm0m7fqvxnv2jfvwi14vaq3i11g1-python3.13-jianpu-ly-1.866-dist \
  /nix/store/j6sj9ngj07s210m2infq8wr7jfb6cplp-python3.14-jianpu-ly-1.866 \
  /nix/store/x7fk9ix7p7n0rjwx1977nk0ykibqxppd-python3.14-jianpu-ly-1.866-dist \
  /nix/store/krr3z3hg7av414m08vkm8sbn170j6n04-rep-0.2.2
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- frescobaldi
- frescobaldi.dist

  :white_check_mark: 37 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- clevis
- clevis.man
- denemo
- disorderfs
- rep (kakounePlugins.rep)
- lenmus
- lilypond
- lilypond-with-fonts
- lilypond-with-fonts.man
- lilypond.man
- luksmeta
- openlilylib-fonts.beethoven
- openlilylib-fonts.bravura
- openlilylib-fonts.cadence
- openlilylib-fonts.gonville
- openlilylib-fonts.gutenberg1939
- openlilylib-fonts.haydn
- openlilylib-fonts.improviso
- openlilylib-fonts.lilyboulez
- openlilylib-fonts.lilyjazz
- openlilylib-fonts.lv-goldenage
- openlilylib-fonts.paganini
- openlilylib-fonts.profondo
- openlilylib-fonts.ross
- openlilylib-fonts.scorlatti
- openlilylib-fonts.sebastiano
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python314Packages.jianpu-ly
- python314Packages.jianpu-ly.dist
- solfege
- tang
- tang.man

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- frescobaldi
- frescobaldi.dist

  :white_check_mark: 37 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- clevis
- clevis.man
- denemo
- disorderfs
- rep (kakounePlugins.rep)
- lenmus
- lilypond
- lilypond-with-fonts
- lilypond-with-fonts.man
- lilypond.man
- luksmeta
- openlilylib-fonts.beethoven
- openlilylib-fonts.bravura
- openlilylib-fonts.cadence
- openlilylib-fonts.gonville
- openlilylib-fonts.gutenberg1939
- openlilylib-fonts.haydn
- openlilylib-fonts.improviso
- openlilylib-fonts.lilyboulez
- openlilylib-fonts.lilyjazz
- openlilylib-fonts.lv-goldenage
- openlilylib-fonts.paganini
- openlilylib-fonts.profondo
- openlilylib-fonts.ross
- openlilylib-fonts.scorlatti
- openlilylib-fonts.sebastiano
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python314Packages.jianpu-ly
- python314Packages.jianpu-ly.dist
- solfege
- tang
- tang.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 29 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- rep (kakounePlugins.rep)
- lenmus
- lilypond
- lilypond-with-fonts
- lilypond-with-fonts.man
- lilypond.man
- openlilylib-fonts.beethoven
- openlilylib-fonts.bravura
- openlilylib-fonts.cadence
- openlilylib-fonts.gonville
- openlilylib-fonts.gutenberg1939
- openlilylib-fonts.haydn
- openlilylib-fonts.improviso
- openlilylib-fonts.lilyboulez
- openlilylib-fonts.lilyjazz
- openlilylib-fonts.lv-goldenage
- openlilylib-fonts.paganini
- openlilylib-fonts.profondo
- openlilylib-fonts.ross
- openlilylib-fonts.scorlatti
- openlilylib-fonts.sebastiano
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python314Packages.jianpu-ly
- python314Packages.jianpu-ly.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 29 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- rep (kakounePlugins.rep)
- lenmus
- lilypond
- lilypond-with-fonts
- lilypond-with-fonts.man
- lilypond.man
- openlilylib-fonts.beethoven
- openlilylib-fonts.bravura
- openlilylib-fonts.cadence
- openlilylib-fonts.gonville
- openlilylib-fonts.gutenberg1939
- openlilylib-fonts.haydn
- openlilylib-fonts.improviso
- openlilylib-fonts.lilyboulez
- openlilylib-fonts.lilyjazz
- openlilylib-fonts.lv-goldenage
- openlilylib-fonts.paganini
- openlilylib-fonts.profondo
- openlilylib-fonts.ross
- openlilylib-fonts.scorlatti
- openlilylib-fonts.sebastiano
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python314Packages.jianpu-ly
- python314Packages.jianpu-ly.dist
