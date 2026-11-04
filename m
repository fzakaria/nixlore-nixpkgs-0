From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m17n_db: 1.8.10 -> 1.8.20
Date: Wed, 04 Nov 2026 11:50:20 +0000
Message-ID: <511249.c6629839973@nixpkgs.nixlore.dev>
In-Reply-To: <511249@nixpkgs.nixlore.dev>
References: <511249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511249#issuecomment-6629839973
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 511249`
Commit: [`57f58603d53f1c8fc99350249ecd4d1724d7fa7e`](https://github.com/NixOS/nixpkgs/commit/57f58603d53f1c8fc99350249ecd4d1724d7fa7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57f58603d53f1c8fc99350249ecd4d1724d7fa7e..pull/511249/head))
Merge: [`b87173966137048debde0cd6cdf44dc5bb813f5d`](https://github.com/NixOS/nixpkgs/commit/b87173966137048debde0cd6cdf44dc5bb813f5d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41798257024/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0r0acj4xih9nn55zn0ga1fg0l3jk0a2i-python3.14-notmuch2-0.40-dist \
  /nix/store/nr24az7a7s1nkbqdfbymwf9s34amjzrm-vimplugin-notmuch-0.40 \
  /nix/store/cfdyv900m712jz44k3lj7447gqrgvgsn-python3.13-pycflow2dot-0.2.3-dist \
  /nix/store/s6g129c4nglrqh5iiky6jjs2g3d4ahvm-mu-1.14.4 \
  /nix/store/73bx7sz1b541gi3qjq6xj2m3lh66nnj0-lieer-1.6-dist \
  /nix/store/mskgcpyxjxdx52ibnmrh87gw5x5r1ykf-notmuch-mailmover-0.8.0 \
  /nix/store/1q9xwkmfjp8z3835d2ax6fbzyxcjks0k-notmuch-0.40-man \
  /nix/store/xa4pq48yw61fkrgyf3ir7573cmfj0fzj-easycrypt-2026.10 \
  /nix/store/qfchkx0wp0fnvh0z6nir7bshwmdrcdlk-1lab-0-unstable-2025-07-01 \
  /nix/store/5ni22n2wnqrnni4r5nzpga3w8r4p3jy3-auctex-13.2 \
  /nix/store/ms4sjr019bzis2k46jip8yxi7rbk8l2j-neomutt-20260616 \
  /nix/store/v0nlf7avwj0yv7b85wc2gknxhsm49gn9-cscope-15.9 \
  /nix/store/bxvgc8dr12mg062zi6rymdsy6k0gsydv-cflow-1.8 \
  /nix/store/hh3xina9davpcwsccdjmr6249hljhnxy-aerc-0.22.0 \
  /nix/store/fqfx4bwxhvf4miipcdmaywknl396mnxg-astroid-0.17 \
  /nix/store/z0hib6vyap89v9h5bycp2c09qs7h76hr-lbdb-0.57 \
  /nix/store/f563qpzm8ykvjh6za3yhxbg5lxh6y90d-python3.13-notmuch-0.40 \
  /nix/store/civx8r7h297x1chzbd8v9369i92kyxmc-agdarsec-0.5.0-unstable-2025-08-05 \
  /nix/store/l5wbrjhvmsin3xpmaj2grbjpz51y91zl-afew-4.0.2 \
  /nix/store/jkn853j6c2wqpf4615vj6y5wi9y7rqsm-emacs-31.1 \
  /nix/store/fzrlm6jdzydfdxbxg79fdnva1aq2azcw-frama-c-gui-33.0 \
  /nix/store/c9g4qg776gamy2v0sicx1x7z5bql1l3n-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/c7ghzjkq563vbn6mnvdyb1yh9yxv59lj-ibus-typing-booster-2.30.11 \
  /nix/store/2xcclwghd285w9f5mahls6a1y3j4zn54-agda2hs-1.4 \
  /nix/store/sibfdr08hnljbhwqq6x5f6pphnh5s42h-notmuch-0.40-info \
  /nix/store/3xnwrhdmx2s80b7wbcw7rmdsi36cw45j-m17n-db-1.8.16 \
  /nix/store/miagb91xiipdz28rks7lcbiqmishd8z0-trexio-2.6.1 \
  /nix/store/l5svbygazlwlhh0gwg5qji021fm18mfh-python3.14-notmuch2-0.40 \
  /nix/store/601aasldfwlgp40n7nsfc1dq0s7bad1n-agdaWithPackages-2.8.0 \
  /nix/store/74mx8zp77q2azzrhaf8jacb05v1b6j1r-idutils-4.6 \
  /nix/store/aybrgdhbx4700kx63qxqa3y7w6550gm5-why3-1.8.2 \
  /nix/store/ww08h8832s992ngnxycnax5yisd02vx4-python3.14-notmuch-0.40-dist \
  /nix/store/3v6mqkswz2p1v47gc6yzzg9l4j0diy9l-mu-1.14.4-mu4e \
  /nix/store/3lrn0kyv7gwc4m71xns3xhi6zc1hlrx3-ibus-m17n-1.4.41 \
  /nix/store/3h5bycc9090fb64h1rjw0829x59wkh3n-muchsync-7 \
  /nix/store/slmp34r9a49xq5fv3idmfl3j3jks40vh-emacspeak-59.0 \
  /nix/store/i90q6r86acqn2fcwy45j17z0qns511wp-mlterm-3.9.4 \
  /nix/store/4pklc7qgjr7d81j8hn1m8lj5yffhb9a4-python3.13-pycflow2dot-0.2.3 \
  /nix/store/j1fkjfqzyd56fvjbj7qj33m149p78pxx-mlterm-3.9.4 \
  /nix/store/13yb9p4g000iqnk2i5kipxmyvlldi587-auctex-13.2-tex \
  /nix/store/jf1zm8qmp0md5m6004brcyl8mi18y17x-emacs-gtk3-31.1 \
  /nix/store/pscc4yd2xmgz3rzz1b03jxpp7fkm7rly-notmuch-0.40-emacs \
  /nix/store/5564gnsiis68rbmxxrp0qyxch9nr0l1g-alot-0.12 \
  /nix/store/gbnvp5rb64myn2yhmcr3h1x302sa3x9y-Agda-2.8.0-doc \
  /nix/store/b2j2lwxairyz4gw58w8zd235xgj3rkdv-notmuch-0.40-vim \
  /nix/store/qg7x95hfp8c8gk062r9xs3804pvghkwj-Agda-2.8.0 \
  /nix/store/x2l29j0lnjcyi0ikb88grgksp269c7ld-ocaml5.5.1-frama-c-33.0 \
  /nix/store/y4s4grrh5n8cdzdpfnrs0srkfdmvq90v-agda2hs-base-1.4 \
  /nix/store/wshzv495ybxb6yn4vd1wlk3622sqy9l4-notmuch-0.3.2-doc \
  /nix/store/2dsaq3201a8gii8m077403z71yi1lmz1-Agda-2.8.0-bin \
  /nix/store/zkdjc7krfq4jpy5w19q6xa6gb01k4c9m-afew-4.0.2-man \
  /nix/store/3cbgfqb7bx5rq98izp1fcvb9z2yjcpsl-why3-1.8.2-dev \
  /nix/store/5209rcrf9wm2mlbrm9d8basynf4qvvsv-uim-1.9.9 \
  /nix/store/vnqbm8zm14fmzksc6zyawz8ifbpf6yv9-agda-prelude-0-unstable-2024-08-22 \
  /nix/store/w2g5ndcj6fxlma93pjlklb98sc3yv60c-ocaml5.5.1-frama-c-lannotate-0.2.6 \
  /nix/store/zy5sq8j427pf2v3pivnd85rv9jis0d8s-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/gjlcqghd2rkjyy8rzdn6zgkkbr62r2qx-cubical-mini-0.5-unstable-2025-06-13 \
  /nix/store/dal1sw5qqfjkqk26qyylz336jha5qvhw-agda2hs-1.4-data \
  /nix/store/gpyjwn6i7innviw7b622yli1qzq7nb1l-emacs-lsp-booster-0.2.1 \
  /nix/store/62gci4jqaswr4ciw7ikhj2bpa4w2xq03-cp2k-2026.2 \
  /nix/store/3blgz1shmj2pxnspzdg6vc8qvpx7srh9-generics-1.0.1 \
  /nix/store/ig1l7ngk1r37z34x9vw9yssnb41fjc3v-supercollider-3.14.1 \
  /nix/store/lsfm4cw9hf31kcgd6m57fbqbisfwfafz-notmuch-0.40 \
  /nix/store/4v40lkgkpfa7l34qngi5rf2y266db6kf-python3.13-notmuch-0.40-dist \
  /nix/store/chlwn030irxaw9rcmwvq7f2kks3858m0-ocaml5.5.1-frama-c-luncov-0.2.6 \
  /nix/store/psp06mxwny8jqvs5g2w410rk49mlkmhf-python3.13-notmuch2-0.40 \
  /nix/store/q6qganzz49rqpavca44bn0v3f262z007-lieer-1.6 \
  /nix/store/bca1hfwx8p45da39pgh6ylx5kmk434x3-notifymuch-0.1-dist \
  /nix/store/an3w288dkc63bx3hynpmz8s8ik36i3xj-cubical-0.9 \
  /nix/store/fg3imajn4sw2rvmjqsbc3w3g50hq9kf4-python3.14-pycflow2dot-0.2.3 \
  /nix/store/ydgay6qr5nzryywxfcj60z1rd4fx0bmk-agda-categories-0.3.0 \
  /nix/store/lh32a14ih644f93cq6hgslqsnrzlr5sx-python3.14-notmuch-0.40 \
  /nix/store/z6ldgh490v2pqzykpacg94mbjqjmg22c-rtags-2.46 \
  /nix/store/c3kmrp8ipgijr56swkyavpxsqhnyc28s-python3.13-notmuch2-0.40-dist \
  /nix/store/1i2k82ny8148nxaxviqnxikhdc27aiph-trexio-hs-0.2.0 \
  /nix/store/clqsn4wqfpy44knyy7vwzyqqjpx7d9xz-functional-linear-algebra-0.5.0 \
  /nix/store/az9knx10022srcyfxyw79gs9phxsikdq-frama-c-33.0 \
  /nix/store/8cc1z97wl3isf9g289iwyvrrmcx539kk-agda2hs-1.4-doc \
  /nix/store/xv9vb8s1fligcfxky9hmrzk9z66q5dal-trexio-2.6.1-dev \
  /nix/store/8nfammkz841d71648jd8d0kqp4vfan5v-fcitx5-m17n-5.1.8 \
  /nix/store/9ys1179n0csnmxmg3h71z4mln361ial4-nam-shub-of-enki-0-unstable-2026-08-16 \
  /nix/store/65bhx596dykabagdyywg0qqbjbb5zm8v-notmuch-addrlookup-10 \
  /nix/store/px26rgadizsg5hxahar09a18cf23zmmf-notmuch-0.3.2 \
  /nix/store/8kfj36vvaqa72pmg5gj4hk8vzmb72g1r-Agda-2.8.0-data \
  /nix/store/vaqvkzfd3xi92ab201j13xdsapvg3k5l-notifymuch-0.1 \
  /nix/store/5zsl8fqsmaqndswaqx0f70cixch5cr27-m17n-lib-1.8.6 \
  /nix/store/8pqxmddmn7cidhci7bcrb4z6pc7nbrjn-ibus-typing-booster-2.30.11-with-hunspell \
  /nix/store/mqi6lbnkdp30q3rm3rxivp98d81sn81h-alot-0.12-dist \
  /nix/store/8i4wsyd8rxf4wdz19qx4kz35lqdv70s0-notmuch-0.40-bindingconfig \
  /nix/store/hv68jr38ibkcihl7rlbki2wkrn2rpnmn-ocaml5.5.1-lambdapi-3.0.0 \
  /nix/store/d09rcq61zdbh7c6mcrbab4kbkngazf0g-ocaml5.5.1-why3find-1.3.0 \
  /nix/store/f376ny0cb072mk7b0b7x0d1i1agymprg-python3.14-pycflow2dot-0.2.3 \
  /nix/store/xy6f2ky1kirhn3map1r7s8c6wzpp4ic0-mujmap-0.2.0 \
  /nix/store/p7g3drg9246x3h6l279qwk06i7xmb7p6-cp2k-2026.2-dev \
  /nix/store/nlfy7hqj7lif974a8f1sp4z94jzh5s4g-afew-4.0.2-dist \
  /nix/store/vb2r1sxfidj5cdkq75cpd6925x1cj8rr-standard-library-2.3 \
  /nix/store/fvsw8cy7knzqc6mb3rsdfy19bb71k5xq-afew-4.0.2-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iarwvxfg0723crnb0xgdmjp628xv3izd-ocaml5.5.1-frama-c-luncov-0.2.6 \
  /nix/store/fnck1wzcc1rj727jzrav138cgqyn44jd-python3.13-pycflow2dot-0.2.3-dist \
  /nix/store/byvwyb9jq9iaiyhprwlsdad76pv6c3fq-emacspeak-59.0 \
  /nix/store/24dzcwvhi8rmvn44srxn86mk7wjhdjkn-cflow-1.8 \
  /nix/store/jdx41y9lgw5sn2lqpgm94lz7lpz09ray-why3-1.8.2 \
  /nix/store/fsf20r3an8k67awj3yxw4hzi3k5zrckv-easycrypt-2026.10 \
  /nix/store/vpbgqdz85zn1skpga55zshlrwv0jvh5l-rtags-2.46 \
  /nix/store/dpm0wz7l0r3cgc6hlqkwjvxhqy09lrb6-python3.14-pycflow2dot-0.2.3 \
  /nix/store/qp3c4kxyv25gs6fbag1l76932rg8s7nw-trexio-2.6.1-dev \
  /nix/store/gfa82qd8n0c2kzwyg3y9cmm6qd9bxz7a-Agda-2.8.0 \
  /nix/store/bq9xxaij02kdk8872j9bwml6b4h9bdkr-idutils-4.6 \
  /nix/store/mgk0jlh99z00qk88zrn8vs94wv0fwayb-ibus-m17n-1.4.41 \
  /nix/store/a0qqhfqam3sdwa1bhq2dmgn3vk6x8gyg-agda2hs-base-1.4 \
  /nix/store/f1f2l5bglcb5wygg1168n4cqczrywgch-ibus-typing-booster-2.30.11 \
  /nix/store/j8saabqnw1iqqq9r4wvdbdf0k7dzn19i-functional-linear-algebra-0.5.0 \
  /nix/store/hsm1nfhsa4glxdb1mraipfgjg3d8km1z-standard-library-2.3 \
  /nix/store/5fk8ik8y55mnry2grdnwynvbzyqnchan-agdaWithPackages-2.8.0 \
  /nix/store/vajbqvsmizjcx63x9pifcll58pbq1jc4-lbdb-0.57 \
  /nix/store/2vahf4cimqsq055y2nicag2nlynmxxsq-agda2hs-1.4-doc \
  /nix/store/nckaw70z7qcyw966s6lmb8mn25qxqpzi-generics-1.0.1 \
  /nix/store/7q6gxv6shh9lr5xkqrhgva4q9wlripix-ocaml5.5.1-lambdapi-3.0.0 \
  /nix/store/isasyg3fwpz4j5ci00xzdqbf1a3mf82a-mu-1.14.4-mu4e \
  /nix/store/s9s7r5ibhbjlmbfs3nfhgxqznkld2c6r-agda2hs-1.4 \
  /nix/store/fq0jsy17a4bhsjdy706arn0g4vbqj8vz-uim-1.9.9 \
  /nix/store/m500ass5xa39dmhyrgw58jnhv43gylfy-emacs-gtk3-31.1 \
  /nix/store/lnn2m0cip2id5kn6zq849h5h6q4qyvqj-frama-c-gui-33.0 \
  /nix/store/pbj1k099zzkgbkcvi8iqi5nps7g9srfc-auctex-13.2-tex \
  /nix/store/7sc9q116dmiv7nfa6fwys07z01z1z76l-m17n-db-1.8.16 \
  /nix/store/j86kyrlxkb4ab4nsjmzplybq6gcbc1wx-mlterm-3.9.4 \
  /nix/store/93cb320arps3s6swb2d7i5ps4klq3w56-ibus-typing-booster-2.30.11-with-hunspell \
  /nix/store/vwdik06p08a34qbvqz6aaj9lrsw7dz6j-mu-1.14.4 \
  /nix/store/lrwkhn81q787997mpr9fk4vqsbxjx0q1-fcitx5-m17n-5.1.8 \
  /nix/store/pdl465ra1msycmcqyb582ajyh90rdjsv-Agda-2.8.0-data \
  /nix/store/cr9i6ddp1fjqbhgn5361dd87mnsyi4lg-emacs-31.1 \
  /nix/store/f2ibc1wihpaf99kgpw409803pkbzs5dv-mlterm-3.9.4 \
  /nix/store/fqp6ww2ch4fj5c5cwzmr92zgv1blinkd-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/hlh13vz3wr7c7mzyl70gwl3xzy530a5d-nam-shub-of-enki-0-unstable-2026-08-16 \
  /nix/store/d6yc8mn92isf40wlwyqsvpbxf8712ihd-agda-categories-0.3.0 \
  /nix/store/7n28maqvvf2kms6rqiija27ggkbahv9z-python3.14-pycflow2dot-0.2.3-dist \
  /nix/store/gc83jk4zsk8yryyx9g3pg8paqh1sd622-ocaml5.5.1-why3find-1.3.0 \
  /nix/store/wvwsg1znkz3mhpxha861zm4lp607mhfv-cubical-mini-0.5-unstable-2025-06-13 \
  /nix/store/vv4ngz2hn7fbn3i33x0cgsfi24cpjc5w-agda-prelude-0-unstable-2024-08-22 \
  /nix/store/55lk47bmwik03pqx3gpfn6w65xq1z0yr-trexio-hs-0.2.0 \
  /nix/store/liphpl5s1c5bylgkhfaq17jkxm9m892i-Agda-2.8.0-doc \
  /nix/store/4j2bh98zfwwajy4z23klwm311gb6fnz5-supercollider-3.14.1 \
  /nix/store/rjg9k6rnajjl4qs0v45vq346lf8bmzrm-auctex-13.2 \
  /nix/store/y8rmmk467w0nd27xs1017cgjsv8is59x-frama-c-33.0 \
  /nix/store/zy1g3z2hhg5v30zhyjha5qpi5ass7kqm-ocaml5.5.1-frama-c-33.0 \
  /nix/store/jsk4xpldsaraiww9qy6av8nj1b0pql94-python3.14-pycflow2dot-0.2.3 \
  /nix/store/kwps94icf967adbn4zc8rwn08xdxgysk-why3-1.8.2-dev \
  /nix/store/yiz29s3xjdvi0781r7i0m01p76ppmmn7-cubical-0.9 \
  /nix/store/4ivmqirqhqkbfsh82dnmj6n6qjjq4xfl-ocaml5.5.1-frama-c-lannotate-0.2.6 \
  /nix/store/24h2qfgy0vc2r5zh64nsv9q60chbibcb-python3.13-pycflow2dot-0.2.3 \
  /nix/store/nd1x7aik5nzzvqmdwkilw4z3mg4hi45y-agda2hs-1.4-data \
  /nix/store/rvx4z3gpnixrnksxb4yg7r37l1c7ls8p-trexio-2.6.1 \
  /nix/store/mjzklgciyfabk4r2vm3gc7p9hmfjx8pb-1lab-0-unstable-2025-07-01 \
  /nix/store/dqdjzjfwmmdnk49wv32bpfg0hw9skik7-cscope-15.9 \
  /nix/store/ddxr22m1k2rqlw8bzpmx76bgmfymbrxk-emacs-lsp-booster-0.2.1 \
  /nix/store/bbgq3fn6al3wfvbgjw52fy7a7xjahpil-agdarsec-0.5.0-unstable-2025-08-05 \
  /nix/store/83mazkmxl68897cqcc62ypyliqras8x5-m17n-lib-1.8.6 \
  /nix/store/li1d08rz57062b4l5cfsga13vz04lym2-Agda-2.8.0-bin
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- meli

  :white_check_mark: 68 packages built:

- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- aerc
- afew
- agdaPackages.functional-linear-algebra
- agdaPackages.standard-library
- agdaPackages.generics
- agdaPackages.cubical-mini
- auctex
- cflow
- alot
- cscope
- cp2k
- emacs (emacs31)
- easycrypt
- emacs-lsp-booster
- emacs-gtk (emacs31-gtk3)
- astroid
- emacspeak
- fcitx5-m17n
- haskellPackages.Agda
- haskellPackages.agda2hs
- frama-c
- haskellPackages.trexio-hs
- haskellPackages.notmuch
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- idutils
- ibus-engines.m17n
- lbdb
- m17n_db
- m17n_lib
- frama-c-gui
- mlterm
- mu
- muchsync
- mujmap
- mlterm-wayland
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- nam-shub-of-enki
- lieer
- pycflow2dot
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- python313Packages.notmuch
- python314Packages.notmuch
- python314Packages.notmuch2
- python314Packages.pycflow2dot
- python313Packages.notmuch2
- rtags
- trexio
- uim
- supercollider_scel
- why3
- why3find
- vimPlugins.notmuch-vim
- python313Packages.pycflow2dot

---
### `aarch64-linux`

  :x: 19 packages failed to build:

- aerc
- afew
- alot
- astroid
- haskellPackages.notmuch
- meli
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- python313Packages.notmuch
- lieer
- python314Packages.notmuch
- python314Packages.notmuch2
- python313Packages.notmuch2
- vimPlugins.notmuch-vim

  :white_check_mark: 49 packages built:

- agdaPackages._1lab
- agda (agdaPackages.agda)
- agdaPackages.agda-categories
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.agda-prelude
- agdaPackages.generics
- agdaPackages.standard-library
- agdaPackages.functional-linear-algebra
- agdaPackages.cubical-mini
- cflow
- cscope
- easycrypt
- emacs (emacs31)
- auctex
- emacs-lsp-booster
- emacs-gtk (emacs31-gtk3)
- fcitx5-m17n
- frama-c
- haskellPackages.Agda
- haskellPackages.agda2hs
- emacspeak
- haskellPackages.trexio-hs
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- idutils
- ibus-engines.m17n
- frama-c-gui
- m17n_db
- m17n_lib
- mlterm
- mlterm-wayland
- mu
- nam-shub-of-enki
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- lbdb
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- pycflow2dot
- python314Packages.pycflow2dot
- rtags
- trexio
- uim
- supercollider_scel
- why3find
- why3
- python313Packages.pycflow2dot
