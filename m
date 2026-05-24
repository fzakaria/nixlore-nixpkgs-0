From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r: 2.5.1 -> 3.1.3
Date: Sun, 24 May 2026 13:47:48 +0000
Message-ID: <518837.c4528920015@nixpkgs.nixlore.dev>
In-Reply-To: <518837@nixpkgs.nixlore.dev>
References: <518837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518837#issuecomment-4528920015
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518837`
Commit: [`850d24d019aab852249ce976b587271e25f0df78`](https://github.com/NixOS/nixpkgs/commit/850d24d019aab852249ce976b587271e25f0df78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/850d24d019aab852249ce976b587271e25f0df78..pull/518837/head))
Merge: [`57c052886b38bcb57c0a3debf67e085cd5a9e994`](https://github.com/NixOS/nixpkgs/commit/57c052886b38bcb57c0a3debf67e085cd5a9e994)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26356629084

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518837-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/66yca8nf5zy59xyxawxzfqlfjh65s5gf-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/aa3hf880m2baai0alix93fqw3vxvyp5z-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/zv63q42gxsjaj0bjdhf7gllpbhrx2p9c-aider-chat-bedrock-0.86.1 \
  /nix/store/bi5b8z5g2h7pnshzmn585ksp9r72w1d2-aider-chat-bedrock-0.86.1-dist \
  /nix/store/zq3p1vc6vw5fqg4838rbha5sdq1bw8q9-aider-chat-browser-0.86.1 \
  /nix/store/mvwr6nff3nc3h84krjdc25zib5fikfs2-aider-chat-browser-0.86.1-dist \
  /nix/store/dckyykbl0kbn17k22ds9lp1yc6wj493k-aider-chat-help-0.86.1 \
  /nix/store/9aybnzkrf2hcf7v58s7nbxqyn79hs77w-aider-chat-help-0.86.1-dist \
  /nix/store/5byca21jy2fhp0kk62y5l62kddjmvlw1-aider-chat-playwright-0.86.1 \
  /nix/store/c42vmp6cwc70zl67zaqwcknxk08jgj3x-aider-chat-playwright-0.86.1-dist \
  /nix/store/3hlscwnz4fads3j3j449xc8a8a8fjwqi-aider-chat-0.86.1 \
  /nix/store/fbmfky1prjpcby4kg3324irpgjv3zh2z-aider-chat-0.86.1-dist \
  /nix/store/536kaiiqdz2pyxw6wr5wzlixq2wc4im5-alpaca-9.2.3 \
  /nix/store/r5r5ri9iyh8ry3mw946abgchv77w08gy-audiobookshelf-2.35.0 \
  /nix/store/37d90fg78zxz1yzfv3d3sgn4nmazwdgq-auto-editor-29.7.0 \
  /nix/store/krdcxardbv5v0yc60anv20lx406yzzz2-convertx-0.17.0 \
  /nix/store/j5wi7gl0jzgal2v6h0x7b2v7rz2wfjvv-escrotum-1.0.1-unstable-2020-12-07 \
  /nix/store/2r4l7mw2p0mlw0db9sa0q1273f1zkl7v-escrotum-1.0.1-unstable-2020-12-07-dist \
  /nix/store/7mpb78ajxjxzi2cscin60f01g655ghj5-escrotum-1.0.1-unstable-2020-12-07-man \
  /nix/store/zyi1ag57f29d1d5gmygidk15m6y572ir-ffcast-2.5.1 \
  /nix/store/91b7ir31dn9vqb274xd2ywg3sv8rl4sk-ffmpeg-full-8.1 \
  /nix/store/7nbk28qn1yrla1knn7js46ri5sx5vz09-ffmpeg-full-8.1-bin \
  /nix/store/j012z5r5wx70h3q62bhlmjj9pl6r53r9-ffmpeg-full-8.1-data \
  /nix/store/y852wqf32hwpxbcf8287l1bzykfh0s93-ffmpeg-full-8.1-dev \
  /nix/store/f2wxsf9jbxzrmqzzxzxp2dkd3ipn6170-ffmpeg-full-8.1-doc \
  /nix/store/p21i8fh00k0rb8kvfvnc57by8b2w03sf-ffmpeg-full-8.1-lib \
  /nix/store/77ns4qlay3swmjh27r39cckvrb9j6d6a-ffmpeg-full-8.1-man \
  /nix/store/kwz73adwq5sig7dkvknh28m1dmsfggmn-ffmpeg-full-4.4.6 \
  /nix/store/p76pkv9iw7syr73jbwypj0360v5gam75-ffmpeg-full-4.4.6-bin \
  /nix/store/xk8km3xmch6w5mpmjrxvb2bc1drqng3d-ffmpeg-full-4.4.6-data \
  /nix/store/0zykpxwza6nhcvgw0grdrnrh52ih8x4w-ffmpeg-full-4.4.6-dev \
  /nix/store/x43wwqyhfbyvbn2xyjqax8ghmb2mjprr-ffmpeg-full-4.4.6-lib \
  /nix/store/qz3n4vnnslmqmsq1w002las042h5zjah-ffmpeg-full-6.1.4 \
  /nix/store/6rl2rxhywyh5vyh85p1xgi8mb4cicxa0-ffmpeg-full-6.1.4-bin \
  /nix/store/0c9l94cj00ighp3mpcki2fxqhb4917yg-ffmpeg-full-6.1.4-data \
  /nix/store/0iycb33aj1nmly7ak7a5jqavdlm4i9yh-ffmpeg-full-6.1.4-dev \
  /nix/store/0rranxrfxdfnzvzk5wypp1jl6sdh6k02-ffmpeg-full-6.1.4-doc \
  /nix/store/ql4rz8m7lfflvy2wlqsjqh7mxnb4vv60-ffmpeg-full-6.1.4-lib \
  /nix/store/zbgfvjkpz8gvn9mzmbwmslkrksh75kib-ffmpeg-full-6.1.4-man \
  /nix/store/hwwn1dbvdrf9z9i1i35kcbwhrqcgy6a2-ffmpeg-full-7.1.3 \
  /nix/store/m089lav659a9fmdspamcb6k8chpb1gnq-ffmpeg-full-7.1.3-bin \
  /nix/store/6isss1hn29byakah82gq358clffxhsr4-ffmpeg-full-7.1.3-data \
  /nix/store/fic597akbik3bwvgwd548dfqcahwdb4y-ffmpeg-full-7.1.3-dev \
  /nix/store/2nyjazws5ivf14cmvpa548wrajfnfbln-ffmpeg-full-7.1.3-doc \
  /nix/store/wa49daixyjyk6akp04nykqg15y4vr7vf-ffmpeg-full-7.1.3-lib \
  /nix/store/1mp44mrnikrd659bl5sql2nlzqraffik-ffmpeg-full-7.1.3-man \
  /nix/store/5c4f0k16y9nkabd0irp7bcmsd4hi5hpv-ffsubsync-0.4.31 \
  /nix/store/hlqr2y5x9ss135h1pxf6axxj59kwrnp9-ffsubsync-0.4.31-dist \
  /nix/store/g6jlnmd4vzqvqcs0sf05fbvxq0gyb221-flowblade-2.24.1 \
  /nix/store/m9cw78rm2yh2acq9ddfyqf9vzdb1c2da-frei0r-plugins-3.1.3 \
  /nix/store/qmgbj00piadpkk5k1l6y1c3dgic2iqfk-git-sim-0.3.5 \
  /nix/store/6cg6pwkk76rma4cyrf884z96ax6l4bk5-git-sim-0.3.5-dist \
  /nix/store/7gdpaa27fldgph503g01cyi36ysvav4v-python3.13-gruut-2.4.0 \
  /nix/store/00hf6qny5lfajcbykxd564hh0rqjgm7p-python3.13-gruut-2.4.0-dist \
  /nix/store/zkhyy89fg2np3xzgb2rhw5k2bsb9d0xa-handbrake-1.10.2 \
  /nix/store/07bgl7hi0amvh1cqdh3clb5x18m3alp0-hikounomizu-1.1 \
  /nix/store/ml9ci1l21plwqzhypv41br78wf1s8yma-imagination-3.6 \
  /nix/store/hyrqar84qxf6dxmjdrias3mgwn35kxgh-immich-2.7.5 \
  /nix/store/126mgnv0grfkhms3vzysv5axv1ndscxa-jellyfin-ffmpeg-7.1.2-2 \
  /nix/store/562plp3bdfahsl70v4n9vik1ifl0l26d-jellyfin-ffmpeg-7.1.2-2-bin \
  /nix/store/qj9l9r0d6d900pmlk6g66zikv6cg8xyd-jellyfin-ffmpeg-7.1.2-2-data \
  /nix/store/b2j3s2pbk5v47xg420pq5wgcipq9fr1v-jellyfin-ffmpeg-7.1.2-2-dev \
  /nix/store/cg5yl3i1jipsqzrm89njwnspgr6k36d1-jellyfin-ffmpeg-7.1.2-2-doc \
  /nix/store/wwwd0s88wkrb45cn6b1sc5qcjwv089sy-jellyfin-ffmpeg-7.1.2-2-lib \
  /nix/store/50j8vf7jjigd48l0p8drn7s813g89pr5-jellyfin-ffmpeg-7.1.2-2-man \
  /nix/store/rsh57n3jr8w4i9mwk9d41bnjvad2vcsz-jellyfin-10.11.8 \
  /nix/store/gkvya1p6pzn7za2al13y5mkqqbq5y2iq-kamoso-26.04.1 \
  /nix/store/xdc5avhinn0cv87iyhg6265rjh4ix2ik-kamoso-26.04.1-debug \
  /nix/store/mc9b40rlx8iih8d07njv6pa7n8d9wpm9-kamoso-26.04.1-dev \
  /nix/store/qdv7k7wgygy9inaw009qqkv52pdyzvy6-kamoso-26.04.1-devtools \
  /nix/store/asgx4r074sjgcbi0b9ksa6hf9xh5rbzv-kdenlive-26.04.1 \
  /nix/store/0zv4nfyihkx1n4iddckf242i6hc42jjr-kdenlive-26.04.1-debug \
  /nix/store/96l0x3vz8zblfq3a8vvhc6xwgy7sf38y-kdenlive-26.04.1-dev \
  /nix/store/c3kx31a420kvdvdf5hhlj8aa773ykksg-kdenlive-26.04.1-devtools \
  /nix/store/v1c687d4q1dlvl2b08kyw4qpk3qvz58m-mlt-7.38.0 \
  /nix/store/xcls7s5sa2s59blgv514vh62nvkmjs0x-mlt-7.38.0-dev \
  /nix/store/wlcfdz5w5h6230s68vlgm2fc4n87bl81-krita-plugin-gmic-3.7.4.1 \
  /nix/store/7pgd7iyw4kjjyjx3ycwxrscjlfapaiq6-krita-unwrapped-6.0.1 \
  /nix/store/y5m38il0rz91m5yik0angs1a3hrjjsbg-krita-6.0.1 \
  /nix/store/07damr8vcjfrb38jn01dqbnwcsbw0bcn-lacus-1.14.0 \
  /nix/store/5laq2nlpsr6c8rqjzlcfbsm0q4wgxjxz-lacus-1.14.0-dist \
  /nix/store/v0x7zjkr2g5p0jdd568989giz3p3y9nm-mlt-7.38.0 \
  /nix/store/pz62g8cqy7kc63gv9yrgxijq1sf9ziy3-mlt-7.38.0-dev \
  /nix/store/1xpqnavhxzdq6va2mc1s3k6kaxs66a9n-liquidsoap-2.4.4 \
  /nix/store/cgn7yjsip00i6sy7bwzkc5i61jrk87lb-python3.13-manim-slides-5.6.0 \
  /nix/store/brgdp63c3rb3583w9pkblplm3ybzaxyk-python3.13-manim-slides-5.6.0-dist \
  /nix/store/lfc00ygqw02fwpgh66l2wgjsvs10waj8-python3.13-manim-0.20.1 \
  /nix/store/20p0b2hvymzm4agh1zxh1298cpwwzjpg-python3.13-manim-0.20.1-dist \
  /nix/store/csai2vg7lv3y5qkr8zk2m8mpgdkpi929-markitdown-mcp-0.1.5 \
  /nix/store/s53fqnsnhjkfkg7dp8sh6pxs987x6h3z-markitdown-mcp-0.1.5-dist \
  /nix/store/y9ar3wlgdizfksqsypz88yj6w67klk98-midivisualizer-7.3 \
  /nix/store/08n3dhi2jn6k5v1aknnxws747b61h922-mlt-7.38.0 \
  /nix/store/r0zd58iwlkmx8jxa7r2cb3zrvksm0qd5-mlt-7.38.0-dev \
  /nix/store/rah9f4a80xnm4kx1sq81igyf0yw87wj1-autosubsync-mpv-0-unstable-2024-10-29 \
  /nix/store/y6ik7izamswvk72m7276d7z73cibhv1q-newelle-1.3.7 \
  /nix/store/c6nf5hvcgym3cxm77rw8aqbkls4h1bml-ocaml5.4.1-frei0r-0.1.2 \
  /nix/store/cx16gq22z0rkam5pa16450w8i2alzm8z-open-webui-0.9.5 \
  /nix/store/qz96vhp778rhlyrcbx3p6qgm98l9wz9n-open-webui-0.9.5-dist \
  /nix/store/v0k955fmqw45rbgsy40dj5prwwm2g1q1-peek-1.5.1 \
  /nix/store/wbxadi5fvd80pm11bxgw48s7mjc9jbal-printrun-2.2.0 \
  /nix/store/d6f2c9i2368d2ps2np67cqh99h97xwks-printrun-2.2.0-dist \
  /nix/store/26cx7c4cznaxbbdd3w7fjpcxndiijb01-python3.13-aigpy-2022.7.8.1 \
  /nix/store/d506c6nmry96p17dadf78hqnkxf0ijnd-python3.13-aigpy-2022.7.8.1-dist \
  /nix/store/izzgcg688j6c7balj9jcmwrgrk3zgfwm-python3.13-auditok-0.1.5 \
  /nix/store/lv1nl4c8x63q3pqjvgcriahrg5xafq0h-python3.13-auditok-0.1.5-dist \
  /nix/store/ivq1g31x4lndsppigpd2kn00s8z95nyr-python3.13-clu-0.0.12 \
  /nix/store/bvw9g630aw62yn2w7cbdvfgz6jimcfa4-python3.13-clu-0.0.12-dist \
  /nix/store/kcwbasavw2ark3li6yjdidkvjiri9ryb-python3.13-dm-sonnet-2.0.2 \
  /nix/store/sh3zs0hgagsnhpyyvs9z3i85sy99z8ax-python3.13-dm-sonnet-2.0.2-dist \
  /nix/store/py8azqws7qn3i05r3q021rw1xmy1kbn8-python3.13-gdsfactory-9.39.3 \
  /nix/store/aqlj9jsz0i8lf9m92f35929v3ks6w5yx-python3.13-gdsfactory-9.39.3-dist \
  /nix/store/6j6dndzzazb89fkbxnk21mnb54fzr725-python3.13-gradio-client-2.3.0 \
  /nix/store/vf3s0x4y2jdj406qww0ivrwmak230bzd-python3.13-gradio-client-2.3.0-dist \
  /nix/store/izgpnbiixvprxqflnnk8lhk8xv3chly4-python3.13-gradio-pdf-0.0.23 \
  /nix/store/n1niiv7i99dj8pwbb7dybza27ny1v6ga-python3.13-gradio-pdf-0.0.23-dist \
  /nix/store/15nxq7fa7rpcvxl1irv7qvix9l7ivkd4-python3.13-gradio-6.9.0 \
  /nix/store/zsrsa71si315wjv88r6364kybcgv9pbm-python3.13-gradio-6.9.0-dist \
  /nix/store/vh8hwpmsmij7rj927hfwazk14naxj7l2-python3.13-lacuscore-1.21.1 \
  /nix/store/5klhqp6sjnv330ddxpkv8j7zw3q4553y-python3.13-lacuscore-1.21.1-dist \
  /nix/store/iqxlsq8jhiywfvcm9w5ammvknwmj4njx-python3.13-manimgl-1.7.2 \
  /nix/store/znpmipla3m2pyk448xqh3p3cdqxqqbl3-python3.13-manimgl-1.7.2-dist \
  /nix/store/p955h282m9syb4bf22jjs1rwapg07i7c-python3.13-markitdown-0.1.4 \
  /nix/store/1v2qnlcysy0sbfmb4hf2pf0jys5md6r4-python3.13-markitdown-0.1.4-dist \
  /nix/store/wm8hlrchx37d0rajmnb8hp4y5hxqv1s7-mlt-7.38.0 \
  /nix/store/0548zhh9559p1mn582s26xhyvjl8n572-mlt-7.38.0-dev \
  /nix/store/ih0g2ayamsqiwdrh0fgwi00gln5imw83-python3.13-moderngl-window-3.1.1 \
  /nix/store/cjdpmydv31qqinq2ks994xnhrf9ixwmq-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/mpj5p2r6n7ii5x9r0s3jwsvdgfm6bwag-python3.13-pydub-0.25.1 \
  /nix/store/6w8ylgsr6qhfvmk7jzxrbb1kfq74gp5q-python3.13-pydub-0.25.1-dist \
  /nix/store/6drqq0xbd588pfl4xarjl9j5w0klfaxr-python3.13-pyglet-2.1.12 \
  /nix/store/349iddjs77ddjvy543armdkyn1b1sfjs-python3.13-pyglet-2.1.12-dist \
  /nix/store/h144jh1vhw01dydxm57rgnw2s4g1h54s-python3.13-pypasser-0.0.5 \
  /nix/store/h3xhzqcsxsblafxj7vccx1rx84czwfsj-python3.13-pypasser-0.0.5-dist \
  /nix/store/7v6ji3xbjv481rpp6ba9r5r6i39zsbac-python3.13-pyrender-0.1.45 \
  /nix/store/xnj3iiihws11dfddvdi9cjjba2wr8j6s-python3.13-pyrender-0.1.45-dist \
  /nix/store/q5i2mgg5bkkg0k1xxj2sa0lbg5qx6if8-python3.13-pytmx-3.32 \
  /nix/store/dsphxwr79s8r2f41f97nnkpmpfb3j7mg-python3.13-pytmx-3.32-dist \
  /nix/store/zx7h1fndk3l8kls8jby37xrlbnizwyjv-python3.13-smolagents-1.25.0 \
  /nix/store/5vvcj5b503h50hkr1dfgyd2zajd9jnx0-python3.13-smolagents-1.25.0-dist \
  /nix/store/1vs63li5x730zrjigs9l2i2yqjn24h10-python3.13-tami4edgeapi-3.0 \
  /nix/store/c5k7inbcpwsbkiqirxis7jc167zf937m-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/mnp9zj4k0d2k62a075xrr6rhmf34jmhm-python3.13-tensorflow-datasets-4.9.10 \
  /nix/store/x5ki54i2awyph40lwmxgrwrxpl1mb86m-python3.13-tensorflow-datasets-4.9.10-dist \
  /nix/store/23ypi889y804ssfs6yq5h7jl7bfj4kjq-python3.13-txtai-9.9.0 \
  /nix/store/l34armlhbw53j4zmwicgwy39vb1ahimx-python3.13-txtai-9.9.0-dist \
  /nix/store/zq3lwnslgrfxj56wb1154aipd50gvv21-python3.13-vmas-1.5.2 \
  /nix/store/3xxafifd1z2fslsjz654sqad12bfijbr-python3.13-vmas-1.5.2-dist \
  /nix/store/6qky5szlvvxc8981a2vwli3wsqk5wmkd-python3.14-aigpy-2022.7.8.1 \
  /nix/store/km7zw79bxgldwad46crxfk8s8kxpnng9-python3.14-aigpy-2022.7.8.1-dist \
  /nix/store/0009ns1b54bfr2d8ff3qjjhvw8xmr3az-python3.14-auditok-0.1.5 \
  /nix/store/jr7d87p246skhxgc4z9wl8sxdjgsmc8x-python3.14-auditok-0.1.5-dist \
  /nix/store/c3b8fs1xys4a7dkrc0f8vghcjmznn1h5-python3.14-gradio-client-2.3.0 \
  /nix/store/szmr7dlmbssbph8xhm5abl9l4g8h8nxg-python3.14-gradio-client-2.3.0-dist \
  /nix/store/mdpx749a4l16j753bms9xbk3cc0s13rx-python3.14-gradio-pdf-0.0.23 \
  /nix/store/386hkqlbq068bqvkjwrx2r5d1rw5np2y-python3.14-gradio-pdf-0.0.23-dist \
  /nix/store/4vr8aidjcjk7sn66a4q8ldw2nvgsd83w-python3.14-gradio-6.9.0 \
  /nix/store/bc1v5c09waz0j5l12ci9nb1yf8agy860-python3.14-gradio-6.9.0-dist \
  /nix/store/6ncvdb7v79r8afz384v5ci0lrdmis6j5-python3.14-gruut-2.4.0 \
  /nix/store/dq6i2vxj2299jw6vhyrpf72kgqmljppf-python3.14-gruut-2.4.0-dist \
  /nix/store/99bybj1ygkhxqx15aa8cy94qcfbxia83-python3.14-lacuscore-1.21.1 \
  /nix/store/wiwqk5y7j7vsyhflsar1481haccs1gnm-python3.14-lacuscore-1.21.1-dist \
  /nix/store/3fddcsy3gqgnvacrjmbhqhfiqwlb6w59-python3.14-manim-0.20.1 \
  /nix/store/44sk8p38rfw5ixk34vvdpi2zjrnpb3v7-python3.14-manim-0.20.1-dist \
  /nix/store/w7f02i3caj3yfya36hw77hk5b1d7d0ms-python3.14-manimgl-1.7.2 \
  /nix/store/8ra5ny5cw5yxd0hlkx0nyrjf61mlwyl6-python3.14-manimgl-1.7.2-dist \
  /nix/store/khssigaaqb2rjdagsg1qc1k53naj44mn-python3.14-markitdown-0.1.4 \
  /nix/store/wbwwc011vy8hdb8z47ddjwd2w97g1m0q-python3.14-markitdown-0.1.4-dist \
  /nix/store/j0n901p4prd5f2si53r229hmvzxqjazr-mlt-7.38.0 \
  /nix/store/9czfb61hzxsljkp21ka1lzx7x3a7pq3f-mlt-7.38.0-dev \
  /nix/store/h5f41b8rkd80za5q0gfdscib20p99hwj-python3.14-moderngl-window-3.1.1 \
  /nix/store/dqzlnaww6a4a92f7ch06bw0g5bfq6idr-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/zm6p5d98fj0qpgz9c6h0qkgzy4kbyi9l-python3.14-pydub-0.25.1 \
  /nix/store/k85a4xp594cxa129nc8dhv39f5y79z9x-python3.14-pydub-0.25.1-dist \
  /nix/store/ydpyl1vpqhb8bw7pp5nivwsrm3xs3mn1-python3.14-pyglet-2.1.12 \
  /nix/store/5j8d8jzz18b3nmh48c24kifi57h61shg-python3.14-pyglet-2.1.12-dist \
  /nix/store/mg6pkchjf8jrbficqil5lgj29lqr4sk8-python3.14-pypasser-0.0.5 \
  /nix/store/7k7yx8rc90da8s6n8rwxmzhnk7jdmxia-python3.14-pypasser-0.0.5-dist \
  /nix/store/1qqq1v4vlah902k9lwk486zk3250ybs9-python3.14-pyrender-0.1.45 \
  /nix/store/d7y3jplcpfxm5pp5gxnf47zbgiaigkd7-python3.14-pyrender-0.1.45-dist \
  /nix/store/jasr05wv6y7scg0iwl9wzq5nv5rypaqy-python3.14-pytmx-3.32 \
  /nix/store/65vmcxgp1pw0hrjprdn77i3d3qclh28h-python3.14-pytmx-3.32-dist \
  /nix/store/j2y51wl5j7vi6xw5sladwkvlw3h43j7w-python3.14-smolagents-1.25.0 \
  /nix/store/vn8rg9ih708qb56gzk9qv2cxbv2vv60w-python3.14-smolagents-1.25.0-dist \
  /nix/store/69jywqc5yxw0i76cky25ig92m4x3611n-python3.14-tami4edgeapi-3.0 \
  /nix/store/s6ib9zvrm6q2avj81zzqs4iyr6y1s7yn-python3.14-tami4edgeapi-3.0-dist \
  /nix/store/0wd26knn5xiyyska0x887xrpqyjw3gfn-python3.14-txtai-9.9.0 \
  /nix/store/bcx1qq13cq341fr9n73yq0vn3crsg831-python3.14-txtai-9.9.0-dist \
  /nix/store/b7xzzdmhx766mbkqcalcwy7k05p00h6y-python3.13-rembg-2.0.75 \
  /nix/store/rpdhcgpzlka6y8dwcp08qzlsd0mf4p7n-python3.13-rembg-2.0.75-dist \
  /nix/store/q5r3djwppv1cvc6h6pvsvpkkg7z2hiqa-restream-1.4.0 \
  /nix/store/1in97r1clm1h8i0qm7sxfq1sabqmnids-rofi-screenshot-2024-09-27 \
  /nix/store/ag6xg5xrvbypksqzcx9i5mkia0wgkgm8-shotcut-26.2.26 \
  /nix/store/82p36dgqlp2nyr4y7786p6lyffrz3rjz-synfigstudio-1.5.3 \
  /nix/store/0jn060zjcx00s5589wxd25ck9p8rzcrm-szurubooru-server-2.5-unstable-2025-07-19 \
  /nix/store/w4icrxi2k1vlrb7dzsi44i8jq0ifnn8x-szurubooru-server-2.5-unstable-2025-07-19-dist \
  /nix/store/396279xr8xq52dlh1qzfs7xb6hxcidgl-tdarr-node-2.74.01 \
  /nix/store/3mx17gyir7sd0xpf0ky2bqr7akwl6r5v-tdarr-server-2.74.01 \
  /nix/store/f80hbab7ca649cbm1hm4h2as4v74h3v9-tdarr-2.74.01 \
  /nix/store/cf7bl9ckj7b2m89nnq2b41cyy59jr9ws-homeassistant-test-tami4-2026.5.4 \
  /nix/store/wzhnj2dyi6fc2v8qiyr2dz0lfk578rvm-tidal-dl-2022.10.31.1 \
  /nix/store/sgb6m0xc7hw1w0vi2nz6cjbyk38icpgk-tidal-dl-2022.10.31.1-dist \
  /nix/store/m930ynyaaxxahshcrnwy8g6l78ppdxyy-tone-0.2.5 \
  /nix/store/1pf77s0fc7bilvvagi6f40rn1d99kg7v-coqui-tts-0.26.2 \
  /nix/store/2fbg88xfjzj2hyla850hlk4gxd9dz3vm-coqui-tts-0.26.2-dist \
  /nix/store/32iv36rd829v7yqwgimc021cd6q3gyj4-wlr-layout-ui-1.6.16 \
  /nix/store/jz8rrjldli9f79hfsfh94i7i1qzd1mlp-wlr-layout-ui-1.6.16-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518837-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/f886ifslymayk37n5v2d94j5d3mqv5ii-aider-chat-0.86.1 \
  /nix/store/6a0l7xw6gad5znf9w551yclb0i5pd31k-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/4888r8nxycrqax75sy5z5ig0ww7j3gzj-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/lqazx8k7mkq9k9vhx1254bvv1yc76cjc-aider-chat-bedrock-0.86.1 \
  /nix/store/sxqkjjb75c72a3as5zanqs5gk3vmbh10-aider-chat-bedrock-0.86.1-dist \
  /nix/store/wvb1id18gprdkybdjb8j14g4pk5kv860-aider-chat-browser-0.86.1 \
  /nix/store/gmf9ykdaldwpia69hbjj5p8jfh54id28-aider-chat-browser-0.86.1-dist \
  /nix/store/3gc5pjnkp2xbkbxc5kq7yp7flwyrzs9w-aider-chat-help-0.86.1 \
  /nix/store/vs2z55iik9c1r6pzj3vjdsbw6hxrpwk6-aider-chat-help-0.86.1-dist \
  /nix/store/az84a17nipmymcy9hgyjjghlb4d8fn90-aider-chat-playwright-0.86.1 \
  /nix/store/08flqyg05lmh49rvzqf41m4anq5k3n16-aider-chat-playwright-0.86.1-dist \
  /nix/store/ajsikgbjp158rbbf5fikqyichrq86h59-aider-chat-0.86.1-dist \
  /nix/store/xz2y3gczs1rm14cwc2ac6vsf0kngazfk-alpaca-9.2.3 \
  /nix/store/5gry5108zzgfr247xzi62p7533jqs55f-audiobookshelf-2.35.0 \
  /nix/store/5dmfwagnj9g27mzid1pgipxyvd0rz8bi-auto-editor-29.7.0 \
  /nix/store/iinwvaacb3b5wzz7qksjhsz397macx4q-convertx-0.17.0 \
  /nix/store/hbczp4a8gmn2pyaws4ipi2fzqplg5zaj-escrotum-1.0.1-unstable-2020-12-07 \
  /nix/store/mi3cxrvqny4ghhf7n789cmlmq52il1yn-escrotum-1.0.1-unstable-2020-12-07-dist \
  /nix/store/vixn0m285rxvm9pqylws97fc6zz3mbf8-escrotum-1.0.1-unstable-2020-12-07-man \
  /nix/store/hsyfndsxvpa3dfmb2g9fmi31jr91m5x5-ffcast-2.5.1 \
  /nix/store/5dkg1csf9y6i48zp2ldrpj7aak9nx3v3-ffmpeg-full-8.1 \
  /nix/store/1afgjmv4b23c1i5j6h2fl69x1kk64j4f-ffmpeg-full-8.1-bin \
  /nix/store/lam138yq57p1gy6n08j2r7f83brwl2bn-ffmpeg-full-8.1-data \
  /nix/store/r30fzfc5xkvlgmz1yyh326byzapcaawi-ffmpeg-full-8.1-dev \
  /nix/store/n08kb3riprycy8x8hpj444c2243d67ra-ffmpeg-full-8.1-doc \
  /nix/store/6028il1vx5cc6r1cv5rk6k5k105n3khd-ffmpeg-full-8.1-lib \
  /nix/store/8c1avan84l4i5i5f49j0hdwgqp1g9vm1-ffmpeg-full-8.1-man \
  /nix/store/5vb6ckpp99g912gdv6ixgwcdy6fyhsx9-ffmpeg-full-4.4.6 \
  /nix/store/kly9yhc6b4dhqyi5brfrrw0k0hvnlcsz-ffmpeg-full-4.4.6-bin \
  /nix/store/qvyyifwpmchcn6xwlbcnfvxmnmci5d4a-ffmpeg-full-4.4.6-data \
  /nix/store/8z76xq58a1nag0jlamq48cj2jaf6jsr4-ffmpeg-full-4.4.6-dev \
  /nix/store/6al5q1vph4ll0ha5jf1n003jzgagzm0i-ffmpeg-full-4.4.6-lib \
  /nix/store/lhwjdm8d759bcd1gds7kgry5rlswd37w-ffmpeg-full-6.1.4 \
  /nix/store/finrqf1j2gi1p0p44p8szizr3q4pjgjp-ffmpeg-full-6.1.4-bin \
  /nix/store/rc1rqq3lsm2lk22jx35hqqvdl3pgla64-ffmpeg-full-6.1.4-data \
  /nix/store/cg0mmr0wrqjbg92jvj3dvm6jqq3qwms0-ffmpeg-full-6.1.4-dev \
  /nix/store/jfba1l0jiycff8w410cibznq3k2jglv4-ffmpeg-full-6.1.4-doc \
  /nix/store/ml2jygs9x63vxkrnda9gg1faj2rzmj5l-ffmpeg-full-6.1.4-lib \
  /nix/store/szyc37kcdsspafkli8nvw873rxapk7z7-ffmpeg-full-6.1.4-man \
  /nix/store/ppfssl0g5r34gallcpaviji4aajl8n7m-ffmpeg-full-7.1.3 \
  /nix/store/fmbhiv40y4cs9y4ym3zna3cxa5gx5q4x-ffmpeg-full-7.1.3-bin \
  /nix/store/1vnm1dv91r1gam1ch4891xcvyd8vshin-ffmpeg-full-7.1.3-data \
  /nix/store/bi3nkhgfyh8mxwmhj5fsj08mjfgvkrv1-ffmpeg-full-7.1.3-dev \
  /nix/store/dybk9nm98ccd8za7zb7ap35bjkc4m0jp-ffmpeg-full-7.1.3-doc \
  /nix/store/kdsvshd7xx2yvxh9dc86jv7mxq24nhr6-ffmpeg-full-7.1.3-lib \
  /nix/store/9kb0323qsgld65waadgjd74qg8y0wj7x-ffmpeg-full-7.1.3-man \
  /nix/store/y2cgfcpn42qpg98263324r43qffpf2gr-ffsubsync-0.4.31 \
  /nix/store/42x41mls5kxvjzdlkk76n8zqbv17i7z2-ffsubsync-0.4.31-dist \
  /nix/store/rij2z9m2gd9wkw63mwsn3qlwir60mcpz-flowblade-2.24.1 \
  /nix/store/5i93j4yv7d6gwxmwvdar2h2s3wb9hb3g-frei0r-plugins-3.1.3 \
  /nix/store/l7f6bsxwfkjs5q88y522cvh8lp8p6b4p-git-sim-0.3.5 \
  /nix/store/nl8b8wmd9n0bi2cl0jljvn9kbxldaq8c-git-sim-0.3.5-dist \
  /nix/store/7gl5p1wwcyf8iip1y6zqp2vx8r01wid3-python3.13-gruut-2.4.0 \
  /nix/store/igclg02s3ax2bhzxarvss0adm970v3s0-python3.13-gruut-2.4.0-dist \
  /nix/store/jg8h9swxvavfxkjz7j85lr0n4lrbmaqc-handbrake-1.10.2 \
  /nix/store/5nrz4ii32bs8wixvminz11xy44hc1dik-hikounomizu-1.1 \
  /nix/store/p1w24sdl0x9c3g0970b6s4srd16xy9bi-imagination-3.6 \
  /nix/store/w5jxi7iz3ivinw5gl0w6w7qarvmsfwk7-immich-2.7.5 \
  /nix/store/606x59agqnbrz30vs31mmvybfan9m8wi-jellyfin-10.11.8 \
  /nix/store/j9ymp16yg7ip7iswabc62ksqaqkwgppc-jellyfin-ffmpeg-7.1.2-2 \
  /nix/store/8qnvh6n5bmq3rgrfcxz57frm670ranrb-jellyfin-ffmpeg-7.1.2-2-bin \
  /nix/store/cq4yxvbyq4wa4n58ygnc55magvhrzh4h-jellyfin-ffmpeg-7.1.2-2-data \
  /nix/store/dv64wkfa626wdcn9ligd2lxz2jppdvqx-jellyfin-ffmpeg-7.1.2-2-dev \
  /nix/store/km1nvg0k17is9rlaikga7ipi2255jgmx-jellyfin-ffmpeg-7.1.2-2-doc \
  /nix/store/mvlkjz8s6idsggsqp0564s3l06i2w570-jellyfin-ffmpeg-7.1.2-2-lib \
  /nix/store/lmkya04589l1x56k4vaqmfjkjjqqnlaa-jellyfin-ffmpeg-7.1.2-2-man \
  /nix/store/fdbgna3m796pyv6kyqz0yc84vbrs127v-kamoso-26.04.1 \
  /nix/store/3gdn7afa6gfhhwkg18lsflq2xa3jm6fl-kamoso-26.04.1-debug \
  /nix/store/l1a7pkxrcjrzzvqq812mrfb9akklp49l-kamoso-26.04.1-dev \
  /nix/store/vcpfcrfzyq1cf9jp55aanbmflns2g7gz-kamoso-26.04.1-devtools \
  /nix/store/1yhcvpw3dlg44r3fdqm01ssy45g26b1a-kdenlive-26.04.1 \
  /nix/store/mga2846g680cg8570dpnq2rwydw6rg14-kdenlive-26.04.1-debug \
  /nix/store/bkzwnxh3lq1bi79ia8b9h1zvvgra549g-kdenlive-26.04.1-dev \
  /nix/store/6vp3li4lm85466dk40phr9m3yj19synm-kdenlive-26.04.1-devtools \
  /nix/store/znqp8zq9i6msjxzwky676x3yp0xkgb1i-mlt-7.38.0 \
  /nix/store/86wjimfkghlxfb39qwvygnqfd36vdplr-mlt-7.38.0-dev \
  /nix/store/sszgwgi3b2xzvb7sh7nszhh52g9aqc3q-krita-6.0.1 \
  /nix/store/rycp68hjf0zjbb78hwcclpm3jx2wpdg4-krita-plugin-gmic-3.7.4.1 \
  /nix/store/41w9kh12bpgspid9sx40qyg5mwxi7nkk-krita-unwrapped-6.0.1 \
  /nix/store/qaalv2xy9j5dbly5b5k6h88k500d4vzx-lacus-1.14.0 \
  /nix/store/pqxfb167y7airhkgjwy0mjvrpwcyrcra-lacus-1.14.0-dist \
  /nix/store/5sjshglz3pa3db5dhiifgajfg59kglky-mlt-7.38.0 \
  /nix/store/48rig8b3xdrnvj55p4jh2s47igc475bw-mlt-7.38.0-dev \
  /nix/store/kj1ssk7cnjxr9qdd98p3mqk67byjaszw-liquidsoap-2.4.4 \
  /nix/store/crx1sn466idsfgrfv4hg5h3dybylz03k-python3.13-manim-0.20.1 \
  /nix/store/p5s2gad3kkgvy4f1l7w5dx2b1js0firw-python3.13-manim-slides-5.6.0 \
  /nix/store/ylhr11zl6k22clxzanhs3agji1f2g44z-python3.13-manim-slides-5.6.0-dist \
  /nix/store/gm67lyb7dsv1n79j5rjpv5ys3sxp5xaw-python3.13-manim-0.20.1-dist \
  /nix/store/i5bzvdw2c4nkfwgpl4pk4xlcr9470x2w-markitdown-mcp-0.1.5 \
  /nix/store/8v73ck2myjgjyjp7a9ann870pa2jh15b-markitdown-mcp-0.1.5-dist \
  /nix/store/7py54bwms0zzpa8m2mazwp5fp6ih26fn-midivisualizer-7.3 \
  /nix/store/17y27m2jfnn02nh29w5sl6cd448bd5d5-mlt-7.38.0 \
  /nix/store/f0plm2xvcpg2d23bl9w39gv425glbcly-mlt-7.38.0-dev \
  /nix/store/l8ksh2ndxnl0773sid4wfh1d9x18bgnd-autosubsync-mpv-0-unstable-2024-10-29 \
  /nix/store/fvpx98b8ma10174kljavppkdnsji9yv3-newelle-1.3.7 \
  /nix/store/js4lsbfpybhrhwbzgcavak69kng5gpi6-ocaml5.4.1-frei0r-0.1.2 \
  /nix/store/pzjvvydj6j1mmygmya3wxdgscqk1k8w6-open-webui-0.9.5 \
  /nix/store/q5j0salqs8hhs6b3k8xf5q2vyi6sj8l9-open-webui-0.9.5-dist \
  /nix/store/wlaild8h225w27whnpkdqlrm3vwkavg6-peek-1.5.1 \
  /nix/store/az9iz5qkrsjgkmr2f681kw25bvjrv1a6-printrun-2.2.0 \
  /nix/store/kdvi983wx6yij7srrl6r59sfd9rsqhjd-printrun-2.2.0-dist \
  /nix/store/qirrrij1j4wcjvgmvhmnv51c9p6mp7gw-python3.13-aigpy-2022.7.8.1 \
  /nix/store/kawrqg65axnh8q1kgfb93mb6n34xgbm0-python3.13-aigpy-2022.7.8.1-dist \
  /nix/store/y7pk92zgfbsw8hnjzfry4hi81zig9ama-python3.13-auditok-0.1.5 \
  /nix/store/7ja6qcbphci9diqixl4s6pqp489sxrvy-python3.13-auditok-0.1.5-dist \
  /nix/store/d54wn7w4rf4r90haj4fnq2kinfrzlydm-python3.13-gdsfactory-9.39.3 \
  /nix/store/1ybcc6s0mkbhmzmjkbs5w72mdk9gcd9c-python3.13-gdsfactory-9.39.3-dist \
  /nix/store/44441ry1d2z40w2nykldwl2hy0zmz056-python3.13-gradio-6.9.0 \
  /nix/store/2iyifj7rb4rb3lswfq8km40rrx0m87w7-python3.13-gradio-client-2.3.0 \
  /nix/store/k88jygcjnyf74x7b559mfwzhi4l0bcb8-python3.13-gradio-client-2.3.0-dist \
  /nix/store/3jw6g9v87ap0dxc9f3pkn4aar7d31q5k-python3.13-gradio-pdf-0.0.23 \
  /nix/store/wakgmr5a34ql2sllgsskrgpgk7cqa2hv-python3.13-gradio-pdf-0.0.23-dist \
  /nix/store/4hj84h7jmghg6jcn4d34yszq5zsi1567-python3.13-gradio-6.9.0-dist \
  /nix/store/8r0dw1yq3v9pn4hagd3mvm2qfw5gnisy-python3.13-lacuscore-1.21.1 \
  /nix/store/n6456vm4kv89vk3r2gwdb737r52jqh7c-python3.13-lacuscore-1.21.1-dist \
  /nix/store/nndx32g0l4g3a3mp7bwg8vkn37ivzyyj-python3.13-manimgl-1.7.2 \
  /nix/store/4cqinq36i8l2f23fcmnq8r5sqa3qwsw1-python3.13-manimgl-1.7.2-dist \
  /nix/store/symh8df6bdhcbmv0c5mw9zqgxicgyrx7-python3.13-markitdown-0.1.4 \
  /nix/store/6dnzc96fi9117p1c0qd9hlddixyq84j4-python3.13-markitdown-0.1.4-dist \
  /nix/store/r0hqbqz1v5cshbk1v2my4hbhymin9dyw-mlt-7.38.0 \
  /nix/store/zh9c35frfplnn1m2nl2lf8m1gzwvhs42-mlt-7.38.0-dev \
  /nix/store/rx75ina4vxw4xx594w4fbxrv28dj6ria-python3.13-moderngl-window-3.1.1 \
  /nix/store/6b5xpwg9s9jsnkllqzihz2j1v8sdap6l-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/pnh683p8v9l7vaax5z8yz7y7348vcvn8-python3.13-pydub-0.25.1 \
  /nix/store/61kxmxq3p3xz2hazdibc966mvd0v2qfs-python3.13-pydub-0.25.1-dist \
  /nix/store/gbhl7kh8hrywgi4kh5cs4c0hz6q0j8z1-python3.13-pyglet-2.1.12 \
  /nix/store/7vkx1dxdwgchhqxqilssjldqw3bnk8kz-python3.13-pyglet-2.1.12-dist \
  /nix/store/dg46b0jcqm6adksjch1yla45i1k83nq7-python3.13-pypasser-0.0.5 \
  /nix/store/55s5wsgi7byba1smn2b5v669xrxy3pxx-python3.13-pypasser-0.0.5-dist \
  /nix/store/5zr8aix2ip6vf0jdvxi06damkm9l68n6-python3.13-pyrender-0.1.45 \
  /nix/store/akrpihgiar4ay0h08l9ccg3z5smgry6d-python3.13-pyrender-0.1.45-dist \
  /nix/store/sy1k7ii0p012rv8fv134i7pdafc8wj73-python3.13-pytmx-3.32 \
  /nix/store/wl4znw0cms37diqlbcqk11hqqjfwgcs9-python3.13-pytmx-3.32-dist \
  /nix/store/izgfg7j5h8pi6pzjcgy4w1sv2iwqg8vj-python3.13-smolagents-1.25.0 \
  /nix/store/7wc6084pnpyhda90ka507sphr99xanb6-python3.13-smolagents-1.25.0-dist \
  /nix/store/rnsnfn64dg2wdcgsdqybjy5zmw43gq9b-python3.13-tami4edgeapi-3.0 \
  /nix/store/vcgz2d39kabjiajjx6k0v4qlpld11qyq-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/7cv2s7m2bxmswdwjjcj0p6876rs7imd2-python3.13-txtai-9.9.0 \
  /nix/store/b5gv8arf7c1mkh63v8n0vhcvlpqls20w-python3.13-txtai-9.9.0-dist \
  /nix/store/h6yxmh1hslmlx7zckwy8v63mllc21pgi-python3.13-vmas-1.5.2 \
  /nix/store/idxp9j3bfi428wgbjp0xhzxkh9asanwb-python3.13-vmas-1.5.2-dist \
  /nix/store/cwhvz7kyxkmjwww4bj8q1df5vv23j2ab-python3.14-aigpy-2022.7.8.1 \
  /nix/store/l5v7h9470gsqaxb8mrqpm3hzbwnz1jk2-python3.14-aigpy-2022.7.8.1-dist \
  /nix/store/caqzjsv6d53g1n69c6b3g85bhnx2rygx-python3.14-auditok-0.1.5 \
  /nix/store/ljz9fbgpw210h8vin69nlq0skc99rkr3-python3.14-auditok-0.1.5-dist \
  /nix/store/33x9l5wdkpxxmmiy8khj0qya3qi0yfc1-python3.14-gradio-6.9.0 \
  /nix/store/lvf9mqbnsh0amm15s5f3ni98b6q3fn82-python3.14-gradio-client-2.3.0 \
  /nix/store/qb1qz2ihp4l6cj3vrj97j3fsmal5kyin-python3.14-gradio-client-2.3.0-dist \
  /nix/store/mxp8skrv59jbnq25d6jg7x2lhqzr5j1b-python3.14-gradio-pdf-0.0.23 \
  /nix/store/g07zf2hq7ahki2yv4qkj5xwnfbcr29q2-python3.14-gradio-pdf-0.0.23-dist \
  /nix/store/mp06nxpag8g3bvq5gm41kkva8w207lq6-python3.14-gradio-6.9.0-dist \
  /nix/store/ygmja3xjzqrcjilzlvgpd528qnjy9pii-python3.14-gruut-2.4.0 \
  /nix/store/x53cx619inc379gb5hvpvms4p7m072va-python3.14-gruut-2.4.0-dist \
  /nix/store/aqpr338j8k5walf9hc9qsn48yiwhi1z0-python3.14-lacuscore-1.21.1 \
  /nix/store/n9wilc5kz9pgzqjknsjml3mdlxc2wbks-python3.14-lacuscore-1.21.1-dist \
  /nix/store/lm3b0745jpd48ll2cl9fvyxbzrq828ww-python3.14-manim-0.20.1 \
  /nix/store/rs7rz4k4apbh3jwyz5zj21qzpphjfwbl-python3.14-manim-0.20.1-dist \
  /nix/store/a36nal7qgjacfwfc1zb06p3amx1cdv54-python3.14-manimgl-1.7.2 \
  /nix/store/xwh4wrga5bhfdbykm51554n730zhc5pd-python3.14-manimgl-1.7.2-dist \
  /nix/store/pc2q9sgnzqvhz4052mgwbc4qnnw73g6f-python3.14-markitdown-0.1.4 \
  /nix/store/zdwvx87fnggqs7jagg71k2ig3khf3dpc-python3.14-markitdown-0.1.4-dist \
  /nix/store/d5w4g1fmaf8gkhy5jsr6r8i3bkabwwa3-mlt-7.38.0 \
  /nix/store/8rpfxsgn73y0f59v91h5jw1d31q56azy-mlt-7.38.0-dev \
  /nix/store/k5k32vpnigrd93xq0fimqlmfxs3q2gcn-python3.14-moderngl-window-3.1.1 \
  /nix/store/dgcphrbvc6qr859vsj7r57wwhgjx9vni-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/zx9yqc3dy73lj51v9nyz94pdfnrh4x46-python3.14-pydub-0.25.1 \
  /nix/store/4xkrprc5vw8vlf1n345rmfpr4mjpa5z6-python3.14-pydub-0.25.1-dist \
  /nix/store/ggi3w5hwkwlhx73s60q7zbfwigy9dhg7-python3.14-pyglet-2.1.12 \
  /nix/store/l3dc7mnyisa6d2m17kqyp6yjrrzd33ai-python3.14-pyglet-2.1.12-dist \
  /nix/store/iwhsvr9viiaawld74zpgq8fsz464m6sd-python3.14-pypasser-0.0.5 \
  /nix/store/10fs8kjgykkgr1ipahd22bh9p0z4sn16-python3.14-pypasser-0.0.5-dist \
  /nix/store/k4inana2w643m8m6apskf6sf7y80kngk-python3.14-pyrender-0.1.45 \
  /nix/store/xfkzykrp9qf4an1hxm9id3bzff7w8gdy-python3.14-pyrender-0.1.45-dist \
  /nix/store/gwwakphbgdfbg8pvl3wr5c2myrs8l2bf-python3.14-pytmx-3.32 \
  /nix/store/vnxw1sp0jnlvf4lx4rvdcxbhks1yv3j5-python3.14-pytmx-3.32-dist \
  /nix/store/4xjmgp69ykw2fa23w7cbzhqcs8g5r55q-python3.14-smolagents-1.25.0 \
  /nix/store/mnky7ppi9mw7pndmkf2b7flcq8f50qnn-python3.14-smolagents-1.25.0-dist \
  /nix/store/36bggb2vfcci1ynjmizzhb861a6rv1m8-python3.14-tami4edgeapi-3.0 \
  /nix/store/jq8n0cxvnn43b6w4wjd4rqhmlb40icr8-python3.14-tami4edgeapi-3.0-dist \
  /nix/store/cq1pfzpdqh0bf8qcpr0q9dfp8laidyxx-python3.14-txtai-9.9.0 \
  /nix/store/dn61hnb7v1xwngi8v95dg3h0mrp8pkny-python3.14-txtai-9.9.0-dist \
  /nix/store/s91pl1qcf6rgih3gk08086sb4k4c1x9z-python3.13-rembg-2.0.75 \
  /nix/store/874f5fc9q2z2526s2agxfj1r7ykqjmxq-python3.13-rembg-2.0.75-dist \
  /nix/store/d2qgg3b8sm6xjryx3vs76jhih0jz2hfx-restream-1.4.0 \
  /nix/store/f69wdmr3gxjs5af799mz8fgn5c63l969-rofi-screenshot-2024-09-27 \
  /nix/store/5wrf8nz1ifppy259mi9wkbqq1528hd02-shotcut-26.2.26 \
  /nix/store/y6ljvs127pdpbnq7pwbsrkvzfyj0fdmw-synfigstudio-1.5.3 \
  /nix/store/q8973pqc2qyq1nyn1izr61cqbr84zipp-szurubooru-server-2.5-unstable-2025-07-19 \
  /nix/store/l5jwrbj7gdg8j3kmv4qxk7cds7rhlv5s-szurubooru-server-2.5-unstable-2025-07-19-dist \
  /nix/store/7pipchj3gnnpzd0gjdnw6ni6ahp58jjb-tdarr-2.74.01 \
  /nix/store/gyca5ikpab9d9q5zqy93b3fx30zcjb66-tdarr-node-2.74.01 \
  /nix/store/rdj8q80d6yp0dvjq8vahx2pngqlp9xc8-tdarr-server-2.74.01 \
  /nix/store/knk9vd0f448pg24g9cd4fflj3whixanf-homeassistant-test-tami4-2026.5.4 \
  /nix/store/x28235b025qlyixypdbgnhrrcm4m796l-tidal-dl-2022.10.31.1 \
  /nix/store/ksjvnymhzc1ki6k99y616c5d5nz5jlhf-tidal-dl-2022.10.31.1-dist \
  /nix/store/7hlws99pr1kk77q94lb3mz0d16dw8263-tone-0.2.5 \
  /nix/store/g3b91h8pij5jprz670z00nvh021fal5j-wlr-layout-ui-1.6.16 \
  /nix/store/065m3rkk81kvaqn4rg60cw8j9754a04r-wlr-layout-ui-1.6.16-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518837-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7fk4w761z40fj47fki9x91404xk5virq-aider-chat-0.86.1 \
  /nix/store/pka8h53gmm53ciivha7pjbqfn5xdmsgs-aider-chat-bedrock-0.86.1 \
  /nix/store/irwzyz1xb5k8vy8k7pf22kgxmrs86x1i-aider-chat-bedrock-0.86.1-dist \
  /nix/store/sc91917xin06js85aygiqgq4mcd3kslw-aider-chat-browser-0.86.1 \
  /nix/store/vakpj5jmkh7snvla6fwvyl5xc8i79y0w-aider-chat-browser-0.86.1-dist \
  /nix/store/lbmxklqmhawz3xl4xbhvqccg5ylfd6ch-aider-chat-playwright-0.86.1 \
  /nix/store/zjpjy1cb5r6x5nsalxc56sjai65a60h0-aider-chat-playwright-0.86.1-dist \
  /nix/store/xax5z5yp01y552i81z83rmib74pln4vq-aider-chat-0.86.1-dist \
  /nix/store/yrlh55c9n8pc9h88pc7la102w73zvd5h-auto-editor-29.7.0 \
  /nix/store/nmhx3xxxq778zg6csh567mxs1qn4yb6a-ffmpeg-full-4.4.6 \
  /nix/store/p2wxy2cgn8k0iwxcfdv9kcy9b0q8bxb6-ffmpeg-full-4.4.6-bin \
  /nix/store/lh3rjv3nghj6inl3gfx3l9c1g7rz27jh-ffmpeg-full-4.4.6-data \
  /nix/store/h9zf2kfrcgbc6ji6wfq60ki433l7dmjc-ffmpeg-full-4.4.6-dev \
  /nix/store/200mnmx86dnwdf9blycfdz9qhkppzn6y-ffmpeg-full-4.4.6-lib \
  /nix/store/8x48yav0p0bs4jlnlvg76p0vvyvkzgkz-ffmpeg-full-6.1.4 \
  /nix/store/dfld4izahc9004x140mk2brpizm6a9dv-ffmpeg-full-6.1.4-bin \
  /nix/store/gd0nw9g5i7kxswnidy8bbz2mdq9i0wbs-ffmpeg-full-6.1.4-data \
  /nix/store/nmvy8bc6xb00lli013vl55wq3h6ajzv7-ffmpeg-full-6.1.4-dev \
  /nix/store/2f938v8izndmwmmyfxpwhmrn0cavw1ba-ffmpeg-full-6.1.4-doc \
  /nix/store/y1xj0s4zr7m0m5yx2i94fx6b9wgl1xf6-ffmpeg-full-6.1.4-lib \
  /nix/store/p7ghakr3n3dh548lnjv0pafxgzxnsh4y-ffmpeg-full-6.1.4-man \
  /nix/store/94qfsas51g2kwn1m36lbsnj41qvph5iy-ffmpeg-full-7.1.3 \
  /nix/store/994psnlj1qa9zydalddah4z5m8ik8nqm-ffmpeg-full-7.1.3-bin \
  /nix/store/6kzhgzlzwb4a8xrs36lqslda480wf2dr-ffmpeg-full-7.1.3-data \
  /nix/store/6wgh7ncvhcyvsvv3r7vn8hs3ywiwgbpc-ffmpeg-full-7.1.3-dev \
  /nix/store/rfnzv4z10cb996rgx2p4dhbdj09h2dc0-ffmpeg-full-7.1.3-doc \
  /nix/store/w7h7xv969nw9p2p4f1m1n9rzm53x2d69-ffmpeg-full-7.1.3-lib \
  /nix/store/dz85j3llrc5kc9jldjyrz14bw1rq3pzv-ffmpeg-full-7.1.3-man \
  /nix/store/fh6pcyj4vanwmsfmg85qzj0c5cr1rl07-ffmpeg-full-8.1 \
  /nix/store/2ar8iidzch2amviv4xwm5iibyksyg4zr-ffmpeg-full-8.1-bin \
  /nix/store/nfmz44i4ydab5mq0vca5ncz3yzp5i9rb-ffmpeg-full-8.1-data \
  /nix/store/wazhmp4nk02sl49p7g77mg82hlv1k800-ffmpeg-full-8.1-dev \
  /nix/store/3ig2p709lhwd5n2lxw2n08ffz16akghd-ffmpeg-full-8.1-doc \
  /nix/store/gfdjw4y0725k4zqf4xgd4mf1pj2z5ikd-ffmpeg-full-8.1-lib \
  /nix/store/bhan0wqvm1gdgkwljrvl65i84p5f9bb1-ffmpeg-full-8.1-man \
  /nix/store/3gp8qb856nc1889qy5lyfal2wm8i67l1-ffsubsync-0.4.31 \
  /nix/store/p7ncl8blsb61x3yr2ghva6714wnsaj5w-ffsubsync-0.4.31-dist \
  /nix/store/bnk0wr9wpj2s4ppc65garj16llyl31k6-frei0r-plugins-3.1.3 \
  /nix/store/80976ll6xd377nywp98zrslqkwc67q6g-python3.13-gruut-2.4.0 \
  /nix/store/yipkb0b3p9gl58rg3pr966pqp98i08xs-python3.13-gruut-2.4.0-dist \
  /nix/store/vkvp9nnmnd3sl3gsaksc4fafv50iv6g3-jellyfin-10.11.8 \
  /nix/store/0nccpiw7rz4549i2h8h51ixranyh1fih-jellyfin-ffmpeg-7.1.2-2 \
  /nix/store/v6p4nxm7sryf8sg7bz23gc1p2191gn9q-jellyfin-ffmpeg-7.1.2-2-bin \
  /nix/store/5gar0wfng6alc9kprlk4yjx4dvllic2b-jellyfin-ffmpeg-7.1.2-2-data \
  /nix/store/x26f5fcx3w6ff6d930r2mmzxq6lh5ppq-jellyfin-ffmpeg-7.1.2-2-dev \
  /nix/store/8wlzih1wnhaklvf5gx7zkj9v54v7a9d0-jellyfin-ffmpeg-7.1.2-2-doc \
  /nix/store/h7nf2nh4mvpplhi9xwhzk71qjms0ww5b-jellyfin-ffmpeg-7.1.2-2-lib \
  /nix/store/f24rpgmanhyh9s88cybczhfk5asxkwav-jellyfin-ffmpeg-7.1.2-2-man \
  /nix/store/ragrr2qmx9vzgm8p3lsikslvk29x9lr7-lacus-1.14.0 \
  /nix/store/716kwc38qikqwwq157d0rw271p0g3hfy-lacus-1.14.0-dist \
  /nix/store/g2pnb5012yccy8w6axzwrj740j3lndsx-python3.13-manim-0.20.1 \
  /nix/store/wprmi93zxd8c6sjkqqmghlmklmfqs0hs-python3.13-manim-0.20.1-dist \
  /nix/store/ksdg7r43s0kcxc0k5ccygp99071yzrmq-markitdown-mcp-0.1.5 \
  /nix/store/8h0ga0mrzmymcasrh9v0cysdgvd1x2ns-markitdown-mcp-0.1.5-dist \
  /nix/store/rhhwii178g36pgnf18f8bm0442q99bjx-autosubsync-mpv-0-unstable-2024-10-29 \
  /nix/store/dgzv4x27i6lk0r5mj84f6f0l4rcagcg2-ocaml5.4.1-frei0r-0.1.2 \
  /nix/store/kw1sifsh02nxk8cw23ai8qj3wbfqcv2g-printrun-2.2.0 \
  /nix/store/5y9iibfk7ddd1qrm3x1b2n2am2sig80s-printrun-2.2.0-dist \
  /nix/store/6wh4c1c33vbam68cyzh4mfwsb6zr1mwg-python3.13-aigpy-2022.7.8.1 \
  /nix/store/xdrag7sz22k9ay1fh917zm6iwm3rr4b8-python3.13-aigpy-2022.7.8.1-dist \
  /nix/store/3d82bba4knzhhz83jc9gpv8n79klhix2-python3.13-auditok-0.1.5 \
  /nix/store/abrpp01lqkzz19krbck6xk5wgqz23kpf-python3.13-auditok-0.1.5-dist \
  /nix/store/hrj1wyky09qvm2ydhy9sia02hy5pdfwm-python3.13-gdsfactory-9.39.3 \
  /nix/store/xrkxk1vgzsw7x184cxag52nvyilz1sfq-python3.13-gdsfactory-9.39.3-dist \
  /nix/store/1yzgqfs028v3s5n15bh4wsxpvnclpi78-python3.13-lacuscore-1.21.1 \
  /nix/store/rjgwk7hhsc2infpp44yqg81mcliv6kng-python3.13-lacuscore-1.21.1-dist \
  /nix/store/97x77hn72vdaxxy6ps4n3rfwn1bz4xd5-python3.13-manimgl-1.7.2 \
  /nix/store/r70xg1firkklx8zx6k9wympd9jp8r3s6-python3.13-manimgl-1.7.2-dist \
  /nix/store/cxw8vg1qgndsv2k2a4zgmanq7fialz7p-python3.13-markitdown-0.1.4 \
  /nix/store/6bmypbj320as2diw28lri6bnkjbwgmxi-python3.13-markitdown-0.1.4-dist \
  /nix/store/66873ygpyg43nlfr135mjf3c0pnzz0yx-python3.13-moderngl-window-3.1.1 \
  /nix/store/8qsrrwvyz6vgr5w07lb7shir568h769w-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/2q0a9w0pjyjn2xk8jgfmkfcdqqc57pb5-python3.13-pydub-0.25.1 \
  /nix/store/5wf162z40pj53vdfcif1qkyi34c2hy9a-python3.13-pydub-0.25.1-dist \
  /nix/store/mxq4620rfqwwl40fs5w2xmgi9dhi4518-python3.13-pyglet-2.1.12 \
  /nix/store/mpjsrkzn0r1z4ihixf3y6dsi0gqg3n3m-python3.13-pyglet-2.1.12-dist \
  /nix/store/rfl9xwxi1qm9l50kir0q7gwdklxgy5lc-python3.13-pypasser-0.0.5 \
  /nix/store/jsdg8mjkk2fnlqvbd5md8nhdb5n6k5ma-python3.13-pypasser-0.0.5-dist \
  /nix/store/1knj4x5b8jjr3la1dilyy94lns2sj593-python3.13-pytmx-3.32 \
  /nix/store/2vd5blhz020mcdq76s2lrm3d565w6w2g-python3.13-pytmx-3.32-dist \
  /nix/store/cdlm49686ajc2kb13c688hiv07537zb4-python3.13-tami4edgeapi-3.0 \
  /nix/store/spjy0j46g7q93v9qcx0zpq75k6llbcm7-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/c5zd1bzdmbr0asaalza4622ma82p0p7s-python3.14-aigpy-2022.7.8.1 \
  /nix/store/src1200ik9fzyzzwp3pija9hcd93abg8-python3.14-aigpy-2022.7.8.1-dist \
  /nix/store/4qq20i20i82dd6ih496x5f8lbbzgrcml-python3.14-auditok-0.1.5 \
  /nix/store/sfq7pk65nz80wwl3gzd8yv7qpbm34y2k-python3.14-auditok-0.1.5-dist \
  /nix/store/qz47m6g2za6n0dzd0w9lg1ax5i6xdi00-python3.14-gruut-2.4.0 \
  /nix/store/g3lr9lsfx6733p1hg4axgyyp4j3y0fsw-python3.14-gruut-2.4.0-dist \
  /nix/store/6mc0hsihspyax8d43r24xg2j8h3vdgwg-python3.14-lacuscore-1.21.1 \
  /nix/store/f4ar6y1hnj8yk16j8i92ir6cwpdihx4l-python3.14-lacuscore-1.21.1-dist \
  /nix/store/i80kyjz12ya9bdm4ypwch4kha4vsm11s-python3.14-manim-0.20.1 \
  /nix/store/5wrwvidqpjnsvg2q5f470qcqhdr2w2x5-python3.14-manim-0.20.1-dist \
  /nix/store/xbfblq2iwyfi7hs0bm5lc1s35svc9ybd-python3.14-manimgl-1.7.2 \
  /nix/store/2zif0q8xq8npxg5x3sn43k8il7jrl76v-python3.14-manimgl-1.7.2-dist \
  /nix/store/rr6s4xmccxpvvppafnijb142cpjg4x16-python3.14-markitdown-0.1.4 \
  /nix/store/3v1jdmhb8bdi0k48plfjy04rcaiyqczh-python3.14-markitdown-0.1.4-dist \
  /nix/store/whqjszn9d2ijcj6li4bqpwh0l26gvn0c-python3.14-moderngl-window-3.1.1 \
  /nix/store/6n4pwm0y02zdys4n2w3d1di8fvgjh7nn-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/vqn5l5jbwzdbbrx5i6477kbw1nfbqm9g-python3.14-pydub-0.25.1 \
  /nix/store/mz4sih4w8day7jgwldgdqfdmk20yhri8-python3.14-pydub-0.25.1-dist \
  /nix/store/62mj3b8j531k0ajjqy2b6q8gggd77r1r-python3.14-pyglet-2.1.12 \
  /nix/store/a76b2lfplrsxgj2nyvy5vc2wgxp4hhw7-python3.14-pyglet-2.1.12-dist \
  /nix/store/mrnp6n0jj1jnh23bgqjf8fzajrv7611b-python3.14-pypasser-0.0.5 \
  /nix/store/3clr63bbdgn2vphablmb5cwbiq5i1yys-python3.14-pypasser-0.0.5-dist \
  /nix/store/2drvadwqhhwlzjz4hxmxr2vsfiidjpwk-python3.14-pytmx-3.32 \
  /nix/store/x20qg6yxk5zxdwxnx3vrlhvzssxl3yjr-python3.14-pytmx-3.32-dist \
  /nix/store/2g0z5jp7i3i1afxyrgjmv35p4y75i5yg-python3.14-tami4edgeapi-3.0 \
  /nix/store/5d954irmcdkvjvm6zg08yrx8cjxaykhh-python3.14-tami4edgeapi-3.0-dist \
  /nix/store/33fkrip4j7x5z39zp51phy4w3w9qvhs5-restream-1.4.0 \
  /nix/store/xk1h3aw9yidywd72mnpzkikgg5qkp7vx-szurubooru-server-2.5-unstable-2025-07-19 \
  /nix/store/ak5ninjgirnh8rdzvf4r4nvszhb1n2ql-szurubooru-server-2.5-unstable-2025-07-19-dist \
  /nix/store/7i3ij24gpjinvfzhjl698hlx7c35sjk8-tidal-dl-2022.10.31.1 \
  /nix/store/69lap3hcyj81pidx8nhd0z6jhhyfk804-tidal-dl-2022.10.31.1-dist \
  /nix/store/ksqq07arxyqmy7113lhzaph62ayyqr37-tone-0.2.5 \
  /nix/store/5yx3v91vs7i9gaaqbgc7zmargn19c6c4-coqui-tts-0.26.2 \
  /nix/store/arzsp0s0wzk0qlhlc3v4d58vjyzgm949-coqui-tts-0.26.2-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- olive-editor

  :white_check_mark: 206 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- audiobookshelf
- auto-editor
- convertx
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg-full.bin (ffmpeg_8-full.bin)
- ffmpeg-full.data (ffmpeg_8-full.data)
- ffmpeg-full.dev (ffmpeg_8-full.dev)
- ffmpeg-full.doc (ffmpeg_8-full.doc)
- ffmpeg-full.lib (ffmpeg_8-full.lib)
- ffmpeg-full.man (ffmpeg_8-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.lib
- ffmpeg_6-full
- ffmpeg_6-full.bin
- ffmpeg_6-full.data
- ffmpeg_6-full.dev
- ffmpeg_6-full.doc
- ffmpeg_6-full.lib
- ffmpeg_6-full.man
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffsubsync
- ffsubsync.dist
- flowblade
- frei0r
- git-sim
- git-sim.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- handbrake
- hikounomizu
- imagination
- immich
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- kdePackages.kamoso
- kdePackages.kamoso.debug
- kdePackages.kamoso.dev
- kdePackages.kamoso.devtools
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- krita
- krita-plugin-gmic
- krita-unwrapped
- lacus
- lacus.dist
- libsForQt5.mlt
- libsForQt5.mlt.dev
- liquidsoap
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- markitdown-mcp
- markitdown-mcp.dist
- midivisualizer
- mlt
- mlt.dev
- mpvScripts.autosubsync-mpv
- newelle
- ocamlPackages.frei0r (ocamlPackages_latest.frei0r)
- open-webui
- open-webui.dist
- peek
- printrun
- printrun.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mlt
- python313Packages.mlt.dev
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python314Packages.aigpy
- python314Packages.aigpy.dist
- python314Packages.auditok
- python314Packages.auditok.dist
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.gradio.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.manim
- python314Packages.manim.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.mlt
- python314Packages.mlt.dev
- python314Packages.moderngl-window
- python314Packages.moderngl-window.dist
- python314Packages.pydub
- python314Packages.pydub.dist
- python314Packages.pyglet
- python314Packages.pyglet.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- rembg
- rembg.dist
- restream
- rofi-screenshot
- shotcut
- synfigstudio
- szurubooru.server
- szurubooru.server.dist
- tdarr
- tdarr-node
- tdarr-server
- tests.home-assistant-components.tami4
- tidal-dl
- tidal-dl.dist
- tone
- tts
- tts.dist
- wlr-layout-ui
- wlr-layout-ui.dist

---

Error logs: `x86_64-linux`

olive-editor
<pre>/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qstring.h:379:47: error: no type named &#x27;type&#x27; in &#x27;struct std::enable_if&lt;false, bool&gt;&#x27;
  379 |     template &lt;typename T, if_string_like&lt;T&gt; = true&gt;
      |                                               ^~~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qstring.h:400:5: note: candidate 4: &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const&#x27;
  400 |     arg(Args &amp;&amp;...args) const
      |     ^~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qstring.h:400:5: note: template argument deduction/substitution failed:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qstring.h: In substitution of &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const [with Args = {olive::core::PixelFormat&amp;, int, int}]&#x27;:
/build/source/app/render/videoparams.cpp:229:74:   required from here
  229 |   return QCoreApplication::translate(&quot;VideoParams&quot;, &quot;Unknown (0x%1)&quot;).arg(format, 0, 16);
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qstring.h:400:5: error: no type named &#x27;type&#x27; in &#x27;struct std::enable_if&lt;false, QString&gt;&#x27;
  400 |     arg(Args &amp;&amp;...args) const
      |     ^~~
[ 66%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/export/export.cpp.o
[ 67%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/precache/precachetask.cpp.o
make[2]: *** [app/CMakeFiles/libolive-editor.dir/build.make:4399: app/CMakeFiles/libolive-editor.dir/render/videoparams.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:4762: app/CMakeFiles/libolive-editor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- olive-editor

  :white_check_mark: 198 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- audiobookshelf
- auto-editor
- convertx
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg-full.bin (ffmpeg_8-full.bin)
- ffmpeg-full.data (ffmpeg_8-full.data)
- ffmpeg-full.dev (ffmpeg_8-full.dev)
- ffmpeg-full.doc (ffmpeg_8-full.doc)
- ffmpeg-full.lib (ffmpeg_8-full.lib)
- ffmpeg-full.man (ffmpeg_8-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.lib
- ffmpeg_6-full
- ffmpeg_6-full.bin
- ffmpeg_6-full.data
- ffmpeg_6-full.dev
- ffmpeg_6-full.doc
- ffmpeg_6-full.lib
- ffmpeg_6-full.man
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffsubsync
- ffsubsync.dist
- flowblade
- frei0r
- git-sim
- git-sim.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- handbrake
- hikounomizu
- imagination
- immich
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- kdePackages.kamoso
- kdePackages.kamoso.debug
- kdePackages.kamoso.dev
- kdePackages.kamoso.devtools
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- krita
- krita-plugin-gmic
- krita-unwrapped
- lacus
- lacus.dist
- libsForQt5.mlt
- libsForQt5.mlt.dev
- liquidsoap
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- markitdown-mcp
- markitdown-mcp.dist
- midivisualizer
- mlt
- mlt.dev
- mpvScripts.autosubsync-mpv
- newelle
- ocamlPackages.frei0r (ocamlPackages_latest.frei0r)
- open-webui
- open-webui.dist
- peek
- printrun
- printrun.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mlt
- python313Packages.mlt.dev
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python314Packages.aigpy
- python314Packages.aigpy.dist
- python314Packages.auditok
- python314Packages.auditok.dist
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.gradio.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.manim
- python314Packages.manim.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.mlt
- python314Packages.mlt.dev
- python314Packages.moderngl-window
- python314Packages.moderngl-window.dist
- python314Packages.pydub
- python314Packages.pydub.dist
- python314Packages.pyglet
- python314Packages.pyglet.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- rembg
- rembg.dist
- restream
- rofi-screenshot
- shotcut
- synfigstudio
- szurubooru.server
- szurubooru.server.dist
- tdarr
- tdarr-node
- tdarr-server
- tests.home-assistant-components.tami4
- tidal-dl
- tidal-dl.dist
- tone
- wlr-layout-ui
- wlr-layout-ui.dist

---

Error logs: `aarch64-linux`

olive-editor
<pre>/nix/store/0nzzvlmcdlm8dnhq7simsv0xq2lr521k-qtbase-6.11.0/include/QtCore/qstring.h:379:47: error: no type named &#x27;type&#x27; in &#x27;struct std::enable_if&lt;false, bool&gt;&#x27;
  379 |     template &lt;typename T, if_string_like&lt;T&gt; = true&gt;
      |                                               ^~~~
/nix/store/0nzzvlmcdlm8dnhq7simsv0xq2lr521k-qtbase-6.11.0/include/QtCore/qstring.h:400:5: note: candidate 4: &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const&#x27;
  400 |     arg(Args &amp;&amp;...args) const
      |     ^~~
/nix/store/0nzzvlmcdlm8dnhq7simsv0xq2lr521k-qtbase-6.11.0/include/QtCore/qstring.h:400:5: note: template argument deduction/substitution failed:
/nix/store/0nzzvlmcdlm8dnhq7simsv0xq2lr521k-qtbase-6.11.0/include/QtCore/qstring.h: In substitution of &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const [with Args = {olive::core::PixelFormat&amp;, int, int}]&#x27;:
/build/source/app/render/videoparams.cpp:229:74:   required from here
  229 |   return QCoreApplication::translate(&quot;VideoParams&quot;, &quot;Unknown (0x%1)&quot;).arg(format, 0, 16);
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/nix/store/0nzzvlmcdlm8dnhq7simsv0xq2lr521k-qtbase-6.11.0/include/QtCore/qstring.h:400:5: error: no type named &#x27;type&#x27; in &#x27;struct std::enable_if&lt;false, QString&gt;&#x27;
  400 |     arg(Args &amp;&amp;...args) const
      |     ^~~
[ 66%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/export/export.cpp.o
[ 67%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/precache/precachetask.cpp.o
make[2]: *** [app/CMakeFiles/libolive-editor.dir/build.make:4399: app/CMakeFiles/libolive-editor.dir/render/videoparams.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:4762: app/CMakeFiles/libolive-editor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 34 packages failed to build:

- git-sim
- git-sim.dist
- hikounomizu
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- libsForQt5.mlt
- libsForQt5.mlt.dev
- manim-slides
- manim-slides.dist
- mlt
- mlt.dev
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.mlt
- python313Packages.mlt.dev
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.gradio.dist
- python314Packages.mlt
- python314Packages.mlt.dev
- python314Packages.smolagents
- python314Packages.smolagents.dist
- rembg
- rembg.dist
- synfigstudio

  :white_check_mark: 116 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- auto-editor
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg-full.bin (ffmpeg_8-full.bin)
- ffmpeg-full.data (ffmpeg_8-full.data)
- ffmpeg-full.dev (ffmpeg_8-full.dev)
- ffmpeg-full.doc (ffmpeg_8-full.doc)
- ffmpeg-full.lib (ffmpeg_8-full.lib)
- ffmpeg-full.man (ffmpeg_8-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.lib
- ffmpeg_6-full
- ffmpeg_6-full.bin
- ffmpeg_6-full.data
- ffmpeg_6-full.dev
- ffmpeg_6-full.doc
- ffmpeg_6-full.lib
- ffmpeg_6-full.man
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffsubsync
- ffsubsync.dist
- frei0r
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- lacus
- lacus.dist
- manim (python313Packages.manim)
- manim.dist (python313Packages.manim.dist)
- markitdown-mcp
- markitdown-mcp.dist
- mpvScripts.autosubsync-mpv
- ocamlPackages.frei0r (ocamlPackages_latest.frei0r)
- printrun
- printrun.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python314Packages.aigpy
- python314Packages.aigpy.dist
- python314Packages.auditok
- python314Packages.auditok.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.manim
- python314Packages.manim.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.moderngl-window
- python314Packages.moderngl-window.dist
- python314Packages.pydub
- python314Packages.pydub.dist
- python314Packages.pyglet
- python314Packages.pyglet.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- restream
- szurubooru.server
- szurubooru.server.dist
- tidal-dl
- tidal-dl.dist
- tone
- tts
- tts.dist

---

Error logs: `aarch64-darwin`

kdePackages.mlt
<pre>[ 56%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/shapes/polystar.cpp.o
[ 56%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/shapes/text.cpp.o
[ 56%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/composable/group.cpp.o
[ 56%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/composable/layer.cpp.o
[ 56%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/composable/image.cpp.o
[ 57%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/composable/precomp_layer.cpp.o
[ 57%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/composable/composable.cpp.o
[ 57%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/modifiers/repeater.cpp.o
[ 57%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/modifiers/trim.cpp.o
[ 58%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/modifiers/inflate_deflate.cpp.o
[ 58%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/modifiers/path_modifier.cpp.o
[ 58%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/modifiers/round_corners.cpp.o
[ 58%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/modifiers/offset_path.cpp.o
[ 58%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/model/shapes/modifiers/zig_zag.cpp.o
[ 59%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/renderer/renderer.cpp.o
[ 59%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/settings/settings_group.cpp.o
[ 59%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/utils/data_paths.cpp.o
[ 59%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/CMakeFiles/GlaxnimateCoreBase.dir/glaxnimate/module/module.cpp.o
[ 59%] Built target GlaxnimateCoreBase
make: *** [Makefile:136: all] Error 2</pre>

libsForQt5.mlt
<pre>   25 | #  define MLT_DEPRECATED __attribute__ ((__deprecated__))
      |                                          ^
/nix/build/nix-31099-2802184952/source/src/modules/gdk/producer_pixbuf.c:738:16: warning: &#x27;mlt_image_format_size&#x27; is deprecated [-Wdeprecated-declarations]
  738 |                mlt_image_format_size(self-&gt;format, self-&gt;width, self-&gt;height, NULL));
      |                ^
/nix/build/nix-31099-2802184952/source/src/framework/../framework/mlt_image.h:79:1: note: &#x27;mlt_image_format_size&#x27; has been explicitly marked deprecated here
   79 | MLT_DEPRECATED_EXPORT int mlt_image_format_size(mlt_image_format format,
      | ^
/nix/build/nix-31099-2802184952/source/build/src/framework/mlt_export.h:29:44: note: expanded from macro &#x27;MLT_DEPRECATED_EXPORT&#x27;
   29 | #  define MLT_DEPRECATED_EXPORT MLT_EXPORT MLT_DEPRECATED
      |                                            ^
/nix/build/nix-31099-2802184952/source/build/src/framework/mlt_export.h:25:42: note: expanded from macro &#x27;MLT_DEPRECATED&#x27;
   25 | #  define MLT_DEPRECATED __attribute__ ((__deprecated__))
      |                                          ^
7 warnings generated.
[ 50%] Linking C shared module ../../../out/lib/mlt/libmltgdk.so
[ 51%] Linking C shared module ../../../out/lib/mlt/libmltcore.so
[ 51%] Built target mltgdk
[ 51%] Built target mltcore
make: *** [Makefile:136: all] Error 2</pre>

mlt
<pre>      |                                            ^
/nix/build/nix-31099-2802184956/source/build/src/framework/mlt_export.h:25:42: note: expanded from macro &#x27;MLT_DEPRECATED&#x27;
   25 | #  define MLT_DEPRECATED __attribute__ ((__deprecated__))
      |                                          ^
/nix/build/nix-31099-2802184956/source/src/modules/gdk/producer_pixbuf.c:738:16: warning: &#x27;mlt_image_format_size&#x27; is deprecated [-Wdeprecated-declarations]
  738 |                mlt_image_format_size(self-&gt;format, self-&gt;width, self-&gt;height, NULL));
      |                ^
/nix/build/nix-31099-2802184956/source/src/framework/../framework/mlt_image.h:79:1: note: &#x27;mlt_image_format_size&#x27; has been explicitly marked deprecated here
   79 | MLT_DEPRECATED_EXPORT int mlt_image_format_size(mlt_image_format format,
      | ^
/nix/build/nix-31099-2802184956/source/build/src/framework/mlt_export.h:29:44: note: expanded from macro &#x27;MLT_DEPRECATED_EXPORT&#x27;
   29 | #  define MLT_DEPRECATED_EXPORT MLT_EXPORT MLT_DEPRECATED
      |                                            ^
/nix/build/nix-31099-2802184956/source/build/src/framework/mlt_export.h:25:42: note: expanded from macro &#x27;MLT_DEPRECATED&#x27;
   25 | #  define MLT_DEPRECATED __attribute__ ((__deprecated__))
      |                                          ^
7 warnings generated.
[ 51%] Linking C shared module ../../../out/lib/mlt/libmltgdk.so
[ 51%] Built target mltgdk
make: *** [Makefile:136: all] Error 2</pre>

python313Packages.mlt
<pre>/nix/build/nix-31099-2802184955/source/src/modules/gdk/producer_pixbuf.c:738:16: warning: &#x27;mlt_image_format_size&#x27; is deprecated [-Wdeprecated-declarations]
  738 |                mlt_image_format_size(self-&gt;format, self-&gt;width, self-&gt;height, NULL));
      |                ^
/nix/build/nix-31099-2802184955/source/src/framework/../framework/mlt_image.h:79:1: note: &#x27;mlt_image_format_size&#x27; has been explicitly marked deprecated here
   79 | MLT_DEPRECATED_EXPORT int mlt_image_format_size(mlt_image_format format,
      | ^
/nix/build/nix-31099-2802184955/source/build/src/framework/mlt_export.h:29:44: note: expanded from macro &#x27;MLT_DEPRECATED_EXPORT&#x27;
   29 | #  define MLT_DEPRECATED_EXPORT MLT_EXPORT MLT_DEPRECATED
      |                                            ^
/nix/build/nix-31099-2802184955/source/build/src/framework/mlt_export.h:25:42: note: expanded from macro &#x27;MLT_DEPRECATED&#x27;
   25 | #  define MLT_DEPRECATED __attribute__ ((__deprecated__))
      |                                          ^
[ 50%] Building C object src/modules/core/CMakeFiles/mltcore.dir/transition_matte.c.o
7 warnings generated.
[ 50%] Linking C shared module ../../../out/lib/mlt/libmltgdk.so
[ 50%] Built target mltgdk
[ 51%] Building C object src/modules/core/CMakeFiles/mltcore.dir/transition_mix.c.o
[ 51%] Linking C shared module ../../../out/lib/mlt/libmltcore.so
[ 51%] Built target mltcore
make: *** [Makefile:136: all] Error 2</pre>

python314Packages.mlt
<pre>   25 | #  define MLT_DEPRECATED __attribute__ ((__deprecated__))
      |                                          ^
/nix/build/nix-31099-2802184953/source/src/modules/gdk/producer_pixbuf.c:738:16: warning: &#x27;mlt_image_format_size&#x27; is deprecated [-Wdeprecated-declarations]
  738 |                mlt_image_format_size(self-&gt;format, self-&gt;width, self-&gt;height, NULL));
      |                ^
/nix/build/nix-31099-2802184953/source/src/framework/../framework/mlt_image.h:79:1: note: &#x27;mlt_image_format_size&#x27; has been explicitly marked deprecated here
   79 | MLT_DEPRECATED_EXPORT int mlt_image_format_size(mlt_image_format format,
      | ^
/nix/build/nix-31099-2802184953/source/build/src/framework/mlt_export.h:29:44: note: expanded from macro &#x27;MLT_DEPRECATED_EXPORT&#x27;
   29 | #  define MLT_DEPRECATED_EXPORT MLT_EXPORT MLT_DEPRECATED
      |                                            ^
/nix/build/nix-31099-2802184953/source/build/src/framework/mlt_export.h:25:42: note: expanded from macro &#x27;MLT_DEPRECATED&#x27;
   25 | #  define MLT_DEPRECATED __attribute__ ((__deprecated__))
      |                                          ^
[ 51%] Linking C shared module ../../../out/lib/mlt/libmltcore.so
7 warnings generated.
[ 51%] Built target mltcore
[ 51%] Linking C shared module ../../../out/lib/mlt/libmltgdk.so
[ 51%] Built target mltgdk
make: *** [Makefile:136: all] Error 2</pre>
