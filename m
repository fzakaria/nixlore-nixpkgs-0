From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcore: 2.3.3 -> 2.3.10
Date: Sun, 29 Nov 2026 23:55:31 +0000
Message-ID: <595229.c7264829755@nixpkgs.nixlore.dev>
In-Reply-To: <595229@nixpkgs.nixlore.dev>
References: <595229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595229#issuecomment-7264829755
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595229`
Commit: [`f43e08b0bbf63eb535947e569dd00c0fb4c70500`](https://github.com/NixOS/nixpkgs/commit/f43e08b0bbf63eb535947e569dd00c0fb4c70500) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f43e08b0bbf63eb535947e569dd00c0fb4c70500..pull/595229/head))
Merge: [`1e96f31a6583d9e63781b49dfdf4c723539f8662`](https://github.com/NixOS/nixpkgs/commit/1e96f31a6583d9e63781b49dfdf4c723539f8662)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324893733/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvgygyrsms35dqqcr5rvb89fs1m8g85s-python3.13-fastcore-2.3.10 \
  /nix/store/pxg969r5gy1v3r9s9sv0g8zn7sdadjgv-python3.14-fastspec-0.2.7-dist \
  /nix/store/pqhynp0frr739svkjs2yzksm3y7vvhzh-python3.13-fastcore-2.3.10-dist \
  /nix/store/n755l3k6mcqgzg0isz9c6zl4fmvna0jr-python3.14-ghapi-2.1.5-dist \
  /nix/store/pfrf7ssbz1nnijw5i46bn9xcm0j5ncrd-python3.13-fastai-2.8.12 \
  /nix/store/a4lj3kj4563yj4bdns22j247ir94gw5n-python3.13-execnb-0.3.4-dist \
  /nix/store/1wb927p0yc7xwsiarwa4n956w0gbkrzf-python3.14-execnb-0.3.4-dist \
  /nix/store/y27n062f05g869q1z0afjd6qxlxpijk1-python3.14-fastai-2.8.12 \
  /nix/store/53kavkl9j86rla3vhcm51badsvzbhj9z-python3.13-fastai-2.8.12-dist \
  /nix/store/g1n8wwjk956v3g0d8y28xwj41r7bbyx0-ghdorker-0.3.2-dist \
  /nix/store/r7m1bf1fsprk5m4czalh70flg968wjry-python3.13-apswutils-0.1.2-dist \
  /nix/store/banxqfi8c0ycpbkjc6z03mh4y41d7rjp-python3.14-fastdownload-0.0.8-dist \
  /nix/store/yj1qcnh7axibmm4igsmbq3xw9347snhr-python3.14-fastprogress-1.1.6-dist \
  /nix/store/06413lv0zka0capjqimqw3bjx41mwfs3-python3.14-fastgit-0.1.5 \
  /nix/store/0g233zn1xj9wx3x7f5768pzfnld9h5hi-python3.13-python-fasthtml-0.13.3-dist \
  /nix/store/dcvn3kck59idahgi99l1npacgkyygxgv-python3.13-nbdev-3.3.28 \
  /nix/store/dfahrvsmc1whph13dw4l4bn4yrjq0az1-python3.13-fasttransport-0.0.4 \
  /nix/store/7b0gm4g4lyafg2342x2ydvh040ljwcrf-python3.14-nbdev-3.3.28 \
  /nix/store/wchykwy4qricvd1f1j3wnfamw32nv3hn-python3.13-execnb-0.3.4 \
  /nix/store/lqj1140g8377yalkxr1xidkkg7xj7vyp-python3.13-fasttransport-0.0.4-dist \
  /nix/store/n3ldlydz8hkfw7abg194l525wqx43l2w-python3.14-python-fasthtml-0.13.3-dist \
  /nix/store/yz426hvhn4ir0b4xmslg6wr4qc9ykzsr-python3.13-fastgit-0.1.5-dist \
  /nix/store/nkx4lkbc0mjslbl94dasn2l06m4jwrv5-python3.14-apswutils-0.1.2-dist \
  /nix/store/xb3c2lsa4l2lmnh6z5xkp6i8y4alxjr2-python3.14-fastprogress-1.1.6 \
  /nix/store/cmqmdmvxbdk40x9lsjdcwzaddhd514l0-python3.14-execnb-0.3.4 \
  /nix/store/9yrvg5g4rl6z93c235af53ya9dr2bjam-python3.14-fastlite-0.2.4 \
  /nix/store/nxa9n6xx97y7r3p73wr1giwai22ygiba-python3.14-nbdev-3.3.28-dist \
  /nix/store/8wzhxsqyvdwijbiy4q9w6l1d7rdq0b7f-python3.13-fastspec-0.2.7-dist \
  /nix/store/8xa3wdmq61nvpngc6684a7wbyidwbdib-python3.14-fasttransform-0.0.5 \
  /nix/store/msvbc0dl3rgk594qamkwy0kc92dhyjdw-python3.13-fastdownload-0.0.8 \
  /nix/store/3k876sk9vz3ylw3s7adwzr3zdkk6hsvq-python3.14-fastai-2.8.12-dist \
  /nix/store/khawwsydn29v06bspsgm63bkzm50si7d-ghdorker-0.3.2 \
  /nix/store/axwk8pc4qnvl1n7slmjkyickkzl0vf8z-python3.14-apswutils-0.1.2 \
  /nix/store/04m4vb2ficy6l0pmdamrlv340h70r1rx-python3.13-fasttransform-0.0.5 \
  /nix/store/2fv00r6f1srwyi57cahsfgnv2zzvamz3-python3.14-fastdownload-0.0.8 \
  /nix/store/hhs05rq85bhw05m4g8kadbmwlalk1qyp-python3.14-fasttransform-0.0.5-dist \
  /nix/store/1708dmbfr3dd12nizngxpz66yd8rxjcx-python3.14-ghapi-2.1.5 \
  /nix/store/92jvg29crx8c7c8m7lic6wnn0znh3iwf-python3.13-fasttransform-0.0.5-dist \
  /nix/store/dhgl81cx94fl62y6sqpz3k5zkyqrlmls-python3.13-ghapi-2.1.5-dist \
  /nix/store/smnzsj6aixv2szsabry8fcnhaf3w63cq-python3.13-python-fasthtml-0.13.3 \
  /nix/store/94ypbhpfx9ilgj7rbqk19ay3mkm698hp-python3.13-fastlite-0.2.4-dist \
  /nix/store/a71gn7q5jb9adsb7k3l3wlnh2rzzhw1l-python3.14-python-fasthtml-0.13.3 \
  /nix/store/5ggaznpacazy8b89g5irgzkab37qs07g-python3.14-fastspec-0.2.7 \
  /nix/store/0ciixxk8lgxnj687bnkdlay5l8qhbzs4-python3.13-nbdev-3.3.28-dist \
  /nix/store/nrfpxdp065qrjaghlpw6lm28j0nmk1l3-python3.13-apswutils-0.1.2 \
  /nix/store/88r0yy2q37qpysqg2qa6vvrsa1y1c890-python3.13-fastdownload-0.0.8-dist \
  /nix/store/qis62093gc8m7k1ds7ixw9vxivd6vffj-python3.13-ghapi-2.1.5 \
  /nix/store/m4nkad8156a0rc8iw20whik16kii2i1l-python3.14-fastcore-2.3.10-dist \
  /nix/store/4l35s6s0436a8q7qrzrb433vyjwrfsc8-python3.14-fasttransport-0.0.4 \
  /nix/store/v3kagdazz84c9l7flzmci7b3fjw2aj98-python3.14-fastgit-0.1.5-dist \
  /nix/store/xsv8id9kkiqqv8zn1y2bxdnlxvqgwjdd-python3.13-fastspec-0.2.7 \
  /nix/store/5aln625fm8bs5rpky43iwzfk83vq0gdw-python3.14-fasttransport-0.0.4-dist \
  /nix/store/d6p9c23rrxxglja4sg9p0ranhy6dq261-python3.13-fastgit-0.1.5 \
  /nix/store/paa5fjg36498iyf9hdi25mfcvwm24xsx-python3.14-fastlite-0.2.4-dist \
  /nix/store/dcxqxfg7h8i1davcqc2216cc6cd345hv-python3.13-fastprogress-1.1.6-dist \
  /nix/store/19kgxaljxfaiv9m36il734clp9fd8q5m-python3.14-fastcore-2.3.10 \
  /nix/store/m3n7c3frhrds2ma4s6chkrm7cywppilg-python3.13-fastprogress-1.1.6 \
  /nix/store/zkyx5qdhs7ip7fza4lh12d843phy57mz-python3.13-fastlite-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c1c7np88h2gk0jfrfghzvyhsrz15y3gn-python3.14-fastgit-0.1.5 \
  /nix/store/243afgf6g8fxamggdxz5gipd6p3vwwsh-python3.14-execnb-0.3.4 \
  /nix/store/lc34yj02znxmxxvdyahvy8f5y8awf9ad-python3.13-fastgit-0.1.5 \
  /nix/store/l8f26acl97afz2csdv916y7cyvzd2r69-python3.14-fasttransport-0.0.4 \
  /nix/store/7gxzwx75w10fha0capf8iz74j14w81d4-python3.13-fastlite-0.2.4-dist \
  /nix/store/345qmip638kv7b22d8yiqlc3m87aj2c5-python3.13-fastprogress-1.1.6-dist \
  /nix/store/9j71awwvryc9ci98aqig9q4bslh4p4ck-python3.14-fastprogress-1.1.6 \
  /nix/store/vls3k392pljmz1l14g67jlifwizdbrv1-python3.14-apswutils-0.1.2 \
  /nix/store/fnig4x5k8s522j5ak82ark92yxgwm2nf-python3.14-fastprogress-1.1.6-dist \
  /nix/store/ffq0f791x1fin3hb8y7mys1sw7kfr1sj-python3.14-fastdownload-0.0.8-dist \
  /nix/store/2p69130s85hj9c19vmn65iknjmraxv3n-python3.14-fastgit-0.1.5-dist \
  /nix/store/4amvfc7sljcmq6gjvnp6dr2ypl29njgk-python3.13-fasttransform-0.0.5-dist \
  /nix/store/6whsrkr83120v9xc17ip38shz5xg2rgm-python3.13-nbdev-3.3.28 \
  /nix/store/3s2apz92gj0z4fp0fkx0943djrakxdkk-python3.14-fastai-2.8.12-dist \
  /nix/store/na80sw1f07hn1j4gcma8pgsb1xvgpdsq-python3.13-ghapi-2.1.5-dist \
  /nix/store/ipiagrl0cnspicgkm07jywplb324z8b4-python3.14-fasttransform-0.0.5-dist \
  /nix/store/bnn5gg83jqiv976yyb08gzsv04qy1pqn-python3.14-python-fasthtml-0.13.3 \
  /nix/store/yn6mzcp8861ha5vd4ps73pdbhy8lvyms-python3.13-fastai-2.8.12-dist \
  /nix/store/pa8c474xdbcqs198w75i17fjz550l15d-python3.14-fasttransport-0.0.4-dist \
  /nix/store/078xb6ziyzw411j1i978qbcz7syrk2y3-python3.14-fasttransform-0.0.5 \
  /nix/store/2rcnxn7ai7xc680ndxhzficmb492fw5c-python3.13-ghapi-2.1.5 \
  /nix/store/ygjmms5jb2q7b6hw087ls6ypgbm8phyr-python3.14-nbdev-3.3.28 \
  /nix/store/f01pjx4wl3yl11zz1ihd8pvs60bki3ig-python3.14-fastlite-0.2.4-dist \
  /nix/store/9n3yy24rdm9iv6fnjjgmg9yrnbs6k6sc-python3.13-fastcore-2.3.10 \
  /nix/store/2w6pj7wcagbng87wl2v24zjya95kdjp3-python3.13-python-fasthtml-0.13.3 \
  /nix/store/c48hrzbq8wkwd782f4vrjlhj99z08a98-python3.14-execnb-0.3.4-dist \
  /nix/store/z0ysqvlvvs8j17xpyx9g30pcpr8bj4hm-python3.14-apswutils-0.1.2-dist \
  /nix/store/hy8bs1bn9bc8wp7g5x06c5pysbscrqw3-python3.14-ghapi-2.1.5 \
  /nix/store/fk2144cazk6hbw78dham3dml2vjsy0w5-python3.14-ghapi-2.1.5-dist \
  /nix/store/kpayvdcvqi1n7m9vfhn1zhbylicync27-python3.13-python-fasthtml-0.13.3-dist \
  /nix/store/604s5ij75lk583dbzrdry85z6h0a6vfq-python3.13-fastprogress-1.1.6 \
  /nix/store/3rw1dacmyq9ggzxc56ssz8dm0dyp82zz-python3.13-fastdownload-0.0.8-dist \
  /nix/store/zxsj5dpvx6q64rfbdczccjz5z1yd02iy-ghdorker-0.3.2 \
  /nix/store/v3am8i0y129n6aakyfiqabhmj9bhn6cl-python3.14-python-fasthtml-0.13.3-dist \
  /nix/store/s2qhl4pxwpw0z0rcjbqsfz909nlla8d0-python3.14-fastdownload-0.0.8 \
  /nix/store/4mnns9zs17s9vyhjpadb4vkzav436f34-python3.14-nbdev-3.3.28-dist \
  /nix/store/73wfiygwbwgfv8n0fgac7ffwn2hcqmw5-python3.14-fastspec-0.2.7-dist \
  /nix/store/zx5rqi1vmafhl5iivd396br3bm1znb8h-ghdorker-0.3.2-dist \
  /nix/store/wr0yls2xrrvb9g3pjamxrlf4hl56fssz-python3.13-apswutils-0.1.2-dist \
  /nix/store/zydpb4lfbj4w08rm0aym9h07d5xc4bir-python3.13-apswutils-0.1.2 \
  /nix/store/5vck9d7455x6cpj1x2sqp5sqhhavjiqd-python3.14-fastcore-2.3.10 \
  /nix/store/rk35arimgp3l5bw6fy5vvscwcgihcjz4-python3.13-fastgit-0.1.5-dist \
  /nix/store/qvlh6015bdg7m8lm0npp69393jy7z6fj-python3.13-fastdownload-0.0.8 \
  /nix/store/1mzgivrmpb6awkzcq8wdy1bh6x90m7vd-python3.14-fastspec-0.2.7 \
  /nix/store/jp0d69p9rc2aqv2qw1rhw0zx7q813nh4-python3.13-fastlite-0.2.4 \
  /nix/store/q5i5mr5g7xxwhhg2wngzblah0vf8fysh-python3.13-fasttransport-0.0.4 \
  /nix/store/hs03y23jxd4y6ji4hs856h3bfrddpm1s-python3.14-fastlite-0.2.4 \
  /nix/store/yjj86z2xpys28z9yxqahqgfij134q4y3-python3.13-fastai-2.8.12 \
  /nix/store/v8mjjpwz5q3g5009likd9fyg75ncma5s-python3.13-execnb-0.3.4 \
  /nix/store/q6vnc1lf4s2jadfscl83y0s58d803zgy-python3.14-fastai-2.8.12 \
  /nix/store/4nzgzfcr6h5ka1af78x4rkkla13a104x-python3.13-fasttransport-0.0.4-dist \
  /nix/store/pfrfw7vnhg3x2scv6ffv3psir98a4mnw-python3.13-fasttransform-0.0.5 \
  /nix/store/ass8iwqkn4hbj4n8h5x92ynnc73k6gam-python3.13-fastcore-2.3.10-dist \
  /nix/store/y7r0kbvkayx0abi2llc238nz2dv1ln2g-python3.13-fastspec-0.2.7-dist \
  /nix/store/sqgjpz7nxxhjyyi0nqxy8bsqcxavk31r-python3.13-execnb-0.3.4-dist \
  /nix/store/d4zf9qdgc62y43vv04diy4vjr4jnzqfb-python3.14-fastcore-2.3.10-dist \
  /nix/store/fbxn9mpcqnv9gr100h02b9qf9fz9yllf-python3.13-nbdev-3.3.28-dist \
  /nix/store/01cl4233kmw49s60iivcasiq8dn84g6a-python3.13-fastspec-0.2.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rs904g66s8wim1khhp7fglpssnddfpns-python3.14-python-fasthtml-0.13.3-dist \
  /nix/store/2ma54nxndx4h0v3p07y3sif96rd1ggls-python3.14-apswutils-0.1.2-dist \
  /nix/store/7kzfq6w1l352ccsms8zn7lwm1h6ja198-python3.13-fastgit-0.1.5 \
  /nix/store/kkd2s2lcwvkrr4gsclsh5xabl67rgwpk-python3.13-fastgit-0.1.5-dist \
  /nix/store/8bv4ckl2ik2f8n4gpj1jd2mcsh9z0wjn-python3.13-apswutils-0.1.2-dist \
  /nix/store/8ld10jkp94dd3l1r3kwfrzjjfxajjw15-python3.13-ghapi-2.1.5 \
  /nix/store/6v1847l1gz2dq38jgwj0dn752j65k2xr-python3.14-fasttransport-0.0.4-dist \
  /nix/store/mys8myzh0l17q778gqfradi66p6jwafg-python3.13-execnb-0.3.4-dist \
  /nix/store/fwlz04yw98j7k16x3lcj0pn3im4y896m-python3.14-ghapi-2.1.5-dist \
  /nix/store/9smmhcbvnwwjk4a6n5ay85vs4dzhr66j-python3.14-fastcore-2.3.10 \
  /nix/store/y3v3mms4gwjwzwxj9jnpvd7v8g481i8a-python3.14-fastprogress-1.1.6-dist \
  /nix/store/19sm5y968rf3vdmk05abfzli8nprm49k-python3.14-fasttransform-0.0.5 \
  /nix/store/rx78vipgmgg3l037d2bbmfwqaw232jp2-python3.14-nbdev-3.3.28-dist \
  /nix/store/fy1n6kvjkq1mbik9j5i2jzq0a13nivag-python3.13-fasttransform-0.0.5 \
  /nix/store/hvg5vpj06anhzvb4l7gki1hn2zhyg73p-python3.13-fasttransport-0.0.4-dist \
  /nix/store/5bzidqm2fsxf64hzhjsil0mfv2imq1i1-python3.13-fastai-2.8.12-dist \
  /nix/store/k761jx550wyfnk29g218a29igdd2sirj-python3.14-fastai-2.8.12-dist \
  /nix/store/73s88rvx5dkv2hz77dnjww2pkl2nzdph-python3.14-fastgit-0.1.5 \
  /nix/store/nah246c9ln4cf6g051dmk08mb2vmq1qc-python3.14-fastspec-0.2.7 \
  /nix/store/0mzf53i5l45a62i4vdi7b0shdqbcd6l2-python3.14-fastprogress-1.1.6 \
  /nix/store/k8y5g9ixlfija0bzr7msxky8bcnz613b-python3.13-fastprogress-1.1.6-dist \
  /nix/store/cw1n77blra9anh0cw5hhy3vm3l0yncrn-python3.14-fastlite-0.2.4 \
  /nix/store/6dcc8965hf1nbxb3jjv894bhbxv3r48v-python3.14-nbdev-3.3.28 \
  /nix/store/l6ca5zqllilh6yngj7jfsx3j2hjdghp2-python3.14-execnb-0.3.4-dist \
  /nix/store/4qc5gynrcwxzdh0xfw9ygbk829gpddkx-ghdorker-0.3.2-dist \
  /nix/store/xmc1z85mbxhximz4gf4y7lbc4fi50d56-python3.14-fasttransport-0.0.4 \
  /nix/store/micsrlzzy98y3smhpshrb5y8aqhf6hg8-python3.13-fasttransport-0.0.4 \
  /nix/store/9phk2zcga5s4z9wl67ilkmdnyppwxfny-python3.14-python-fasthtml-0.13.3 \
  /nix/store/qaqg27s83gr4abr03cn09mmqbip8dqlf-python3.14-fastdownload-0.0.8 \
  /nix/store/q6j0ig03q7hk0s0qvvql8v0mff5d4a2y-python3.14-fastlite-0.2.4-dist \
  /nix/store/ha017c3p0z8h2h3c7hkzmfjqif4606qk-python3.13-fastlite-0.2.4-dist \
  /nix/store/di0sh7039w8l5nqnvwz4q4fjq1l1f9gf-python3.13-fastdownload-0.0.8-dist \
  /nix/store/9h4xfg58hjiwzqpc0j5qc83if6m72z1q-python3.14-apswutils-0.1.2 \
  /nix/store/809533ldc8fyd6m5gnn8v059dk88w2qw-python3.13-fastprogress-1.1.6 \
  /nix/store/5ahpswx0aq85accwli15n4ij60kplm1d-python3.14-ghapi-2.1.5 \
  /nix/store/z9s9pmyxqy3aqgpc236xqp3zihc2xcgf-python3.13-fastai-2.8.12 \
  /nix/store/zgm3ymv6gsbhwr03vjbz6msfwl8hhb43-python3.13-fasttransform-0.0.5-dist \
  /nix/store/v9cxpbqak1hng70w2633rdn9jbkgsd56-python3.13-nbdev-3.3.28-dist \
  /nix/store/rjwvmkpcx7liahgm79cs7a5rpx32n9bx-python3.13-ghapi-2.1.5-dist \
  /nix/store/ng52sf9829p8mslmpbhxbrxn1h3jir28-python3.13-fastcore-2.3.10-dist \
  /nix/store/0hbq7fg1fzc4y31bmvcs532bfppqzxiy-python3.13-python-fasthtml-0.13.3 \
  /nix/store/acv8nydzisyjd54hq2rijmw8n1hq7yqr-python3.14-fastcore-2.3.10-dist \
  /nix/store/ppy6b51wc10ca20ggk9hbfyj49x9pmnr-python3.14-fasttransform-0.0.5-dist \
  /nix/store/iswnr7kc862iyl1dbb3hyqdmajw36vc0-python3.13-fastcore-2.3.10 \
  /nix/store/z0g0kivdam7wd0p8k4xa7m15q1kxsgn3-python3.13-fastspec-0.2.7-dist \
  /nix/store/q938ddfkqv54j1bmbas7f1pbgkq7463j-python3.14-fastspec-0.2.7-dist \
  /nix/store/ipsql70dnkydbgdcjyif027baqkx9s8l-python3.14-fastai-2.8.12 \
  /nix/store/3d35lcyvlaxz9r25wl4sfa66mpvvlri9-python3.13-fastdownload-0.0.8 \
  /nix/store/6cf3fi636a6kfywrfrxmlp9vqfgngs9d-python3.14-fastgit-0.1.5-dist \
  /nix/store/x04dxjh4wwn0hz0sm658l2r9b7g3w0g1-python3.14-execnb-0.3.4 \
  /nix/store/02qam37p468sbk2k082xsb4prbb07lxm-python3.13-python-fasthtml-0.13.3-dist \
  /nix/store/2vl0v9m3kkij6yirn1d56spxk1kxb7gm-python3.13-fastlite-0.2.4 \
  /nix/store/bbv11jy1ydc802cw8754bkzdlcqrx8j2-python3.13-fastspec-0.2.7 \
  /nix/store/5fhl7dd9hl7brd77q6icq5mpzn62wdcr-ghdorker-0.3.2 \
  /nix/store/f6b18zij3lvl9i0sx7bm9qx2ycjkz8g7-python3.13-nbdev-3.3.28 \
  /nix/store/chb3ckbcnn9f5f9901ls0114szvb9l1x-python3.13-execnb-0.3.4 \
  /nix/store/fad3yrnmfvdravilb3gi4ddfwpd70djl-python3.14-fastdownload-0.0.8-dist \
  /nix/store/ck5xlng3m1w35j43zly4m82xm1w40xvh-python3.13-apswutils-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- python313Packages.apswutils
- python313Packages.execnb
- python313Packages.fastcore
- python313Packages.fastdownload
- python313Packages.fastgit
- python313Packages.fastlite
- python313Packages.fastprogress
- python313Packages.fastspec
- python313Packages.fasttransform
- python313Packages.fasttransport
- python313Packages.ghapi
- ghdorker
- python313Packages.python-fasthtml
- python314Packages.apswutils
- python314Packages.execnb
- python313Packages.nbdev
- python314Packages.fastcore
- python314Packages.fastdownload
- python314Packages.fastgit
- python314Packages.fastlite
- python314Packages.fastprogress
- python314Packages.fastspec
- python314Packages.fasttransform
- python314Packages.fasttransport
- python314Packages.ghapi
- python314Packages.nbdev
- python314Packages.python-fasthtml
- python314Packages.fastai
- python313Packages.fastai

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- python313Packages.apswutils
- python313Packages.execnb
- python313Packages.fastcore
- ghdorker
- python313Packages.fastgit
- python313Packages.fastlite
- python313Packages.fastdownload
- python313Packages.fastspec
- python313Packages.fasttransform
- python313Packages.fasttransport
- python313Packages.ghapi
- python313Packages.fastprogress
- python313Packages.python-fasthtml
- python314Packages.apswutils
- python314Packages.execnb
- python313Packages.nbdev
- python314Packages.fastcore
- python314Packages.fastdownload
- python314Packages.fastgit
- python314Packages.fastlite
- python314Packages.fastprogress
- python314Packages.fastspec
- python314Packages.fasttransform
- python314Packages.fasttransport
- python314Packages.ghapi
- python314Packages.nbdev
- python314Packages.python-fasthtml
- python313Packages.fastai
- python314Packages.fastai

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 29 packages built:

- ghdorker
- python313Packages.apswutils
- python313Packages.execnb
- python313Packages.fastai
- python313Packages.fastcore
- python313Packages.fastdownload
- python313Packages.fastgit
- python313Packages.fastlite
- python313Packages.fastprogress
- python313Packages.fastspec
- python313Packages.fasttransform
- python313Packages.fasttransport
- python313Packages.ghapi
- python313Packages.nbdev
- python313Packages.python-fasthtml
- python314Packages.apswutils
- python314Packages.execnb
- python314Packages.fastai
- python314Packages.fastcore
- python314Packages.fastdownload
- python314Packages.fastgit
- python314Packages.fastlite
- python314Packages.fastprogress
- python314Packages.fastspec
- python314Packages.fasttransform
- python314Packages.fasttransport
- python314Packages.ghapi
- python314Packages.nbdev
- python314Packages.python-fasthtml
