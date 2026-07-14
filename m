From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gensim: fix build with python 3.14
Date: Tue, 14 Jul 2026 16:19:24 +0000
Message-ID: <541782.c4971454758@nixpkgs.nixlore.dev>
In-Reply-To: <541782@nixpkgs.nixlore.dev>
References: <541782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541782#issuecomment-4971454758
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 541782`
Commit: [`cea05b856cb8645e525071d6d4ba44fd356c586f`](https://github.com/NixOS/nixpkgs/commit/cea05b856cb8645e525071d6d4ba44fd356c586f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cea05b856cb8645e525071d6d4ba44fd356c586f..pull/541782/head))
Merge: [`c0f6947f0897813e6df431ec45a24a8076f27eb2`](https://github.com/NixOS/nixpkgs/commit/c0f6947f0897813e6df431ec45a24a8076f27eb2)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29347983515/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dxybc5dca84gh78jynzsfb3fhl0447ii-python3.14-pyemd-2.0.0-dist \
  /nix/store/7x026cc4hxzizfh9x42v2izzwcfh8iqg-python3.13-cltk-2.0.4-dist \
  /nix/store/kcqvb55aw6h4fmwkks6k3j9jl40zq0wv-python3.13-textacy-0.13.0-dist \
  /nix/store/1qx022afvxvifadw7kx7i16xxa4izvdn-python3.14-pyemd-2.0.0 \
  /nix/store/p3g9bfcv0gppnka3dyif8sdq00ff4z90-python3.14-textacy-0.13.0 \
  /nix/store/77b3zq0sljpvikc5ws2b7s1msiarbcx0-python3.13-pyemd-2.0.0 \
  /nix/store/w9yhicmg79gs8m864pnhqxcapvlcx10h-python3.13-textacy-0.13.0 \
  /nix/store/82lv1n8zlaydrvf1xqqlb2mw5099lq3m-python3.14-bpemb-0.3.5-dist \
  /nix/store/gl7q8w90xfy623v3p3inmkl9kpvqr7sc-python3.14-navec-0.10.0-dist \
  /nix/store/55g0qx1vzb3f5jvy7g75wwz91bdvh9i4-python3.13-slovnet-0.6.0 \
  /nix/store/fvy3lrm8gkhyffgw6gr94vrg48pjxa53-python3.14-navec-0.10.0 \
  /nix/store/kc1xp4syd9pg8201j9gria8qls7335yi-python3.13-gensim-4.4.0-dist \
  /nix/store/mhxh3ypyjwndad9b23gp8r27qs6yclgx-python3.13-gensim-4.4.0 \
  /nix/store/vha2207clgpp2lidj3fnnv19b6yrd8xs-python3.14-cltk-2.0.4-dist \
  /nix/store/3jwd17x2f4xmy7k36bwlh1c758cj8av7-python3.14-bpemb-0.3.5 \
  /nix/store/5h1m8ja5mfs9lkibm5qmjj566x1qsl5v-python3.13-slovnet-0.6.0-dist \
  /nix/store/kygd1a17fm5cszr5n9p7y7fn7qbwar7c-python3.14-gensim-4.4.0 \
  /nix/store/d3riri986k05fah7kn62im2zhb7b5h3m-python3.13-bpemb-0.3.5 \
  /nix/store/xdszcy04qisffg88xya5hmaz1nknp33v-python3.13-bpemb-0.3.5-dist \
  /nix/store/pgaf531skba5lws0m75z3zcm077f6nn4-python3.13-fuzzytm-2.0.9 \
  /nix/store/cw0j9xvqisvk9mjjyyj89y65fh9vvdvy-python3.14-fuzzytm-2.0.9-dist \
  /nix/store/4wkig2lps6lhfqj7awc460k6bhdi2pbz-python3.13-fuzzytm-2.0.9-dist \
  /nix/store/zcpqhq8mijnl7l523gk4i54a3gaiq022-python3.14-textacy-0.13.0-dist \
  /nix/store/ivz70dbc7rjx24ksd0jbz7fq26glssxl-python3.14-slovnet-0.6.0-dist \
  /nix/store/28d1yzi2daivyrv0fpjpm0ms3dw80wx4-python3.14-cltk-2.0.4 \
  /nix/store/x1gf405f6lfsv7x3v2igrzn84dkp0d2k-python3.14-fuzzytm-2.0.9 \
  /nix/store/0q9nxf58mbr92bgyds605gfa8y8hhx9w-python3.13-cltk-2.0.4 \
  /nix/store/fhvqisr4xawhaa44cyfzm1fwbsa254ph-python3.13-pyemd-2.0.0-dist \
  /nix/store/aynvb7b623mfk59wkb37vywd6vrvkk9z-python3.14-slovnet-0.6.0 \
  /nix/store/457fvfw5psvfa1j1zjp4mkgdh30ya2qv-python3.13-navec-0.10.0-dist \
  /nix/store/l1bnlvnlcn0hnqrjia0gkvw873691ii5-python3.14-gensim-4.4.0-dist \
  /nix/store/nafx6x68g6kk553pvb0lgc3bjhgp4vnf-python3.13-navec-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1wj4mj5bahwjm252bfx8bj5ym1ll9lnj-python3.13-cltk-2.0.4-dist \
  /nix/store/94wiacwm7snhdw4fjikznhgsqdqfs3rf-python3.13-bpemb-0.3.5-dist \
  /nix/store/knykm22rylwlfr1g7zjkjn0dfvrw7sxb-python3.14-gensim-4.4.0 \
  /nix/store/j67iibfiyrbg68941d7f8shzvi2jhk0y-python3.14-textacy-0.13.0-dist \
  /nix/store/hmlyl7h75csxm1v02fpfrj57qqfg8b5c-python3.13-gensim-4.4.0-dist \
  /nix/store/mvr5yldb7857w7hdwlzbcsp9f7j6w46i-python3.14-fuzzytm-2.0.9 \
  /nix/store/90dqgb43chdqazcw0shz4z20hchdj3fd-python3.14-gensim-4.4.0-dist \
  /nix/store/qqjxkpn6dqcq1qxkscvih7l2gkqjh2z0-python3.14-cltk-2.0.4-dist \
  /nix/store/04ay9n7qj6j2zl73cqn4id9wzg71f1jn-python3.14-slovnet-0.6.0 \
  /nix/store/5wf228nj7i7np2zs7mv4l7cwvs9iwa81-python3.14-bpemb-0.3.5 \
  /nix/store/vsnlcjg5sgsaivfqj8ppwwdj0hk0wfk9-python3.13-pyemd-2.0.0 \
  /nix/store/288bmip49v1mydscqk4hh1bba12spvi8-python3.14-navec-0.10.0-dist \
  /nix/store/qjvs1g6h6akvj7l4ckjli9qq7szhxbd3-python3.14-slovnet-0.6.0-dist \
  /nix/store/rvy9ccq9magkab6bibr74kmjj80manzg-python3.13-bpemb-0.3.5 \
  /nix/store/p7dqjc8yvi7f6n3ci7pvbfw0pivlfjrf-python3.14-textacy-0.13.0 \
  /nix/store/lm2a40q4rqfrhxbnk3d6dx52v6jagif9-python3.14-navec-0.10.0 \
  /nix/store/xh92vaav8b0979x495aynwa9bvbm7jx3-python3.13-navec-0.10.0 \
  /nix/store/4w88sd7jmx3an4r2vjfjgg02hqrg1fa8-python3.14-pyemd-2.0.0 \
  /nix/store/9gi2z3rba2a9d40w25cbrq1zz339n9jj-python3.14-cltk-2.0.4 \
  /nix/store/zn0s8d52bd9w6gs0ba1hpysvqxpix13n-python3.13-fuzzytm-2.0.9-dist \
  /nix/store/pr8af28wwqsgmp3p0iarxp693s4m6f0l-python3.13-gensim-4.4.0 \
  /nix/store/q9bsfibgb3s8m95zdzwlnpgf2810jxf2-python3.14-bpemb-0.3.5-dist \
  /nix/store/dragn4zs9m7frwjqv89cpihkyq4x2751-python3.13-fuzzytm-2.0.9 \
  /nix/store/9hcd330rx6h0f11lzc05gdizzqb3x2zl-python3.13-slovnet-0.6.0-dist \
  /nix/store/hz6bzzjfs7pi3qbxcnspiga7cdhd8j72-python3.13-pyemd-2.0.0-dist \
  /nix/store/xfvgqf67pivkm4r9f7h8rmdp64gmg33m-python3.14-pyemd-2.0.0-dist \
  /nix/store/nnbks3mdzbqvsvg0pb3sjd3yj2i7mwfw-python3.13-textacy-0.13.0 \
  /nix/store/2m0iy654pjf5zrnl3qc298czw63m1phj-python3.13-cltk-2.0.4 \
  /nix/store/356khb84axlb919rsahnpnagd7913kv5-python3.13-textacy-0.13.0-dist \
  /nix/store/mj38zdjg1mv2gr4s2im203vdiz3n1ldh-python3.13-slovnet-0.6.0 \
  /nix/store/y6s5jk7jkz1xbaqar89zwc85jz5lx0ls-python3.14-fuzzytm-2.0.9-dist \
  /nix/store/j0kd54yam620hsrh47kar0fd83p79axz-python3.13-navec-0.10.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nygnk3iamfyvfi5xhq5gaq91gb3c4x9n-python3.13-slovnet-0.6.0 \
  /nix/store/qdhhvpksggplyhgfdg9k96gx1r6v5cvn-python3.14-cltk-2.0.4 \
  /nix/store/zdaphzrm1gas8v80h03755k8gsv7yyp0-python3.13-cltk-2.0.4-dist \
  /nix/store/pykwssnwn2z4p923gr7ghznw7xawb5q9-python3.14-textacy-0.13.0-dist \
  /nix/store/q7hr9b4f6a8hdfkca9arjbpqqh0qfla1-python3.13-bpemb-0.3.5-dist \
  /nix/store/0mac9fzkc7f4ic8vpjwwl0ip1dcyazwi-python3.13-navec-0.10.0-dist \
  /nix/store/3ipsfyy6399g83jvv5bv3ywwx2c4nq7a-python3.14-slovnet-0.6.0 \
  /nix/store/9kkslp3g5xik1qzw8x8m88yzd3lsvrdd-python3.13-pyemd-2.0.0-dist \
  /nix/store/phiar9ga3372fsaqndbj76l1a6sa9v31-python3.13-slovnet-0.6.0-dist \
  /nix/store/8mm2swi9aglsw7qqnh2zv6b255lqnq6z-python3.14-navec-0.10.0 \
  /nix/store/3a0ljrih6v3cxwk37vki8sz8vc4rbbkg-python3.14-pyemd-2.0.0 \
  /nix/store/kb783dcjm7zzfid49izvq8rw07imbisi-python3.13-bpemb-0.3.5 \
  /nix/store/g0mg6h7jqngsdwgwqc418p8mhyw0p7ph-python3.14-cltk-2.0.4-dist \
  /nix/store/gy55y0fldwgmvmn3vi66waa4f05sqhrb-python3.14-bpemb-0.3.5-dist \
  /nix/store/907nwpyfz2h8mj9ki3n2yn50vc2aizid-python3.14-navec-0.10.0-dist \
  /nix/store/avq0ynx47fljz88kl3fwqvczwxlhlvwi-python3.13-gensim-4.4.0-dist \
  /nix/store/61124hrxr4lfaj000p4xifr9wd7adm74-python3.14-slovnet-0.6.0-dist \
  /nix/store/nm3iv7z3qayjd2il4wqgi05ybbrkznr6-python3.13-textacy-0.13.0 \
  /nix/store/g4ixm8xzpvaisd3dk2sy4p4059yb5wsl-python3.13-cltk-2.0.4 \
  /nix/store/jqknpwj2cccyi8kjrlzbqk98fxi3zk6b-python3.13-gensim-4.4.0 \
  /nix/store/yb6nd73sw9cw7y70j3zpg9qzmslxf35k-python3.13-textacy-0.13.0-dist \
  /nix/store/ffghjfpvlakjggfh80dqbm2rcmqirhfp-python3.13-navec-0.10.0 \
  /nix/store/lcvgw6pzhy1wqxamkgsdxbrr5cadg3nk-python3.13-pyemd-2.0.0 \
  /nix/store/d88yxgp1fhf5ldr0a7z5jci1cmv76jwa-python3.14-pyemd-2.0.0-dist \
  /nix/store/sgpdzz1vn978amlnqyd1k3dajyrkcs5i-python3.14-textacy-0.13.0 \
  /nix/store/nzhn17jf6y9pyb95dh8zz2qmm60ry2a2-python3.14-gensim-4.4.0 \
  /nix/store/qwqna0y9gvykhwjcz4dy44pmp29caq3l-python3.14-gensim-4.4.0-dist \
  /nix/store/fw94cqh9fbypxff7lrrk60q5aqr6241x-python3.14-bpemb-0.3.5
```
---
### `x86_64-linux`
:x: 2 packages still failing to build (also failed on master):

