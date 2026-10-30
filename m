From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m17n_db: 1.8.10 -> 1.8.20
Date: Fri, 30 Oct 2026 20:41:02 +0000
Message-ID: <511249.c6533026007@nixpkgs.nixlore.dev>
In-Reply-To: <511249@nixpkgs.nixlore.dev>
References: <511249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511249#issuecomment-6533026007
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 511249`
Commit: [`a7ba21e4559612f419bfd166679a6a3d8af7e4ff`](https://github.com/NixOS/nixpkgs/commit/a7ba21e4559612f419bfd166679a6a3d8af7e4ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7ba21e4559612f419bfd166679a6a3d8af7e4ff..pull/511249/head))
Merge: [`f1716a082a8ff5e87d8ec8d01a9737e036e69cfd`](https://github.com/NixOS/nixpkgs/commit/f1716a082a8ff5e87d8ec8d01a9737e036e69cfd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41095970087/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5pxsk64ngnfdnb7r55mdfq0j5k5adk9s-python3.14-notmuch2-0.40-dist \
  /nix/store/hlnxwyrb25krzl1bzkhp03k5dzaah4qc-vimplugin-notmuch-0.40 \
  /nix/store/pw37kag2p30fj6wnmdphg4c7v33w96n1-python3.13-pycflow2dot-0.2.3-dist \
  /nix/store/kfwixwysrjphc5l16m31wv40ic86fdj9-mu-1.14.4 \
  /nix/store/ag6s0pnab7yz4qnrl9m2a2pv5h9xlrsr-lieer-1.6-dist \
  /nix/store/2al66g6xqmbprc65bdi4dps00fc55ky4-notmuch-mailmover-0.8.0 \
  /nix/store/ggcsndk2mbpm76fhpwgylnf13mw0drlb-notmuch-0.40-man \
  /nix/store/0bw83p23xz8ljvz9al362yir9bv6hq2j-easycrypt-2026.10 \
  /nix/store/mrcnmamgic6ispwdzjbivkyvjfsx4y1f-1lab-0-unstable-2025-07-01 \
  /nix/store/mg1kdw5280mrf2c90i3p6x06znss31yv-auctex-13.2 \
  /nix/store/pwnsbq68kwb10jjqainsdz5js4pw8j3h-neomutt-20260616 \
  /nix/store/1wb6zcvv4h1q4vfgaap0r7da7c3gqvd7-cscope-15.9 \
  /nix/store/v6y4fhry7gdq12nmn6wg3bram1hf2k93-cflow-1.8 \
  /nix/store/hqnpqnvrsvq0md63g6w0alhpws2dk3lc-aerc-0.22.0 \
  /nix/store/i3q9ksyi4aqgvhaxiqnxb7l3nfi2l1zd-astroid-0.17 \
  /nix/store/8sg3igh3ampgcl06jkqy15kl9jrzkrw9-lbdb-0.57 \
  /nix/store/jv6575pf82whngn9ns4wzb87l6whpj6c-python3.13-notmuch-0.40 \
  /nix/store/1avz9xgqzxr705c5kkhs7ikydlj8ny9m-agdarsec-0.5.0-unstable-2025-08-05 \
  /nix/store/57g69i8ar020317pvkghcvx72xkdq9c1-emacs-31.1 \
  /nix/store/156r1r9rznxpai1ry1bj3xl514jc7ai2-frama-c-gui-33.0 \
  /nix/store/wackc6b9sdxydbp6y2avxw3ki8b8f6ms-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/6j2z22nf3ll7ynbvnvg311b2nqf63zb0-ibus-typing-booster-2.30.11 \
  /nix/store/hljdxqzg5yk3vi9cw8x6mhbnggjbdskm-agda2hs-1.4 \
  /nix/store/ii82ia5gdb0qzi72xz66pl5g1jrkqmdg-notmuch-0.40-info \
  /nix/store/wxc186sin16p1ij9xdx73l35p8wc9r3k-m17n-db-1.8.15 \
  /nix/store/inbmfv9520rfq0l1qmywfiyq04znwbwn-trexio-2.6.1 \
  /nix/store/zz6syb2jb78n590p50izhi8qihrc6yj3-python3.14-notmuch2-0.40 \
  /nix/store/zj2fkafi8v2rv702kkgy3f35vnkdwlf6-agdaWithPackages-2.8.0 \
  /nix/store/5ibmgqhn1wy249lgpkialv9pbl27h9q5-idutils-4.6 \
  /nix/store/087jx94jf5shwr03qndd8f2l6xsivwnz-why3-1.8.2 \
  /nix/store/8ji16kf7c801cj0388ll6mc3zbnn7grk-python3.14-notmuch-0.40-dist \
  /nix/store/hpxwb60qifgqfias4wy6sjwqrpv8b33p-mu-1.14.4-mu4e \
  /nix/store/pvjliy4nwgidgag9ps3gp73n1q0ic09m-ibus-m17n-1.4.41 \
  /nix/store/7q2wl5bhfkj22hg0vghbnkz7cbadf97k-muchsync-7 \
  /nix/store/zxglnl7b1da03p5mn020c96b6zlkizr6-emacspeak-59.0 \
  /nix/store/8kg0lgb0z5k7yv8pblrk515h3rmnhxzj-mlterm-3.9.4 \
  /nix/store/2x1k3mv9qk00xbac31gjxp5a7npkhxgk-python3.13-pycflow2dot-0.2.3 \
  /nix/store/70vh6kcj9rwrwil06pwsrk8q6nrhmkq9-mlterm-3.9.4 \
  /nix/store/8xf74vz0nplw06iz5ax4waxclj6d7jha-auctex-13.2-tex \
  /nix/store/s4v88p3jp5blxfvxzri64hymhj1c9rqv-emacs-gtk3-31.1 \
  /nix/store/986xsm397q6n31dfpjacizpi1j5wc1i3-notmuch-0.40-emacs \
  /nix/store/wbbsj7q931z4yy8whkjivb8cglds3829-alot-0.12 \
  /nix/store/z40vvdfcxgs7gmnhkzqvs8i7py3nf7gb-Agda-2.8.0-doc \
  /nix/store/3qqsbnb8w21p3gjz2gp8w2hhz4jc3g5b-notmuch-0.40-vim \
  /nix/store/fnm12wdv4d11z1016mcn3ycdja8n2zpq-Agda-2.8.0 \
  /nix/store/ss92r44bi80drlq0mpqhhgnnq98ximvx-ocaml5.5.1-frama-c-33.0 \
  /nix/store/4v6mfqik4l4fj3x3c7isqm3yiifnicpi-agda2hs-base-1.4 \
  /nix/store/a2h7gch9dymk0xvlr4msw9wyhzykx8y2-notmuch-0.3.2-doc \
  /nix/store/58nnxk94i8iyzlv334dpnyghp11bgvd3-Agda-2.8.0-bin \
  /nix/store/8yn6z2nz8ziayh15h583ji01wm450n7h-why3-1.8.2-dev \
  /nix/store/h5yd6izzyf8vjiqqxmc14p9c95lip62j-uim-1.9.9 \
  /nix/store/78ywg0m9m5vwm6c1qs7svb1xrgg0a8s5-agda-prelude-0-unstable-2024-08-22 \
  /nix/store/42zi0mxbs5szdkd0548q531nffdb4cs4-ocaml5.5.1-frama-c-lannotate-0.2.6 \
  /nix/store/488j3km73fhblpywrb0sqdvkrjws8wgw-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/lgv8jnr771wqvjqbi4s9hf965b9xaygi-cubical-mini-0.5-unstable-2025-06-13 \
  /nix/store/jrbvar8isvqiy0jjfwnc5qs4yvf5nyr0-agda2hs-1.4-data \
  /nix/store/xyifqr6y03j98919b018rv25mwvga0l3-emacs-lsp-booster-0.2.1 \
  /nix/store/bd96vgy0y08i6y0qvc5szahd01i4k0p0-cp2k-2026.2 \
  /nix/store/yqqc5amylhi1kp5q28h152qib5z3y496-generics-1.0.1 \
  /nix/store/dl44hl9q5m2qiph7fn90wk13qm08r8h3-supercollider-3.14.1 \
  /nix/store/bi8ymak4n4wnfbk27bc2g1jwdwaxhc5a-notmuch-0.40 \
  /nix/store/207a8m1aimz68n993v17k668is8j9qbm-python3.13-notmuch-0.40-dist \
  /nix/store/8lcyrwnk6qgy3z0ac10v82dyl2sgz3bj-ocaml5.5.1-frama-c-luncov-0.2.6 \
  /nix/store/qf6l29ldg268adx9dp2r55ghyd9656fs-meli-0.8.13 \
  /nix/store/whnzxwrvrbhhnwh7q8s7k90gn0p6d8c1-python3.13-notmuch2-0.40 \
  /nix/store/scq4mqx9hzh09ns5dpgdpglfd62flhbw-lieer-1.6 \
  /nix/store/y0d9bvq6lncmy1ama5gciy0pj1w65cas-notifymuch-0.1-dist \
  /nix/store/0dd31psll5hl9fjg67c7viq5nn6q0bxl-cubical-0.9 \
  /nix/store/v0vpkh5abzg0qy64pxhmv161v2q6j4h5-python3.14-pycflow2dot-0.2.3 \
  /nix/store/qm1p0230yxxhfwvvwxnr6qjf1fns94z9-agda-categories-0.3.0 \
  /nix/store/0zrh1hp906k2sk5h0lmnlzd7jijpwjsh-python3.14-notmuch-0.40 \
  /nix/store/lvz33qkxg097pv0k3ms0zkf8inswz633-rtags-2.46 \
  /nix/store/zicrkc89s3akawjaz66fgp0h109p0fag-python3.13-notmuch2-0.40-dist \
  /nix/store/jjm92l670zhrsjpkfyqzx51g4bg3pmwc-trexio-hs-0.2.0 \
  /nix/store/rw7ycpqkdqj82kakcg067dmhpf1pnbbb-functional-linear-algebra-0.5.0 \
  /nix/store/105b8aa34i8jv35mwc2r8ffg419b4zv1-frama-c-33.0 \
  /nix/store/jf135vpakmpybwqdlh41iz9175napf1z-agda2hs-1.4-doc \
  /nix/store/vqgsxl7zg8q5r3sb4wnxngv8pnsgg7q1-trexio-2.6.1-dev \
  /nix/store/f7xmqix5c8fmcv8mpfbm8b2hnxxqv1ml-fcitx5-m17n-5.1.8 \
  /nix/store/fsf644pg8rykkg1ivnqjrdyp58v441r1-nam-shub-of-enki-0-unstable-2026-08-16 \
  /nix/store/b81q2x0ricip3xbxs87q52fdjvcrdkv5-notmuch-addrlookup-10 \
  /nix/store/nn9hxp4q14nj3w45dlhw7fg2kmr6l7k9-notmuch-0.3.2 \
  /nix/store/05r09ihjagmykgslv0mmk5qrdwjgp6zi-Agda-2.8.0-data \
  /nix/store/sbiff0gxh0gffpvmnhdv5xqrfwgjfn4s-notifymuch-0.1 \
  /nix/store/7gj75hf2rrd62lvif4qj97nwzmhvcami-m17n-lib-1.8.6 \
  /nix/store/mc85q7afzixwl19izv7p5slsyqdc6jbm-ibus-typing-booster-2.30.11-with-hunspell \
  /nix/store/hhng3dg0mppxrkvy9crr8k83lw0c5s7s-alot-0.12-dist \
  /nix/store/26pj59x478bcpr74v9b6c0r4jqwfs0f4-notmuch-0.40-bindingconfig \
  /nix/store/r6qy1gvmz55bka1f6i997d8j6q3dvhh2-ocaml5.5.1-lambdapi-3.0.0 \
  /nix/store/znd4rjqvfhiax31n6bf2ybgcp00v1b8l-ocaml5.5.1-why3find-1.3.0 \
  /nix/store/svabc3wyjwjgm5d2bs482hyzqqzawsc9-python3.14-pycflow2dot-0.2.3 \
  /nix/store/l17dd56v0p32lzz1pp81yjq3w3mjprdi-mujmap-0.2.0 \
  /nix/store/gk9svzhbq6963fpwapjbpxxnl9pxpx59-cp2k-2026.2-dev \
  /nix/store/njvsgzqg2fcdzb9828acprvszw88zjng-standard-library-2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyw16fsgl48bb9l9k2gcdh8xpj2q19f5-ocaml5.5.1-frama-c-luncov-0.2.6 \
  /nix/store/v9hqfhpsyc8cqzwvippajrzcy2xarrh7-python3.14-notmuch-0.40-dist \
  /nix/store/ch16kyg2r6bvsz4bs5mqss8zx343b42k-mujmap-0.2.0 \
  /nix/store/73y3p5mzc3qzm4s3b360mw008bg95qnz-python3.13-pycflow2dot-0.2.3-dist \
  /nix/store/m3p7gglvgfws839snpqmi9kjzi9c8vrw-emacspeak-59.0 \
  /nix/store/8n5irlshn5i8h0a4r1hw5jkzmnmd8h52-python3.14-notmuch2-0.40-dist \
  /nix/store/ikb0c7wfqpqlgs8b61x8xq8lgr4412fv-notmuch-addrlookup-10 \
  /nix/store/salsg231752sz8wvbcb74lcp61ipd60c-notmuch-0.40-emacs \
  /nix/store/lar195jaj50f6w8vwkxp1xxw890wif72-cflow-1.8 \
  /nix/store/v4q07a9a1b1f672fbqgnwb5af96ikfgm-why3-1.8.2 \
  /nix/store/v39r223zlqji0a5s67j6w34l3bdd0hx1-easycrypt-2026.10 \
  /nix/store/y5xvwv7spvyx2pz43nix3cad2vl15qvw-alot-0.12 \
  /nix/store/1f4g6mknmxi2x7q5l0raj3vp2i9d5ghh-rtags-2.46 \
  /nix/store/bklk2hna4ysg3bamwzv30v2932ggr7qx-python3.14-pycflow2dot-0.2.3 \
  /nix/store/mpkqd1fkc1dr3mbjvgklnn93icd6b66f-vimplugin-notmuch-0.40 \
  /nix/store/3gf3sm6i8kx5r80005331m6i18a8jd2p-lieer-1.6-dist \
  /nix/store/kr4s6ca4m81ywfpaazdi1i8lr3c9zdah-trexio-2.6.1-dev \
  /nix/store/q77gznn1b7s9s6p884i58zc2jddp9wmi-Agda-2.8.0 \
  /nix/store/c8gdskyivkjrv0q4k4gnwiqmy4sh9yn3-alot-0.12-dist \
  /nix/store/r7nysfqhrhdnr4n1bg4gcdkvvpazq9sf-notmuch-0.40-vim \
  /nix/store/9vhzps9mzi9wsd8axv02c4hfaswjnp1k-idutils-4.6 \
  /nix/store/wxl2mkv0wym5avyidq5zymcq2fq111g8-ibus-m17n-1.4.41 \
  /nix/store/4y6xhza5x018n9jsv0wmz9znxw2q9vi2-notifymuch-0.1 \
  /nix/store/kvbm9hazq5a0nfmqk30krwll4y795dwi-agda2hs-base-1.4 \
  /nix/store/ysi4g38cia1yc0shji7z7czhqdlbh5ph-ibus-typing-booster-2.30.11 \
  /nix/store/vcyybycrp49rrmr3iq2y2aqrzia7b12q-notmuch-0.40-info \
  /nix/store/rvxqciqqjgx1yps4pzq0m1p2b7w0i5nw-functional-linear-algebra-0.5.0 \
  /nix/store/xji73zb9b6rvi781acd4w510vi3ahs1m-standard-library-2.3 \
  /nix/store/dsxnad0q5z106fd2ilacin06mbdnbxfc-muchsync-7 \
  /nix/store/xy3nvh3ls5pa1zc81qb7dq6z95azv08r-agdaWithPackages-2.8.0 \
  /nix/store/2pvv4p2aqz0vqlnf0mwj5mhxg4kz5355-lbdb-0.57 \
  /nix/store/vnj9xvx39r978vx5gffh3fjymg14wbrb-agda2hs-1.4-doc \
  /nix/store/cwfv83fzsh51dkmn4m9l7wbrb2pnxmnl-notmuch-0.40-bindingconfig \
  /nix/store/x4kicfnpf7ggab7zbm7wqbnw48ihsd5x-python3.13-notmuch2-0.40-dist \
  /nix/store/gsyzbv6x7wdhamz7qhk0inqzwyd9bv33-generics-1.0.1 \
  /nix/store/i8xmrfv86qlm4b9rh2q4c0qifm8kg5rj-ocaml5.5.1-lambdapi-3.0.0 \
  /nix/store/zgpp04cg5ij6qqzdgqfl4cmy75w82qjs-notifymuch-0.1-dist \
  /nix/store/hfyba9my0s8dn5snva56sq45m8zw8awg-mu-1.14.4-mu4e \
  /nix/store/clfc02m178zpqqjcr56ws9cnbp3wx0mg-agda2hs-1.4 \
  /nix/store/4j9f5fiql4s6ng83kxsmq69nsmlsws6g-uim-1.9.9 \
  /nix/store/rw8fn5aiwgqfsfg8581a8v4jflkrhla0-python3.13-notmuch-0.40 \
  /nix/store/q510rjprnf54lwhvj36n8x9ccg5gnybm-emacs-gtk3-31.1 \
  /nix/store/x8mby46n61lbaiwsz2i40nvm2my6z2f8-frama-c-gui-33.0 \
  /nix/store/hi5nzsfl7g908f032j36lyl4fyl1rb8r-lieer-1.6 \
  /nix/store/riyk615xzjj3frk8sw2n95zf26xmbsv8-auctex-13.2-tex \
  /nix/store/igyz4irdp1vmymqbw790q74s6qpskqd9-m17n-db-1.8.15 \
  /nix/store/zi6fbsc8l6qfir118dm44gmishqmh4ln-mlterm-3.9.4 \
  /nix/store/1isffrfcd7gv5rymbab4bnasmfji2xxj-astroid-0.17 \
  /nix/store/msa6f8dwslknhcnwaw9wihj5wzv012xk-ibus-typing-booster-2.30.11-with-hunspell \
  /nix/store/j5kqp7630qgqbwkj1l2m87y7vyr34xxv-mu-1.14.4 \
  /nix/store/l0pkspddfsxfdmlp730s89zs7jgqkpfw-fcitx5-m17n-5.1.8 \
  /nix/store/48apdkvzv8ngnxczcrx8rl9avi26dq7g-Agda-2.8.0-data \
  /nix/store/csmza6ihp7w1dvhf3wbd03wk5wnf6idj-emacs-31.1 \
  /nix/store/2kpaw8yb2bkypysbwv1815zfnc3r0y9b-python3.14-notmuch2-0.40 \
  /nix/store/a3jhacqifsggiis4g88lr33iqsplrax6-notmuch-mailmover-0.8.0 \
  /nix/store/nl46gmzbsqa8x8phr7aqp3g8wxl65ky9-mlterm-3.9.4 \
  /nix/store/23icspxva1v7d73x8a3skl371byf3ign-notmuch-0.3.2 \
  /nix/store/y4zla8p8lc46y947vsbs8sgwksxgrj7j-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/3qj8nkw6n3wgjg3j186vsf0qzdv7k6zf-nam-shub-of-enki-0-unstable-2026-08-16 \
  /nix/store/p7a3almzf8bm2j0ng024lya3v19qi5nx-python3.14-notmuch-0.40 \
  /nix/store/v9w45vl7x1j2v2c803lz50r5lbhcq4f9-agda-categories-0.3.0 \
  /nix/store/vv7k7q2b1c8w701qbkz8khvzwh57l1rw-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/v03gflkcdpq9lla98cy9p7bwlz5fv7nd-cubical-mini-0.5-unstable-2025-06-13 \
  /nix/store/n6da5rdmd1j57xlr6bsvyl81c87f069g-agda-prelude-0-unstable-2024-08-22 \
  /nix/store/ycj3xqdw603k0bfbqy0x24fy41c6vayn-trexio-hs-0.2.0 \
  /nix/store/bbb0kdzazmbl6h63m8lv9l47zwn4kj6c-Agda-2.8.0-doc \
  /nix/store/jq9g2kd76nmj8nbxx8ymbgpax8s8jx4w-supercollider-3.14.1 \
  /nix/store/fr6n9p6lcwq5iakbflk958qq58b3fyd2-auctex-13.2 \
  /nix/store/rm19fg55rwf2c2h730hayh6m9jlxalwa-neomutt-20260616 \
  /nix/store/68p6pqs3j1nh7jbf68ypd72fric5mncd-frama-c-33.0 \
  /nix/store/smv599cxwcv7w9fx6rbpxvcxrgd9ijy8-ocaml5.5.1-frama-c-33.0 \
  /nix/store/vj2i9w1k5g3xac73zhgivl65fn1np1xn-python3.13-notmuch-0.40-dist \
  /nix/store/1bny70agnv114r04kf3acqilvscfwhwv-notmuch-0.40 \
  /nix/store/2md37fkg4iw99kd5dk27ja00019j0vnl-python3.14-pycflow2dot-0.2.3 \
  /nix/store/is8xqzswmwj781xpwnja462wwf5py9sw-why3-1.8.2-dev \
  /nix/store/dhlwpmqy8yqqyl9nxj2x40fvajcvnsxv-cubical-0.9 \
  /nix/store/m57j29sz082gfmdxgafka21g2h89skfm-ocaml5.5.1-frama-c-lannotate-0.2.6 \
  /nix/store/y722f68xgyqb8dlwqqjphn7gl6s1l83h-python3.13-notmuch2-0.40 \
  /nix/store/vm6yad3kic7f50wcyvhi3j1ix3s8dsv2-notmuch-0.40-man \
  /nix/store/9mxanwn7ckjq4xainypr2927xmjm9370-python3.13-pycflow2dot-0.2.3 \
  /nix/store/bznj7ypmhkn9iwcbq2zvy0sp4d8r1xv9-notmuch-0.3.2-doc \
  /nix/store/7hyafbqdggsak0sdpq2nhhb0cv5qaahm-agda2hs-1.4-data \
  /nix/store/rsp6wavln7r4xq8ss12yvzf028n182jx-trexio-2.6.1 \
  /nix/store/xfvi50njxcpn4ax90f75y70p5zkg1rlh-1lab-0-unstable-2025-07-01 \
  /nix/store/al0z8d9ax062p138g9nxpsx56rrjyfhc-cscope-15.9 \
  /nix/store/ax6ph1wnysbs4qjcff75kqspjvcv2ryd-emacs-lsp-booster-0.2.1 \
  /nix/store/la0z12251mbvlpj217mf7gi5dfgq6ils-agdarsec-0.5.0-unstable-2025-08-05 \
  /nix/store/38zfp53qqh37kgxyr7l66b5w5rc4nrgg-aerc-0.22.0 \
  /nix/store/z0999sl2cxlxaigy2hgwhv6b3k0598in-m17n-lib-1.8.6 \
  /nix/store/wc3j3ahf8amz0pj0l4mixhl49cqrx3s1-Agda-2.8.0-bin
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- afew

  :white_check_mark: 68 packages built:

- aerc
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda2hs-base
- agdaPackages.agda-categories
- agdaPackages.cubical
- agdaPackages.agdarsec
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- agdaPackages.agda-prelude
- agdaPackages.cubical-mini
- alot
- cflow
- cp2k
- cscope
- auctex
- emacs (emacs31)
- easycrypt
- emacs-lsp-booster
- emacs-gtk (emacs31-gtk3)
- astroid
- fcitx5-m17n
- emacspeak
- haskellPackages.Agda
- haskellPackages.agda2hs
- haskellPackages.notmuch
- haskellPackages.trexio-hs
- ibus-engines.m17n
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- idutils
- frama-c
- frama-c-gui
- m17n_db
- m17n_lib
- meli
- mlterm
- mlterm-wayland
- mu
- muchsync
- mujmap
- nam-shub-of-enki
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- lbdb
- pycflow2dot
- python313Packages.notmuch
- lieer
- python314Packages.notmuch
- python314Packages.notmuch2
- python314Packages.pycflow2dot
- rtags
- supercollider_scel
- trexio
- uim
- python313Packages.notmuch2
- why3
- why3find
- vimPlugins.notmuch-vim
- python313Packages.pycflow2dot

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- afew
- meli
- why3find

  :white_check_mark: 65 packages built:

- aerc
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda2hs-base
- agdaPackages.cubical
- agdaPackages.agda-prelude
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- agdaPackages.agdarsec
- agdaPackages.cubical-mini
- alot
- cflow
- cscope
- auctex
- emacs (emacs31)
- easycrypt
- emacs-lsp-booster
- emacs-gtk (emacs31-gtk3)
- astroid
- emacspeak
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
- frama-c-gui
- m17n_db
- m17n_lib
- lbdb
- mlterm-wayland
- mu
- muchsync
- mujmap
- mlterm
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- lieer
- python313Packages.notmuch
- python313Packages.notmuch2
- nam-shub-of-enki
- python314Packages.notmuch
- python314Packages.notmuch2
- python314Packages.pycflow2dot
- pycflow2dot
- rtags
- trexio
- uim
- vimPlugins.notmuch-vim
- why3
- supercollider_scel
- python313Packages.pycflow2dot
