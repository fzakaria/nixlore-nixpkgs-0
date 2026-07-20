From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Mon, 20 Jul 2026 23:37:25 +0000
Message-ID: <542871.c5028363931@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#issuecomment-5028363931
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 542871`
Commit: [`0be7eabfc9ecbbd8a135a9818232a3b3bc32dfca`](https://github.com/NixOS/nixpkgs/commit/0be7eabfc9ecbbd8a135a9818232a3b3bc32dfca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0be7eabfc9ecbbd8a135a9818232a3b3bc32dfca..pull/542871/head))
Merge: [`2ae467a1fc6415b17d781bbdaf06a7c2259a1456`](https://github.com/NixOS/nixpkgs/commit/2ae467a1fc6415b17d781bbdaf06a7c2259a1456)

Triggered by @aduh95 (14309773)
Logs: https://github.com/aduh95/nixpkgs-review-gha/actions/runs/29778842850/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nodejs-test.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nodejs-test.cachix.org-1:WvIzKH8IKBPG+VBNgA33RHVP11pL42HiqYSfvLYjwBc=
  ' \
  /nix/store/h94bm55857q6hlaw16x7wifwil4dgxvj-dataspell-2026.1.2 \
  /nix/store/im1vfsbp8fa4b6dag198ykqkrs1d99s7-rstudio-2026.04.0+526 \
  /nix/store/id6k8n48ay62nz5qqzqzk325408z1h9g-ocaml5.4.1-ocaml-r-0.7.0 \
  /nix/store/0yz7n13bccisafiddqa3kqzxjqf39rll-python3.13-cnvkit-0.9.13-dist \
  /nix/store/f9v52ffs10lxfl71flm5f7vndw35myql-macaulay2-1.26.06 \
  /nix/store/dx730krm4mincbqhpi3w68hs70h4694p-R-4.6.0 \
  /nix/store/77pw65f0kjd8zix5m7gv7xsp5bz8bp1g-check-pkg-config-R \
  /nix/store/d3b08blq4v3jyambw70lsc9mx4kmkmmr-spark-3.4.4 \
  /nix/store/zf8xll83xc24yi5sqgp34y6gmk7s1d8y-python3-3.14.6-env \
  /nix/store/9g1l180j7j87vjz5950s28wpivhx5rcm-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/a02wswpgdvbqp4jfvf2d0kwwq725r12l-resorter-0-unstable-2023-07-14 \
  /nix/store/5g04k8bs0ckbdwj9m9gw5vqz81jwfqgi-python3.14-cnvkit-0.9.13 \
  /nix/store/3j60y7q591sw7h96fsmn9mi9161q51c4-rstudio-2026.04.0+526 \
  /nix/store/lnzwj9m0k6gbhmx4yqanbcayqafjx1qd-diffoscope-325 \
  /nix/store/fbd17xq7wwc2hsi5axjpls1n9zc175cq-python3.13-rchitect-0.4.10-dist \
  /nix/store/jkwfiby63v6f2b54jxh9bp4jvyhs1hil-python3.13-rpy2-3.6.7-dist \
  /nix/store/4m151fznvly6zxqjikbh2r6n0adg9ann-diffoscope-325-dist \
  /nix/store/bbl5xdbw673wfqq7av0l9w3i8dg3pny2-python3.14-rpy2-3.6.7 \
  /nix/store/zcfb33lvdrl4l7051f7bj33axqdagqy6-spark-4.0.1 \
  /nix/store/8i7r98wxxdrdvbcgpyryf172357v0q11-diffoscope-325-man \
  /nix/store/9b52gf6471m8fjzdnw4jhh68nj6ii6m1-spark-3.5.5 \
  /nix/store/5y4fxzvnkxhd0knlhk25cj26ysf6k91x-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/16955yx0ibdm8yz08g196cia9w4wanvr-rstudio-2026.04.0+526-wrapper \
  /nix/store/8fx3bjhnqwbxcvlm9y42k08wk1xz8ppw-plr-8.4.8.6 \
  /nix/store/cvdp8ab80d5g76alw02q6w1na32wcjra-breseq-0.39.0 \
  /nix/store/anqdrp0fj09md9284ks91kv4a7z2nfcl-pyspread-2.4.5 \
  /nix/store/n5mzd4cn96kmf1alaiz9hfdd39qx7l0c-quarto-1.9.37 \
  /nix/store/8n5vkkyckjd1crq1z3mqjv84pqmkkj7x-rstudio-2026.04.0+526-wrapper \
  /nix/store/lhqpgpmkgxf28cjdqk5x1r384zbx7z4f-python3.13-cnvkit-0.9.13 \
  /nix/store/gyi43h4nll0yxn388i6gzrdlasl9prrc-R-4.6.0-tex \
  /nix/store/dmggs4n2fd3adysvrf0ijm2kcwmfg395-python3.13-rpy2-3.6.7 \
  /nix/store/agzhrmrnpax820k3ad2fw0ny3hbdwps9-python3.13-rchitect-0.4.10 \
  /nix/store/ymlqnbv2f8n18zl99bgcbn2xfrdj0j1w-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/inns4mwd0m3816dar0lgdqaqpqidwq86-radian-0.6.15-dist \
  /nix/store/ajls0xpf3q3m12mkyayd783ayq3z723k-python3.14-cnvkit-0.9.13-dist \
  /nix/store/76p2fc9n9v6byqbq7agg50lrbgpqmdag-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/lasbi2s96h6a91iimjfj468q4ilvzkdf-plr-8.4.8.6 \
  /nix/store/5kqjhcq0j8w96vpzbjpvk2kyjq3fi03p-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/nnnc1ypjainb16zgiwandq6v59lvda7j-plr-8.4.8.6 \
  /nix/store/4q0pjp665cc0zw18r7925jrlj9sfsp4f-ark-0.1.252 \
  /nix/store/38z29vr4y7hfj495paa6hfvbxf7vmapw-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/75xplvy95hwskcf406cgwwbxc0f66h11-python3.14-rchitect-0.4.10 \
  /nix/store/vgs0iwjiwyzrb9217q5b1427z4raxbfc-git-unroll-0-unstable-2026-03-25 \
  /nix/store/x3rfq5hgshsxkxcjafdrz1cxxhhgw0yj-pyspread-2.4.5-dist \
  /nix/store/jxrv3j6gjg34z83x4mbv5s4s3gzm185i-spip-0-unstable-2023-04-19 \
  /nix/store/yq0hfgqssk5f9ijv7j565gc2bqdjjfgp-plr-8.4.8.6 \
  /nix/store/scp9nw9r447nqp9z9av8qvqq0lsp5pzp-vscode-extension-reditorsupport-r-2.8.8 \
  /nix/store/ai5h98g0bavv5c51v6pv561x0xqsmjjl-R-4.6.0-man \
  /nix/store/3f69ck6y4wrx1nv8gs6i5gpn0v2h0af7-plr-8.4.8.6 \
  /nix/store/dvzm3by7568gah9g8ym2gc002waa0dqv-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/fmx7pjwn73rc3s6fwa3lr8k77y5gqrzw-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/2li774pxgvsw3zg2h74yplc3vrrnliyp-ocaml5.5.0-ocaml-r-0.7.0 \
  /nix/store/wy657dxsqwv8rckxgha6b9gwc0nb5qap-plr-8.4.8.6 \
  /nix/store/zy0yh1vh3jqja2qvgqhr3qy0c5yzlqws-golden-cheetah-3.7 \
  /nix/store/vrbck8wf2ny5d75fbn18p72azp5n5xk3-radian-0.6.15 \
  /nix/store/yjwvd2knk45pigvkbr011l4dby13rw55-python3.14-rpy2-3.6.7-dist \
  /nix/store/jg85l9p1icwgzpgp8wrcwciq27rmv54m-python3.14-rchitect-0.4.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nodejs-test.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nodejs-test.cachix.org-1:WvIzKH8IKBPG+VBNgA33RHVP11pL42HiqYSfvLYjwBc=
  ' \
  /nix/store/qxpwc7chbl2a9q1lfhmrz6039f30zv6k-python3.14-rpy2-robjects-3.6.5 \
  /nix/store/jmzslxh72md4arzfl6lh4z01aaj7h2sy-python3.14-rchitect-0.4.10 \
  /nix/store/qqk9g7nibkaam4dyjjgvx4nxh134497p-spip-0-unstable-2023-04-19 \
  /nix/store/dx84bw3xrrziqjcpc2b6r0kcaiwkzb37-breseq-0.39.0 \
  /nix/store/qhsrjrg73ky6571hwv8zy3zwz9brvnml-spark-3.4.4 \
  /nix/store/zq0fczs25s7svkmqc28305k3rf2d2h8r-rstudio-2026.04.0+526-wrapper \
  /nix/store/qz6443q4p1sh9brpsx4zjfzq2q748a67-radian-0.6.15 \
  /nix/store/y4an9nl1ra11h3r54y2p9b303zmqg4ps-check-pkg-config-R \
  /nix/store/19vynva3vg52mv6nnnnlrk2hssj2a8ay-python3.13-cnvkit-0.9.13-dist \
  /nix/store/19hrgk18wm92gda2wvwv8wryig916wrd-vscode-extension-reditorsupport-r-2.8.8 \
  /nix/store/2jch7bzkqj5pxgvirvk2hzrd71aia1qn-plr-8.4.8.6 \
  /nix/store/0w72p3g1ipl7vjz2b50mp6b9iw9agghx-diffoscope-325-dist \
  /nix/store/mmzans3krw3acdm64qjnafznc2q8mvwz-python3.14-rpy2-robjects-3.6.5-dist \
  /nix/store/8w4101gq69jl98f87d8y9sb313q6l2q2-python3.13-rchitect-0.4.10-dist \
  /nix/store/ff0g67dgvzy6njgirzr5sgsdbzpjzxw3-pyspread-2.4.5-dist \
  /nix/store/wqjvrvkq8g3v5mb1f0si34rididr4lwl-plr-8.4.8.6 \
  /nix/store/407il5d069ybg0rykf4w510imv0rxg35-python3.14-cnvkit-0.9.13 \
  /nix/store/8p356cyrp4yd8rlh6160lrcqlspq4yl4-git-unroll-0-unstable-2026-03-25 \
  /nix/store/0rf4gyw86ckp699i21l84spybhvvbbg7-python3.13-rpy2-rinterface-3.6.6-dist \
  /nix/store/67qzdidx12zkd1ay1f22c625vp5q1qzn-python3.14-cnvkit-0.9.13-dist \
  /nix/store/smmrc5p2byzlw8d0v14hap0sgml7dkz0-python3-3.14.6-env \
  /nix/store/jslpn6ggj9iba1n9q4yrcg71q147z8vv-ark-0.1.252 \
  /nix/store/0pb62mqghbx5iqq5134jiz6fw80lp9g5-plr-8.4.8.6 \
  /nix/store/z1wnwwxkka340607cfvsir07xcxxw347-python3.14-rpy2-rinterface-3.6.6-dist \
  /nix/store/ycmcpdnwj7b4hj4gkqpbhkck8810n34g-python3.14-rchitect-0.4.10-dist \
  /nix/store/qmxm87gcs3ngz4dmk4sakz49r7c10ahk-rstudio-2026.04.0+526 \
  /nix/store/fdg5hljxg63k9n82l9cqjm6mgp6iqrai-python3.13-rpy2-3.6.7-dist \
  /nix/store/ghaxi63h20hx0df728vq8hl2syv26ara-python3.14-rpy2-rinterface-3.6.6 \
  /nix/store/lj13f6rp2cgsikc834207gvf38ykr08w-python3.13-rpy2-rinterface-3.6.6 \
  /nix/store/bwyqbzxl5gb4f1dbgl54ahffndvlpzm1-rstudio-2026.04.0+526-wrapper \
  /nix/store/fglb2f69p4s6l8zsf32wyqk3wn1213dq-plr-8.4.8.6 \
  /nix/store/p1h1srvlfkzv6knqr8ycrhj71l1xf2p2-spark-3.5.5 \
  /nix/store/f94kdd371mvf4zmdrv1mzqkn1rkpa1b3-diffoscope-325 \
  /nix/store/975nq0iilpxpfz5r3qdf7akqy9rcd2vh-python3.13-rpy2-robjects-3.6.5-dist \
  /nix/store/9wdc7g247pr0brrjhwgbdkmcnx924yjy-plr-8.4.8.6 \
  /nix/store/fcydy9ngrcwyjy8d4yqdnggpr7cl49s1-pyspread-2.4.5 \
  /nix/store/r9icbfnl76xyj0fz4k27r41dh8bngsvh-R-4.6.0 \
  /nix/store/f0c6r6glqmi2arg5snrh4bwdw7b9cacb-quarto-1.9.37 \
  /nix/store/2395q538q1lzk84mpphm0pxjbigk9skb-radian-0.6.15-dist \
  /nix/store/6w0gndhdz27kbk7pzdjx3kfpxdx607qw-R-4.6.0-tex \
  /nix/store/rr4bpskjqqywqnirdxihp5qp76k69lwf-diffoscope-325-man \
  /nix/store/15qk1sdbydrkq0110z7c4hz23xfvz1lx-resorter-0-unstable-2023-07-14 \
  /nix/store/r5p7vh1aiwr0a1wmc0a8q9n7ki9hwgdq-ocaml5.4.1-ocaml-r-0.7.0 \
  /nix/store/ndffq4g01w1xijqfbril5v74xc7862pi-spark-4.0.1 \
  /nix/store/vqcq3h78806c78xzf73w4r9c0ybmrrx2-R-4.6.0-man \
  /nix/store/b0s735p7hyfyqqi1ncjp502hl6blayjq-python3.13-cnvkit-0.9.13 \
  /nix/store/jmz72aby7a4mxsmi6h4i4sa3c6lvaqyq-dataspell-2026.1.2 \
  /nix/store/cjg50srj8d1zwb91hkgylmx79l6lbb6f-python3.13-rpy2-3.6.7 \
  /nix/store/4zbz5g0y6h6874ackgnpspmr4y5msgc0-macaulay2-1.26.06 \
  /nix/store/g3na90xjq099y4q2jk7rq9ac6sgsa2bn-python3.14-rpy2-3.6.7 \
  /nix/store/sk49avkc61wdzbqhyaj9z981i75dk4m4-rstudio-2026.04.0+526 \
  /nix/store/b5704lp6x132fag72vg1vpmiy1v8pmxh-ocaml5.5.0-ocaml-r-0.7.0 \
  /nix/store/c2fr4hqx2nnxzvm89mibpxba4n5761xi-python3.13-rpy2-robjects-3.6.5 \
  /nix/store/dy86is4zbpkqlb9fan787a8jaq75057l-python3.13-rchitect-0.4.10 \
  /nix/store/wdvjfrgzql30f32rq3z01jpfaxcpd072-python3.14-rpy2-3.6.7-dist \
  /nix/store/29l65vizac9s7bixip58hii5yc9vxig1-plr-8.4.8.6
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined
:x: 5 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc
- yap
:white_check_mark: 41 packages built:

- R
- ark
- breseq
- diffoscope
- git-unroll
- golden-cheetah-bin
- jetbrains.dataspell
- jupyter-all
- macaulay2
- ocamlPackages.ocaml-r
- ocamlPackages_latest.ocaml-r
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresqlPackages.plr (postgresql18Packages.plr)
- postgresql19Packages.plr
- pyspread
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
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined
:x: 4 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader
- sage
- sageWithDoc
:white_check_mark: 40 packages built:

- R
- ark
- breseq
- diffoscope
- git-unroll
- jetbrains.dataspell
- jupyter-all
- macaulay2
- ocamlPackages.ocaml-r
- ocamlPackages_latest.ocaml-r
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresqlPackages.plr (postgresql18Packages.plr)
- postgresql19Packages.plr
- pyspread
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
