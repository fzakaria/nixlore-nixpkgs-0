From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m17n_lib: 1.8.6 -> 1.8.7
Date: Tue, 20 Oct 2026 15:15:22 +0000
Message-ID: <573610.c6294252311@nixpkgs.nixlore.dev>
In-Reply-To: <573610@nixpkgs.nixlore.dev>
References: <573610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573610#issuecomment-6294252311
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573610`
Commit: [`8b149def46817842e0e8555af6074a44be09681a`](https://github.com/NixOS/nixpkgs/commit/8b149def46817842e0e8555af6074a44be09681a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b149def46817842e0e8555af6074a44be09681a..pull/573610/head))
Merge: [`902ec11b754efdfa1cf96fa22f952f8e31b4075f`](https://github.com/NixOS/nixpkgs/commit/902ec11b754efdfa1cf96fa22f952f8e31b4075f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39418073278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lidwsi1vzjlbkdxrvqczvff9l3dfxyzx-notmuch-0.40-bindingconfig \
  /nix/store/bsdsl010qaciaxxbj8x2x2mivvjshwja-notmuch-mailmover-0.8.0 \
  /nix/store/l1rbalngf57lpiymxdhj5w2fp6z7xh19-ocaml5.5.1-lambdapi-3.0.0 \
  /nix/store/bfj1bz2sdfl2c4lhgha2dak472vq7zk6-mu-1.14.4 \
  /nix/store/2vgh8r0i24vg05w8r56ayqqqd6skz2sr-frama-c-gui-33.0 \
  /nix/store/alzkfxvfh2bj0aggviq660gaixnq8nb1-python3.13-notmuch2-0.40-dist \
  /nix/store/f8l1ay0xh9rn7jymxpgszs15sdx9a2l2-uim-1.9.6 \
  /nix/store/wajai3207kc1n2l90m0mxchd67q2i7cw-ocaml5.5.1-frama-c-33.0 \
  /nix/store/6d2h8wx1kj600w134234y272mcif1cyh-notifymuch-0.1 \
  /nix/store/5dkhssalw0n0cyyf5mxbvd6mcak5zk8b-ibus-typing-booster-2.30.11 \
  /nix/store/7p12gsqj47bk27v99xmh4l65gjgsiw3f-fcitx5-m17n-5.1.8 \
  /nix/store/1zk192r6ja19h4h16a1psp2g7nzvhydy-trexio-hs-0.2.0 \
  /nix/store/by0b2pf8lfr5qlzws1fr1h064rd4fn26-trexio-2.6.1-dev \
  /nix/store/s3y23sngc3mn2pzp1r6km9j2vq59s1qh-emacs-lsp-booster-0.2.1 \
  /nix/store/ar0w56v0z1hld3lflm2k5nf2ypcbw9wa-python3.14-notmuch-0.40-dist \
  /nix/store/4nrc96bv433dly87gcvlarsi2233vpjb-mlterm-3.9.4 \
  /nix/store/agrabib0zcwgpj4rc0ap718l5mv8ykrl-python3.13-notmuch-0.40-dist \
  /nix/store/3dmjc3v1zf8v4zk6fjdcn2hn8sxs1ira-agdaWithPackages-2.8.0 \
  /nix/store/yyigvsjl2xhj4kjib51mw7g6gm83pb66-notifymuch-0.1-dist \
  /nix/store/hjacznzhiv1biks03g8fwyzf9vqqciqn-emacs-31.1 \
  /nix/store/gf9wqxixx6m2dhhxr4x20myh188nyfkx-cflow-1.8 \
  /nix/store/yjk8xbps7kgm1br9h5k5dbibf0s9x7y3-agda-categories-0.3.0 \
  /nix/store/3fa30i6ad9fdxwi6hskrdigyhlv192fr-python3.14-notmuch2-0.40 \
  /nix/store/cjfpgvc25gdq1yx5gxbz6dcyhy1wv49q-easycrypt-2026.10 \
  /nix/store/83i1zz270kh9q4hksj5r8m1yzvmncv3d-why3-1.8.2 \
  /nix/store/yn46hqxlqxlyz4zdzca416yb9s3wkp9n-lieer-1.6-dist \
  /nix/store/9gs5ly0nmqyxj49l4qw0zmwj9iwp38jh-agda2hs-1.4-doc \
  /nix/store/p2hzgrq42f5bifd78v0bxc12kdpkf8yz-lieer-1.6 \
  /nix/store/32axrrrm79d22853icwikcgc5darz9pl-neomutt-20260616 \
  /nix/store/hajmw3saric58inwi5viff1s7lcg2sbf-ocaml5.5.1-frama-c-lannotate-0.2.6 \
  /nix/store/7bdar65cvz74841067m81s0g94hkaahq-trexio-2.6.1 \
  /nix/store/dbhgm3gcaaqi6n6jirjlh5kp0g8qcn58-mu-1.14.4-mu4e \
  /nix/store/6j1b30az64clwxdj9la3fzwniajvv9qz-ibus-m17n-1.4.40 \
  /nix/store/8i3gv10blqyp0mh6qcdlrb5n97vgdb8g-Agda-2.8.0-data \
  /nix/store/vk0n35v12ylw7j3y7rfnn4bxqlk8k1qi-functional-linear-algebra-0.5.0 \
  /nix/store/4symqvj6910m59br0wjdz5j0i1g2phyj-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/3sqpimmn9yjk2j2fsmb1gk7qw4vh1kf6-muchsync-7 \
  /nix/store/8hwan1w2z7jpmpbdcnqy0xqpq48r9hgv-agdarsec-0.5.0-unstable-2025-08-05 \
  /nix/store/gsfjyl0mm9bidqqaj3vl7zinc4fsb450-emacspeak-59.0 \
  /nix/store/ajxpi4w23xjp9z8qy7y05dcfsy35ghag-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/2b0q0q54nxk86f2gjgaw0ad5bacdf0sm-Agda-2.8.0 \
  /nix/store/l0gf5yhr779zxffz3d0bpf37lvcrk46i-notmuch-0.40 \
  /nix/store/fxyj5kl4687wdrfi137ini03z38gbpmy-python3.14-pycflow2dot-0.2.3 \
  /nix/store/hsr150f1zzzgw1aa06wfym35gsk5p8qm-vimplugin-notmuch-0.40 \
  /nix/store/m738qpl6588iws09yswk2rbl7cr0pkdl-agda-prelude-0-unstable-2024-08-22 \
  /nix/store/nqgmgh6iwbbxbwdqnw47221p5hr9xd2v-alot-0.12 \
  /nix/store/snahib74fx7d6jg7w2rsbqnpm3lmgwsx-frama-c-33.0 \
  /nix/store/bf3diaxci9abl6pryxjkkhjcqkz71l4c-why3-1.8.2-dev \
  /nix/store/slypka3756mk7lsg0r78gzv0c5ds7c1v-1lab-0-unstable-2025-07-01 \
  /nix/store/46886dl40ffkdz4ivf2vxysshcly61qb-cubical-0.9 \
  /nix/store/clw1gjsv53a7x90z8pk8s2brcw4a0243-ibus-typing-booster-2.30.11-with-hunspell \
  /nix/store/ql8n4q61gk08a1v817gi1d9c3jns4wa3-python3.13-pycflow2dot-0.2.3 \
  /nix/store/f52aqjfcbckynzdrl4b8dhzsvyikh6nm-agda2hs-base-1.4 \
  /nix/store/21vyz5v37my66m8f4rk9ncdlrfm8z9vs-python3.14-pycflow2dot-0.2.3 \
  /nix/store/q8831mf178qrd3hl80h856f4c98zyi5f-emacs-gtk3-31.1 \
  /nix/store/gbkbsbfq09zwhchwsb83bzsgmn000z19-alot-0.12-dist \
  /nix/store/qhafsm8x4bn45aac8945s7q2mmghbgmq-agda2hs-1.4 \
  /nix/store/9ikn9ps14ywvpw1w4qva3wgvxv7fabbg-notmuch-0.40-emacs \
  /nix/store/vp9xbld2xyxxp1nimgpsr5mldsv3n7l9-auctex-13.2-tex \
  /nix/store/vmagwkqann6037gqav7fqp0a5frzj5w5-ocaml5.5.1-frama-c-luncov-0.2.6 \
  /nix/store/xwkqyss34zzrmvnmh91d489j6qfx1xa9-notmuch-0.40-man \
  /nix/store/c4xffdrgg7scr2iv9nsd6s4x02cj48ja-python3.14-notmuch-0.40 \
  /nix/store/d60m4596p7mqa6y94mq25n3nyxavhmbz-Agda-2.8.0-bin \
  /nix/store/zi6kjdglbi5swcsrxl64267my0jc5cnf-auctex-13.2 \
  /nix/store/8dap9sv8gc6ivmd8g1mam59b2i1v14a2-cubical-mini-0.5-unstable-2025-06-13 \
  /nix/store/ziv29xfarzk6p00jp0m039m0x1sv091l-aerc-0.22.0 \
  /nix/store/4fycpxwyxcg4xza55rvgg6l63m822sgp-python3.13-notmuch2-0.40 \
  /nix/store/pylcgllra9r4ncgg1s1cmd9y7a7ayrhh-notmuch-0.40-vim \
  /nix/store/sksq81xpvphpvkw395q31b6mjdyl9cd6-supercollider-3.14.1 \
  /nix/store/vf6d505977iwfs4d2zs3x269nl8h27gi-notmuch-0.40-info \
  /nix/store/yx7syggpgl2drpn6z35gz6iz5nl0mrk3-astroid-0.17 \
  /nix/store/ajchvfp7l5jmlw594zdy63sa59jynd1f-rtags-2.46 \
  /nix/store/60h04qdhn2psv6y2ds64bfv69pvzgkaf-notmuch-addrlookup-10 \
  /nix/store/siw0bpkksfvmh08scw7qhc98rcambsjv-m17n-lib-1.8.7 \
  /nix/store/2jzmlfn3cm8qwqf7nmd14b3nbx322s4j-mlterm-3.9.4 \
  /nix/store/1cy3jxylpfai4bqpff21vd42hdaw8wvy-notmuch-0.3.2 \
  /nix/store/a2957cridsb2gczf46sq2nd8cbiph23s-cp2k-2026.2-dev \
  /nix/store/6whfyhm0ycllc3yrw949ngl691dpb2d6-idutils-4.6 \
  /nix/store/a3n7xfw5f9pgagmzpx94n4x23s5rwc19-generics-1.0.1 \
  /nix/store/nw6736grcrif878ll1wsv8f7vck644n7-lbdb-0.57 \
  /nix/store/fmbr1fpa5hpvda2pji6rfbb4blhblm3m-cp2k-2026.2 \
  /nix/store/q3j7gvlicw3yrqiak9hcvhqfpzlafa74-mujmap-0.2.0 \
  /nix/store/wp7fa7hk7cqvw8xlrsv7hffg7j4zkjy8-python3.14-notmuch2-0.40-dist \
  /nix/store/dbk3pbaivwpynpg991jy8z2gfaxyr0r4-standard-library-2.3 \
  /nix/store/qjjzcchh4y4is344z79mbxknrk4x0ps6-cscope-15.9 \
  /nix/store/kdw2wgzx50kw23vp0jkghqyyvlvkmyz6-Agda-2.8.0-doc \
  /nix/store/4cc7wjb35yf9nndp4kylz0zdg13m7frl-agda2hs-1.4-data \
  /nix/store/2kkd0rqd1qz65y656r8vpm949d7bkcm8-python3.13-pycflow2dot-0.2.3-dist \
  /nix/store/19c5a4vvix90pggwnx3p672hbp6hrz46-python3.13-notmuch-0.40 \
  /nix/store/fa3i1v5xsbqjdg4wxvpbqkazj8lil3ca-notmuch-0.3.2-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sakha2ikmfwf53wb0ih5hqfl8f7kblh9-fcitx5-m17n-5.1.8 \
  /nix/store/kpzy44j83zlxz5jar3qj6wkw1ccrikl4-agda-prelude-0-unstable-2024-08-22 \
  /nix/store/ahhpg8z7bvskwpc6y5hip95h2cvx3xx3-frama-c-33.0 \
  /nix/store/mc1rw8zgbfizxcqpa049l3i0689p907x-python3.14-pycflow2dot-0.2.3 \
  /nix/store/dz1mjm49g5vhj2g2rwgpn76vb8w6amir-mujmap-0.2.0 \
  /nix/store/graqai0yw7yvk6qv7wcsjmg409llwy3z-cflow-1.8 \
  /nix/store/fzrxkgcygm5yzxm5arklf10cxnx7w7j0-auctex-13.2 \
  /nix/store/2x5x2j45faxf9d1bnbfngs4i3g0xbb10-agdarsec-0.5.0-unstable-2025-08-05 \
  /nix/store/3zb88zmvypy0jcxk91phfd1yq0f9xzaa-frama-c-gui-33.0 \
  /nix/store/gs7qiksllwm6d2lr310ippq284qxm10z-emacs-gtk3-31.1 \
  /nix/store/xsknhb98zm80g7b2gs3qy4q2ifmbsj8m-mu-1.14.4 \
  /nix/store/pw4l0sivvv7s5imgcxl2g7mvmvv1gvbc-uim-1.9.6 \
  /nix/store/xzfiy0f13ysq3xqpgb83qasw7m857hqz-agda2hs-1.4-data \
  /nix/store/4kwcfw4kwsljlg2sfbhfqjjd6262c4ld-alot-0.12 \
  /nix/store/x6dl0byjk29363q3ldfas7wz90hvl0dx-aerc-0.22.0 \
  /nix/store/ngwgm47ic4j3llsyblcrflbzkk540lnj-notmuch-mailmover-0.8.0 \
  /nix/store/lxgws6xmr44ygbhm6zbwrnpiqrc2v3vs-trexio-hs-0.2.0 \
  /nix/store/4jl0a2xh0phqwla7wvxkkxk3gfq5hpw4-notmuch-0.40 \
  /nix/store/bmqbrpgi0cg59garcz76c9v93b92vyab-why3-1.8.2-dev \
  /nix/store/41gz9niwfqhmw06k0sjndxzkj5nidh90-vimplugin-notmuch-0.40 \
  /nix/store/n3hjfqg82y9dm7yxdr4y3wqdsj4fr00n-notmuch-0.40-bindingconfig \
  /nix/store/c7kyk6vppfsl3xizar3iv6sygkxcwjsj-python3.13-notmuch-0.40-dist \
  /nix/store/dsrgxhh8ldbvllylyrzqjmf4754c8jkx-ibus-typing-booster-2.30.11-with-hunspell \
  /nix/store/llxgsbnncr9i9a5rchhbgic9d7pvisz6-trexio-2.6.1-dev \
  /nix/store/fg5zx61ksv1wzbk9qp2rb96gxk6aphgj-notifymuch-0.1-dist \
  /nix/store/k77fnqdx0bmlvwlqih2gzbkbsnf8vihl-ibus-typing-booster-2.30.11 \
  /nix/store/ivdmvdsv5ndj80l2q25w6yw4bx6m8fsn-cubical-mini-0.5-unstable-2025-06-13 \
  /nix/store/q95a2w5cyx17k38ch1immcs18dxrpi6f-neomutt-20260616 \
  /nix/store/4jzzi9mgfxg4skg57h12fl6hly2rfhvq-notmuch-0.40-emacs \
  /nix/store/5vna0pn9ikvymfhiasa0kp8z1wj0wac3-cubical-0.9 \
  /nix/store/i8rna0gw2qbsaxjn1kcmzcf6rf8n00jj-why3-1.8.2 \
  /nix/store/k02hbb51y6wlc5qil6d4w2hyhsvwsgkx-lbdb-0.57 \
  /nix/store/wdc2ngqxc1hl461cg28vph8v2bzq3j64-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/qibgd5nrkmzz7izjr0wyjx4k0hjj2rvv-agda2hs-base-1.4 \
  /nix/store/wx1lplndgd6lrdp3yj09kk1qg9jc97hf-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/lnyv6sxnixj79iaf4g2x7cv9xf5dvqcv-notmuch-0.40-vim \
  /nix/store/bmwpmnn9p6mzaxbmfkgnrw3knfcyb0yl-notmuch-addrlookup-10 \
  /nix/store/xvqyylmx8p4ps6l45z3ggqahqdgj5i3k-easycrypt-2026.10 \
  /nix/store/wabrbhrzkn6l5yiwv4qrphaknhxrmw5h-python3.14-notmuch-0.40-dist \
  /nix/store/6xyiahcg57fpx65kw4pvxyviqf1g4a0g-python3.14-pycflow2dot-0.2.3 \
  /nix/store/cissyi535r1ixbjrgbnx5nsdzdxnj497-alot-0.12-dist \
  /nix/store/qcdnzd1sz987wjbfjw9f9bgcbnh3l4jl-rtags-2.46 \
  /nix/store/66vy5gi5mb13zh7b8bskh4rayhw2l54d-python3.13-pycflow2dot-0.2.3 \
  /nix/store/9xaggyzpr28nxxc9lqjb2g541ngfk0r7-idutils-4.6 \
  /nix/store/453sqxlm9f51c29z8dwhlzcnr08s3f3s-ocaml5.5.1-lambdapi-3.0.0 \
  /nix/store/ac8z20kky61gkhvfnh51yzwpcrym8pks-supercollider-3.14.1 \
  /nix/store/jq3x9vzkr94bidhpig697mg1r22jir4f-mu-1.14.4-mu4e \
  /nix/store/4xl7j1743llm9zfi8c53kqxklw0l7bbc-ocaml5.5.1-frama-c-luncov-0.2.6 \
  /nix/store/msbyhw7dhq0wby67j2y0a0s2dsl815ah-python3.13-notmuch-0.40 \
  /nix/store/7xj19axn0rz4ck9mq0n2sa3nmqxjc976-python3.13-pycflow2dot-0.2.3-dist \
  /nix/store/4y9784h9mmyamq0xh3hi22k9ldmzibiz-ocaml5.5.1-frama-c-33.0 \
  /nix/store/xr7x2dz25msir7biq2bis0i59f2nvdi9-ocaml5.5.1-frama-c-lannotate-0.2.6 \
  /nix/store/gk156ainv62acm5cvv9cphz11dvarplj-python3.14-notmuch-0.40 \
  /nix/store/vrlikw9ky2hvp4b6rdsk56psgj2szn95-agdaWithPackages-2.8.0 \
  /nix/store/z7hzrbh5kjb38kh9wcb76y8hxg2ql5vx-standard-library-2.3 \
  /nix/store/cfl2ibavlv5v4s390cllj1r599p67ksz-astroid-0.17 \
  /nix/store/ncs658w6ghph5qhs5nvzqdd1xii807sa-cscope-15.9 \
  /nix/store/z8qd9bw6gkyj8dfinlh3xwry2iqklkdc-Agda-2.8.0 \
  /nix/store/l1dv530zpi1fp132myn781ad9dchbgla-muchsync-7 \
  /nix/store/2fq48h5fgbn9zw8cd5zy4hs9csrchc2c-agda2hs-1.4 \
  /nix/store/fc678ja35ag99xmnjnmim2v8g3cs6zzc-Agda-2.8.0-doc \
  /nix/store/4p0hswymwvik2jwpb5wallgk2a1kmas6-functional-linear-algebra-0.5.0 \
  /nix/store/s7r6g1z2rq56wcj930bs9bn00crk24s9-lieer-1.6-dist \
  /nix/store/cjj2cfd8w4l8bmnxpr13ypdaxyk8inyd-notmuch-0.40-info \
  /nix/store/83lzrxh1v40sarr5z8wwngjani2q30ss-agda-categories-0.3.0 \
  /nix/store/hn7sy4x8f4zjj4il6m2jjxy2q5qcq4fl-mlterm-3.9.4 \
  /nix/store/csrnjqlblxwh8nzvnym0x1dmfjm3r86y-mlterm-3.9.4 \
  /nix/store/iq8w8xfpz7d5l7628imgw3r0frhighf9-auctex-13.2-tex \
  /nix/store/f37mnv8gmbdnv1ghj8ibh2lqp399fdq0-notmuch-0.3.2 \
  /nix/store/i21050p2lil8yp57kwa4qdhak0qnbndx-meli-0.8.13 \
  /nix/store/59d4mmz2w0mbp8i8zly4yv10r1qjhhq9-python3.13-notmuch2-0.40-dist \
  /nix/store/2nbq19p0xx7pvbi6dwic64acxf5n3ql0-python3.14-notmuch2-0.40 \
  /nix/store/w353nfzpn0vxg0la1dkvyircvi6pfjcf-emacspeak-59.0 \
  /nix/store/2j5kixjdjfh39d9jpsmzxbirbjvqr3hh-1lab-0-unstable-2025-07-01 \
  /nix/store/5bnh029p2p5q7dn93z6f6bcdmqxpqcjn-Agda-2.8.0-data \
  /nix/store/fp39bn87xjrnbqfdpzzpimn6qzr3q4wa-Agda-2.8.0-bin \
  /nix/store/x8q214ssjirz5d40ily0nkqks7bcv8yl-trexio-2.6.1 \
  /nix/store/fmvw2ijcadskvmlvdz2n46b4367zl8zp-notmuch-0.40-man \
  /nix/store/cx6pvrwii4fd6bia6g4x9b2kavq8llxf-python3.14-notmuch2-0.40-dist \
  /nix/store/6sfq3pm0rayaxbid38ji1q2bz6cb0vnk-agda2hs-1.4-doc \
  /nix/store/a4kr45rg4mkxcpf8zxpvz1q0xqbchr3n-generics-1.0.1 \
  /nix/store/bywqzhj91q6l2mhz9gai9my3gfvqcwwm-m17n-lib-1.8.7 \
  /nix/store/9s61hv2aqk9dnqak81vl1fbg4agiq15z-notmuch-0.3.2-doc \
  /nix/store/9j19xghi1z2bhp098fw6hyj74sjiqj31-ibus-m17n-1.4.40 \
  /nix/store/w58p15kwdg0v7ygxcfx1l3v0x6p3lflq-emacs-31.1 \
  /nix/store/6ypr40anj218a37cdb5z3jzkjzxazj65-notifymuch-0.1 \
  /nix/store/wxgcsmbxcqyr79y5g0lqxvmjbd69yvic-emacs-lsp-booster-0.2.1 \
  /nix/store/rilwr95yvy3h7jk3wn1yvnb6sfbqp694-lieer-1.6 \
  /nix/store/8s46b83ga7mc0k2b4wdzhlly5410z5ya-python3.13-notmuch2-0.40
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- afew
- meli
- why3find

  :white_check_mark: 64 packages built:

- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- aerc
- alot
- cflow
- cp2k
- cscope
- auctex
- emacs (emacs31)
- easycrypt
- emacs-lsp-booster
- emacs-gtk (emacs31-gtk3)
- emacspeak
- astroid
- fcitx5-m17n
- haskellPackages.Agda
- haskellPackages.agda2hs
- haskellPackages.notmuch
- haskellPackages.trexio-hs
- ibus-engines.m17n
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- idutils
- frama-c
- lbdb
- m17n_lib
- mlterm
- mlterm-wayland
- mu
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- lieer
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- python313Packages.notmuch
- python313Packages.notmuch2
- pycflow2dot
- python314Packages.notmuch
- python314Packages.notmuch2
- python314Packages.pycflow2dot
- rtags
- supercollider_scel
- trexio
- uim
- frama-c-gui
- why3
- vimPlugins.notmuch-vim
- python313Packages.pycflow2dot

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- afew
- why3find

  :white_check_mark: 64 packages built:

- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- aerc
- alot
- cflow
- cscope
- easycrypt
- emacs (emacs31)
- auctex
- emacs-lsp-booster
- emacs-gtk (emacs31-gtk3)
- astroid
- fcitx5-m17n
- emacspeak
- frama-c
- haskellPackages.Agda
- haskellPackages.notmuch
- haskellPackages.agda2hs
- ibus-engines.m17n
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- idutils
- haskellPackages.trexio-hs
- lbdb
- m17n_lib
- meli
- mlterm
- mlterm-wayland
- mu
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- lieer
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- pycflow2dot
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.notmuch
- python314Packages.notmuch2
- python314Packages.pycflow2dot
- rtags
- frama-c-gui
- trexio
- uim
- supercollider_scel
- why3
- vimPlugins.notmuch-vim
- python313Packages.pycflow2dot

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
