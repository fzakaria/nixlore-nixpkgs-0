From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reportlab: 5.1.0 -> 5.1.3
Date: Sun, 06 Dec 2026 23:06:59 +0000
Message-ID: <596729.c7466723664@nixpkgs.nixlore.dev>
In-Reply-To: <596729@nixpkgs.nixlore.dev>
References: <596729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596729#issuecomment-7466723664
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 596729`
Commit: [`a31e847c0025688104a7051a7d3f0ce3727060c3`](https://github.com/NixOS/nixpkgs/commit/a31e847c0025688104a7051a7d3f0ce3727060c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a31e847c0025688104a7051a7d3f0ce3727060c3..pull/596729/head))
Merge: [`6f81f9d80959356466d199a1664171c11a82ffc8`](https://github.com/NixOS/nixpkgs/commit/6f81f9d80959356466d199a1664171c11a82ffc8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47699687232/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ihqxxrwkmz9j22d4sgv7i3927c5v0w6-python3.13-sphinxcontrib-blockdiag-3.0.0 \
  /nix/store/mfmfzs93dsmhiaxyw4g4gyvgz1s0ac0w-python3.13-xhtml2pdf-0.2.17-dist \
  /nix/store/vfi9w47d1n15cp6s1yg0hg6kd6lpiw04-hplip-3.26.6 \
  /nix/store/sjfds0szdbdf7pkyzlyq30x8nbmi8bj4-python3.14-starlette-admin-1.0.4-dist \
  /nix/store/jzl2n5dnc74zc7aj1a4himywjj7y6vlz-python3.13-sphinxcontrib-actdiag-3.0.0-dist \
  /nix/store/58fa821y1m24wvh5h8wyc8nwrlsip9lb-python3.13-ocrmypdf-17.13.0 \
  /nix/store/689hyrv85ss4d44lb0l9qbp89abrcx09-odoo-18.0.20260420-dist \
  /nix/store/vibnq4qmdxf0w8c7mwj72v2swh0yksd2-python3.14-svglib-2.2.0-dist \
  /nix/store/clz8kjr71jpvnmaazss738b3dgjandz9-python3.14-rst2pdf-0.105 \
  /nix/store/wyab8p08avcx37d8qfywlnllg5crf54m-python3.13-sphinxcontrib-seqdiag-3.0.0-dist \
  /nix/store/xz30h75sazfzzdgcjb5y3cvwl5z8lgla-python3.14-starlette-admin-1.0.4 \
  /nix/store/kga8wnn7xz3xj0amv9bfpmnkjvf0s443-python3.13-easy-thumbnails-2.10.1 \
  /nix/store/5npdcr1h30ybwqsyqr940nl1sm546qw1-python3.13-xhtml2pdf-0.2.17 \
  /nix/store/kf8qi1j2nzpsnh4na1143v1c68c8gxz6-pretalx-2026.2.1-dist \
  /nix/store/r4gdly35102wp7vvl5r65zrpapkppvgq-python3.13-django-filer-3.6.0 \
  /nix/store/d49gsmwc4b1r6aayh6s2k0x1ybx3zdgb-python3.13-daft-0.7.26 \
  /nix/store/3y6bpgjqc8hd6pdgxf6n8r7625cdpghi-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/ifmskxcjinm2zz1rr7g1wxi22wkm0shj-python3.14-actdiag-3.0.0-dist \
  /nix/store/z1ibxypsj48fr08zlfhf10sm9vxsml78-python3.14-django-filer-3.6.0-dist \
  /nix/store/54qvyg0s0vq9p0ap845brnhfdqkl1igj-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/86mq7sz97dkgafj380vrncg48igy5z55-python3.13-hocr-tools-1.3.0-dist \
  /nix/store/65lcrgb21665sg6s3y0468qlzdbbqgni-cve-bin-tool-3.4-dist \
  /nix/store/25a48r6amp0c5y6nd8hclxich8kxdxfk-python3.14-sphinxcontrib-blockdiag-3.0.0 \
  /nix/store/cv8gri83pkhxk1h1n8pkvjkm70vhvd6a-python3.14-sphinxcontrib-nwdiag-2.0.0 \
  /nix/store/iz97akw3b80vpp20ds72kfpj14dkfgi8-python3.14-sphinxcontrib-seqdiag-3.0.0-dist \
  /nix/store/l4sz9zcfr2cyggadh1480fzp9mld80z1-froide-govplan-0-unstable-2025-07-14-dist \
  /nix/store/y4rdnzb261l982rvh2yr3gsyjigx8bi3-cups-kyocera-3500-4500-9.0-20221003 \
  /nix/store/sq82d906s2wc1rk6wm8v0v4ixpf1hz9k-python3.14-reportlab-5.1.3-dist \
  /nix/store/ipz59kvybkwayc9qz241744pha8m7rcc-python3.13-reportlab-qrcode-0.1.6-dist \
  /nix/store/la8h5xpfb9pxyy0k80m074bd0d21mhzq-python3.14-reportlab-qrcode-0.1.6 \
  /nix/store/zbg6b627qgkylmw6nizm95jng9nvc142-pretalx-2026.2.1 \
  /nix/store/dn6mbzf1yz5xmf0qa9waqfn3kwx8sgp2-python3.14-rst2pdf-0.105-man \
  /nix/store/bdclg13rz2xx7qybhbklxm8xlp27q6z2-python3.14-nwdiag-3.0.0 \
  /nix/store/6aicym12x046a690z14s5xz5yxax68g1-python3.14-reportlab-qrcode-0.1.6-dist \
  /nix/store/0lzp2lk0a73qaha0vlqx5hw2rc2rm2bm-bambuddy-1.3.2 \
  /nix/store/kklj3s1x26kx34cbm8vlpdi0y2q2jdzm-python3.14-daft-0.7.26 \
  /nix/store/lw7w6np2wb7rcnv50w3c0ywjl3wqb1l1-python3.14-pymisp-2.5.34.4 \
  /nix/store/03x4kjxlhvj83zc28yp8anc55c11nssc-python3.13-reportlab-5.1.3-dist \
  /nix/store/g7zwsjl3s6kypfd9virc8z12mngn2mia-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/hwjwyiqkczqd43w5m6fl01fa5jisz2gn-python3.14-rst2pdf-0.105-dist \
  /nix/store/p3h14h6cwm751mkcqcf1h74w0a084h8d-python3.14-cometx-3.6.11 \
  /nix/store/hzifkjhx00w6cvczzsyakl5ds7ibj8vv-python3.13-sphinxcontrib-nwdiag-2.0.0-dist \
  /nix/store/2nzj3cvzcx1fj3s3xsvmcxilnkf38qqf-python3.13-rst2pdf-0.105-dist \
  /nix/store/cfy8gl5ybgvpf2rs5lzb9dnxjk3j5jz1-python3.14-ocrmypdf-17.13.0-dist \
  /nix/store/zd51f9r5fn376a610c2wff70s20s93s2-python3.13-cnvkit-0.9.13-dist \
  /nix/store/zbqz8kv8aa675y959cx4iwdpf48gczli-python3.13-blockdiag-3.0.0 \
  /nix/store/jv8hbfm5r3qmprkyhkcrv7wyil6bygw9-python3.14-blockdiag-3.0.0-dist \
  /nix/store/fa5bknhmk1mq3mpgv48wq1y3phphsps5-pretix-2026.10.0 \
  /nix/store/3fvkzqzkfvqsi8g842rf8jhkv3gi55db-python3.13-daft-0.7.26-dist \
  /nix/store/a57p3hxxj5lhgd1sl6q5dznp4gny2pyb-python3.14-rst2pdf-0.105-dist \
  /nix/store/hprsqcgcv6pb87bxp456363q5b9lc5zn-hplip-3.26.6 \
  /nix/store/ff887hgf33zaxqizb9xrhgc0rljw4zr3-python3.14-sphinxcontrib-blockdiag-3.0.0-dist \
  /nix/store/wmg9cvz29ad1a4xx1xlch1mnzbqchm6c-python3.13-sphinxcontrib-mermaid-2.1.1-dist \
  /nix/store/pkfhm3cmji85zk847p3348bxhrlx3id2-python3.14-blockdiag-3.0.0 \
  /nix/store/qrlnmbm2719lkbwh4j5h8bg7hppf2blq-python3.13-sphinxcontrib-nwdiag-2.0.0 \
  /nix/store/r88l137q9116vqg7fgxj9f9jn4sgjz46-python3.13-nwdiag-3.0.0 \
  /nix/store/wn4cdinx4i9slg80s02l17vh6gy9fwp9-python3.14-nwdiag-3.0.0-dist \
  /nix/store/sm7g0j8xq733hl23diahi0f81fijfjx0-python3.14-nwdiag-3.0.0 \
  /nix/store/5aplk653yil9hnznwdxyjsphyqhbw0d4-python3.13-django-filer-3.6.0-dist \
  /nix/store/17ahcsgq9s9sn4dhh9hbww8cjby6yb1b-python3.14-ocrmypdf-17.13.0 \
  /nix/store/753knxh7fbakm1pf3hcz3l7qjlw2abdh-python3.14-pdfrw2-0.5.0 \
  /nix/store/wlc19ay1iiq0w0jpcrz0gflck05jj02h-python3.13-sphinxcontrib-blockdiag-3.0.0-dist \
  /nix/store/vrr4ns6y1hjpi0yzl9g1j00r08m44m7b-python3.14-blockdiag-3.0.0 \
  /nix/store/igqzjssbssygid51gpwxhp33nasrn9kj-python3.13-svglib-2.2.0-dist \
  /nix/store/g2jiqaav4isxrjw5yvprlpjn3bvg75by-odoo-19.0.20260104 \
  /nix/store/q4a51ly1sfq5whi3makj2wxpiynxa0qg-trelby-2.4.16.2 \
  /nix/store/igwpvxfp7kny1mx23y4b9ndl329xh44x-maigret-0.6.7-dist \
  /nix/store/05bfkfr6w83xjpp557yf9r6yk9zmm5ls-froide-govplan-0-unstable-2025-07-14 \
  /nix/store/wd3djyj5fycnnq9w29rpwn3gwcrmpmfw-python3.13-reflex-0.10.1 \
  /nix/store/fd1rqa7a2xgd4p9fxdns6hr7jn9b3hp8-python3.13-pymisp-2.5.34.4 \
  /nix/store/g1ml27k99nklxwaqc2hb6mx53zp8cg9d-python3.13-hocr-tools-1.3.0 \
  /nix/store/nyd2z1r65vdjmw8hasfm97h7y97sj8x6-python3.13-pdfrw2-0.5.0 \
  /nix/store/a0rvaya6y15vdl6l063m1y9d6i68kw2h-python3.13-reportlab-5.1.3 \
  /nix/store/7b7g6vk5g7lxz9bxabzjwa5ydc9ddmwn-python3.14-ocrmypdf-17.13.0-dist \
  /nix/store/clpl9gna8h93aird6s24knn3yk32blap-sasview-6.1.1 \
  /nix/store/cljvcmawrwis2gbqkw77wmzw9m4crygh-python3.14-xhtml2pdf-0.2.17 \
  /nix/store/b4gjhfa7alqadwvdsnknxw98pnlvxksp-lasuite-drive-0.19.0 \
  /nix/store/iiidc46nbcqhk35n907iimwivxsxgcn2-python3.14-cnvkit-0.9.13-dist \
  /nix/store/5k7lkxszm217x189pw6q48j1bjndmhpl-python3.14-sphinxcontrib-actdiag-3.0.0 \
  /nix/store/vmmi46ralc5ywnphadbhd5d4v5wfhdws-python3.14-xhtml2pdf-0.2.17-dist \
  /nix/store/mr269h60f4sbdnbsw1b6qhchziprx7ns-python3.14-easy-thumbnails-2.10.1 \
  /nix/store/vzpmpqnsgqid7w1a3234dwx8xrpx0z4g-python3.14-reflex-0.10.1 \
  /nix/store/0a9zn3v0znfwjpyi4ylj44x0wbdnwp1b-lasuite-meet-1.38.0 \
  /nix/store/5xhvvvziqhnjqcny4jvr4db8iiq420f2-python3.14-django-filer-3.6.0 \
  /nix/store/7j73ni1ji35c5lzpa9vclvr72h82xzgg-python3.13-sphinxcontrib-mermaid-2.1.1 \
  /nix/store/rnqm2fyn3wxnk5pdcs2dbryrwa68ccld-python3.14-sphinxcontrib-mermaid-2.1.1-dist \
  /nix/store/yyz94bw5z6kb5mnrachwlj0b55sddjrz-python3.13-starlette-admin-1.0.4 \
  /nix/store/y8195v95gik188xnyxl22cm6djxw8rvv-python3.13-pdfrw2-0.5.0-dist \
  /nix/store/6kwbbwflrdcxhzadhx6qkpy7mnb67g1p-python3.14-blockdiag-3.0.0-dist \
  /nix/store/yb41yji0r1lja0r53aa5hpr6rw0zsr20-python3.13-easy-thumbnails-2.10.1-dist \
  /nix/store/vrggw76m8iyhmk4i4iiv77rg9kma8f8b-python3.14-rst2pdf-0.105 \
  /nix/store/3q81x74rvb31785rfbr0302whxnv1mwd-paperless-asn-qr-codes-0.5.3 \
  /nix/store/i5pvnrxmd7q5gf2bm3fzcwk5h9y7syj4-python3.13-rst2pdf-0.105-man \
  /nix/store/blbi56wsr9ybp4ir3587dvi00qmmw6hn-python3.13-sphinxcontrib-seqdiag-3.0.0 \
  /nix/store/ax4j41n0s450nfk9a8q5nl1d3dpyaw3a-paperless-ngx-3.5.1 \
  /nix/store/z4ag7pdjkxv77n8fpzsvs38jmzksbq3r-paperless-ngx-3.5.1-dist \
  /nix/store/2pk8cx4hrd412ph63n3dnvlj3r9jsy83-python3.13-pymisp-2.5.34.4-dist \
  /nix/store/1h2drl92rnvsz3gzvmh0n2sz4ivfq0yq-python3.14-actdiag-3.0.0 \
  /nix/store/frjfqpnrz07yrj53nflik100bzj9my23-python3.14-seqdiag-3.0.0 \
  /nix/store/2imcnhpzyjwz7v2k60yv2lqwvnkjy80l-python3.14-ocrmypdf-17.13.0 \
  /nix/store/z8036smjqkzdqnrc205sa3p29x44sbhg-python3.14-cnvkit-0.9.13 \
  /nix/store/n0gfgxs1krs03mhm5lw101760rcvm9q3-lasuite-drive-0.19.0-dist \
  /nix/store/pl5qvig530n26pfm3217h38a8hzasgys-python3.13-seqdiag-3.0.0 \
  /nix/store/jizyqd1qiw72da4a4s48vhd83qhlqmz2-python3.13-reportlab-qrcode-0.1.6 \
  /nix/store/i31q0hj3a46g3hh6i3rp2bar7i67fsbj-python3.14-seqdiag-3.0.0 \
  /nix/store/7swxgzcqi3xksjyak5x0chfaf98pksqz-odoo-19.0.20260104-dist \
  /nix/store/dwz1wm25pi65nacqj2maa96lg6wip4c9-maigret-0.6.7 \
  /nix/store/0m09j3h8mlyqvw1c1ciigsgcxrmi6pbb-python3.13-python-statemachine-3.2.2 \
  /nix/store/r1m1h6x581a4sf0kbp8g7i5324x6sfzw-trelby-2.4.16.2-dist \
  /nix/store/3sxfmcjm51hpfwip6hdfq6j7a551wsff-python3.14-rst2pdf-0.105-man \
  /nix/store/zrslmxdwmc91kshxqybffcmnkbm2fav4-python3.14-daft-0.7.26-dist \
  /nix/store/kskjg8wcm7l9xhx12kp6p49hr50mbqxl-python3.14-sphinxcontrib-mermaid-2.1.1 \
  /nix/store/v4kljibn6r15s3agl0jv8cpiqwmzmcmj-python3.13-svglib-2.2.0 \
  /nix/store/vg2jrvavrqqzg9aaqrppl3rmblpnr681-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/wxgd1rmvs4lmwi7mca1r2mygzi1fljhl-sasview-6.1.1-dist \
  /nix/store/ysnwfp9bn1xm3pva0jf9ih9jxpqb38g4-python3.13-nwdiag-3.0.0-dist \
  /nix/store/byvw0ggyvb3l2893wmynvyxn95nwjfsq-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/whl858a6p8b8fm6jbrzh1r9q7n8lgdmj-python3.14-hocr-tools-1.3.0-dist \
  /nix/store/d555fslxb9bvm73495sqsamjkzrrbnx9-python3.13-python-statemachine-3.2.2-dist \
  /nix/store/lng4w62pcbgnhsw1k3l79pdsxhbhdj88-python3.14-pdfrw2-0.5.0-dist \
  /nix/store/gb1ypk30pvi791csrr7ccynhsfp93aiv-python3.13-actdiag-3.0.0 \
  /nix/store/ccddi3l8mqcrrixga2fcdqp20c21jqsq-python3.13-cometx-3.6.11-dist \
  /nix/store/ih0ilc6m6qdx872cnzai5ph9jld3j243-python3.14-actdiag-3.0.0 \
  /nix/store/f5rxm1snspdik2d4b0cmmh1wyvy3gbzd-pretix-2026.10.0-dist \
  /nix/store/q8bfwpw4ns6x482kzf615phx917ld9zz-python3.14-python-statemachine-3.2.2-dist \
  /nix/store/3xk2zir2kmkhiwvazm5lhn8fks5yfr56-pretalx-2026.2.1-static \
  /nix/store/3amh5d1rqhdxaph7pf3iw8vm6026qlag-python3.14-reflex-0.10.1-dist \
  /nix/store/576f24c2878f3grf85a6yfr4fgdiznq3-froide-0-unstable-2026-08-19-dist \
  /nix/store/pjrf7ki6xzsxhgr9019g1jbw4jais7bn-agentsploit-1.7.0-dist \
  /nix/store/h7vd50rnh2k5hmjcyr3c359pm33zdjrr-python3.13-blockdiag-3.0.0-dist \
  /nix/store/31zqly91r9nlsq5b7pdc149hanznjsz4-froide-0-unstable-2026-08-19 \
  /nix/store/s7z237b91yhw34abdyjnjnjc9xg0524r-ocrfeeder-0.8.5 \
  /nix/store/myf451bigjylja3vwdzavy1qjdslyzc5-python3.14-svglib-2.2.0 \
  /nix/store/2v3bpy0k72v5hwnsg00f58kcysmi5v4h-odoo-18.0.20260420 \
  /nix/store/bb42zb3x5m7x20c1s3h7n7y8zdniz3yx-agentsploit-1.7.0 \
  /nix/store/vchamck0rwm7ikarn803y810h5hrrhmx-python3.13-rst2pdf-0.105 \
  /nix/store/7famipap8ric5cds97zjz6vs7l6nb4xq-python3.14-sphinxcontrib-seqdiag-3.0.0 \
  /nix/store/1g70nzjhjybv1rpjyz9mq48qdkkxzgbs-python3.14-nwdiag-3.0.0-dist \
  /nix/store/m7mjk0l6lfkagg137zi76yf0sm28j052-python3.13-starlette-admin-1.0.4-dist \
  /nix/store/p6nxfkbw6jd6a8mg9wxxf7gvr3wqdy9f-python3.14-seqdiag-3.0.0-dist \
  /nix/store/mnvc6yvziladagy0m0jg7zw2bbpwvwyl-python3.13-sphinxcontrib-actdiag-3.0.0 \
  /nix/store/n49vzmzbvhxwf8pbg18icyzfwj76qifa-python3.14-pymisp-2.5.34.4-dist \
  /nix/store/lj6j5gpj8ahjr8fkyiw8sa2ilw5gk8bz-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/9c0spcddvhqc8yl3978z1147fn9vsrgr-cve-bin-tool-3.4 \
  /nix/store/y71jpk9lipsgq25bxzy3178m9qcbzzg6-python3.14-sphinxcontrib-actdiag-3.0.0-dist \
  /nix/store/35ilj0gnyrqxsjhjdlxgmjkbsxm4avm4-python3.14-sphinxcontrib-nwdiag-2.0.0-dist \
  /nix/store/lrswvi3gsnc0a1xxaskxxmsvr56yj5ll-python3.14-easy-thumbnails-2.10.1-dist \
  /nix/store/bhwkni0rwqpnwwib87w4v4qppjmvgrsd-python3.14-cometx-3.6.11-dist \
  /nix/store/aq2kan3q6bjb6z525p8vyyzvpzm24jfs-python3.13-ocrmypdf-17.13.0-dist \
  /nix/store/mkzakzq0cjdy696rn39cnmckr9b782za-paperless-asn-qr-codes-0.5.3-dist \
  /nix/store/7pq9fbwcypc9qzxyzsqm2vhxfnkcmq1z-python3.14-seqdiag-3.0.0-dist \
  /nix/store/3yf65rq98vbx7wzplvd6y1dqsk0rnkh7-python3.13-cnvkit-0.9.13 \
  /nix/store/f6hpnagzrdk0qn4p03vvcbnr53fhih9q-python3.14-python-statemachine-3.2.2 \
  /nix/store/z8x0k3l4zak0hgw4p5mgcg1v6a1majy3-python3.14-reportlab-5.1.3 \
  /nix/store/f2l479fmymsmkby6r8z9f8gn8kkmhdy0-python3.13-seqdiag-3.0.0-dist \
  /nix/store/jv0im1kq001223f33c6v2mwczj4jpgsi-lasuite-meet-1.38.0-dist \
  /nix/store/8icgwi0wdfp05g490plcvbz0zhgc9zbl-lasuite-docs-6.1.0 \
  /nix/store/41i8awfyhsqylpmffg15pdbwr8yaglid-lasuite-docs-6.1.0-dist \
  /nix/store/zv9ijdqdp35fy1cnfrz0xzsizn2r66j8-python3.13-actdiag-3.0.0-dist \
  /nix/store/7v9fvrqml0y5lcsnhsvsh9nql42l9fxa-python3.13-cometx-3.6.11 \
  /nix/store/0rx6nvm7yjnhgljlxqk6j6rf809w9cns-python3.14-hocr-tools-1.3.0 \
  /nix/store/c37mrdrfy5730kkbizwjh393bq2mzhyp-python3.13-reflex-0.10.1-dist \
  /nix/store/sqxac8m61rf88wwc5z2yybhvix1zyk36-python3.14-actdiag-3.0.0-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- cups-kyodialog
- python313Packages.rmrl
- python314Packages.rmrl
- scantpaper

  :white_check_mark: 82 packages built:

- actdiag
- agentsploit
- blockdiag
- cups-kyocera-3500-4500
- cve-bin-tool
- bambuddy
- asciidoc-full-with-plugins
- hocr-tools (python314Packages.hocr-tools)
- hplip
- hplipWithPlugin
- froide-govplan
- froide
- lasuite-meet
- lasuite-docs
- nwdiag
- ocrfeeder
- maigret
- lasuite-drive
- ocrmypdf
- paperless-asn-qr-codes
- odoo18
- odoo19
- pretalx
- python313Packages.actdiag
- python313Packages.blockdiag
- pretix
- paperless-ngx
- python313Packages.cnvkit
- python313Packages.django-filer
- python313Packages.django-filingcabinet
- python313Packages.easy-thumbnails
- python313Packages.hocr-tools
- python313Packages.nwdiag
- python313Packages.ocrmypdf
- python313Packages.pdfrw2
- python313Packages.pymisp
- python313Packages.python-statemachine
- python313Packages.cometx
- python313Packages.reportlab
- python313Packages.reportlab-qrcode
- python313Packages.rst2pdf
- python313Packages.seqdiag
- python313Packages.sphinxcontrib-actdiag
- python313Packages.reflex
- python313Packages.sphinxcontrib-mermaid
- python313Packages.sphinxcontrib-nwdiag
- python313Packages.sphinxcontrib-seqdiag
- python313Packages.starlette-admin
- python313Packages.svglib
- python313Packages.sphinxcontrib-blockdiag
- python314Packages.actdiag
- python314Packages.blockdiag
- python313Packages.xhtml2pdf
- python314Packages.cometx
- python313Packages.daft
- python314Packages.django-filer
- python314Packages.django-filingcabinet
- python314Packages.easy-thumbnails
- python314Packages.nwdiag
- python314Packages.ocrmypdf
- python314Packages.pdfrw2
- python314Packages.cnvkit
- python314Packages.pymisp
- python314Packages.python-statemachine
- python314Packages.reportlab
- python314Packages.reportlab-qrcode
- python314Packages.rst2pdf
- python314Packages.seqdiag
- python314Packages.sphinxcontrib-actdiag
- python314Packages.sphinxcontrib-blockdiag
- python314Packages.sphinxcontrib-mermaid
- python314Packages.sphinxcontrib-nwdiag
- python314Packages.sphinxcontrib-seqdiag
- python314Packages.starlette-admin
- python314Packages.svglib
- python314Packages.xhtml2pdf
- rst2pdf
- python314Packages.daft
- seqdiag
- trelby
- python314Packages.reflex
- sasview