- python313Packages.natasha
- python314Packages.natasha
:white_check_mark: 16 packages built:

- python313Packages.bpemb
- python313Packages.cltk
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.navec
- python313Packages.pyemd
- python313Packages.slovnet
- python313Packages.textacy
- python314Packages.bpemb
- python314Packages.cltk
- python314Packages.fuzzytm
- python314Packages.gensim
- python314Packages.navec
- python314Packages.pyemd
- python314Packages.slovnet
- python314Packages.textacy

---
### `aarch64-linux`
:x: 2 packages still failing to build (also failed on master):

- python313Packages.natasha
- python314Packages.natasha
:white_check_mark: 16 packages built:

- python313Packages.bpemb
- python313Packages.cltk
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.navec
- python313Packages.pyemd
- python313Packages.slovnet
- python313Packages.textacy
- python314Packages.bpemb
- python314Packages.cltk
- python314Packages.fuzzytm
- python314Packages.gensim
- python314Packages.navec
- python314Packages.pyemd
- python314Packages.slovnet
- python314Packages.textacy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages still failing to build (also failed on master):

- python313Packages.natasha
- python314Packages.natasha
:white_check_mark: 14 packages built:

- python313Packages.bpemb
- python313Packages.cltk
- python313Packages.gensim
- python313Packages.navec
- python313Packages.pyemd
- python313Packages.slovnet
- python313Packages.textacy
- python314Packages.bpemb
- python314Packages.cltk
- python314Packages.gensim
- python314Packages.navec
- python314Packages.pyemd
- python314Packages.slovnet
- python314Packages.textacy
