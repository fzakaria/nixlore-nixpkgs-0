From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gensim: fix build with python 3.14
Date: Wed, 15 Jul 2026 07:56:33 +0000
Message-ID: <541782.c4978194242@nixpkgs.nixlore.dev>
In-Reply-To: <541782@nixpkgs.nixlore.dev>
References: <541782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541782#issuecomment-4978194242
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 541782`
Commit: [`fcbfba63a629ef883793340c110b6bab5b959bbc`](https://github.com/NixOS/nixpkgs/commit/fcbfba63a629ef883793340c110b6bab5b959bbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcbfba63a629ef883793340c110b6bab5b959bbc..pull/541782/head))
Merge: [`b844b8337e40c957b982613d2fd484d6c16ec9f9`](https://github.com/NixOS/nixpkgs/commit/b844b8337e40c957b982613d2fd484d6c16ec9f9)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29398113521/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/524510d158d719wqbj4dbbmbkg5igj33-python3.14-pyemd-2.0.0-dist \
  /nix/store/z65ql4nh1aa4sczb1dzk06x1pr1fk0d4-python3.13-cltk-2.0.4-dist \
  /nix/store/30hd3fa42kwrhz4kjv7ga6y2qwpng37x-python3.13-textacy-0.13.0-dist \
  /nix/store/y1sw5hb9hr88m2s2mhkp3471psmiv8cn-python3.14-pyemd-2.0.0 \
  /nix/store/hk3kch6vbsncj0mfxff7yr0mgw2qp65y-python3.14-textacy-0.13.0 \
  /nix/store/02igwrls9s9askq6cisnp2ig253wic9f-python3.13-pyemd-2.0.0 \
  /nix/store/v250iy4hg4xpgjf21h7mxsxnmymz641w-python3.13-textacy-0.13.0 \
  /nix/store/nb9rmcipp1qlnx4ba825sqndrjq2myz7-python3.14-bpemb-0.3.5-dist \
  /nix/store/rza1j8v8a4h6lbm9m1086i8la6vr3zxk-python3.14-navec-0.10.0-dist \
  /nix/store/lgqz20f9kwc40sjz7csw5gi14ccxhmkz-python3.13-slovnet-0.6.0 \
  /nix/store/14c6shdnxx27pa6cx6la4mli44gz55v4-python3.14-navec-0.10.0 \
  /nix/store/h4gi70m6iwdbvwr2drgxvmp9lx461bpi-python3.13-gensim-4.4.0-dist \
  /nix/store/7dn7nljp66gk4iwp5aj4nml9v19rb5xm-python3.13-gensim-4.4.0 \
  /nix/store/8aav65l71l1p7bp61788nrj43dzvyvcz-python3.14-cltk-2.0.4-dist \
  /nix/store/fmifmpik0qimadix1dz9nhh98lsyb6cx-python3.14-bpemb-0.3.5 \
  /nix/store/jl36wy7l6x0mk185f79hf39c49gq3f21-python3.13-slovnet-0.6.0-dist \
  /nix/store/y0ynbk2h674sxm5mhvy3kl9if5l6zmsf-python3.14-gensim-4.4.0 \
  /nix/store/cv6mh2m3myypf4kgypfvvbwk6lxcxsgi-python3.13-bpemb-0.3.5 \
  /nix/store/a0bs7afr9jv79p8m6jly4cls73vvg3hl-python3.13-bpemb-0.3.5-dist \
  /nix/store/wl1arssg0imhk67hw0hrgdmkm2pbs324-python3.13-fuzzytm-2.0.9 \
  /nix/store/fcy5d90xgf2v01bnk1spmvj9xalj6f8x-python3.14-fuzzytm-2.0.9-dist \
  /nix/store/w1awsmyknh8vsfzyarinx8s8l3zpkf6p-python3.13-fuzzytm-2.0.9-dist \
  /nix/store/9ljqlyzzgkfsgfay8r0p2d9a949r07ah-python3.14-textacy-0.13.0-dist \
  /nix/store/v840nsh8jfalzjv0m93pxfq4q09nv5sz-python3.14-slovnet-0.6.0-dist \
  /nix/store/dznsclf8zgimmhz2amycgs4jmb93nx2a-python3.14-cltk-2.0.4 \
  /nix/store/0ga05d8n5lixcnlr3wr3aki20x397306-python3.14-fuzzytm-2.0.9 \
  /nix/store/ap7abzdz8jvf3lq4h5wq2pc2pd18r5gv-python3.13-cltk-2.0.4 \
  /nix/store/nwsd3pljf9q8knblmzi5xp442bi5ad6f-python3.13-pyemd-2.0.0-dist \
  /nix/store/33rzs532df5wa8lvipby9xzvzh7dgmvx-python3.14-slovnet-0.6.0 \
  /nix/store/hpahnwrgl92axgfwyb51acs4y0isv3n0-python3.13-navec-0.10.0-dist \
  /nix/store/2p7hnp4habj0xrvkbrjzxj8xcr208pb8-python3.14-gensim-4.4.0-dist \
  /nix/store/xahi43p59sx3jaywd2ihj62glzcjr3ka-python3.13-navec-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8s15n6g68n5n8b1shfz5vkxwkzyjbq5z-python3.13-cltk-2.0.4-dist \
  /nix/store/p7p7a8acl1hjm459fvkyvi9k0442fvir-python3.13-bpemb-0.3.5-dist \
  /nix/store/f39a4micvk3l7nxdrp54ddyfh1h579kb-python3.14-gensim-4.4.0 \
  /nix/store/w9117sisa6nd4jywk8n0014nymd47r52-python3.14-textacy-0.13.0-dist \
  /nix/store/prxs0s0by1ik1g71vdkci5w2j4hvxxh6-python3.13-gensim-4.4.0-dist \
  /nix/store/kgwrd61mhccz3rff9nnsiybhvzld2252-python3.14-fuzzytm-2.0.9 \
  /nix/store/0rz3xch0spsm2vdd8bsg90qqajp5hkza-python3.14-gensim-4.4.0-dist \
  /nix/store/m3sz37c0xq1jgdacfibgndiy794m4nbf-python3.14-cltk-2.0.4-dist \
  /nix/store/p7y1c3lsn7a0a109c238p38ijbqlax9d-python3.14-slovnet-0.6.0 \
  /nix/store/bqyd80p18afk7avq27dp0yx8qzj2bl36-python3.14-bpemb-0.3.5 \
  /nix/store/h8cnqw2b0ma4agmxljc1wzlvxwq559kw-python3.13-pyemd-2.0.0 \
  /nix/store/ndrlzn69d235cwikxxh14sgka1kns11j-python3.14-navec-0.10.0-dist \
  /nix/store/mgzdnqivdmc0a37xxqn9vw6zz66fblz9-python3.14-slovnet-0.6.0-dist \
  /nix/store/9vjfhmvv9788pykri3rcy19vv0g5r0i2-python3.13-bpemb-0.3.5 \
  /nix/store/i0i7vcqkyzvifbygyrsy8sqvpsrdzhk6-python3.14-textacy-0.13.0 \
  /nix/store/mgqs7ij4psdjhj6z0vfjp0qz53fvjg2c-python3.14-navec-0.10.0 \
  /nix/store/rlcn9fa60ks5rpiqrv3qc8gzali9bdgs-python3.13-navec-0.10.0 \
  /nix/store/z61i6n4krs4jnrxyfa3ffccrgxzhkx7h-python3.14-pyemd-2.0.0 \
  /nix/store/fc5xiylap9vxq6477g5igbnb7lk593pk-python3.14-cltk-2.0.4 \
  /nix/store/rar4q0lffq166rabdnd4lnp2bckdbih6-python3.13-fuzzytm-2.0.9-dist \
  /nix/store/fvkfcncmshpr3drlpqdqljwwzcvrw9dr-python3.13-gensim-4.4.0 \
  /nix/store/k11g71y1prdf9zysnirkxpj9wjvr8w6d-python3.14-bpemb-0.3.5-dist \
  /nix/store/vcx3d4mmhl8677ffw2dssm09r0hykzvw-python3.13-fuzzytm-2.0.9 \
  /nix/store/9axbax97j2gwd03xabxfzbwncyl81l60-python3.13-slovnet-0.6.0-dist \
  /nix/store/6cdxia7bl7k8kbndr4ai3vcii0ifkchj-python3.13-pyemd-2.0.0-dist \
  /nix/store/846ygvag4fkvhkvlrxcfshnks2i0rsr3-python3.14-pyemd-2.0.0-dist \
  /nix/store/c30dlrz7ji40vpbjzcxxs92wmh4297lj-python3.13-textacy-0.13.0 \
  /nix/store/d6rjjmlbva091d8ac6d7m0w864vykzma-python3.13-cltk-2.0.4 \
  /nix/store/qwnrmnkwbaij1il8i4nwfyl0hrma2gmm-python3.13-textacy-0.13.0-dist \
  /nix/store/ywid3lzfbldkg130xzpiril49z3l3xkr-python3.13-slovnet-0.6.0 \
  /nix/store/cvan4smbivgygmzihdb9qvck8i9lbi9z-python3.14-fuzzytm-2.0.9-dist \
  /nix/store/fzdlpjwhh0128v1g05lnz0h8px6xdisl-python3.13-navec-0.10.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lkmhazjd4ysmj1igpqa84ypqv85f7z5s-python3.13-slovnet-0.6.0 \
  /nix/store/rl3n1j711bbr3v1z74pgfwmjhv30lbwc-python3.14-cltk-2.0.4 \
  /nix/store/k9d0wf4qy46ln879jfr3b51v8za6s5aa-python3.13-cltk-2.0.4-dist \
  /nix/store/xamvqyzg3qgqlxh13dxi275knfnb2jpp-python3.14-textacy-0.13.0-dist \
  /nix/store/92j7nzm8pk5f42g7s0cvv5zy63cdjzh0-python3.13-bpemb-0.3.5-dist \
  /nix/store/vwg2p82522w67xq4vl3s5dh8f90kpp2c-python3.13-navec-0.10.0-dist \
  /nix/store/hnwa67k2y8qcsly4kca2lak8agdx2v62-python3.14-slovnet-0.6.0 \
  /nix/store/nycn9wmxwbjc7kki6sx7pw7kizl0sgsz-python3.13-pyemd-2.0.0-dist \
  /nix/store/xwimrad5jq0nn452skmsbn414wv847w9-python3.13-slovnet-0.6.0-dist \
  /nix/store/b0ngnb3fhy400l1xq9h2253dv6g2qx8q-python3.14-navec-0.10.0 \
  /nix/store/s1aqf9hxl97ri631mbrxbzxgj2pn1ll9-python3.14-pyemd-2.0.0 \
  /nix/store/8ljh7r37al80040kdkbw1k9l494vh6i3-python3.13-bpemb-0.3.5 \
  /nix/store/j6mx79m85s3sabd1sw9gm7sh63zvqhfy-python3.14-cltk-2.0.4-dist \
  /nix/store/riw4m6c3chmaz15923hzc4rnaf9ckvxw-python3.14-bpemb-0.3.5-dist \
  /nix/store/fxc39alki475b2fkjgbq0k702g391qpb-python3.14-navec-0.10.0-dist \
  /nix/store/9qxl3vmj728jkqjv66j1v4x94jpwgm8r-python3.13-gensim-4.4.0-dist \
  /nix/store/d7xg64649rgi14n3jlny97n3ndj7p58k-python3.14-slovnet-0.6.0-dist \
  /nix/store/584vlms5hpbk3j1r9mv4h5rb46sqy5ny-python3.13-textacy-0.13.0 \
  /nix/store/q4ax2hjmydk134ywnpkp2i544pgphrm8-python3.13-cltk-2.0.4 \
  /nix/store/q5g1h6z6b0xrkcacs5jlbnn4wzf742yp-python3.13-gensim-4.4.0 \
  /nix/store/vkg29gzng29jbca9kzzcbrl7zv958va7-python3.13-textacy-0.13.0-dist \
  /nix/store/w6nrzlrdpakd8g8d5cvwd8j5krs1hjf5-python3.13-navec-0.10.0 \
  /nix/store/qvgkz94jmxsz3fb3a6m01dlz15j7z9c7-python3.13-pyemd-2.0.0 \
  /nix/store/q619rkr0piqfrdkpakcwkr6d4q8yl7iq-python3.14-pyemd-2.0.0-dist \
  /nix/store/pb3qy7dysbzljxk7dmpkqxxm268vwa2v-python3.14-textacy-0.13.0 \
  /nix/store/dasrlmppd83bak9aa132s3p5whjx7isj-python3.14-gensim-4.4.0 \
  /nix/store/29v1l1hg40lccxph7cl9miqd4ip29k5v-python3.14-gensim-4.4.0-dist \
  /nix/store/bak7br8c991nk316nr9s7a6y0a87na1y-python3.14-bpemb-0.3.5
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
