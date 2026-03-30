From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: xcbuild not required
Date: Mon, 30 Mar 2026 01:29:45 +0000
Message-ID: <502961.c4151585244@nixpkgs.nixlore.dev>
In-Reply-To: <502961@nixpkgs.nixlore.dev>
References: <502961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502961#issuecomment-4151585244
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502961`
Commit: [`0e95b2a61aeeda0b4b3348fa025da991ec2a016f`](https://github.com/NixOS/nixpkgs/commit/0e95b2a61aeeda0b4b3348fa025da991ec2a016f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e95b2a61aeeda0b4b3348fa025da991ec2a016f..pull/502961/head))
Merge: [`42cebaaaa258ade6eda80dca4fc21982db380264`](https://github.com/NixOS/nixpkgs/commit/42cebaaaa258ade6eda80dca4fc21982db380264)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23721033894

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502961-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m5gmjlp3a8smy7lw0g6h7wyhd8v46bvp-ocaml4.14.3-advi-2.0.0 \
  /nix/store/cjlq469w1aq0kdwrap1dwqsl2hgr10hy-beamerpresenter-0.2.6 \
  /nix/store/rgjfvs701qfg65ncdnyln9hikc17a9rz-blahtexml-1.0 \
  /nix/store/3d5cf37ibj3cd7rkkib4fyr7p40kw500-blahtexml-1.0-doc \
  /nix/store/yqjyblljfl07hi1anjz5ncd9fphdhf6h-python3.13-cardimpose-0.2.1-unstable-2024-12-28 \
  /nix/store/pm53qazp9ya4jy81fv6b97wy9vi6w06a-python3.13-cardimpose-0.2.1-unstable-2024-12-28-dist \
  /nix/store/akavqc37yyr6125jd8v530hfhh1cjmgm-censor-0.4.0 \
  /nix/store/j6z9x53m8ymx5s0c2z554v1gk2prrmj8-gcs-5.42.0 \
  /nix/store/nsklv78lg106hd89kv7smp2m48x1c043-python3.13-img2pdf-0.6.3 \
  /nix/store/x14nnhp6sf08kqk1ynhnhnk46nljpl8z-python3.13-img2pdf-0.6.3-dist \
  /nix/store/z62mh7rv6s7zs0v25mn3f9xw6fjbrddp-librum-0.12.2 \
  /nix/store/pdpnqrw98202s5pfbr5a9mcgwkdlqmxg-llpp-42 \
  /nix/store/5ndap1zlvzrhzkki6i75vcwxfazrcvaf-lnreader-1.0 \
  /nix/store/9mgizr7d8cg8h6rp4d4llic6dbwqglg4-lue-0.4.0 \
  /nix/store/n29qdvypvlgnq88yza1zgai491f9lhv8-lue-0.4.0-dist \
  /nix/store/69p75x59ga27byrv8m9d7xdbl5q9a1fa-manga-cli-unstable-2022-04-11 \
  /nix/store/dxkdnn8wx8kvahfcmqsk00cqidxh1h7i-python3.13-manim-slides-5.5.4 \
  /nix/store/zr9fz768kw5snww0l6inar98rj8fgd0i-python3.13-manim-slides-5.5.4-dist \
  /nix/store/as8fxhj8m4q3n9p0aa36i9gdwfy8d3ss-python3.13-manim-0.20.1 \
  /nix/store/v20bb90vscnkiyya4izy57yk9pz9bx67-python3.13-manim-0.20.1-dist \
  /nix/store/v0nmf9cashasz12lw6zc1napqmlzvpjb-mcomix-3.1.1 \
  /nix/store/74xy6hcm70bxhcw6wxp2grf0g340ch4i-mcomix-3.1.1-dist \
  /nix/store/k1d4khcpxcvfpmq4prnj5jv6vhlkyk8c-mupdf-1.27.0 \
  /nix/store/sb67hkk125p8w2hpx1m04mshgkzrrcds-mupdf-1.27.0-bin \
  /nix/store/j0y12mqwm0ids59x4dfr0bdqsiiv78n1-mupdf-1.27.0-dev \
  /nix/store/sn3sr5xhavci0zikjjgf565n1qgg67sq-mupdf-1.27.0-doc \
  /nix/store/jda0dd4n34dhk5nn0iv13a31qzmhy4cb-mupdf-1.27.0-man \
  /nix/store/7h9pns8vqxdjy56v9nq8g2zf179r94vn-mupdf-1.27.0 \
  /nix/store/422rb8lqv1rkvc8y4x9fbv0nsmzh6xvc-mupdf-1.27.0-bin \
  /nix/store/bjy69yq3nnfy63711r3j5qxzk97aj9is-mupdf-1.27.0-dev \
  /nix/store/38vw6dr1aq23jzcbz427kq67gndmqjyh-mupdf-1.27.0-doc \
  /nix/store/fmfimp1nng22hv65lislz4hx0g7d6alm-mupdf-1.27.0-man \
  /nix/store/98i2rk3xikw7a616ds55qlz5qw6rfnbn-ne-3.3.4 \
  /nix/store/wpigj1mnlwls0vxi91vh55nqs6c7vfdw-nuweb-1.62 \
  /nix/store/mgazv4s7wqiwvyavi3007prlv1v6qmnc-python3.13-ocrmypdf-17.4.0 \
  /nix/store/cspn6fi0p0xwhqc4s3ajrf203qrxg1wc-python3.13-ocrmypdf-17.4.0-dist \
  /nix/store/asrwyr1f1qlsycly7qpkf8rl3slq066l-paperless-ngx-2.20.13 \
  /nix/store/77zvlk55kb0pxnmszyxf73l6ddmjz631-paperless-ngx-2.20.13-dist \
  /nix/store/qmgsg7phgqarbh57bpddm6vvcyp0j3xl-pdfarranger-1.13.0 \
  /nix/store/38zan2sck7cvmpgyn0qkhziyljc5qqh3-pdfarranger-1.13.0-dist \
  /nix/store/bnhdp5gx3cfaqdf7p417xndmx57b69qb-plakativ-0.5.3 \
  /nix/store/2xzq7lzi198f5yllkhn2g3cvwl89rfhi-plakativ-0.5.3-dist \
  /nix/store/413h80lnwrdc9s1v1bfh17zbks39xn41-python3.13-llm-pdf-to-images-0.1 \
  /nix/store/qd60lv9g3i7aahq4zhiq05ddjmqfj2j0-python3.13-llm-pdf-to-images-0.1-dist \
  /nix/store/zdfpvq7bvcp42simqfja22j172vzb25i-python3.13-manimgl-1.7.2 \
  /nix/store/zgz5bbxbbzzj0hczn5ksz2xykbph4n6l-python3.13-manimgl-1.7.2-dist \
  /nix/store/1mrbq4wmy3kyvayh0bm46yh46xp52izi-python3.13-ocrmypdf-16.13.0 \
  /nix/store/f7s1isgpygjdgj94sx51mwmrixqvggw6-python3.13-ocrmypdf-16.13.0-dist \
  /nix/store/lknywzlaxqlxsry4pqq6wc0bjwf3wmfq-python3.13-pdf2docx-0.5.12 \
  /nix/store/qa2misbdzmxw4pkcv02xfgv102fkcqy7-python3.13-pdf2docx-0.5.12-dist \
  /nix/store/nypzy1iyd59zs8hx5k8602w0rfnvc5mc-python3.13-pymupdf-1.27.1 \
  /nix/store/k97q95gxf1zmirbamq6s0r2nxf5l3qhh-python3.13-pymupdf-1.27.1-dist \
  /nix/store/bh135hsfbal49z701kd87ad1ziqx0922-python3.13-pymupdf4llm-0.3.4 \
  /nix/store/9syw7q6x0ffc6sjfwrn1f1qnqm6jjqj0-python3.13-pymupdf4llm-0.3.4-dist \
  /nix/store/7iv7f7svbv1fnj7p2qyzr68lkz69vrzp-python3.13-pytikz-allefeld-unstable-2022-11-01 \
  /nix/store/bf3fz16z3ln6mb6wwa20i7n8xs33qkkk-python3.13-pytikz-allefeld-unstable-2022-11-01-dist \
  /nix/store/pqpnilg3w7c5d46bkasxrwckk20ahdq3-python3.14-cardimpose-0.2.1-unstable-2024-12-28 \
  /nix/store/jjqjgxn8f1ib3bvbn3g5zh98wvz5nl22-python3.14-cardimpose-0.2.1-unstable-2024-12-28-dist \
  /nix/store/g52xqbs4m5lw0pr3ccliil0bl0bzh4ql-python3.14-img2pdf-0.6.3 \
  /nix/store/vxgnxpcdgrnr6244r9rykndz48jykb49-python3.14-img2pdf-0.6.3-dist \
  /nix/store/zxll4lxhqjpdmq9zf5mphh2j5rmfnb8h-python3.14-llm-pdf-to-images-0.1 \
  /nix/store/nlm90pl8h0bkslql33k4n27rgkvbqhjy-python3.14-llm-pdf-to-images-0.1-dist \
  /nix/store/grfz2s8h05fmiwalk8sbj7zc70z8jzlv-python3.14-manim-0.20.1 \
  /nix/store/dgxf99c2bp7fjk00kpyfraw4iwnig8g9-python3.14-manim-0.20.1-dist \
  /nix/store/by5b10h94zsr4ydslaawglwcq6a4l3vf-python3.14-manimgl-1.7.2 \
  /nix/store/qjwk9qbkkcgp7g4k6hy32x6waq3rb0z7-python3.14-manimgl-1.7.2-dist \
  /nix/store/737595w04d2nryb3sa7c6fd86bm954rl-python3.14-ocrmypdf-16.13.0 \
  /nix/store/avfy9a4k8z67h5h3gzyf24jfkc3frly3-python3.14-ocrmypdf-16.13.0-dist \
  /nix/store/yr7izvqyps1d1ap78hrjb7x8jhzblnyd-python3.14-ocrmypdf-17.4.0 \
  /nix/store/d0hfwpkq01v7yjar776v9cp65cxisqjy-python3.14-ocrmypdf-17.4.0-dist \
  /nix/store/6xxihbbwh1n6ca4m543nrm0fknmag5vs-python3.14-pdf2docx-0.5.12 \
  /nix/store/h047bcnl1zx6j3jda5wn9a10slayyr1s-python3.14-pdf2docx-0.5.12-dist \
  /nix/store/ak8ycmhw4z48yjb0wkd26ix21h5knpkk-python3.14-pymupdf-1.27.1 \
  /nix/store/96kxwgc75c2zky7ivg4x69ha4ji8ry15-python3.14-pymupdf-1.27.1-dist \
  /nix/store/kk7f2wff2v918ylbxprxb5g5c00pnqpd-python3.14-pymupdf4llm-0.3.4 \
  /nix/store/bgkf1gkncbw9q8zz1sd593wiz1g5dc5r-python3.14-pymupdf4llm-0.3.4-dist \
  /nix/store/anx0z4l4bm2dny1c4j4xzv2r1b38gxzc-python3.14-pytikz-allefeld-unstable-2022-11-01 \
  /nix/store/c62xr5vgq5rx7zy55jsrf3rxjn8i2gr0-python3.14-pytikz-allefeld-unstable-2022-11-01-dist \
  /nix/store/sz7h5wd7m30wrlcjlbg41dq4rp0vi272-sioyek-2.0.0-unstable-2026-03-13 \
  /nix/store/haqswf7av51gbhffzy34kha4k9dp3w6h-termpdf.py-2022-03-28 \
  /nix/store/f1yin319w6vrxkds9rc32nxgnxpsc2dn-termpdf.py-2022-03-28-dist \
  /nix/store/ab65hg51xrrybzxia3my07451876ry22-all-languages-etex \
  /nix/store/7jyk7yk5vgpg8ybjs3hl6vzmia94p2my-all-languages-latex \
  /nix/store/3xdl0j61szrxc3dc66mm1asyk040g7pp-all-languages-luatex \
  /nix/store/9azpkhf6jpglg08gqdygabij4zsgmkz0-texlive-test-binaries \
  /nix/store/8zfhmcqrs1qiwr2xywwlrip66ibg1pmj-texlive-test-dvipng-basic \
  /nix/store/sp597p1bfl0d4fw12n3cdwqy7bg1h1mz-texlive-test-dvisvgm \
  /nix/store/znn45wws5n36qfm1wbnfx2k836hcxl9k-texlive-test-hyphen-base \
  /nix/store/q8s64ajc7vbpi18df2xmwldix12km1fd-texlive-test-shebangs \
  /nix/store/j3c1lplgqw494frqwdm1gh91pz32lqqg-texlive-2025-r77567-env \
  /nix/store/lk50lxq1ar1msx9gy1cm433y77hksf17-texlive-2025-r77567-env-info \
  /nix/store/9m9bjizmbl5xrsyli4iwdi28x7kbmqvd-texlive-2025-r77567-env-man \
  /nix/store/x8fkln0fmq6cvjmcs5lslkcravzlvbd1-texlive-2025-r77567-env \
  /nix/store/z82vnvzkw6fsjan5qv8imhqym9q9c208-texlive-2025-r77567-env-info \
  /nix/store/hfbv9bw1m6ipcjrlxlf9wsqmik6s6gh6-texlive-2025-r77567-env-man \
  /nix/store/0yymaxdydw6m21b810db8lf1pp4rjzlz-texpresso-0.1 \
  /nix/store/6zshcax9yvvk863iw5078slhxvsd4sjg-typ2docx-0.8.0 \
  /nix/store/b9spbbjcs1znqk84j35adpgcj0qq2qix-typ2docx-0.8.0-dist \
  /nix/store/b4vz3r07mpni3gvfp8yp7qh4s87i8jba-zathura-with-plugins-2026.02.09 \
  /nix/store/abfcixzvc3nrg048mwn471fx1kr67s76-zathura-pdf-mupdf-2026.02.03
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502961-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/npb8zflkz5qdh5il46npmhla1xndd9b2-ocaml4.14.3-advi-2.0.0 \
  /nix/store/vwgdxrv280g0xwmshkvzi5m82jrkdxfm-beamerpresenter-0.2.6 \
  /nix/store/gq4zxfxgdsllx9bndsgbb547rwjbfh3j-blahtexml-1.0 \
  /nix/store/mmvkgd6svmvcyvzlffx80cynkvfk14wh-blahtexml-1.0-doc \
  /nix/store/bw9f6cmzfpqszi3mmnmg5m8c8qrfy6py-bluespec-2024.07 \
  /nix/store/qygz7jk5j8dnxjw4spijrxidamaq0yx5-bluespec-2024.07-doc \
  /nix/store/99dmp75ziwgdwzbn70csczr34dqfiix1-browsr-1.22.1 \
  /nix/store/gp0l2vd03w1qh4ay9n69s5br8hqhsln1-browsr-1.22.1-dist \
  /nix/store/hwq7i0zpdjipj8x8765d24bmfayrjlpk-python3.13-cardimpose-0.2.1-unstable-2024-12-28 \
  /nix/store/661dj7wnc7dnx79s3varv6asgwd19xhp-python3.13-cardimpose-0.2.1-unstable-2024-12-28-dist \
  /nix/store/yzwbjsi0yrdf24rsamvlg6by092kicr5-censor-0.4.0 \
  /nix/store/l9j91bc10m7jl10rn98354y1l2xxnycs-gcs-5.42.0 \
  /nix/store/4bid51n4lgb41lhvbjvfvwgxyivi4ky6-python3.13-img2pdf-0.6.3 \
  /nix/store/88k70l9hdb9s1f6yjqfiyjs6jih343ic-python3.13-img2pdf-0.6.3-dist \
  /nix/store/vkk7kw7gf1ls1h3sm6bpfdhz3lq143kh-python3.13-libretranslate-1.9.5 \
  /nix/store/8jj4zsp5pjrhp561nfdv1k095lpr47rz-python3.13-libretranslate-1.9.5-dist \
  /nix/store/6aabhibrsbga8awa59a99jxnv3kjq8mf-librum-0.12.2 \
  /nix/store/ypk6wv0x5wxgzkjm52q1v2xi9fkx3y6q-llpp-42 \
  /nix/store/xfr2d861sr510is8928mpbx2n2zh2m9h-lnreader-1.0 \
  /nix/store/4rs9ix72dkky0sxn4i09lfz685ypbapk-lue-0.4.0 \
  /nix/store/zn3fi7q4lljl5swyz13lzig93v5jwbj9-lue-0.4.0-dist \
  /nix/store/af3h4f0h0j68bs1vdcdqf3fll7q850w2-manga-cli-unstable-2022-04-11 \
  /nix/store/2qlc3i97c2mh7a2s409rkk9v1s6m833w-python3.13-manim-0.20.1 \
  /nix/store/8fs4nqmaslsd06rrindpxqdjg51nyj27-python3.13-manim-slides-5.5.4 \
  /nix/store/wqfvr06hhfg7svw7kcdx3n4xs05z2d2j-python3.13-manim-slides-5.5.4-dist \
  /nix/store/ghq9981gf1v699braaqw5d5kjl54pkfq-python3.13-manim-0.20.1-dist \
  /nix/store/r5aaaqbx903bjsbbyiiag1ig1w5fzrk4-mcomix-3.1.1 \
  /nix/store/0vfnllca815fdf61md5d53fhm2msqjyv-mcomix-3.1.1-dist \
  /nix/store/p5n4jw301dhg19jndynyq8qkrmcwr1y3-mupdf-1.27.0 \
  /nix/store/smps3b2dw1g5l3phrjid1clqqa9w8ysh-mupdf-1.27.0 \
  /nix/store/rlbp12kr5718asl8zxz730k02r5jfjf9-mupdf-1.27.0-bin \
  /nix/store/lialcgb227hgwg36l039gdgnijwdhkcr-mupdf-1.27.0-dev \
  /nix/store/yncbz582flancxgwixm1zd5cf9rxccvv-mupdf-1.27.0-doc \
  /nix/store/yiiyznzypw0n8wml00ghqx46pajh1hhd-mupdf-1.27.0-man \
  /nix/store/wral1i6nw4slx8q53l9khccmc0xwig21-mupdf-1.27.0-bin \
  /nix/store/q4nwbns5wnq1glmz9v3v4cbc6p0qn61p-mupdf-1.27.0-dev \
  /nix/store/cdxw8jcncgpzpq9rcqgf1b7ccnx3zfhr-mupdf-1.27.0-doc \
  /nix/store/1awsg595yhcbnx5vp3nfpy0ipylfamv9-mupdf-1.27.0-man \
  /nix/store/smd7aqyy30fjv5jib6j6gfwvyvrhraw4-ne-3.3.4 \
  /nix/store/xsf2vnyhdasiwq2x40rbb09fjl2d36yv-nuweb-1.62 \
  /nix/store/8xz6sn8jzdgbzan2iayizwz33fd6k4kg-python3.13-ocrmypdf-17.4.0 \
  /nix/store/qvk2zsgh3jvqv73f0sxy0dshyqlqk9hr-python3.13-ocrmypdf-17.4.0-dist \
  /nix/store/hgidn5d0z7bqh6qkmyh110q4wxr08xxi-paperless-ngx-2.20.13 \
  /nix/store/w79bwakr08lpyvhpda5yi5z5msa33jmd-paperless-ngx-2.20.13-dist \
  /nix/store/50fdmv6mg012i0dqkyv0p02dn0iqcsqi-pdfarranger-1.13.0 \
  /nix/store/97s9hnj415825djrzykzl8rf5y3aspw2-pdfarranger-1.13.0-dist \
  /nix/store/nb2b43lsnladhf85dwzmxzw5mq0z4wpz-plakativ-0.5.3 \
  /nix/store/cckywy9dv4nywnq7f6wis28iscyp8nvl-plakativ-0.5.3-dist \
  /nix/store/2r0hgglvcyalfrgqchsvzxss1q8xza24-python3.13-argos-translate-files-1.4.4 \
  /nix/store/qpw6faivxpdwnsvskrmisrfhxnn8xz51-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/i5bn5pxdkg1hnq63wn1xic01k899vl4w-python3.13-llama-index-0.14.19 \
  /nix/store/6bs2n7rdpi7acv4nihwazh296rswl24v-python3.13-llama-index-readers-file-0.5.6 \
  /nix/store/cdkd45icg95mnjd7qdxnfsk2h8ma85k3-python3.13-llama-index-readers-file-0.5.6-dist \
  /nix/store/bwqdw7rkfw3h59appp59hgb82ry9vqbb-python3.13-llama-index-readers-s3-0.5.1 \
  /nix/store/1w6ydabs8hsqargml2ycjji7kbzprpzp-python3.13-llama-index-readers-s3-0.5.1-dist \
  /nix/store/b4knsjriffh4s40xcjc776x1x6k6ps9j-python3.13-llama-index-0.14.19-dist \
  /nix/store/w1hbd2f3cmkrn26a8qgljyr56h62f1il-python3.13-llm-pdf-to-images-0.1 \
  /nix/store/pcamgma88x34zvjz4qgvnf8gk5ihm83d-python3.13-llm-pdf-to-images-0.1-dist \
  /nix/store/34rr25nhd5fr5xaffq7cddwwdnr524xz-python3.13-manimgl-1.7.2 \
  /nix/store/gdvlivdzfscn97l7l3czlaa4g0v2d5vw-python3.13-manimgl-1.7.2-dist \
  /nix/store/nl8l6dxyj56j0hvhmmcil17qx25zbcib-python3.13-ocrmypdf-16.13.0 \
  /nix/store/bisxakf2dxka6l3k2k0yxlp3vmvlclqf-python3.13-ocrmypdf-16.13.0-dist \
  /nix/store/qslra9i8pn7s3p1bm2mbmvhyb4aga9ij-python3.13-paddleocr-3.4.0 \
  /nix/store/ssm4xdi0rlml8cdq4bk2021ph13s6g02-python3.13-paddleocr-3.4.0-dist \
  /nix/store/0iivh9hcg1jlb3a7p81jgl4g92i519ib-python3.13-pdf2docx-0.5.12 \
  /nix/store/5qf26wiwy5zhsm2yv4qmr51n0a9k2xhl-python3.13-pdf2docx-0.5.12-dist \
  /nix/store/zlras6a9l3p2b6d65zghwwav99g1aj57-python3.13-pymupdf-1.27.1 \
  /nix/store/5953amlcka0h8qkyghbbs7f3xkddiy50-python3.13-pymupdf-1.27.1-dist \
  /nix/store/gws5289yr9djhin697n7f2cck55lm8lr-python3.13-pymupdf4llm-0.3.4 \
  /nix/store/8kwy7wzy2qy25g8b1hv6cybk22885spa-python3.13-pymupdf4llm-0.3.4-dist \
  /nix/store/c53a862bvlg2ya4m1g9l50whgg9cci37-python3.13-pytikz-allefeld-unstable-2022-11-01 \
  /nix/store/f7klhs06b1zylig66mvv4h1b11jn93g8-python3.13-pytikz-allefeld-unstable-2022-11-01-dist \
  /nix/store/ki8i3mrh3qys0skzga4h54d2rrgvjqcj-python3.13-svgdigitizer-0.14.2 \
  /nix/store/yw1fhz7idsp8sxx9889ilbzs00mhiplv-python3.13-svgdigitizer-0.14.2-dist \
  /nix/store/n2h2jcbrmylw7bdp5dmhwpfy3ririd3k-python3.14-cardimpose-0.2.1-unstable-2024-12-28 \
  /nix/store/lvrwyrddqgrq77hkivcrjncja0r6z2gn-python3.14-cardimpose-0.2.1-unstable-2024-12-28-dist \
  /nix/store/hkvqg6y3vd74j20gqhdh7nyr94d0ldh4-python3.14-img2pdf-0.6.3 \
  /nix/store/nkyz3wm88wrmfzj35d9if7g4fa2mg1bj-python3.14-img2pdf-0.6.3-dist \
  /nix/store/aj9h134w5vi9acjb2qpk6pff221m3qay-python3.14-llm-pdf-to-images-0.1 \
  /nix/store/adc7kl7iafy2q7valb67b57m0vvmz4g7-python3.14-llm-pdf-to-images-0.1-dist \
  /nix/store/s1nwszd9c6v7hsk31cfajg7y9xdzsgp1-python3.14-manim-0.20.1 \
  /nix/store/08glj2l59zf4bfkf6gv0mckminivqlgn-python3.14-manim-0.20.1-dist \
  /nix/store/zrz5g2r29a6qdhgv2wv7m3mp979h05x6-python3.14-manimgl-1.7.2 \
  /nix/store/01c1pp1ga1ck4hznpqdza77ygjrvqd46-python3.14-manimgl-1.7.2-dist \
  /nix/store/njqb8ml632xzqafnjw9k20a5w3ph7mq8-python3.14-ocrmypdf-16.13.0 \
  /nix/store/4kvq1qmzg0jblxjkyl2jcd5b564b53i2-python3.14-ocrmypdf-16.13.0-dist \
  /nix/store/zb6apsbrs5k20jzwj1r1fick2w0cljz7-python3.14-ocrmypdf-17.4.0 \
  /nix/store/fhc0fhk1fy9l4jsbar7ddr9rw93nc5pl-python3.14-ocrmypdf-17.4.0-dist \
  /nix/store/byvf5y5ykvffsa75211d32k6jgxv0x7w-python3.14-pdf2docx-0.5.12 \
  /nix/store/jqhkfg2krq1i4lnb0lc780l65lf52g4z-python3.14-pdf2docx-0.5.12-dist \
  /nix/store/222z7n4dvhsyvjbgklfn7pfs913k65ad-python3.14-pymupdf-1.27.1 \
  /nix/store/jvxcpy1mflbr20vci0r43134saqgl69l-python3.14-pymupdf-1.27.1-dist \
  /nix/store/cvh28m625m1lw3r8mjjlnpagwam5vqk6-python3.14-pymupdf4llm-0.3.4 \
  /nix/store/z50lpv8vf5y3vkjln9s5rxgpi032hlhv-python3.14-pymupdf4llm-0.3.4-dist \
  /nix/store/40grwgw5nc6dlpnf123zzybwj5q2rzr8-python3.14-pytikz-allefeld-unstable-2022-11-01 \
  /nix/store/m8i3lnp19j0bflnbx3c7f2pm24glwhwi-python3.14-pytikz-allefeld-unstable-2022-11-01-dist \
  /nix/store/da8w4rgxgqn3csj8yf1n7l656alwgb29-python3.14-svgdigitizer-0.14.2 \
  /nix/store/hcbgq4fw159fwvcjs5anxhr9pld1wcn3-python3.14-svgdigitizer-0.14.2-dist \
  /nix/store/amq71q8mxiil734w9r0knb3fj0c8cwa2-sioyek-2.0.0-unstable-2026-03-13 \
  /nix/store/lf0di0066z821iwy7l839rpp66nxdx3a-termpdf.py-2022-03-28 \
  /nix/store/yv6sr72hxnbn778s1qimmxclc8jqfk39-termpdf.py-2022-03-28-dist \
  /nix/store/ckywf20m9hk64a8dsv5lna23rsas42zw-all-languages-etex \
  /nix/store/v4w24y73yp77yv1zc1g9ajp2admhynl3-all-languages-latex \
  /nix/store/lwsy5xxv6ikd7zc6fmlwkvwx8ws9z5pr-all-languages-luatex \
  /nix/store/bcnf3m0dq8kc58n8ha8jym5p7rwdzl8g-texlive-test-binaries \
  /nix/store/hqngniqjcn6dsarwciaprlzf26blvps5-texlive-test-dvipng-basic \
  /nix/store/9v36kx7zsyjcrixxpxzrnjmddymdfhbw-texlive-test-dvisvgm \
  /nix/store/3l77ch7j8al3w39iss2f4cf64ypd3rw0-texlive-test-hyphen-base \
  /nix/store/pc7cqfva69xkcyxcrcnnvg9h2vz4vz95-texlive-test-shebangs \
  /nix/store/x2mf8a3gicls56f2fl4d39frbk2mnhwg-texlive-2025-r77567-env \
  /nix/store/n93rf0km4k48y5wij6vjh8zxkm3s703v-texlive-2025-r77567-env-info \
  /nix/store/sb8p171magzrgz5nm94wf0wr6rfx3313-texlive-2025-r77567-env-man \
  /nix/store/blwzz4s5dn603c9219yws3g4mdwjrbr4-texlive-2025-r77567-env \
  /nix/store/29mh18p0r6yd79h6pda93warcidg6y19-texlive-2025-r77567-env-info \
  /nix/store/xhad8nmxwz8n4pzywq89j17gmscqk72m-texlive-2025-r77567-env-man \
  /nix/store/dzzgs2pi71z0gclmnayx1f8v2y6r3lwb-texpresso-0.1 \
  /nix/store/hl3bs655chm8wc7gcl2nvwq99hjwdb8i-typ2docx-0.8.0 \
  /nix/store/ddxz8ag4dd7rn1dici80fd0r0c0inndc-typ2docx-0.8.0-dist \
  /nix/store/n738rr71nja135yss3n5va8aclijdky0-yosys-bluespec-2021.09.08 \
  /nix/store/mj91dcasa5krj2pbwyq32yv9wrrpsp2c-zathura-with-plugins-2026.02.09 \
  /nix/store/a6rirsghyv3flgpisd2m1phdgg4xvasm-zathura-pdf-mupdf-2026.02.03
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- git-sim
- git-sim.dist

  :white_check_mark: 100 packages built:

- advi
- beamerpresenter (beamerpresenter-mupdf)
- blahtexml
- blahtexml.doc
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- censor
- gcs
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- librum
- llpp
- lnreader
- lue
- lue.dist
- manga-cli
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- mcomix
- mcomix.dist
- mupdf
- mupdf-headless
- mupdf-headless.bin
- mupdf-headless.dev
- mupdf-headless.doc
- mupdf-headless.man
- mupdf.bin
- mupdf.dev
- mupdf.doc
- mupdf.man
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- plakativ
- plakativ.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.manim
- python314Packages.manim.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- sioyek
- termpdfpy
- termpdfpy.dist
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texpresso
- typ2docx
- typ2docx.dist
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- git-sim
- git-sim.dist

  :white_check_mark: 121 packages built:

- advi
- beamerpresenter (beamerpresenter-mupdf)
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- censor
- gcs
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- librum
- llpp
- lnreader
- lue
- lue.dist
- manga-cli
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- mcomix
- mcomix.dist
- mupdf
- mupdf-headless
- mupdf-headless.bin
- mupdf-headless.dev
- mupdf-headless.doc
- mupdf-headless.man
- mupdf.bin
- mupdf.dev
- mupdf.doc
- mupdf.man
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- plakativ
- plakativ.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.manim
- python314Packages.manim.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- python314Packages.svgdigitizer
- python314Packages.svgdigitizer.dist
- sioyek
- termpdfpy
- termpdfpy.dist
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texpresso
- typ2docx
- typ2docx.dist
- yosys-bluespec
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf
