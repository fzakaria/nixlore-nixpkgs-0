From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.srsly: 2.5.3 -> 2.5.6
Date: Wed, 11 Nov 2026 12:58:17 +0000
Message-ID: <585904.c6796452988@nixpkgs.nixlore.dev>
In-Reply-To: <585904@nixpkgs.nixlore.dev>
References: <585904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585904#issuecomment-6796452988
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585904`
Commit: [`7f7e362dbb62d9b9d3a8e702a71aac7aed5adadd`](https://github.com/NixOS/nixpkgs/commit/7f7e362dbb62d9b9d3a8e702a71aac7aed5adadd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f7e362dbb62d9b9d3a8e702a71aac7aed5adadd..pull/585904/head))
Merge: [`e64f14f6df68e2346910309b906b97896ed09394`](https://github.com/NixOS/nixpkgs/commit/e64f14f6df68e2346910309b906b97896ed09394)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43022026789/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9gs27g4vl8d63z1ayqrakgz83k1xw0b-python3.13-cltk-2.0.4-dist \
  /nix/store/jnymxbz2sq4szbw4kh53qbsjip5hrbv9-python3.13-argos-translate-files-1.4.4 \
  /nix/store/9wyf0cr93srn2w72iprn84zznp2qv4ph-python3.14-libretranslate-1.9.6 \
  /nix/store/s52alz0gw8c7jgy5s2lfvqxsbj5vjy1g-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/ij5n760xdkghg3ia0l2i4iqca1fvc6r8-python3.14-cltk-2.0.4-dist \
  /nix/store/ciyankzbnafaik3fah2gfdm1xlfnziml-python3.14-fastai-2.8.12-dist \
  /nix/store/qaxll0qjrdfw97gpiak94lwjs9vrv7qw-python3.13-argostranslate-1.11.0-dist \
  /nix/store/qrhxp5whi5qfxqpcxyjw36hyjp3xh84a-python3.13-spacy-pkuseg-1.0.1 \
  /nix/store/hlq6inwmw4f2jdcnkgbpvbnfwvdn5dk1-python3.14-spacy-transformers-1.3.9-dist \
  /nix/store/ymfg3c4rvmgmg9whcy66sqbw5zmyj9za-python3.13-spacy-3.8.19 \
  /nix/store/z075a8h75wi64kp7phqk5in0ynwa13l1-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/yimfj1k9bc89f6jkm4j2f8c688b1cwp2-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/5gq1lkmdfqxw4z26z9jpbra11khnp2iv-python3.13-defeatbeta-api-0.0.63 \
  /nix/store/z1dqvnyfpjq8vyzxfdcaglyhdwh13rcq-python3.13-spacy-pkuseg-1.0.1-dist \
  /nix/store/xa0kh4smy3z34cpb9p2bjj6xn00ppvcv-python3.13-textnets-0.10.5 \
  /nix/store/jhjb98rdza9dahlsnwd5ijh7xz1nxm9b-python3.13-spacy-transformers-1.3.9 \
  /nix/store/8iwaqjiqqxykw93d5yihcb77dq8qn5si-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/7ckkwpyal0warvf6xdn6yk6yygcdg7bh-python3.14-thinc-8.3.12-dist \
  /nix/store/9zq43sq1a19gcsp3b7p2dakmck7bzkcy-python3.14-fastai-2.8.12 \
  /nix/store/p4wd39krp9pmd70m8bvd1zdw3ps3ckw3-python3.14-textnets-0.10.5 \
  /nix/store/9zgamx2wvr264rf7m2in2sanbp4sn919-python3.14-srsly-2.5.6-dist \
  /nix/store/cgdrlnfq049y7plf76hm3z5cqi81jjab-python3.14-spacy-3.8.19 \
  /nix/store/awci8gwzdf5ky7hk65jig8c6yxd6akaf-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/53dhgfx9lln8n4nqjsaf65kzhdkkfsgd-python3.13-translatehtml-1.5.3 \
  /nix/store/aly768mpjm1irc5y73cnxvrqrq9wmfy3-python3.14-srsly-2.5.6 \
  /nix/store/dlp94css4q5ldqpm9d080zvvhpdinh2h-python3.14-spacy-lookups-data-1.0.5 \
  /nix/store/ksf0c15dqzql9vqxd8439d96qjv4qq29-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/mdj9kw8xgf6q40gj809inf8xqkaas6yp-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/gngfpachy691kdchkk57sp7y5l7ic9pq-python3.14-spacy-pkuseg-1.0.1-dist \
  /nix/store/v3k0x0h5c7nf50pa4jhhxhp0dw3nm8w9-python3.14-spacy-transformers-1.3.9 \
  /nix/store/f028rn45ibflzbp6hn4phz3ysf6mknxx-python3.14-cltk-2.0.4 \
  /nix/store/24x9c94l3s81283aqcibjg4dgic517q6-python3.14-weasel-1.0.1 \
  /nix/store/64q1bl1hki1l1y3gd6qj06366mx05srf-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/84nj0sy3iav8xxxaa1406db9g2mrzigi-owocr-1.26.8-dist \
  /nix/store/fhzi5irrjwzwl8j13lxrykmbfs06gf3x-python3.13-libretranslate-1.9.6-dist \
  /nix/store/1s3hhwivlmbx6fl876md9qyvdm6cyvfr-python3.13-fastai-2.8.12 \
  /nix/store/04kkyys9kahsacqn7k0ad7lgxyhdwgd9-python3.14-textnets-0.10.5-dist \
  /nix/store/m801xvx103z9yks1aafhaclfa4lbhih2-python3.14-textacy-0.13.0 \
  /nix/store/36nqrla90g6shix0gr99q8s820wm4hjb-python3.13-defeatbeta-api-0.0.63-dist \
  /nix/store/n4jz4mqcb8646z0b2lx4whynl2fvpqqh-python3.13-pysbd-0.3.4-dist \
  /nix/store/3d4k1yd82cx1zjx1x20j83l250wbyf47-python3.13-spacy-3.8.19-dist \
  /nix/store/fbfql0gimxnf2s2qfgpxlzpapgklmdd3-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/cma2sajlifrm5r8r5hl7a3vkfj83cyjp-python3.14-argostranslate-1.11.0 \
  /nix/store/h0a3yvs6wj66jpb0064rbi0hz6n12k1z-python3.14-libretranslate-1.9.6-dist \
  /nix/store/r0486hy097v9bli1v8hgyhns41i64p4s-owocr-1.26.8 \
  /nix/store/63i5yc5qlc9s75vg40nf8af7gvn38zji-python3.14-spacy-pkuseg-1.0.1 \
  /nix/store/gd4yaq8mf5n2c20rbw350w1wb69xcx0x-python3.13-textacy-0.13.0-dist \
  /nix/store/09pmlc5j9kpz2y22mjpbq0bk56762ck6-python3.13-textacy-0.13.0 \
  /nix/store/mgkq8jzlz38bw5cgs2qx61vcyaxh8rc0-python3.14-spacy-curated-transformers-2.1.2 \
  /nix/store/6jlm7cdx5bhmlksyc91j9f65vsfpif74-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/9hfbnsw88sini580ajcgpz7xy5nrd99h-python3.14-argos-translate-files-1.4.4 \
  /nix/store/04v6hsbg6bl12kg7g9x9adwhx75rdm1k-python3.13-thinc-8.3.12-dist \
  /nix/store/8jjrlzb7a8qxm8rkbrg14gwf22z1cxnn-python3.14-translatehtml-1.5.3 \
  /nix/store/p5nlpjidr9544znhw2pw7v5n086p749d-python3.13-weasel-1.0.1 \
  /nix/store/yinwd8p7z97pczjykzi27c7jn68zkcac-python3.14-pysbd-0.3.4 \
  /nix/store/9z7c8s6xj5icfq4p80f4br38v5vc0hx9-python3.14-defeatbeta-api-0.0.63-dist \
  /nix/store/5fymncpccs4m8iaqvzibrmzv69ql625d-python3.14-translatehtml-1.5.3-dist \
  /nix/store/mk491if5czlim392w2wp4gmd6g7lhqp5-python3.14-spacy-3.8.19-dist \
  /nix/store/68y962k994f66kklfmahhwx1yg6aling-python3.14-libretranslate-1.9.6 \
  /nix/store/vij14mdaq3y30i4m6c860llsah57fr9n-python3.13-libretranslate-1.9.6 \
  /nix/store/029r81xk09ygal6v03ypz57qffblbs2m-python3.13-argostranslate-1.11.0 \
  /nix/store/m0yc7a0r3b3zdf2vf4gbalw9vgv05hzs-python3.14-spacy-curated-transformers-2.1.2-dist \
  /nix/store/q8g32813y2bdz0k08kvw7l1cvs9vrqc6-alpaca-9.2.5 \
  /nix/store/nq6x73c74lm5y2xc4pbi6ngvc9d2gwvf-python3.13-srsly-2.5.6 \
  /nix/store/z8bgcf2pwsqbb8h2d1rqwp9yq6smf4i3-python3.13-srsly-2.5.6-dist \
  /nix/store/xpkng7nsq943b208s3xqh8hblpx3z5b4-python3.14-textacy-0.13.0-dist \
  /nix/store/i9w5hag18ws849nxqycp03ssd41avayn-python3.14-thinc-8.3.12 \
  /nix/store/qmh3av43m0dxq5kmj8kwrfffzjb51xxc-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/xvcbmk69pvgfglkcgg4avp1aq6ghg1sf-python3.13-weasel-1.0.1-dist \
  /nix/store/5s49hhfsgr14plvaikmmrzy9kwdgqbvl-python3.14-libretranslate-1.9.6-dist \
  /nix/store/18sx05rcp5axm5914xfvy7v03cdkh2mg-python3.14-pysbd-0.3.4-dist \
  /nix/store/83x3wv0fdy09ll5w2v9kc3mhkg898dwn-python3.13-fastai-2.8.12-dist \
  /nix/store/0clrnfr7cxrn752la6bzcr41c888kv0d-python3.13-translatehtml-1.5.3-dist \
  /nix/store/d4l34idzd9x5grhxxsiq843nbcqdg1ky-python3.13-pysbd-0.3.4 \
  /nix/store/b7fwzkryvd5lni4bhbdcwc8m3b36njba-python3.13-cltk-2.0.4 \
  /nix/store/q1sjgkpqvyrfqmx3hlv971j3mmmqmffw-python3.13-thinc-8.3.12 \
  /nix/store/lmcmrs1wkrkaxs1y5rzys5as68nxchx3-python3.14-weasel-1.0.1-dist \
  /nix/store/113lkad8pj9r4frplxhi3iyf1zax16ha-python3.14-defeatbeta-api-0.0.63 \
  /nix/store/73xl7k2qnl3fcm306qffrci4bvl9swwp-python3.14-spacy-lookups-data-1.0.5-dist \
  /nix/store/zdzm2fj1vjh64dk8qg94mknysr60lzhw-python3.13-textnets-0.10.5-dist \
  /nix/store/nbw9qqhf7v9bzdvbka1jqhsrs83yp7w6-python3.14-argostranslate-1.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0b6czbg0jj8bfrzpw07vvz74yrsnb5lk-python3.14-textacy-0.13.0 \
  /nix/store/xdrf6l7w825axv2wpdpi97lm85ljw9hr-python3.14-weasel-1.0.1 \
  /nix/store/pv3z23aixd4yhz9xnij6h70610xrk7g0-python3.14-spacy-lookups-data-1.0.5-dist \
  /nix/store/sifmab7zyyk5w81lmfg7da05j34p9yqq-python3.13-defeatbeta-api-0.0.63-dist \
  /nix/store/zyc5gxiqk274jnhqhf7836307xww6pk6-python3.13-defeatbeta-api-0.0.63 \
  /nix/store/0l3ap41hf18rdyjh9sl7smww3cdz7amv-python3.14-srsly-2.5.6 \
  /nix/store/j0a5152k21b057pk04fpwh5wr2pnkk6w-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/5x6jcw89krndw8qya6x8dmxp3n1k1ay1-python3.14-spacy-lookups-data-1.0.5 \
  /nix/store/kqf5yla8893l51srfj2r1zml7y778gpr-python3.13-textnets-0.10.5-dist \
  /nix/store/w5qrbyyz2a95p74hcdw6jwrgvs92dj97-python3.14-fastai-2.8.12-dist \
  /nix/store/p64898vqkmifgja02n7xisz2waf67gzv-python3.13-spacy-transformers-1.3.9 \
  /nix/store/7z2zys5nvb4306i6glvm323wdshwy2ph-python3.13-fastai-2.8.12 \
  /nix/store/f9ima0997srqjfw87sgs0mx31gz8zbg4-python3.13-thinc-8.3.12-dist \
  /nix/store/fgjjjbn9aw51f1sblyxi55ihdsbpm903-owocr-1.26.8-dist \
  /nix/store/c30a0lfwbx02pfhn1395b5jwv4xmdvcj-python3.14-spacy-3.8.19-dist \
  /nix/store/y73jq512155ddlpbr3qsqsal0liccbsz-python3.14-libretranslate-1.9.6-dist \
  /nix/store/yfkmd790p6d5qkny113a66dg0n8nindh-python3.14-weasel-1.0.1-dist \
  /nix/store/9n1i4nq9h0jd2810gd5z8lcygw31sbgm-python3.13-spacy-3.8.19-dist \
  /nix/store/dmpdq31m0snqqwg3kidlsslhsgc779a9-python3.13-srsly-2.5.6 \
  /nix/store/mvfjfrlx2klqk15l0g4crj3w6drm3sw3-python3.13-weasel-1.0.1 \
  /nix/store/jny34r40lz9320fqci97zv71xlch6c7g-python3.14-libretranslate-1.9.6-dist \
  /nix/store/ggnswgwg8xkz9fkp7p9lvkz5l76491k9-python3.13-textacy-0.13.0-dist \
  /nix/store/y25rgzls2ch620dfdg4p41wpb67kmd6x-python3.14-thinc-8.3.12 \
  /nix/store/qwqhjs3sgbdk4pz9h3vhlrwxv6bj9sna-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/iq0gyq7ah9xs5ph9q5wzpizw5p7hs1w2-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/7nx0faw0p86xii1643h497fcp1nwlqx0-python3.13-translatehtml-1.5.3 \
  /nix/store/x2jfw3hddx42l4qqd1vddn1jkv6azp5c-python3.14-cltk-2.0.4 \
  /nix/store/ifc1qhh5lshcidnmf0i76q037cy5m75s-python3.13-spacy-pkuseg-1.0.1-dist \
  /nix/store/npwk9n1i1akr8bw1i8n05nsi0fxj0s5z-python3.14-argostranslate-1.11.0-dist \
  /nix/store/yryrhswgdyxsivnqgiqfldxlf25a2gjx-python3.13-weasel-1.0.1-dist \
  /nix/store/4wbk1ricncaw14kcdwi9hkjcdb6cyrd8-python3.14-spacy-transformers-1.3.9-dist \
  /nix/store/sva74cxpwlmdanc47rsqinsik5parv6j-python3.13-cltk-2.0.4 \
  /nix/store/v18ab8n6hj3svqyvyllg5dyzzhpf86h6-python3.14-defeatbeta-api-0.0.63-dist \
  /nix/store/xlj8dy67l2gvn82lcl25n17vgdnyjqbn-python3.13-textacy-0.13.0 \
  /nix/store/ynhmqz73nwky7mn6gv8zv7xkk9ri9m0d-python3.14-argostranslate-1.11.0 \
  /nix/store/2pvkzfpiyn7k5vzwmajhiw9qq1llfisr-python3.14-textnets-0.10.5 \
  /nix/store/h3b0gdp1z7p6avp24xw58xd8fpilzkd8-python3.13-spacy-pkuseg-1.0.1 \
  /nix/store/1j2ylk8473jffjf7pwsxb35400mswagd-python3.14-spacy-curated-transformers-2.1.2-dist \
  /nix/store/6fic43c3jscfqphjpr68vfp8z5wn67n9-python3.14-translatehtml-1.5.3 \
  /nix/store/252s91y6ilfnhix570ygn7jva0xib12s-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/5x836wqsvywvhbhqprzlkbqlpan3hakn-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/j7c4k909hccqlrbbsab8qhy6g25ymb8i-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/lv3ficlmmf31ml3ji1mc4ivvilj9x23g-python3.13-cltk-2.0.4-dist \
  /nix/store/gf9avyvhi28s49p415rkvlxsjq38k0wn-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/yc2x3ikhxhvm30vv434dgakw3vh77ra1-python3.14-defeatbeta-api-0.0.63 \
  /nix/store/npaqx3dm3y1j2qgxaflvqv9sfb7xgmfk-python3.13-fastai-2.8.12-dist \
  /nix/store/9i14r36a8ah1ln9fdcsckqxp7jl66w1a-python3.13-pysbd-0.3.4-dist \
  /nix/store/xxpbdb8pmk7655hz6463zj66pfcmni19-python3.13-libretranslate-1.9.6-dist \
  /nix/store/zk7f05qf3xgka7x3bfhjwfxqp8nbcqhi-python3.13-srsly-2.5.6-dist \
  /nix/store/szlgvyqk9fawjwvw15dpdbjqnjl45zn3-python3.13-textnets-0.10.5 \
  /nix/store/anw280bghwp70zvmnvfc9srjah9immzy-python3.13-pysbd-0.3.4 \
  /nix/store/mpmyk5f5jdb9lpr628r6wnbrl513s3cy-python3.13-spacy-3.8.19 \
  /nix/store/06vlsa2zwv985lv9b2clqkm5if05wklf-python3.14-textnets-0.10.5-dist \
  /nix/store/pdnsjqcsgpmr4jbkj78dr3inndv1h2sy-python3.14-translatehtml-1.5.3-dist \
  /nix/store/ff0j2qx9l4fz9ymbd58l8cgc6b829dvi-python3.14-spacy-curated-transformers-2.1.2 \
  /nix/store/zv1kb48gh621lwkihp5qx6pni23bdwrs-python3.14-fastai-2.8.12 \
  /nix/store/lwi7dqihcha6m6hy6fnpib8aanc3yzvv-python3.14-srsly-2.5.6-dist \
  /nix/store/95zkwrkrs5dcmcg4p88gc4ccxwkcchna-owocr-1.26.8 \
  /nix/store/x20kqk6p9dbljlhxlkgq90r0rhazp9nq-python3.14-argos-translate-files-1.4.4 \
  /nix/store/9ww6afcjr1f2cipp2qfrkf7q1zgawyr8-python3.13-translatehtml-1.5.3-dist \
  /nix/store/2r85inm0mwg0ld8fpa75b3k2n174crgg-python3.14-libretranslate-1.9.6 \
  /nix/store/2am5fqbdsq7x76iqqfqwzad8843jgcbn-python3.13-argostranslate-1.11.0 \
  /nix/store/jgyhqjjcmyz4ydnbs3jg3w7klvcfva9b-python3.14-pysbd-0.3.4 \
  /nix/store/3vpdrcps0avllj8hd55lbd4q05xvh91p-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/5aw98zrbbskwzbv2qjjaz6k3avg24y1l-python3.13-argos-translate-files-1.4.4 \
  /nix/store/n8sl9bhsrmrisznwkmv4k5b8bgd7gh16-python3.13-argostranslate-1.11.0-dist \
  /nix/store/i8sllkmjans5ibmwwmnn7dc6b13zvrab-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/8z9sfkyrwhcxwzj316drbbv9lq2hv03g-alpaca-9.2.5 \
  /nix/store/cah27q28c0sq2v4pq5npn6v50iahvqsk-python3.13-libretranslate-1.9.6 \
  /nix/store/bs5man3pdnfn8smfj36aymbmdx383ra7-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/2awpyglzmsp1l3wna1pslig85zra13iy-python3.14-pysbd-0.3.4-dist \
  /nix/store/pddvbj6ql606dzf4l4m40f0y05908g8d-python3.14-spacy-pkuseg-1.0.1-dist \
  /nix/store/c1zpqggdlq6gwql8h9x3ydm6cvllyavx-python3.14-spacy-3.8.19 \
  /nix/store/3z3x25vakd7f6yvc63p62qbipxfn8jnz-python3.14-thinc-8.3.12-dist \
  /nix/store/kfdv4j4ccgffnvqsp8mk6f89q1zv0cln-python3.14-spacy-transformers-1.3.9 \
  /nix/store/r5n93dz9sxr2wafrm26b0il156xcxdkg-python3.14-libretranslate-1.9.6 \
  /nix/store/i9qh14n3ssf59ywrxxxsqlvkn557a111-python3.13-thinc-8.3.12 \
  /nix/store/j7jxz8c1dqkl9frvahdxnqmpbbicl9r3-python3.14-cltk-2.0.4-dist \
  /nix/store/l05mc1x6hmycdr3ljx2cfbilbzij418z-python3.14-textacy-0.13.0-dist \
  /nix/store/x4bl7fbaixjabkb2fvz0avcxwqvzx6bb-python3.14-spacy-pkuseg-1.0.1 \
  /nix/store/z5lm23vqybmwkpgjgsyz0ckggsgh2kdl-python3.13-spacy-lookups-data-1.0.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybhkndljs7cbn88gij25a3dqfzkcz235-python3.13-translatehtml-1.5.3 \
  /nix/store/dx00n6hqhszikqk1jfhh9brpwbcgmmqs-python3.14-translatehtml-1.5.3-dist \
  /nix/store/kw3p8jvb21id3wnhl8mq72in9pns86qz-python3.14-cltk-2.0.4 \
  /nix/store/mg7z06vmsg0qq8iif7154fcrh5iijg0y-python3.14-translatehtml-1.5.3 \
  /nix/store/0r88fz5cvkqilj056q4yzd8afx625bif-python3.14-libretranslate-1.9.6 \
  /nix/store/mdiizfjf6hw4s0zwzvx04ikfp481z530-python3.14-thinc-8.3.12 \
  /nix/store/4r7llsl267bvi41jy3wzjbpr0pr9ym8p-python3.13-cltk-2.0.4-dist \
  /nix/store/6ci83hyxr66x7dink6va16a9fsc78y05-python3.14-pysbd-0.3.4-dist \
  /nix/store/99ymrphgfxk3w6r3yv27rlskahpwkhjc-python3.13-thinc-8.3.12-dist \
  /nix/store/ivjpapnqs27cxggn71hrw9jp4cxclg5q-python3.13-weasel-1.0.1-dist \
  /nix/store/s03sprl8gl9bz5hw35kxs9pkn3302qag-python3.13-libretranslate-1.9.6 \
  /nix/store/wqrlk6nkw216n8nrfgiiyw3gfy11kark-python3.14-textacy-0.13.0-dist \
  /nix/store/zsviksp98zmx2wkfkyqgvpy7rm9r713v-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/hfyv3q9df6pvw8bdrfpicrcxv5rlfqv7-python3.13-translatehtml-1.5.3-dist \
  /nix/store/y0y1aslsxxgnkznx4yyvscm6qhb4hkch-python3.14-srsly-2.5.6-dist \
  /nix/store/32575jls1fyyxb9q38a50x8nj6k7a78k-python3.14-spacy-3.8.19 \
  /nix/store/f0a38d31g3hhv2mwdv6416nrzi8hdfqx-python3.13-fastai-2.8.12-dist \
  /nix/store/nh59kig3qjs6gvp2jbma7qrpk0fxhzyg-python3.13-spacy-curated-transformers-2.1.2 \
  /nix/store/a3as88ca5g4ylxbv920j5wrbx43f1am2-python3.14-fastai-2.8.12-dist \
  /nix/store/p4zlajxdvl1077zjrsi89p3izd9mbaay-python3.14-spacy-transformers-1.3.9 \
  /nix/store/bzizh3dsffd360dc1wy9hcyfhpp6r25p-python3.14-argostranslate-1.11.0-dist \
  /nix/store/qiykkflbw2zlppkcbfaddm4x7a0isj25-python3.13-srsly-2.5.6 \
  /nix/store/1wf4qhpf75hcklnbvflqmf52vvd56kjk-python3.13-textnets-0.10.5 \
  /nix/store/smbk3cfwjr1rk7180pyjgbnnzgh1j8nq-python3.13-spacy-transformers-1.3.9 \
  /nix/store/lr9msp5r06rdhzvxvccxy7pkz3nfrd9m-python3.13-libretranslate-1.9.6-dist \
  /nix/store/ddssbrg8znp8izwnid5a2xmb2kjad7ld-python3.14-defeatbeta-api-0.0.63-dist \
  /nix/store/8qzycni4xagvvz2aymcjpwchx62i6lrm-python3.13-pysbd-0.3.4 \
  /nix/store/94fhlv3mkd0kj49swmlvhczsqsjfzc51-python3.14-weasel-1.0.1-dist \
  /nix/store/m5khg5pd6nk2zb3w5pyqd0vhj8c0a2i9-python3.13-spacy-pkuseg-1.0.1 \
  /nix/store/1n3712x2x84893vfjpqxpv7i6hy3hyxi-python3.14-cltk-2.0.4-dist \
  /nix/store/k2s56bryk0nq70a194ljl08994ykgvwr-python3.13-spacy-3.8.19-dist \
  /nix/store/gpgyxdv62iak31wlj7vf6b6xvniahgi4-python3.14-textnets-0.10.5-dist \
  /nix/store/2gvwwy5ra9a32j1s2i3bdx2qx3hmky1h-python3.13-textnets-0.10.5-dist \
  /nix/store/fqv5l1p9ygimxidb10544wzcc9krjabp-python3.13-thinc-8.3.12 \
  /nix/store/m01afw706y3wkc830nlayd6h6jbsh913-python3.14-libretranslate-1.9.6 \
  /nix/store/9lpji41p9nhppv5pr96xql5jwdrzx2fa-python3.14-argos-translate-files-1.4.4 \
  /nix/store/zl0jbcvqfss8d9bv3zxi2ddcb55sivns-python3.14-libretranslate-1.9.6-dist \
  /nix/store/yh9j07j6fgqhzjcdig169pxcxai4c9kc-python3.14-spacy-pkuseg-1.0.1-dist \
  /nix/store/n5m7qda3rj7b16njgs5ry82pqnyligsd-python3.14-spacy-curated-transformers-2.1.2-dist \
  /nix/store/fcdlsr5dlgpdqf2vlp3igacp2l25g5pq-python3.13-srsly-2.5.6-dist \
  /nix/store/l9qsns5nryi95kyk80dc58z4yn2g5ddh-python3.13-fastai-2.8.12 \
  /nix/store/kv450mmgwd6r8nz85d5lg768g3hwfaww-python3.13-pysbd-0.3.4-dist \
  /nix/store/z4ybq17ypcl3bs96z6932ylg03s14xr0-python3.14-spacy-transformers-1.3.9-dist \
  /nix/store/10p9d0i4bh0sh6wn9j40p4nf4v22qr8a-python3.14-spacy-lookups-data-1.0.5-dist \
  /nix/store/nyj2sli6jkl7ayhiwy1nzk6qb44k8div-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/65cn7iprhiir1bmjx5qwv244086mi7lg-python3.13-spacy-3.8.19 \
  /nix/store/da2kxjkxkxs3jpdp1w6n8671bd919314-python3.14-thinc-8.3.12-dist \
  /nix/store/8cwr1zxbd2gi1alzfj53gabw225y3286-python3.14-spacy-pkuseg-1.0.1 \
  /nix/store/8b7nsnljx8ybq0xs8aaian0m6xf4mq5v-python3.13-textacy-0.13.0 \
  /nix/store/9gddg1x2c8wyh6vk3rgysm50g8hxa8jh-python3.13-cltk-2.0.4 \
  /nix/store/kgxvizzr39w2rwlryfjnah5iv7yngbgw-python3.14-fastai-2.8.12 \
  /nix/store/qsivvw8qapsl2kcjss49srkyqp551p0c-python3.13-weasel-1.0.1 \
  /nix/store/b6icnhfvwb0xy0ccl2fjb0lghr81392i-python3.14-spacy-curated-transformers-2.1.2 \
  /nix/store/w51pqkd811sk8y1apsybn00jwlqmvmwl-python3.14-spacy-3.8.19-dist \
  /nix/store/kmkrvyq4krx1kgskjfcmgmhlnq0xpfah-python3.14-libretranslate-1.9.6-dist \
  /nix/store/w7w0759dxp0gkr82h17ar4vbaxvs3crq-python3.13-defeatbeta-api-0.0.63-dist \
  /nix/store/ss9xa7pw3xf8j4nxdjgmchrgs5aw3hpa-python3.14-srsly-2.5.6 \
  /nix/store/p6i1dl0h83ag98nmina2si7f2xn67mwf-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/7jfzxqlahss5kznqci48lqbsj9jifq6p-python3.13-textacy-0.13.0-dist \
  /nix/store/by724r6pbhc15y8zwzlmkxxi0n4vhpm5-python3.13-argos-translate-files-1.4.4 \
  /nix/store/mz0my20g1ynff0fzirz13s0602gjwi7k-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/b9qyf7kldkwjcmqz4n3kiaxljy9swmhz-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/542xgg29ljlh5wkg4gng20whg1053klx-python3.14-spacy-lookups-data-1.0.5 \
  /nix/store/x2xw90bhwxsf92kmpbcsakcg8943hhx5-python3.13-spacy-transformers-1.3.9-dist \
  /nix/store/b30x9323y8ynygkd3cvnfs2kyz86l7p0-python3.14-argostranslate-1.11.0 \
  /nix/store/3k24d3hfwyb7lz1x79hcadg7k9396l1k-python3.14-weasel-1.0.1 \
  /nix/store/1sifz465qb1q6xg6n1nvr82nwp05zr0i-python3.14-pysbd-0.3.4 \
  /nix/store/ii36fbfapr0q22m9plr0cziq4678qpvn-python3.14-defeatbeta-api-0.0.63 \
  /nix/store/hai318cjfg4q2va10nxnpkv34bz82qf2-python3.13-argostranslate-1.11.0-dist \
  /nix/store/fpnfngddjf084px11nzqs5zy3rka25k5-python3.13-spacy-pkuseg-1.0.1-dist \
  /nix/store/34pmr2ng2ky4s0msp2yzs6lv12r6bh9n-python3.14-textacy-0.13.0 \
  /nix/store/l5bz0v2y8zq5pp2lascgfvb2pcp59mrz-python3.13-spacy-lookups-data-1.0.5-dist \
  /nix/store/m4553hvnlk730g3n1aya0fdmfyshj9sv-python3.14-textnets-0.10.5 \
  /nix/store/ak3g22dp487m1j9ij9jff391jhs05kl8-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/hgw8brmsv71fdizabpxgk3w8hkbygqqj-python3.13-spacy-lookups-data-1.0.5 \
  /nix/store/zn5pg540avqyx8f0qqay6bvny0dqiv7j-python3.13-argostranslate-1.11.0 \
  /nix/store/218wgb3ijsa7qkir6j43686wid5wicz5-python3.13-spacy-curated-transformers-2.1.2-dist \
  /nix/store/br7k1mrrswd1zkfv83v0mhvr882xplgc-python3.13-defeatbeta-api-0.0.63
```
---
### `x86_64-linux`

  :white_check_mark: 41 packages built:

- libretranslate
- owocr
- alpaca
- python313Packages.argostranslate
- python313Packages.argos-translate-files
- python313Packages.fastai
- python313Packages.kokoro
- python313Packages.defeatbeta-api
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-pkuseg
- python313Packages.spacy-transformers
- python313Packages.srsly
- python313Packages.textacy
- python313Packages.libretranslate
- python313Packages.thinc
- python313Packages.translatehtml
- python313Packages.weasel
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python313Packages.textnets
- python314Packages.defeatbeta-api
- python314Packages.cltk
- python314Packages.kokoro
- python314Packages.libretranslate
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-pkuseg
- python314Packages.spacy-transformers
- python314Packages.srsly
- python314Packages.fastai
- python314Packages.textacy
- python314Packages.thinc
- python314Packages.translatehtml
- python314Packages.weasel
- python314Packages.textnets
- python313Packages.cltk

---
### `aarch64-linux`

  :white_check_mark: 41 packages built:

- libretranslate
- owocr
- alpaca
- python313Packages.argostranslate
- python313Packages.defeatbeta-api
- python313Packages.fastai
- python313Packages.argos-translate-files
- python313Packages.kokoro
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-pkuseg
- python313Packages.spacy-transformers
- python313Packages.srsly
- python313Packages.libretranslate
- python313Packages.textnets
- python313Packages.thinc
- python313Packages.translatehtml
- python313Packages.weasel
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.defeatbeta-api
- python314Packages.fastai
- python313Packages.textacy
- python314Packages.kokoro
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-pkuseg
- python314Packages.spacy-transformers
- python314Packages.srsly
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.thinc
- python314Packages.translatehtml
- python314Packages.weasel
- python314Packages.libretranslate
- python313Packages.cltk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 39 packages built:

- libretranslate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.defeatbeta-api
- python313Packages.fastai
- python313Packages.kokoro
- python313Packages.libretranslate
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-pkuseg
- python313Packages.spacy-transformers
- python313Packages.srsly
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.thinc
- python313Packages.translatehtml
- python313Packages.weasel
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.defeatbeta-api
- python314Packages.fastai
- python314Packages.kokoro
- python314Packages.libretranslate
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-pkuseg
- python314Packages.spacy-transformers
- python314Packages.srsly
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.thinc
- python314Packages.translatehtml
- python314Packages.weasel
