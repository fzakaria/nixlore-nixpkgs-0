From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: 4.6.0 -> 4.6.1
Date: Wed, 24 Jun 2026 20:31:53 +0000
Message-ID: <534969.c4793370672@nixpkgs.nixlore.dev>
In-Reply-To: <534969@nixpkgs.nixlore.dev>
References: <534969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534969#issuecomment-4793370672
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 534969`
Commit: [`298862e3a1ebf116f609be2db4f3047275a0c2f0`](https://github.com/NixOS/nixpkgs/commit/298862e3a1ebf116f609be2db4f3047275a0c2f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/298862e3a1ebf116f609be2db4f3047275a0c2f0..pull/534969/head))
Merge: [`9e4389a34507587ff9c19ab7606bac6bb4e8acf1`](https://github.com/NixOS/nixpkgs/commit/9e4389a34507587ff9c19ab7606bac6bb4e8acf1)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28107429314/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dplfk8naj2xyd66p448w96v7rx0hclls-macaulay2-1.26.06 \
  /nix/store/w08pyj6l41zpkqm1h7k8mh6llxfnqf5g-python3.13-cnvkit-0.9.13-dist \
  /nix/store/mbvwqrw59lcdk66j421yifq56v0zcqcq-python3.13-rchitect-0.4.10-dist \
  /nix/store/122jihpsgncvkrxm6vszm8qpiilhk3nd-spark-3.4.4 \
  /nix/store/59nlvbpm4y6nnjdraa28yxb5prpd5kxa-dataspell-2026.1.2 \
  /nix/store/59g23jis7x7wkrb8a1s1gw3kam333ivc-python3.14-rchitect-0.4.10-dist \
  /nix/store/w1ja68d1d7a832kyjhwkiqidyilfgzvb-python3.14-cnvkit-0.9.13-dist \
  /nix/store/dn7fg8v7mvfdqbgyb723ma1p36dbgcrz-spark-4.0.1 \
  /nix/store/4d0pfvaamilm8rvp381pzy46vn4d2km6-rstudio-2026.04.0+526-wrapper \
  /nix/store/2aqld5qi1j6ssvi9phmxf76ash0g8yax-plr-8.4.8.6 \
  /nix/store/rkcr95yspxdmxagc1zbpalg28j8r5wwq-python3.14-rchitect-0.4.10 \
  /nix/store/gca1iq32f1vpqrnqz0xqs57xqdljjb1a-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/0zs4q9vhk2n6ns8js50b3sz0k2zgkb6b-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/lcvwk7jrdrqbmb6f4m9nyz3ndrd6ia05-python3.13-rpy2-3.6.7-dist \
  /nix/store/hl6mknrxmg06kvhzbx114k4wyi7m6kym-rstudio-2026.04.0+526-wrapper \
  /nix/store/yznvl8lvhlhdiy6jm8lrsq6plvx5ibn1-resorter-0-unstable-2023-07-14 \
  /nix/store/kzhl91zs49g55l9cccq9pb7qkzzvziaz-quarto-1.9.37 \
  /nix/store/d5dgnp1rqdp3fx1fvnfml32pwx53wg32-git-unroll-0-unstable-2026-03-25 \
  /nix/store/rz0f40i606xmdd2nvw22f6csxy8n15cv-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/zd120ly0w1i8p4sjqbdrkq2cgbj3g0k5-python3.14-rpy2-3.6.7 \
  /nix/store/7hd5nyijgvxwsj63gkljk6sq4jrsn59r-python3.13-rpy2-3.6.7 \
  /nix/store/xggwrxzx0pkm0nd2achab4yd1krxgv4m-python3.14-rpy2-3.6.7-dist \
  /nix/store/fx9v5q73kk1qxyaqj5carnjxx442lx3h-python3.14-cnvkit-0.9.13 \
  /nix/store/psd24w5kr0kwsjx8g5kh0j7r3gxm7iwl-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/ckcw08fvrxlcrfghmig35np333n02sfm-ocaml5.4.1-ocaml-r-0.7.0 \
  /nix/store/bl0ig61m74f6dah18ybxs5sg4j0yhkqs-plr-8.4.8.6 \
  /nix/store/7ing72j877103wsp8jmsy270n5hvwn41-plr-8.4.8.6 \
  /nix/store/7af11rp41d6jbyps0nlqmnq7iagr3kg5-R-4.6.1 \
  /nix/store/ab4swb9bpl2q11syh7rw0n3lqc4dhdg0-python3.14-otter-grader-6.1.6 \
  /nix/store/gwr6pcmqflnsj6p0ily5g915qaiml6g0-spark-3.5.5 \
  /nix/store/7aaa4kixg21c0xssxn2kfam7677jy62r-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/12hwj38jz6pm3vp3rzfpxbs9ljv0l9fn-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/fb9mbar2vf62nwk67zjf8wqsxmn703wv-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/6z963g4dgi3808rd15gczzypcf2bl2pl-pyspread-2.4.5-dist \
  /nix/store/mjj8zsixqrz3yk34akg1krv35iflpya2-python3.13-rchitect-0.4.10 \
  /nix/store/1gy1rrz2278k440x8lmjwvjk5yj40jf8-golden-cheetah-3.7 \
  /nix/store/xrs3ccs5sa7p55rgkbfvrnh8kmr6r9ka-rstudio-2026.04.0+526 \
  /nix/store/hskb94l73b97mh7yhygfig5fyhpcgxvj-python3.13-cnvkit-0.9.13 \
  /nix/store/mglhnmm4fqzp8i6r7q7vkql69b54gz0a-diffoscope-321 \
  /nix/store/vfq7r8ff05knydjkd2229f4v1z8rkyx4-R-4.6.1-man \
  /nix/store/gln51gyjwzg5p77zn948ca69g0zxkkkf-check-pkg-config-R \
  /nix/store/n7jqky8avqcrxcax414cyqcaa9a8wzb4-plr-8.4.8.6 \
  /nix/store/fwgwchxan86y073zr9gwpj3q2cm9qnr6-pyspread-2.4.5 \
  /nix/store/jp4mq82w92zpr2c5d5afarl2f3ji8xrc-diffoscope-321-dist \
  /nix/store/lyqxwbp4479v1yi38rf7xlphg3vzwbag-plr-8.4.8.6 \
  /nix/store/k1f97ldihvfhrwjyqzjc4pyyssbn77dd-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/5p8m0b92402xb4zp59yia2l6x6nk12yf-spip-0-unstable-2023-04-19 \
  /nix/store/ky5k50mqbi11jkkhkl7jsywi58vllr2a-python3.13-otter-grader-6.1.6-dist \
  /nix/store/g8rdcd4nxq8hvjpfzzz4ym6liim3skg5-diffoscope-321-man \
  /nix/store/ry2clragnpys474cvfq8a28938vj17ab-rstudio-2026.04.0+526 \
  /nix/store/9pnbqj0nsz8yfjvjkr1wq9jsyji7mh71-python3.14-otter-grader-6.1.6-dist \
  /nix/store/f0q52lmssdldc3hnxnckgnibwx0gwgd8-R-4.6.1-tex \
  /nix/store/vldz1qz68v9aizxwsyimypxjm8sdf9y3-python3.13-otter-grader-6.1.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k19rk65738l3mkb5xmh5f4qhs95pd6jy-plr-8.4.8.6 \
  /nix/store/hg82s6avklkmknwisv6zmp993mhlz5c5-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/3xsjg4a58pw9qf5v37s3hp0p3xp52znn-resorter-0-unstable-2023-07-14 \
  /nix/store/n587snbinlyls5f6lxd0rbh1awccg0bw-python3.14-rpy2-3.6.7 \
  /nix/store/4qn7dy8dm7y6c06izw73rz5qadm5f6yc-plr-8.4.8.6 \
  /nix/store/8zml85gny54ch74j5mldhbkgy7nfxkz2-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/ydvf81dmm4s2axmadbilnwqn61my1kk3-R-4.6.1 \
  /nix/store/4gfjwzifjiimfmki0jx1qfqa1sp0982d-plr-8.4.8.6 \
  /nix/store/hkkm1cfb60a53g2z0dgpair0j7y9anf0-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/wfcpi2d99i89w5sb7f712059n0gs4jf3-spip-0-unstable-2023-04-19 \
  /nix/store/nc0fc9nx7bzjx95x3cks6j6p0qgjbh0h-check-pkg-config-R \
  /nix/store/mdb5mf507bqad0a5zp85xngi500i86x9-python3.13-rpy2-3.6.7-dist \
  /nix/store/gff124h2pb54kdpgkqd76d17w6724rsx-python3.13-rchitect-0.4.10 \
  /nix/store/18y2cbkq1r6pqb0xaqvm0i8w5bf6jhxb-python3.13-cnvkit-0.9.13-dist \
  /nix/store/p15cs1vzcsqns6nhdvijhz9xgx361ar3-rstudio-2026.04.0+526 \
  /nix/store/fwbhc4amm1rglp62hwppgd0rmjvgnvia-plr-8.4.8.6 \
  /nix/store/ygx3dv03b7l30ajr7khyn37vk68k4wdd-ocaml5.4.1-ocaml-r-0.7.0 \
  /nix/store/dkndril82gzk6zh8bcgr88klcdsnwys0-pyspread-2.4.5 \
  /nix/store/avki43d1wlkwny56cms45w4hbvnbnrh9-R-4.6.1-tex \
  /nix/store/03n5bdsri8if5mcyxk7bw68csfbwnr31-python3.14-rchitect-0.4.10-dist \
  /nix/store/xgsfzfz2ky22d4wdpfhff68h7lwqbx4y-diffoscope-321-man \
  /nix/store/134bd8ryna2wy1z78wx2x65g7n8bdvcl-python3.13-otter-grader-6.1.6 \
  /nix/store/hjiyfgdqa81viv209y0bpz0ji8p7kqhh-plr-8.4.8.6 \
  /nix/store/nxn3xldmh1hgznbl0yif63lfzlrskydh-spark-3.5.5 \
  /nix/store/xplc75z9ai158vwf28czzc4nshaimgyx-R-4.6.1-man \
  /nix/store/67f06f1cfqlyz59ngkhjqphdajz04j5k-python3.13-rpy2-3.6.7 \
  /nix/store/09ds735vdm56zvimfvk9z252j5lwnf91-radian-0.6.15 \
  /nix/store/yv314728a0gxhnyw6w3q25y753rd1wnw-python3.14-otter-grader-6.1.6-dist \
  /nix/store/q0ljzrygg92fak43q2n1xm2jf40sqz6v-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/lf7i2vza3chf5j5y8yy173bjm370qzc4-diffoscope-321-dist \
  /nix/store/jfpij3kpw34xy72cb42d7xj6166s8m0k-python3.14-rchitect-0.4.10 \
  /nix/store/idliza1riqm9f5gd0x9140wd94phwaiw-python3.14-otter-grader-6.1.6 \
  /nix/store/za5b6k19d6m6n1cp7z5v69z5kqaxn1pf-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/myi4dclf4l57iq191csssjnqywa630m3-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/m8nyvq223kksii003njqb70xq4jf4i68-quarto-1.9.37 \
  /nix/store/86ncxz630rzj9dzslwmgmjql5j4ly1aa-python3.13-otter-grader-6.1.6-dist \
  /nix/store/262yjr9cplz7fvdvkwcrailx7i2hvg52-python3.13-rchitect-0.4.10-dist \
  /nix/store/f09d8n9v157n1jpvplqf7m87q7prh4jd-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/9pj28z6x12jqbb7w2ywnwsg170g5fh3f-python3.14-rpy2-3.6.7-dist \
  /nix/store/dfd90cc0s0224l0dn0kdfvbixdqijph0-dataspell-2026.1.2 \
  /nix/store/z4p73400jvyqhzr0nrk0hpwg10946cgm-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/c6849763sb9wv5ndlw18z236rv9cv95w-plr-8.4.8.6 \
  /nix/store/xhfcafdsk4cyix4jnpwhn7nmyka54c30-python3.14-cnvkit-0.9.13 \
  /nix/store/56vlhzpb4hf9dzkpf6szrwnzk6wwpwnv-rstudio-2026.04.0+526-wrapper \
  /nix/store/g69l5a2av683bva35pdybxjh1dm32jam-python3.13-cnvkit-0.9.13 \
  /nix/store/a7qlqy1dxmrdy5qg047xvhp4vczpfzbw-rstudio-2026.04.0+526 \
  /nix/store/z3iminrl6jswbinzp8p0bzyj6n2bic5y-vscode-extension-reditorsupport-r-2.8.8 \
  /nix/store/p9nm11qgcxlzavr19hm5hjg6yrq3b9xb-pyspread-2.4.5-dist \
  /nix/store/0hmcadnmw0hmmz131xjf2qh78781hcfb-spark-3.4.4 \
  /nix/store/cbl7ss5isf091di2z1rnicah6jz01kak-python3.14-cnvkit-0.9.13-dist \
  /nix/store/41zgz36ynd4p1xd2cbsrv7a8jaxnjif3-diffoscope-321 \
  /nix/store/4vxxf4n2yl9a5a6mdhhi19n6fflxw7cc-macaulay2-1.26.06 \
  /nix/store/yhvsl0acv40cg8gcd092c30h0xiy9v5l-spark-4.0.1 \
  /nix/store/y1ym936bb9x2m1jaw70pil7gqa76jsjx-radian-0.6.15-dist \
  /nix/store/v68kms8wl5jr4532j4sw4qsj4x2n0yc3-git-unroll-0-unstable-2026-03-25 \
  /nix/store/3xrc41bjl176rv4wc2czhv2cycdg6ki3-rstudio-2026.04.0+526-wrapper
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vb1kqyc6m4z3n48iwaz2a04bn8ngcm07-python3.14-rchitect-0.4.10 \
  /nix/store/crkn9mxya0r9l4ddzdl8zarhkj5a5fzm-python3.13-rpy2-3.6.7 \
  /nix/store/al8z85fs33b57f1ql5mdhgrcv2yr2waz-spark-3.5.5 \
  /nix/store/k7zm6yd47cymdsff7n3cp7f73xwhmpyp-R-4.6.1 \
  /nix/store/27a7n2inncfiaad5vgnzmhq353l5j811-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/vcs95m6j1xr1bffngndz2m0g5k0a0h0p-rstudio-2026.04.0+526 \
  /nix/store/sb0zhzx1y8lcn20vjz81y7hvdjssp4b8-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/kpyqh0b12gz60byaw0hbq8xwppsh6cmy-spip-0-unstable-2023-04-19 \
  /nix/store/9gbjmqdj6bpmd55v51k50d0phngbgk2r-plr-8.4.8.6 \
  /nix/store/42wfn586ys9rqskr36wpf72l1gzh888p-python3.13-rpy2-3.6.7-dist \
  /nix/store/61wk4c6hixcj7440smr2ila0zs83ks0s-spark-3.4.4 \
  /nix/store/vxjbwgd9id1v7iinxlrvfzmiv94kpfnp-python3.14-rpy2-3.6.7 \
  /nix/store/hwvw2m5ipiga4f6md9413lsl10mq8fsy-plr-8.4.8.6 \
  /nix/store/2cp3mylycqchcnssn7lpkd67s9l84y4j-python3.13-rchitect-0.4.10 \
  /nix/store/1lva6amm5xz8ljkssyyzzp8f56fk6h19-plr-8.4.8.6 \
  /nix/store/7w5mqq9k5pk6jrpfjf73884kapyyilqx-python3.13-rchitect-0.4.10-dist \
  /nix/store/zc5fdjs2jbvkp0yhdnl4g75kr9j39ldm-python3.14-cnvkit-0.9.13-dist \
  /nix/store/9zg0ib81dnr9kplwl7v1lcv5q9f4jp12-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/c5wv3pi8flfiq9wdg6iwc4s3mhq448rv-quarto-1.9.37 \
  /nix/store/namclha779s9jc4p4cl56xxj1js35p3i-R-4.6.1-tex \
  /nix/store/5zz0gmjchwhyca1jg3dn9amb8cg8jwq5-check-pkg-config-R \
  /nix/store/4yvwxbykwkc2vkymink3avpxjncqpmsf-rstudio-2026.04.0+526-wrapper \
  /nix/store/lpnsxxkh1yzam02hpvidagn0c90hlxng-plr-8.4.8.6 \
  /nix/store/nalsyg11fbazgi7xi52p0middlvwrdyq-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/y9agrps8mkf9p8rd80jj7bbqd9ykaymq-python3.13-cnvkit-0.9.13 \
  /nix/store/wbji4zrpfl31qfdmhdvwlm1zl3npmqpg-resorter-0-unstable-2023-07-14 \
  /nix/store/j9005yzmlzkw4i7ck1drk8fgvhx6x4hx-python3.14-rchitect-0.4.10-dist \
  /nix/store/pp5fhx571hr6ss8r8k7mq16hwkn8sc8b-python3.14-rpy2-3.6.7-dist \
  /nix/store/k0r90s52nz246aa1r54nyapmsh8mqm4y-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/zil6hissm2709yprm25dbswi76vg0sb7-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/znsmxvxfpjvv6zblkv8fdg0h09frwsjf-plr-8.4.8.6 \
  /nix/store/rl2bcn7za3j42qgf2rk55bdfysi6p9ak-R-4.6.1-man \
  /nix/store/w9n552mlfnpijy7r1cbp78z5cp7bmjhq-ocaml5.4.1-ocaml-r-0.7.0 \
  /nix/store/jp85af9g382yvbqxld9ikncc1p7r1k8f-plr-8.4.8.6 \
  /nix/store/hh2y7j0vpwjq14fmcbh3vy9hbnncmwk0-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/bvxm1jz5081d3fam7vwlfim3255zxg11-git-unroll-0-unstable-2026-03-25 \
  /nix/store/8d56jiz5yx21vazbzz852b1qc1m2nrz9-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/vd8qp7q3z97rlxfbpn7vy0f4c8q1q2rh-macaulay2-1.26.06 \
  /nix/store/gnv9ma3c9hk4kgbs77fwwdf6xhfmr77d-python3.13-cnvkit-0.9.13-dist \
  /nix/store/4sd2ymsnd84q8ws9lcw4179fw7pfh7jv-spark-4.0.1 \
  /nix/store/qfqap3gp7cc3jw5y82jd85hrpizbca1x-python3.14-cnvkit-0.9.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jklv8h6gbwd8xazzwbch0n45b8lr6xmr-check-pkg-config-R \
  /nix/store/0fyvp5yc10c19m5r5sra5zz20igrq9lk-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/qhap37ical440ai8sq5cdlmkj8chvbsm-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/6x1cf1vg2ni3yz1jnyvar31czrpafp7f-python3.14-rpy2-3.6.7 \
  /nix/store/dhm4bvfzb6ax6y7r5snbpf5zrv122d51-python3.14-rchitect-0.4.10 \
  /nix/store/rh2r7llqi9jw3zgd2zgidw7x6gr2xv69-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/jm14wgk976inrn057pl6slq1sk71q2p3-ocaml5.4.1-ocaml-r-0.7.0 \
  /nix/store/7dg8cxilykx2mhrczw4w0i1xmc1zvfnq-python3.13-rpy2-3.6.7-dist \
  /nix/store/nhsdnzv8m9iaf1bj4ys11clipzlqkpj6-python3.13-rchitect-0.4.10-dist \
  /nix/store/jcf5c22d5lc1pifhajdwd83r1fjf6nhg-rstudio-2026.04.0+526-wrapper \
  /nix/store/ahdlqjl9n5xry5g5fmichgiyv3zv2m2b-resorter-0-unstable-2023-07-14 \
  /nix/store/68b8xa00na8sks9rg3f183casp2p0j6f-python3.14-rchitect-0.4.10-dist \
  /nix/store/0ybv4vd9p4kflcajz1ixgr336gf45f0w-python3.13-otter-grader-6.1.6 \
  /nix/store/gzfaznc0pq00gljxqn5v7j9vlld34k0l-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/q2kkijcn35ccxbilhn5s8q0mqm22ph4h-python3.14-otter-grader-6.1.6-dist \
  /nix/store/mpwvyhf907rh8vxar9gmgqvw8ykyyy0i-R-4.6.1-man \
  /nix/store/2fflw2i91r7xmn95c6pc8hihhvgfvifv-python3.13-otter-grader-6.1.6-dist \
  /nix/store/d1azdbb9sbcb4xm5d0xxyx2ncdp5i4if-diffoscope-321-dist \
  /nix/store/gpda3w0742qfr0xprk52p75b0ga0w1l0-R-4.6.1 \
  /nix/store/6kcqb1xczsb9y5qpva6jfib1n5njq1k0-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/3cm3rs0c1vdfygbhv67gm4g2k6v9mdwr-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/0r531ksbbiizzxbyz07qxi1v7dx3k7is-diffoscope-321 \
  /nix/store/7jvhza1nxvmxxr0ln5vlj8g1hj1rqz1z-plr-8.4.8.6 \
  /nix/store/wp1h0s39vkdc4vc744vr17kl0asy3zhj-macaulay2-1.26.06 \
  /nix/store/0x1l790wpkyly8c11mssg2frxgsmnljz-plr-8.4.8.6 \
  /nix/store/hql7974ibcyfc585kc16d0pisis56pdf-python3.14-rpy2-3.6.7-dist \
  /nix/store/x7z6js84p5g39qpbf879czinkgi9nkjc-spark-4.0.1 \
  /nix/store/h1bfd7avk0by0gk81pysb9655rvk570v-vscode-extension-reditorsupport-r-2.8.8 \
  /nix/store/jw10s3mknd8nws2h1hxafkqkzczkg640-diffoscope-321-man \
  /nix/store/vgnncd650dh0i8khyyg6hkxmvx3x6mi0-git-unroll-0-unstable-2026-03-25 \
  /nix/store/r0i8j0fqf5w5fd5vn8dbx93b8kmzaw6p-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/0s0v012d7m17i875pzzgsm392yvqagfd-quarto-1.9.37 \
  /nix/store/87vjpzln5dirl7iclzyapxk693yi9jwl-python3.13-cnvkit-0.9.13 \
  /nix/store/9v17wdhy1agi04sibscw0vgs8kg2bchi-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/2j0nxnvdl09rca358rak766h6c5305x7-R-4.6.1-tex \
  /nix/store/r95x8a2y759mlqdpx7vi0k0q5jxn4icr-python3.13-rchitect-0.4.10 \
  /nix/store/ilhn4s97gz1vf7c9jxq2q8r9jc711779-radian-0.6.15 \
  /nix/store/22qvzxaz6kzxakrq3cj6zz6s4w6rmq75-python3.13-cnvkit-0.9.13-dist \
  /nix/store/q5c84712ff554sjdbd5vn6kjlvw2gz26-plr-8.4.8.6 \
  /nix/store/vlqhinfbkqzvkkzb1s1c84jpg8n2m8cq-python3.14-cnvkit-0.9.13 \
  /nix/store/7cg9jg02z67ypa8ysdlvc31p057aygy6-plr-8.4.8.6 \
  /nix/store/aas0v302pv105cqc3c22f97038dka197-python3.13-rpy2-3.6.7 \
  /nix/store/w01xll2xaw92wixrf00ak7kc0c2i4pi5-spip-0-unstable-2023-04-19 \
  /nix/store/pgb8h4rhka88m7fmf6ry8lmbvwlj4agq-spark-3.5.5 \
  /nix/store/7734f8xhi6681xf9qpvc6yfwqh5hbdny-plr-8.4.8.6 \
  /nix/store/b5rqlx8srcajrlg56yy1n4kmkydjxkai-radian-0.6.15-dist \
  /nix/store/8l3wj2yng3warkrlpfk8fa2jd7awk70y-python3.14-cnvkit-0.9.13-dist \
  /nix/store/1hm4z2yfkwbibfyd9byvjzy4dviv4g2i-rstudio-2026.04.0+526 \
  /nix/store/raadajyirp6f51506760fj6mawqfdfaj-spark-3.4.4 \
  /nix/store/2s2grrlh84sqwzfyskphmc5ih26jbzw4-python3.14-otter-grader-6.1.6
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined
:x: 5 packages failed to build:

- postgresql19Packages.plr
- radian
- sage
- sageWithDoc
- vscode-extensions.reditorsupport.r
:x: 1 package still failing to build (also failed on master):

- yap
:white_check_mark: 36 packages built:

- R
- diffoscope
- git-unroll
- golden-cheetah-bin
- jetbrains.dataspell
- macaulay2
- ocamlPackages.ocaml-r (ocamlPackages_latest.ocaml-r)
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresql18Packages.plr
- pyspread
- python313Packages.cnvkit
- python313Packages.otter-grader
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.otter-grader
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined
:x: 2 packages still failing to build (also failed on master):

- sage
- sageWithDoc
:white_check_mark: 38 packages built:

- R
- diffoscope
- git-unroll
- jetbrains.dataspell
- macaulay2
- ocamlPackages.ocaml-r (ocamlPackages_latest.ocaml-r)
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresql18Packages.plr
- postgresql19Packages.plr
- pyspread
- python313Packages.cnvkit
- python313Packages.otter-grader
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.otter-grader
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---
### `x86_64-darwin` (sandbox = relaxed)
:fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined
:x: 2 packages failed to build:

- radian
- vscode-extensions.reditorsupport.r
:x: 2 packages still failing to build (also failed on master):

- python313Packages.otter-grader
- python314Packages.otter-grader
:white_check_mark: 29 packages built:

- R
- git-unroll
- macaulay2
- ocamlPackages.ocaml-r (ocamlPackages_latest.ocaml-r)
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresql18Packages.plr
- postgresql19Packages.plr
- python313Packages.cnvkit
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- resorter
- rstudio
- rstudioWrapper
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined
:x: 1 package failed to build:

- postgresql19Packages.plr
:x: 2 packages still failing to build (also failed on master):

- sage
- sageWithDoc
:white_check_mark: 33 packages built:

- R
- diffoscope
- git-unroll
- macaulay2
- ocamlPackages.ocaml-r (ocamlPackages_latest.ocaml-r)
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- postgresql18Packages.plr
- python313Packages.cnvkit
- python313Packages.otter-grader
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.otter-grader
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudioWrapper
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r
