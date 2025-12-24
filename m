From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-tests: 1.0.2 -> 1.1.1
Date: Wed, 24 Dec 2025 15:28:21 +0000
Message-ID: <471321.c3690100221@nixpkgs.nixlore.dev>
In-Reply-To: <471321@nixpkgs.nixlore.dev>
References: <471321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471321#issuecomment-3690100221
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471321`
Commit: [`c9a827b8fc79988feac432161e293b872ebc0a0c`](https://github.com/NixOS/nixpkgs/commit/c9a827b8fc79988feac432161e293b872ebc0a0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9a827b8fc79988feac432161e293b872ebc0a0c..pull/471321/head))
Merge: [`7eddaa0688e30d76ba47b6b7b78f9f9354702de5`](https://github.com/NixOS/nixpkgs/commit/7eddaa0688e30d76ba47b6b7b78f9f9354702de5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20488222451

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471321-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bm72nl9s8mnh2rv2dfngcawxhclnlssy-python3.13-mlflow-3.3.1 \
  /nix/store/f2bns5pmd90y74nf88r6gvvz56cp58fp-python3.13-mlflow-3.3.1-dist \
  /nix/store/7fa1cmg9c88r69njkyzn2wmpknizl76r-open-webui-0.6.43 \
  /nix/store/8h8nsn7q6blabqqr6d78zdz4a5jdbhg6-open-webui-0.6.43-dist \
  /nix/store/fbngdgf8fncj2mj6y1iy7ysmwdx2fcx7-pentestgpt-unstable-2023-06-27 \
  /nix/store/s3ylv676h4d4a64jpzdf031lacgf739z-pentestgpt-unstable-2023-06-27-dist \
  /nix/store/jimlvp19dk02cwjxgwyw5hc3vjjgh4dk-python3.12-databricks-sdk-0.67.0 \
  /nix/store/pb6dvkzbgjnzlin3zpg9k7dg3aygl1m9-python3.12-databricks-sdk-0.67.0-dist \
  /nix/store/zin6yzwylj893f983brjs5c66hg8pbmv-python3.12-executorch-1.0.1 \
  /nix/store/jz3gr7s8xmwydym79q4da877r3kk6ywn-python3.12-executorch-1.0.1-dist \
  /nix/store/1yg6l5l653alicq66gj4nrqmdm9mrwfv-python3.12-langchain-anthropic-1.2.0 \
  /nix/store/bwxfnk9qv7aax4na91vbzhlgjlxv78n3-python3.12-langchain-anthropic-1.2.0-dist \
  /nix/store/chabs26hvm3d6656r11srbxx2xjcf4w6-python3.12-langchain-aws-1.1.0 \
  /nix/store/rv4kjzrz4p0l6770yr1kdzl16w09ijc6-python3.12-langchain-aws-1.1.0-dist \
  /nix/store/nr0ahd982q0pifi7c5m91fz79qsvxk88-python3.12-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/k4sxp393fzyx25zwc97slshz7fsg77na-python3.12-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/7jw31n5pjbshac0bz8c30ksxj7l1lj7h-python3.12-langchain-chroma-1.0.0 \
  /nix/store/hsza2v9f02qgrxprinzk5wziqhrnbn2k-python3.12-langchain-chroma-1.0.0-dist \
  /nix/store/pmnpli1kizgh5apcrg9frjnn9iyxvfby-python3.12-langchain-classic-1.0.0-unstable-2025-11-11 \
  /nix/store/217pyv41xlx5d6p57n0hih9ldjik5g0c-python3.12-langchain-classic-1.0.0-unstable-2025-11-11-dist \
  /nix/store/fq5p3binwlzia1zm66grnc96whnx9h11-python3.12-langchain-community-0.4.1 \
  /nix/store/nclzpw8zbjnrwwdvxqvi3a748n6a0mh1-python3.12-langchain-community-0.4.1-dist \
  /nix/store/s72pqllj7haazw8jxxif4lfbv6h815sz-python3.12-langchain-deepseek-1.0.1 \
  /nix/store/fzb86vz8pcxkr1zxzzgwxjs9vmaczfws-python3.12-langchain-deepseek-1.0.1-dist \
  /nix/store/x0wwrkr8bkwkdkfp2gg1fjwpgfz6wzk5-python3.12-langchain-experimental-0.4.1 \
  /nix/store/0qcgcsi2gv80nbgy1vm5q25641cq2fky-python3.12-langchain-experimental-0.4.1-dist \
  /nix/store/99gyyzpycrnrfhac72lxcflynrv3i6vn-python3.12-langchain-fireworks-1.1.0 \
  /nix/store/68nb7fnyh8j33s74fr5qmpfm9aakcwv7-python3.12-langchain-fireworks-1.1.0-dist \
  /nix/store/fiabdm3darlxw03g5lvdammff84z3h37-python3.12-langchain-google-genai-4.0.0 \
  /nix/store/w00528d4vlqjahhci7rssxlkxsfvkjal-python3.12-langchain-google-genai-4.0.0-dist \
  /nix/store/rk38baflzf93zp89hk3cvz76qaz5k593-python3.12-langchain-groq-1.1.0 \
  /nix/store/8lzmmdxigs0lnyrgkk04yppkqd455zjf-python3.12-langchain-groq-1.1.0-dist \
  /nix/store/scmq5njxqdq67hs86j0jr4x4i8k7z5hm-python3.12-langchain-mistralai-1.1.0 \
  /nix/store/iap6ysn62l603igm43gqxsdrpbwansc5-python3.12-langchain-mistralai-1.1.0-dist \
  /nix/store/6yjlchg3rq21rjz2ib7bivk0m66hrzjn-python3.12-langchain-mongodb-0.9.0 \
  /nix/store/6fyiig23kjhw5xzcwd0j2pjmf9n2bizl-python3.12-langchain-mongodb-0.9.0-dist \
  /nix/store/nqgk22146z1sn0kb9cdqwxgm7qw8x33q-python3.12-langchain-ollama-1.0.1 \
  /nix/store/ps202w0b191b241fg2qic6lnafbpmfb8-python3.12-langchain-ollama-1.0.1-dist \
  /nix/store/mvpns1cgvm1f5qxiyl2sik5qzka3d55q-python3.12-langchain-openai-1.1.1 \
  /nix/store/c9m594y2arg2av8m64ppvbcyawznxaas-python3.12-langchain-openai-1.1.1-dist \
  /nix/store/44fajwwma1z2r20xcs5ahb6xblrxsydc-python3.12-langchain-perplexity-1.1.0 \
  /nix/store/b8rvf9q238ws88vbx4i3jqcxf19g9fza-python3.12-langchain-perplexity-1.1.0-dist \
  /nix/store/q99ri9mxhpbx0syrfj97pcmjxlzfaigj-python3.12-langchain-tests-1.1.1 \
  /nix/store/hia6y6jc60bnhqdal76nmw9r6irlrrw8-python3.12-langchain-tests-1.1.1-dist \
  /nix/store/b22qqzdmxaw086x9yi310vki9wzccx7l-python3.12-langchain-1.1.3 \
  /nix/store/av42kl2pdcaxxyx56d2zazxjxipv0msc-python3.12-langchain-xai-1.1.0 \
  /nix/store/8mrpkxvvkgr19jk5zch2iqkw954v4iai-python3.12-langchain-xai-1.1.0-dist \
  /nix/store/3qbd8b4f2n7z21f82n2mx9c6ar9fir5x-python3.12-langchain-1.1.3-dist \
  /nix/store/ih8rl1jbrq3kd0bj7vm45b5q28mwgd0k-python3.12-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/4fvnghx89nknahv15pg5iy4bl9pg2jq3-python3.12-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/38siq5fydxl0ad0qd8r4xw6aymys5hjh-python3.12-langgraph-store-mongodb-0.1.1 \
  /nix/store/xh582n7b1b45ww7h2aawd117p9qdvbwm-python3.12-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/cfg9mbjl4lzqbsqbmy6c5d12xr7ci103-python3.12-mlflow-3.3.1 \
  /nix/store/ribqfcq18in717bqca1ffca9660cn7w1-python3.12-mlflow-3.3.1-dist \
  /nix/store/4f5l6cnwl2mdbx7gr4lhx6c99fysmvri-python3.12-mmcv-2.2.0 \
  /nix/store/z6xa0snah1hdh11j9g2syx9wlshq40gv-python3.12-mmcv-2.2.0-dist \
  /nix/store/0d25bf93hj1l890c3msq2zvvfggi2n6c-python3.12-mmengine-0.10.7 \
  /nix/store/dqdg55jw0dar7v79hswpl6cpa4hdg95r-python3.12-mmengine-0.10.7-dist \
  /nix/store/9q4a73b0v42c0imvk46dgan6pxm81153-python3.12-sagemaker-mlflow-0.2.0 \
  /nix/store/1cdz49ib7v1qc5l6f00jaxwa0wzb2yjb-python3.12-sagemaker-mlflow-0.2.0-dist \
  /nix/store/82n233h6fjwl0gydbc1vrs4papxjhsri-python3.12-torchtune-0.6.1 \
  /nix/store/fa4g42b0h2alrm8crh9r5q809l1ami99-python3.12-torchtune-0.6.1-dist \
  /nix/store/68znk81dirdqq8rw5m3y5yc0lxiz35wl-python3.13-databricks-sdk-0.67.0 \
  /nix/store/njlb4ygcpapkw1nip4ja4pval783y7zk-python3.13-databricks-sdk-0.67.0-dist \
  /nix/store/wih8pw9x6nifvmr6jq0rg9i0lylswvni-python3.13-executorch-1.0.1 \
  /nix/store/24wq0ximc3bqcs9nzhfp5i734lca8i5f-python3.13-executorch-1.0.1-dist \
  /nix/store/r471yjiky1n4q7jgdh2xvq0h1fdq86by-python3.13-langchain-anthropic-1.2.0 \
  /nix/store/9cb1mjmpckw8m2bqivq1qzynnsmix83c-python3.13-langchain-anthropic-1.2.0-dist \
  /nix/store/vjb7cxa0m2pls76vy4jznidmhmbln0lk-python3.13-langchain-aws-1.1.0 \
  /nix/store/v4m308wkj04rc2qmcx1sxjxsidszx1yz-python3.13-langchain-aws-1.1.0-dist \
  /nix/store/87vi38lvf3kbjxwha9jrxdfzz4iqcqnq-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/3jgndmidvv1hnd5ag382pn69w433kliw-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/0i1ndv4fw8ks7n3x88ikd747dlhbnfmj-python3.13-langchain-chroma-1.0.0 \
  /nix/store/vnrhsn0m53fj38b2gsjpg5i3rm55clh6-python3.13-langchain-chroma-1.0.0-dist \
  /nix/store/wbghfv0sqflippj93lh3sjarpq73bx2i-python3.13-langchain-classic-1.0.0-unstable-2025-11-11 \
  /nix/store/vxzpipcddarpj0vljjnp9nj0d9z31h26-python3.13-langchain-classic-1.0.0-unstable-2025-11-11-dist \
  /nix/store/m6n23jngf284hsxc5nq6avqyj4k7y732-python3.13-langchain-community-0.4.1 \
  /nix/store/fsz92whvzw500rdr3ihirqr0rkjbcc7c-python3.13-langchain-community-0.4.1-dist \
  /nix/store/zcf8x987aj7r0yz2kw9jhxzf70zb6xj3-python3.13-langchain-deepseek-1.0.1 \
  /nix/store/r2pgqpymh7g5bf9dbgjk64gk8r11znix-python3.13-langchain-deepseek-1.0.1-dist \
  /nix/store/aip7f58kxhq5x3idyrb34n1c5anz3qw2-python3.13-langchain-experimental-0.4.1 \
  /nix/store/45yr5sq1zqxjfdlcrj3qv9s8nc61vsj6-python3.13-langchain-experimental-0.4.1-dist \
  /nix/store/qls2qc7apmfpqhq5a4l10wd9dd4m3xph-python3.13-langchain-fireworks-1.1.0 \
  /nix/store/h5r9ykrcyf9l03dg1i8qlhdhl9i0c57x-python3.13-langchain-fireworks-1.1.0-dist \
  /nix/store/spfpgv8ciyivxsbhsw80f34r8y7q1yhq-python3.13-langchain-google-genai-4.0.0 \
  /nix/store/ymf1dm7jyjb8qmlxj9ckn1jy6p7k4rv9-python3.13-langchain-google-genai-4.0.0-dist \
  /nix/store/rqs025mx22cgrqdy0gxdh3md62d4f2ba-python3.13-langchain-groq-1.1.0 \
  /nix/store/4z0bhn147083i5a8zzd4kx6ziywk0zls-python3.13-langchain-groq-1.1.0-dist \
  /nix/store/hc7qmv97gz21gj4z0ckd7f0imlqwdc5x-python3.13-langchain-mistralai-1.1.0 \
  /nix/store/rz4apfvkxjkrbwggw85b5mp6hi9hasx3-python3.13-langchain-mistralai-1.1.0-dist \
  /nix/store/9cf2n04kb1ysaf9hb1jn68y9npybm8n3-python3.13-langchain-mongodb-0.9.0 \
  /nix/store/xa8ypywarkbzz91h9mqyzkz3j30wq8jd-python3.13-langchain-mongodb-0.9.0-dist \
  /nix/store/2zacvv00w64k8xsrdmwj7ans2m6vjdzf-python3.13-langchain-ollama-1.0.1 \
  /nix/store/7530cc0x8qp7f3anfp6xh042bk3xgn6y-python3.13-langchain-ollama-1.0.1-dist \
  /nix/store/nc7x51igagqvqd6kd6hb4vvfyjfdxf2p-python3.13-langchain-openai-1.1.1 \
  /nix/store/sifd7z53mf3kvafalms4fd10z4sfabsm-python3.13-langchain-openai-1.1.1-dist \
  /nix/store/pdmivcz9vqkzcgm90njdf5vwhq1xir5q-python3.13-langchain-perplexity-1.1.0 \
  /nix/store/jc8hn6p0rx1z140k4wwliq2hxg7myjhj-python3.13-langchain-perplexity-1.1.0-dist \
  /nix/store/qwqwvnyyp0b9xmbqr5k7iviv82dij83x-python3.13-langchain-tests-1.1.1 \
  /nix/store/ja29ymqyj43jngim8ayfhvb5qnjdkff0-python3.13-langchain-tests-1.1.1-dist \
  /nix/store/cv5w3bdxrxmm813vwxm4yas6all80kwn-python3.13-langchain-1.1.3 \
  /nix/store/9iw8ix03k1m0ywk10ln2m6ldkqnq3s2l-python3.13-langchain-xai-1.1.0 \
  /nix/store/lag7jiykr7qx6iyf9l9gfa0irgxr2kfz-python3.13-langchain-xai-1.1.0-dist \
  /nix/store/yfyhaapmw05fczj4pbj63s0xbv852hc4-python3.13-langchain-1.1.3-dist \
  /nix/store/4m4h4npa0nazsphcds7xy9q3gzza5ksd-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/jazhyd92bd88v2gzh6dh3fbdx2k5jm5p-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/83ps8ddjcbmcqzs9j9f0flqp8id5zzla-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/iglfzdfb59y7xssg65xpga0rkwdb7s12-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/852yh6fqkdkjgbsrnl2liky5zrvvkz0d-python3.13-mlflow-3.3.1 \
  /nix/store/csgai28w6ab3vk9irvx1i2zyl7adsrrp-python3.13-mlflow-3.3.1-dist \
  /nix/store/jzjb6j0s7gnr33b6p655vxww53z2r1s3-python3.13-mmcv-2.2.0 \
  /nix/store/6cmdakqhfw68lj9xv56z3ixg19jsa835-python3.13-mmcv-2.2.0-dist \
  /nix/store/0x61dvs1ynd6dk9lslczylmih91k59yw-python3.13-mmengine-0.10.7 \
  /nix/store/x999igwz29mw9rvmw3kghalfmi9dmbbw-python3.13-mmengine-0.10.7-dist \
  /nix/store/yw7riizwhxdv70yj6qzj2isx6jvddzqr-python3.13-sagemaker-mlflow-0.2.0 \
  /nix/store/bqfffnpy73wycg223v18mw39yhh2z188-python3.13-sagemaker-mlflow-0.2.0-dist \
  /nix/store/h65mzdsnjdp05ixhpxxf75cw46b73b0i-python3.13-torchtune-0.6.1 \
  /nix/store/33rclmiyv78w5syklz66ykc8jyhq1k35-python3.13-torchtune-0.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471321-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fh398g919lwsj57iwkfzlp0xll169178-python3.13-mlflow-3.3.1 \
  /nix/store/p54nk0lwsqaqxddclybkmxrqzp65h5i9-python3.13-mlflow-3.3.1-dist \
  /nix/store/9s24kqnzmpxzp9fbgjzammnwkgwvl59d-open-webui-0.6.43 \
  /nix/store/s0hzrmz9jd3gyfkpflls1z942dymfiww-open-webui-0.6.43-dist \
  /nix/store/5j43isibr3hq2sxg2aybqngj8v6dysc0-pentestgpt-unstable-2023-06-27 \
  /nix/store/mih83a0gj5y3zhcsrjmcjsvaw0z6zfag-pentestgpt-unstable-2023-06-27-dist \
  /nix/store/dzjvm83hflii3wivr5vl07rf5fcdf6c2-python3.12-databricks-sdk-0.67.0 \
  /nix/store/jpy5864jicrimrzg0xvjvn9jhrhc9sf3-python3.12-databricks-sdk-0.67.0-dist \
  /nix/store/1vgxrdgwm4kqy05qrsb3q4xxl2azh8c3-python3.12-langchain-1.1.3 \
  /nix/store/xls1w928mgypffg7w03xf989h95prihz-python3.12-langchain-anthropic-1.2.0 \
  /nix/store/3fjfnbaia50vdxfzr9c6f8bw8n7wajra-python3.12-langchain-anthropic-1.2.0-dist \
  /nix/store/i649yq7pfn6cz1r54g58zsi4pq2a27s4-python3.12-langchain-aws-1.1.0 \
  /nix/store/8rz8qal3ygcp5q53vbrnd3n1vsqf2mlh-python3.12-langchain-aws-1.1.0-dist \
  /nix/store/j951xjymql87b0aiwhy0hyblgslg01iw-python3.12-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/phr1cp1rcvvfxzjhh0y0v2smviz5zfa5-python3.12-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/v0x89c1lhyig3dgq1drzx3r5c2xcq2vr-python3.12-langchain-chroma-1.0.0 \
  /nix/store/p7krbak8c44x23rmnr75hqp6xdbvhwqa-python3.12-langchain-chroma-1.0.0-dist \
  /nix/store/xf0kx9vf43lkq3270iajd7s82zgjcryi-python3.12-langchain-classic-1.0.0-unstable-2025-11-11 \
  /nix/store/dk4ydz4jg5lprfsa86978076dd1ng85r-python3.12-langchain-classic-1.0.0-unstable-2025-11-11-dist \
  /nix/store/6dpwv2d5x05srivjq836qk8409779c3c-python3.12-langchain-community-0.4.1 \
  /nix/store/zs6zdsjm2sb3vnnn8mf6r6zvmap9gx99-python3.12-langchain-community-0.4.1-dist \
  /nix/store/9xmlbc22al54f8y81v9saw9vq4yqawf3-python3.12-langchain-deepseek-1.0.1 \
  /nix/store/62as6dz8gihlk6mxdnibzwdqcaik9dvf-python3.12-langchain-deepseek-1.0.1-dist \
  /nix/store/aa1jlwkq6v6y8i5g4wkcd22vfzs3gl05-python3.12-langchain-experimental-0.4.1 \
  /nix/store/w3p5dh38yn1rx3cfahkhw892ji15dj3y-python3.12-langchain-experimental-0.4.1-dist \
  /nix/store/zaxl720a9rg8f80nv8pailjy47myqd78-python3.12-langchain-fireworks-1.1.0 \
  /nix/store/kcar378igm65z2h11mgiac77h6xbk5lc-python3.12-langchain-fireworks-1.1.0-dist \
  /nix/store/an787x1f2n15lf6ykhpp3pr2n3k0m4xl-python3.12-langchain-google-genai-4.0.0 \
  /nix/store/gjnajh0c51sj6nszj7nnzzpl14142ia2-python3.12-langchain-google-genai-4.0.0-dist \
  /nix/store/hrv393xxvq54ri3ig56i6b38qp9ddymw-python3.12-langchain-groq-1.1.0 \
  /nix/store/arp3pgjmgljvzfdvp80zgxba5542497n-python3.12-langchain-groq-1.1.0-dist \
  /nix/store/qzp6dpryvafck4awqypyjhq0281s982l-python3.12-langchain-mistralai-1.1.0 \
  /nix/store/6ly4lc5ybk9x1jknk97njx2p5cabyzl3-python3.12-langchain-mistralai-1.1.0-dist \
  /nix/store/qv6ygpnf04dq8d6whbdyk9q2nn45y332-python3.12-langchain-mongodb-0.9.0 \
  /nix/store/hx5r38di99vb4cacq7niv8cd47jjs175-python3.12-langchain-mongodb-0.9.0-dist \
  /nix/store/n149i4qh14jzi68646xci7digicxv5la-python3.12-langchain-ollama-1.0.1 \
  /nix/store/266rd3jgh2gnn2ka3cjp9j27hgxidjig-python3.12-langchain-ollama-1.0.1-dist \
  /nix/store/7hbyvwnplabbqwh2ha6nacm7by4lh5ks-python3.12-langchain-openai-1.1.1 \
  /nix/store/2nzf2ndlw93xmpj36r5g9z140y1r2kar-python3.12-langchain-openai-1.1.1-dist \
  /nix/store/rsmcp6ab707fag8dfl1031myaxpwgigi-python3.12-langchain-perplexity-1.1.0 \
  /nix/store/dxj46f2vjkcsaf5mgabzlwmk1h8lzrvc-python3.12-langchain-perplexity-1.1.0-dist \
  /nix/store/gvb4z4ni8r42063p6zafvvd2p5aaqfbd-python3.12-langchain-tests-1.1.1 \
  /nix/store/rljni5h2ncak0vmvj18lfp0vlx2ba478-python3.12-langchain-tests-1.1.1-dist \
  /nix/store/dy8sr6slb9jlbmajjvxw7q49ing7anla-python3.12-langchain-xai-1.1.0 \
  /nix/store/il5a984vzbfvh3jzs4jxilz3jxsq2ks1-python3.12-langchain-xai-1.1.0-dist \
  /nix/store/i81igyirf7q1bsqy8fbxmi3kfiy344sx-python3.12-langchain-1.1.3-dist \
  /nix/store/p5j326nx83kdvs62afqldwxfg9zg273w-python3.12-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/7nmh7ywh0k00rx028cv9ya1drm190brs-python3.12-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/x74090wak5ldmnjbwyj1287jwq2f5i9k-python3.12-langgraph-store-mongodb-0.1.1 \
  /nix/store/x7lgg2qhwhr2gbm1qr6ssmi86g26ibxn-python3.12-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/qjbkcyy07asym96lnfcnl7b7glc7zrhq-python3.12-mlflow-3.3.1 \
  /nix/store/plqidwi63bxmbhv943fqj167wb5z788f-python3.12-mlflow-3.3.1-dist \
  /nix/store/fi65y8wcnjrzjpn2kwcpdqvyrlzfgbxa-python3.12-mmcv-2.2.0 \
  /nix/store/7cikcc7hzvcbyyx8ryga4adybk5jcgm2-python3.12-mmcv-2.2.0-dist \
  /nix/store/m7aqw8fn9xq9hna6ay5ly2bfm3rc08fx-python3.12-mmengine-0.10.7 \
  /nix/store/bcmnwrg6ff88slnsrschb0q46sn06kqk-python3.12-mmengine-0.10.7-dist \
  /nix/store/bcznz2qhij503ln4ip6y843zfh8rjii6-python3.12-sagemaker-mlflow-0.2.0 \
  /nix/store/zigxxzcn1fss8jl1q704hxl8nspk1qny-python3.12-sagemaker-mlflow-0.2.0-dist \
  /nix/store/ss1isfr58awqbmgn6kwfcc6v69vk6jv4-python3.12-torchtune-0.6.1 \
  /nix/store/1fybpmh6dmp5jb4clg967hb05amki2am-python3.12-torchtune-0.6.1-dist \
  /nix/store/4fj4yyzi5mcsql4fr85wm8gx5ygy8rjv-python3.13-databricks-sdk-0.67.0 \
  /nix/store/hn14ilb58c5arx2fw4rzvjndflk683kr-python3.13-databricks-sdk-0.67.0-dist \
  /nix/store/havxxn177yi59n5w2z9iy346kcpbbl5f-python3.13-langchain-1.1.3 \
  /nix/store/6wd8w2s2qlis00wa8vdnasa4iggs6rfv-python3.13-langchain-anthropic-1.2.0 \
  /nix/store/ijbk98ggsyy9k4ykpfgq4ks4ndy6hcmv-python3.13-langchain-anthropic-1.2.0-dist \
  /nix/store/vksmcl3sb2sasjcvvrxdfv7m62072az3-python3.13-langchain-aws-1.1.0 \
  /nix/store/dfx15akdllk9a76274bkv36l94w0wz9b-python3.13-langchain-aws-1.1.0-dist \
  /nix/store/vbva7rjgv2zk7lrxrwy2l6v9lc5v93yv-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/vipk70iys3cri5zl86pjqc46v0p2l1wz-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/xi9bmmrhq0zz54wwckmfmvh9p50iz4ps-python3.13-langchain-chroma-1.0.0 \
  /nix/store/iwkzvzjkzbac0jw37lbs1qj9vr46v4zg-python3.13-langchain-chroma-1.0.0-dist \
  /nix/store/3sx7ba0rx2z83dv5fxr0y9dgr9ljwm56-python3.13-langchain-classic-1.0.0-unstable-2025-11-11 \
  /nix/store/yaz9lz33hj5220j25l7p54mg01rs4lgr-python3.13-langchain-classic-1.0.0-unstable-2025-11-11-dist \
  /nix/store/6hhihsylsf26h5yw2j7v5inmrzsp9hc4-python3.13-langchain-community-0.4.1 \
  /nix/store/48ixz9v2dafqfg7slnbldf7x22in316x-python3.13-langchain-community-0.4.1-dist \
  /nix/store/5hnzrf7p425kl8zjya5k61zqg1bnrsps-python3.13-langchain-deepseek-1.0.1 \
  /nix/store/fcj3vksnldnb5ccj2ml3mx8j81spz4lv-python3.13-langchain-deepseek-1.0.1-dist \
  /nix/store/5xxlwkw9k1b5fjlkka1yhgf3klnmlhzy-python3.13-langchain-experimental-0.4.1 \
  /nix/store/aam5n83vnxrk7p155xs218a9aqc24p0n-python3.13-langchain-experimental-0.4.1-dist \
  /nix/store/7jb5crpgkbzjx9af1kzy7n2hx6mchvna-python3.13-langchain-fireworks-1.1.0 \
  /nix/store/izlwkwlb3vysa8r3jsnrrjax5cxhxaap-python3.13-langchain-fireworks-1.1.0-dist \
  /nix/store/h04zbhxcxvgr1x6v3ab7ha77f395gvby-python3.13-langchain-google-genai-4.0.0 \
  /nix/store/s8ksfzkgdbsdbm9x7i5k1aj03hwfyqfr-python3.13-langchain-google-genai-4.0.0-dist \
  /nix/store/wrk1s0nib3vfjrgfsbdqhlc0sfnz5g7w-python3.13-langchain-groq-1.1.0 \
  /nix/store/vgra0cyymwp87x8x2075ayci14i01v13-python3.13-langchain-groq-1.1.0-dist \
  /nix/store/63a6afjay95sfxa737s1i5pwb07wnfl4-python3.13-langchain-mistralai-1.1.0 \
  /nix/store/4fqgnvryi4cfni0zjlfz0lakz3rrgc9j-python3.13-langchain-mistralai-1.1.0-dist \
  /nix/store/726zlr45d67diswhq44m263jkn07y93r-python3.13-langchain-mongodb-0.9.0 \
  /nix/store/0237ag82cbdpf4inw2mx6210hh45nwyv-python3.13-langchain-mongodb-0.9.0-dist \
  /nix/store/35y0vg9n67v2s5f3rwsmhaky455qvcxc-python3.13-langchain-ollama-1.0.1 \
  /nix/store/yjm22ncwlz07pd8w8rz77256fvalsgga-python3.13-langchain-ollama-1.0.1-dist \
  /nix/store/vip8zb845bg08ndh7yr1wparnsclsq2q-python3.13-langchain-openai-1.1.1 \
  /nix/store/rw8pg3c0pd19cjcv7784q5i8c5whqmdi-python3.13-langchain-openai-1.1.1-dist \
  /nix/store/yxgzh5kcc53m7mia71vnjszjz652m4c0-python3.13-langchain-perplexity-1.1.0 \
  /nix/store/s7gbxnx5a79pn6mha1302lqr72682fgn-python3.13-langchain-perplexity-1.1.0-dist \
  /nix/store/f621knd7gmgbkhzsh5qf1q6f1jjqpslm-python3.13-langchain-tests-1.1.1 \
  /nix/store/5ia5vyrm6k4ww0w52m2swc6s21mhv0bw-python3.13-langchain-tests-1.1.1-dist \
  /nix/store/d9nhavgr7k8sp4b41hm240r72yxpc81r-python3.13-langchain-xai-1.1.0 \
  /nix/store/w3f6bhv42s8rj44h25gyihjhsz47g5k9-python3.13-langchain-xai-1.1.0-dist \
  /nix/store/ig6wbhy1cmranlfmfvzmzi36xljqnf9q-python3.13-langchain-1.1.3-dist \
  /nix/store/07lm0q1264m1pxki36v9pdqbdwl20ldi-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/24bndi6hrs3hdkwi2csqg9j18rs0jq1k-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/z7f6x1zv45p3bsz2dz6321v52dp885d9-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/a9wqgkglcxx80xiipppikl0q4pmjib3m-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/pzlr2y5rdx4vdbdmxjf09jc0jbjq5v3p-python3.13-mlflow-3.3.1 \
  /nix/store/qcnr4alml3q0bvjgnr71l2y629gfq52n-python3.13-mlflow-3.3.1-dist \
  /nix/store/rvq04hqnhds15r3pvwrywclc1i3xhjw4-python3.13-mmcv-2.2.0 \
  /nix/store/vllkbiknjw8p03mclr4cb359fnw3j42i-python3.13-mmcv-2.2.0-dist \
  /nix/store/4q4yms05d2q6f28rpd7r9s24m4s2b27w-python3.13-mmengine-0.10.7 \
  /nix/store/i4lr39c7mnhhcrih72230xq4cfyk9znm-python3.13-mmengine-0.10.7-dist \
  /nix/store/8jybckwxmv2ikhk0j7sn2h5h9yxybmyg-python3.13-sagemaker-mlflow-0.2.0 \
  /nix/store/1vgyz2fjja1vzkk17jrd4b1w5ba5n5ir-python3.13-sagemaker-mlflow-0.2.0-dist \
  /nix/store/lrr7k3nljr8qjhfvrjnz9jh5lmsrq01k-python3.13-torchtune-0.6.1 \
  /nix/store/nd9v55bhkn5inb2yacmca10hl6ypv8sz-python3.13-torchtune-0.6.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471321-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1bskg0s4nbk390db74bs46zc42kl75hn-python3.13-mlflow-3.3.1 \
  /nix/store/c2zv8slv5983n32mqsbgrb9f005awvw9-python3.13-mlflow-3.3.1-dist \
  /nix/store/nw9m88n3xh2k9w6zp3s987y7zd0szn6w-pentestgpt-unstable-2023-06-27 \
  /nix/store/km13q9mh3cy8l4ia87m53j1pfhp2ra3v-pentestgpt-unstable-2023-06-27-dist \
  /nix/store/7bs3v2vjhg4shchv6rci8df1nbbd592z-python3.12-databricks-sdk-0.67.0 \
  /nix/store/4fmb210ijf512jw75b8znx01q5g1hc95-python3.12-databricks-sdk-0.67.0-dist \
  /nix/store/8bbbbvrjfjy3ghl2hbd2lfd8l9waza9w-python3.12-langchain-anthropic-1.2.0 \
  /nix/store/a11x1p3ab8lzh0b987r7zny9blq5d96g-python3.12-langchain-anthropic-1.2.0-dist \
  /nix/store/zjkwkc8zy1dwzikacrb31m15m5izxk98-python3.12-langchain-aws-1.1.0 \
  /nix/store/15h15wrbma728c7kfjhvbyglpix3dcx4-python3.12-langchain-aws-1.1.0-dist \
  /nix/store/l2q9krn1p6g2p5kls89wnr62m62zq1pk-python3.12-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/qm81bcss4w816n2ph9kzb3723lfiaxgz-python3.12-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/cyp3nzx0fl9fgr3114cl7jx1gycnlpbg-python3.12-langchain-chroma-1.0.0 \
  /nix/store/a24v4bvffpc6mlvnkh81nx93sg55dy3k-python3.12-langchain-chroma-1.0.0-dist \
  /nix/store/8skv1nyyapn0pn2i34d9xm6mixz42yv0-python3.12-langchain-classic-1.0.0-unstable-2025-11-11 \
  /nix/store/788xjmh1pifc1sig7kjrmgd8bngyl16h-python3.12-langchain-classic-1.0.0-unstable-2025-11-11-dist \
  /nix/store/rxksh95i9cxvgfqwbvg3ll3appx8zajl-python3.12-langchain-community-0.4.1 \
  /nix/store/p5avywccl9gwbv5s4fjv76snxs077qka-python3.12-langchain-community-0.4.1-dist \
  /nix/store/jb8nf7ksq636cd848xg99c1w7a5mf5sp-python3.12-langchain-deepseek-1.0.1 \
  /nix/store/y5pgbdv3b3gwidw3q7iqrw0ybj70rimc-python3.12-langchain-deepseek-1.0.1-dist \
  /nix/store/m6x9ph1mfl805kpb245a93h949l3b476-python3.12-langchain-experimental-0.4.1 \
  /nix/store/s651vlhwffzk14z05w96sb096j06szs4-python3.12-langchain-experimental-0.4.1-dist \
  /nix/store/68wxiqdhdzh060hg5vsfmi882idfixk4-python3.12-langchain-fireworks-1.1.0 \
  /nix/store/h7yaib3zdd2h2sgwqldymg31mpa8wj99-python3.12-langchain-fireworks-1.1.0-dist \
  /nix/store/zjz1dv4fm9cl593sh1fm1wa2ypyh8pfq-python3.12-langchain-google-genai-4.0.0 \
  /nix/store/2jcklx71jsdqvka48d6w76l6hr4g2w8y-python3.12-langchain-google-genai-4.0.0-dist \
  /nix/store/mzvbmmkw60hw84vwdz9ns9ibcvh6k1if-python3.12-langchain-groq-1.1.0 \
  /nix/store/zxki4hcgh00b3qjwdcyiivs8khrijf5w-python3.12-langchain-groq-1.1.0-dist \
  /nix/store/px3ysacq67mpvij3p555dswbj49zib48-python3.12-langchain-mistralai-1.1.0 \
  /nix/store/69nl766mb5g40pazlrc79lanipvmg04n-python3.12-langchain-mistralai-1.1.0-dist \
  /nix/store/d0p185d5ghymgqkhvj9rp4b8bgljvcpa-python3.12-langchain-mongodb-0.9.0 \
  /nix/store/43rvrjb4nnv0allmwf8x2sg4abs7l9k2-python3.12-langchain-mongodb-0.9.0-dist \
  /nix/store/097377zdw2x2j8493j1xc34smwhbbxxk-python3.12-langchain-ollama-1.0.1 \
  /nix/store/y93y4d3npxfq3i6z75a1fjscx63h0brp-python3.12-langchain-ollama-1.0.1-dist \
  /nix/store/68p5piniz32l32zcn383pkn50j639jri-python3.12-langchain-openai-1.1.1 \
  /nix/store/xgwd129mr55y2m2py68rvmiagiwqvxa5-python3.12-langchain-openai-1.1.1-dist \
  /nix/store/2d7va8hfbci7q3b4x0y1p1ma6a0ff5dk-python3.12-langchain-perplexity-1.1.0 \
  /nix/store/09389dk66qm7k13i2fcl0r170ly3gmwb-python3.12-langchain-perplexity-1.1.0-dist \
  /nix/store/77hdxyiq9p8wy1f8ms3r1aw8snybjr6c-python3.12-langchain-tests-1.1.1 \
  /nix/store/s174l7hbqj86x2l02abna31ikc43pap6-python3.12-langchain-tests-1.1.1-dist \
  /nix/store/4kyjd5j3lia2aw61q3h9gsgxvbzd1hiy-python3.12-langchain-1.1.3 \
  /nix/store/hrnyal3dssf852gbd7crc13kqsx04640-python3.12-langchain-xai-1.1.0 \
  /nix/store/rsyqkcci2pwmdpn6dxf9lj5s5cqhfs58-python3.12-langchain-xai-1.1.0-dist \
  /nix/store/dr3vlhm1h6g21l2ppc1f91c85v5q9852-python3.12-langchain-1.1.3-dist \
  /nix/store/pfvllh066nnw95kpfd965n390k8ldgi8-python3.12-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/wgklqa8q8af2ns7mzhlxpsm3a8vvb089-python3.12-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/rvm6ss7lipw1bcw61c7fma8ik9p4lj6c-python3.12-langgraph-store-mongodb-0.1.1 \
  /nix/store/n4y36dlmrky900rcjwxwb773jglmi5a0-python3.12-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/p797ad09chfx7lbx8ad53byf65vlv2r4-python3.12-mlflow-3.3.1 \
  /nix/store/8cinn0gcbgai7q339alyiqa1bixmw4pq-python3.12-mlflow-3.3.1-dist \
  /nix/store/ijvbmpdsn5qs4k0v8l0ksm0g8vhhfgxs-python3.12-mmcv-2.2.0 \
  /nix/store/c8q2bhh0xq1wn67d5zh7pzcd1i7av0nz-python3.12-mmcv-2.2.0-dist \
  /nix/store/m0fs3j0xmvifwf1df0jv9mwng67l3z7y-python3.12-mmengine-0.10.7 \
  /nix/store/xqjv82q1ywrbsfhihpbazbldam7b3cn6-python3.12-mmengine-0.10.7-dist \
  /nix/store/ciq931qsarb9v5md5f6rbq8f49pa3qby-python3.12-sagemaker-mlflow-0.2.0 \
  /nix/store/kd20fc09k3pd56ncz47iw3fr8z680i9d-python3.12-sagemaker-mlflow-0.2.0-dist \
  /nix/store/fvdsm0y1dphnxs10hfhxz51xkk7m8k1q-python3.13-databricks-sdk-0.67.0 \
  /nix/store/0jahqq6va71g67w62yf9h72w0gx92g4h-python3.13-databricks-sdk-0.67.0-dist \
  /nix/store/2abc7nn8bzqbmbbj3i9rdp7bphm4viw7-python3.13-langchain-anthropic-1.2.0 \
  /nix/store/nhnim7ysk0a0hap4frr48lwgf0zdvk1v-python3.13-langchain-anthropic-1.2.0-dist \
  /nix/store/zil8af6rzsqiyz179gsj9i0jd2j4khia-python3.13-langchain-aws-1.1.0 \
  /nix/store/kmib4rzh05llcsibz2vhg4kg8pr79j4s-python3.13-langchain-aws-1.1.0-dist \
  /nix/store/wq9ja6fcwwgvh23cf853i2ils9bvxxn0-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/6fg2nxmwrmbayr6c54pajwvr6w1cdjam-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/dwvdzx087xik17my6v7y8g6g2b1l7hwk-python3.13-langchain-chroma-1.0.0 \
  /nix/store/2hzmrxq8id4ply2ylz8wcv3lvp73b0d8-python3.13-langchain-chroma-1.0.0-dist \
  /nix/store/acwx3cqbx3p6fmfjx2vr9jr9ngzknrax-python3.13-langchain-classic-1.0.0-unstable-2025-11-11 \
  /nix/store/1h8ak3ynsssixksnzmyy2qpp1sr27cfx-python3.13-langchain-classic-1.0.0-unstable-2025-11-11-dist \
  /nix/store/m809sv0isny1x75ngzj0x27mx2prslv6-python3.13-langchain-community-0.4.1 \
  /nix/store/0f56qizjig8z0vm1zdij7fg50rb53i9w-python3.13-langchain-community-0.4.1-dist \
  /nix/store/rd2gmvb2x328rchhkx1x2dnkn7dl946c-python3.13-langchain-deepseek-1.0.1 \
  /nix/store/03037kwkcmjw1fqc01jj0ka065nhghdw-python3.13-langchain-deepseek-1.0.1-dist \
  /nix/store/ggjd83bksvvf0yv0kbk443v31n7glwz2-python3.13-langchain-experimental-0.4.1 \
  /nix/store/x3a1nyw5s1d6bw4vz64dcwk7xikh23y2-python3.13-langchain-experimental-0.4.1-dist \
  /nix/store/i4077s8zrqr54k70jfskrfma45858x1g-python3.13-langchain-fireworks-1.1.0 \
  /nix/store/j9aqh2w2xp38caqqq6i6g1z3xf2aypqg-python3.13-langchain-fireworks-1.1.0-dist \
  /nix/store/9ianivnd6s8y5kwjgnnn5kcnwx6fbhmz-python3.13-langchain-google-genai-4.0.0 \
  /nix/store/a2gim3643n5m1bw1b3nz5y537zql8szf-python3.13-langchain-google-genai-4.0.0-dist \
  /nix/store/5zh7hw0fg6rm48hx16yfw0p316n14dpq-python3.13-langchain-groq-1.1.0 \
  /nix/store/ddsw5nrsjgbn7xr5nhby5ksmg3xh4vzj-python3.13-langchain-groq-1.1.0-dist \
  /nix/store/cy9lshbk9w5mqxyvfg11b5177g4pal4l-python3.13-langchain-mistralai-1.1.0 \
  /nix/store/c5bqjqp8zb4921fv80liaz3m6dyagbbn-python3.13-langchain-mistralai-1.1.0-dist \
  /nix/store/82fvr0rrw07vii6gygzw5shrdc5k0xji-python3.13-langchain-mongodb-0.9.0 \
  /nix/store/zjb8yvkagnc9hscvzpng09ckcbcrg1d8-python3.13-langchain-mongodb-0.9.0-dist \
  /nix/store/s0wxnbw4gwi33q1p1qrb857dh8sclxlh-python3.13-langchain-ollama-1.0.1 \
  /nix/store/j09c5niyjssg1ffchgm85yyyd8dzwpqz-python3.13-langchain-ollama-1.0.1-dist \
  /nix/store/86n5v9h83ms61pkcdg3mxv603kvc9hpr-python3.13-langchain-openai-1.1.1 \
  /nix/store/cw05y3gsdnf61xwwnq0a67iiphxfarh4-python3.13-langchain-openai-1.1.1-dist \
  /nix/store/zbbvjav1yapjwjyijxb6invnviadg03v-python3.13-langchain-perplexity-1.1.0 \
  /nix/store/6m4yh5cdk9d9gn93kpxrf12f3wm8gmzi-python3.13-langchain-perplexity-1.1.0-dist \
  /nix/store/pmhkhriiiyj4sk6jz332jjcam35mykal-python3.13-langchain-tests-1.1.1 \
  /nix/store/fp8wja2qvz466nwy64s1yr9mmy4c2yx8-python3.13-langchain-tests-1.1.1-dist \
  /nix/store/nj7zhdwsn1i1lcy13kphng81w3q3m2b0-python3.13-langchain-1.1.3 \
  /nix/store/6v3d0a3aqvw0q8rai55ji36md259yr5m-python3.13-langchain-xai-1.1.0 \
  /nix/store/fg2zdpzz5n5g33g23lm5y1ym36mkxjjn-python3.13-langchain-xai-1.1.0-dist \
  /nix/store/s8ijs78d1gnk2l16w5l8ir6fkwdas88l-python3.13-langchain-1.1.3-dist \
  /nix/store/b8lhqlnqfy5mwdki8f0ngakjylzqmh1s-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/44lz5lf375gpy0i4pdyr4y9id4qh9nfr-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/a8jd6341f6zbzl64zpld8asfp0c0lfff-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/d0bipx45q594pb1y0d173vrlcxkaigxs-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/k2xr1nqrjzrz9dsld52pnk4pd9jd840p-python3.13-mlflow-3.3.1 \
  /nix/store/886gm9gyq565q71162n0vn7k5v69c58i-python3.13-mlflow-3.3.1-dist \
  /nix/store/21zfq4w3irvfc3hl10a79zamjf27cnnh-python3.13-mmcv-2.2.0 \
  /nix/store/h33m8xrxavgyrjq5gkjzr9iy2iqaijc4-python3.13-mmcv-2.2.0-dist \
  /nix/store/n2f34my9jfmv6gvmyzkcixvbnrv0lj77-python3.13-mmengine-0.10.7 \
  /nix/store/r369hn7klsdivgjqdw5zxwmhg1qg9x7i-python3.13-mmengine-0.10.7-dist \
  /nix/store/ihzrin9v2y8x2fcdqpdwffbdkvgk3h2f-python3.13-sagemaker-mlflow-0.2.0 \
  /nix/store/b6ksrf0xpxgkc4s7ffvsjp988albbpv2-python3.13-sagemaker-mlflow-0.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471321-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6bacz439nwl4w3ilzsjlvmm4pg06r6yb-python3.13-mlflow-3.3.1 \
  /nix/store/6lxqcdrsnwp8r2hqg6hdp78jlbg35zrn-python3.13-mlflow-3.3.1-dist \
  /nix/store/p997m9vrvbm1yzpl3i0h5klsdcfa75nr-pentestgpt-unstable-2023-06-27 \
  /nix/store/wjhydcgvi5q2ymbpqbsfpm0la0yz7vls-pentestgpt-unstable-2023-06-27-dist \
  /nix/store/3r8l5farwsrn60m6f3gs3lm1w40kw1bx-python3.12-databricks-sdk-0.67.0 \
  /nix/store/5m5cxbg80z2rgr1c7v1z79ndya8icxr1-python3.12-databricks-sdk-0.67.0-dist \
  /nix/store/28w4ippfh761pypm0k3j8ij8yjrxhlj4-python3.12-langchain-1.1.3 \
  /nix/store/myjvzjd4hc8d6rwh7kkq19dbmm6fihpy-python3.12-langchain-anthropic-1.2.0 \
  /nix/store/8f6iq50n3adyhkl29dr6jk6kpiih6jxz-python3.12-langchain-anthropic-1.2.0-dist \
  /nix/store/jbcphl6m2irm6llf1c978s1fb84mppv7-python3.12-langchain-aws-1.1.0 \
  /nix/store/nf1f7n4ijnblda52v28gfr86qrs776df-python3.12-langchain-aws-1.1.0-dist \
  /nix/store/igp7nnps5lq7w1c86mp13q3g6bcrfdxd-python3.12-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/iky3nq3sgwxpkayqym0msv9v5bf5cvgp-python3.12-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/npf60qihzka5gkwkybnmhfav1xgqgflz-python3.12-langchain-chroma-1.0.0 \
  /nix/store/aj2y37sd0sgf2f6jsdvjgcjqar4l4xar-python3.12-langchain-chroma-1.0.0-dist \
  /nix/store/5hfpaamfgymz8s083gxdmiyp1jg5625z-python3.12-langchain-classic-1.0.0-unstable-2025-11-11 \
  /nix/store/vjc0wh0l7dq1p4p2x6g4hcs9zdjmfn3b-python3.12-langchain-classic-1.0.0-unstable-2025-11-11-dist \
  /nix/store/54n46plv5dmv4clbgcs68xp3165c178a-python3.12-langchain-community-0.4.1 \
  /nix/store/8b2px2mbm67q01vzq11xw062xqiwg1gg-python3.12-langchain-community-0.4.1-dist \
  /nix/store/nhb3ix6izzphgspbqmyfqqq0glixlj1x-python3.12-langchain-deepseek-1.0.1 \
  /nix/store/2c0ydr9q0pxd9ydfna3g7wdimbi1kdhv-python3.12-langchain-deepseek-1.0.1-dist \
  /nix/store/d07rjafmjfay58w7x0pspmi8q0fbwpv3-python3.12-langchain-experimental-0.4.1 \
  /nix/store/1a538ax0qwq57bz76xnndx4p6jxp3k7f-python3.12-langchain-experimental-0.4.1-dist \
  /nix/store/2xmy1xzzff0h134mmv566sxynwcrvh9j-python3.12-langchain-fireworks-1.1.0 \
  /nix/store/49wjgjw75xr1gbf05rj91mj3cnwlp870-python3.12-langchain-fireworks-1.1.0-dist \
  /nix/store/fmvwkj6mcs61rq6422a0yl9pfjfkv93b-python3.12-langchain-google-genai-4.0.0 \
  /nix/store/37a8ilcb5f0vk5iswhg55bklp5kkb8y9-python3.12-langchain-google-genai-4.0.0-dist \
  /nix/store/kfvygx4xc0l3ndxg2m1fxndp1xlzylxw-python3.12-langchain-groq-1.1.0 \
  /nix/store/9dhym6vxzw4qxl7g7d8yfk1lrlhh6jh9-python3.12-langchain-groq-1.1.0-dist \
  /nix/store/8mribg15zq8a5qnymjsxclrc9vbs5k1g-python3.12-langchain-mistralai-1.1.0 \
  /nix/store/6as6hnrd5v9ma339r1wcyd2f0s1c74ph-python3.12-langchain-mistralai-1.1.0-dist \
  /nix/store/676mhy00x725qv28ykh997s9l6wkq98w-python3.12-langchain-mongodb-0.9.0 \
  /nix/store/4zvc8fhjn45ikyphzpx6z3q0j3dw22fc-python3.12-langchain-mongodb-0.9.0-dist \
  /nix/store/3c117ziwksh289mhy7c5hrkzjibqx22q-python3.12-langchain-ollama-1.0.1 \
  /nix/store/jmiaii1r7jxxp742mc9nl8a4sns72ska-python3.12-langchain-ollama-1.0.1-dist \
  /nix/store/6v9wsz9l2a6i1hkxyrl4c2j3hsgydl15-python3.12-langchain-openai-1.1.1 \
  /nix/store/i7nwik9bdpsj2ibkr4pck726zp9xxh2g-python3.12-langchain-openai-1.1.1-dist \
  /nix/store/l6hjb29xmaxlq78dyqqhg4qh5mm7d2ji-python3.12-langchain-perplexity-1.1.0 \
  /nix/store/z8yxyxisn4493ii6sc8hirvsmd0wpw0q-python3.12-langchain-perplexity-1.1.0-dist \
  /nix/store/15yzy0l01lyqh9krfzrm8fb66a65vi1r-python3.12-langchain-tests-1.1.1 \
  /nix/store/2rpsj7i52zwxl64vdgw4p0rvfirj2gyz-python3.12-langchain-tests-1.1.1-dist \
  /nix/store/cwv6v8scksirl1yfp6hd2fvc6qj54zpb-python3.12-langchain-xai-1.1.0 \
  /nix/store/4wrr6rygwz17gvgnyzi2045a3l8r9y12-python3.12-langchain-xai-1.1.0-dist \
  /nix/store/0wbdz1yw52gzjp9mp1qmici1bgz0w1n5-python3.12-langchain-1.1.3-dist \
  /nix/store/47310hlhyq6hhbsg6xk3bc0dlm3d68x6-python3.12-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/69hp49qrvnzyv2887976pxybm4z5vslz-python3.12-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/83yrfsq67n6vafkcq04lg912d94n64v9-python3.12-langgraph-store-mongodb-0.1.1 \
  /nix/store/r27h44amk37k79jrci99l70chbf4izpi-python3.12-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/jjwqpfmwz2dc5dhcamz6zl1k4nw2rif4-python3.12-mlflow-3.3.1 \
  /nix/store/3hpirka0fid1h20wdkr74w8cijm2mm7f-python3.12-mlflow-3.3.1-dist \
  /nix/store/9m5qgy2khxn32j289f0r4fdsp340y486-python3.12-mmcv-2.2.0 \
  /nix/store/61l49j3jzbhd986rih1r0y4qvnjh39wj-python3.12-mmcv-2.2.0-dist \
  /nix/store/x8vv4i021b9jaidr57p0fxjilzahnm4d-python3.12-mmengine-0.10.7 \
  /nix/store/rmsh9svdh1b3sivld0aifdilvq9pjqng-python3.12-mmengine-0.10.7-dist \
  /nix/store/sfxrx60dca7wra9rwzibl0abaa8wgb7v-python3.12-sagemaker-mlflow-0.2.0 \
  /nix/store/w1jz6kqiyisgl59q4z68cqvbam3glfl7-python3.12-sagemaker-mlflow-0.2.0-dist \
  /nix/store/j9p4vb66m7m9ljid6n8vrvadvfsm2kzm-python3.13-databricks-sdk-0.67.0 \
  /nix/store/pzyb38nswci13rr9bldcmz8b9jvqx7np-python3.13-databricks-sdk-0.67.0-dist \
  /nix/store/rfy3lhqm4k4ljyvxv9akwzd7rv72fdwd-python3.13-langchain-1.1.3 \
  /nix/store/4r4vlsl8q4677zckgr6azhcgvx7n2h5j-python3.13-langchain-anthropic-1.2.0 \
  /nix/store/16hb770s8hdm1ilak47fj8b25spb8v83-python3.13-langchain-anthropic-1.2.0-dist \
  /nix/store/bmg4qbpg4dxh438ms0h21mnmqximzqr1-python3.13-langchain-aws-1.1.0 \
  /nix/store/k4h57nn39513pcm11a49ki2bxicdf4s8-python3.13-langchain-aws-1.1.0-dist \
  /nix/store/1lr10arjcxv5rrbbyn5h7f97k12w1g5y-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/wa94xzmk9axiamhpmjz90xhr7wwavhgh-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/a1fla71lnvs1vdk02nas400dnj4mpz02-python3.13-langchain-chroma-1.0.0 \
  /nix/store/fgv6314pihb07mywk0xhc5nil68648jm-python3.13-langchain-chroma-1.0.0-dist \
  /nix/store/j4h2p9ckvlaib5zgz5ak5g092yd1f6zp-python3.13-langchain-classic-1.0.0-unstable-2025-11-11 \
  /nix/store/l1c1b1fk08vjdcn20ijb702bzvdmbhrk-python3.13-langchain-classic-1.0.0-unstable-2025-11-11-dist \
  /nix/store/iimfwbzw0311wjbss60gg4wzfc513rfg-python3.13-langchain-community-0.4.1 \
  /nix/store/h6vbg5qxy2ni65f5j5g7848gvcl1n4nn-python3.13-langchain-community-0.4.1-dist \
  /nix/store/akik1agxysgz9zhygwdprxmmqa6rbn28-python3.13-langchain-deepseek-1.0.1 \
  /nix/store/3nbxlh7cjjn2aq9qmmc2q042g9y2nmxc-python3.13-langchain-deepseek-1.0.1-dist \
  /nix/store/zgspid2v6wpf4cnd94shcp1vxcz1w3b9-python3.13-langchain-experimental-0.4.1 \
  /nix/store/lva9i5wv063p8mi99vaf55n2lxq44qlv-python3.13-langchain-experimental-0.4.1-dist \
  /nix/store/300w1wy3cq6nrxrimjyy6lv9qcfwkdjc-python3.13-langchain-fireworks-1.1.0 \
  /nix/store/752v6pj4qvfz98knip0nc8xrkc6vyc43-python3.13-langchain-fireworks-1.1.0-dist \
  /nix/store/lk4wf9l78fs9h3xmsl0bc7zz0s1pwaqb-python3.13-langchain-google-genai-4.0.0 \
  /nix/store/c7mh8h6yh8fzhx2x740kk4ln877dw69k-python3.13-langchain-google-genai-4.0.0-dist \
  /nix/store/4laiy0y7npc2k9n53p2w6qhq2b2w29nx-python3.13-langchain-groq-1.1.0 \
  /nix/store/zlpl9i6zf3yqvm07bsy1ha6q63arq5xr-python3.13-langchain-groq-1.1.0-dist \
  /nix/store/0p75svvwwk4p0zgr8xixcwwwazyn5ljr-python3.13-langchain-mistralai-1.1.0 \
  /nix/store/yxhz666mhvdwfrqx06lw2pawiq95mgbk-python3.13-langchain-mistralai-1.1.0-dist \
  /nix/store/977wqamg4sb4jhrhr94gv9vnyw4zjs6q-python3.13-langchain-mongodb-0.9.0 \
  /nix/store/p1gpbvy3w43qgz5c5pz8hzhzvgf6skd6-python3.13-langchain-mongodb-0.9.0-dist \
  /nix/store/kgydyrjl55ryknm6amjyv8q938j34biq-python3.13-langchain-ollama-1.0.1 \
  /nix/store/c8mvf7lahif3zad2z9q7ra779bl0kdrc-python3.13-langchain-ollama-1.0.1-dist \
  /nix/store/kmy9741zadhr63g646ai0gwa61n16jvy-python3.13-langchain-openai-1.1.1 \
  /nix/store/nvsnn5ckybh7l37v8a4f8kkzy91xgmry-python3.13-langchain-openai-1.1.1-dist \
  /nix/store/pqpkzbxwdmlb0ba5j63hp4v4kri2zic1-python3.13-langchain-perplexity-1.1.0 \
  /nix/store/fy45fy1j6wxwipmm12i8pgsmsg7k088y-python3.13-langchain-perplexity-1.1.0-dist \
  /nix/store/svrfa6b82j3d45rl0z98dikzwld2qipf-python3.13-langchain-tests-1.1.1 \
  /nix/store/yv8r6j2sdikpq2bf96fddxwf1cb130dl-python3.13-langchain-tests-1.1.1-dist \
  /nix/store/knmrk3ki6gmxh2xsln7k44fc8ql5mbkf-python3.13-langchain-xai-1.1.0 \
  /nix/store/ig18rr2b2hpf755rj9l0jglgvqr17q07-python3.13-langchain-xai-1.1.0-dist \
  /nix/store/7djvh3bnfrgpy2nnxazm6ymn0qfxmwji-python3.13-langchain-1.1.3-dist \
  /nix/store/00214hzw1kk96r4yk5f5v618k498byd9-python3.13-langgraph-checkpoint-mongodb-0.3.0 \
  /nix/store/kq1cdnak542f2f6vasbpf07qzqzzjq90-python3.13-langgraph-checkpoint-mongodb-0.3.0-dist \
  /nix/store/r9k49vmybwikkriyf39ax9b9s5ss1da0-python3.13-langgraph-store-mongodb-0.1.1 \
  /nix/store/iha3sc1ax0nliy8kkvl9c4vqvi9jmq72-python3.13-langgraph-store-mongodb-0.1.1-dist \
  /nix/store/gb1scbr11z3ly0v7ssbbqr84vnm6ykab-python3.13-mlflow-3.3.1 \
  /nix/store/8y4qqq1fkjcxkpafygilf2abavs4radl-python3.13-mlflow-3.3.1-dist \
  /nix/store/g6i7rg0djfizkh6bxz5aaqzz6w2pwvpa-python3.13-mmcv-2.2.0 \
  /nix/store/cgqyfc6vzl951z1l44wg35cnnvmwlckv-python3.13-mmcv-2.2.0-dist \
  /nix/store/r6q6y8g649pij4vr03b1xp1vzbyby79f-python3.13-mmengine-0.10.7 \
  /nix/store/kflc4ar0g0r0vvh3f7dp29jy5sl40w90-python3.13-mmengine-0.10.7-dist \
  /nix/store/wqbcfm25mnzrw1vlnbzqiw1kwf00n6x9-python3.13-sagemaker-mlflow-0.2.0 \
  /nix/store/blkyv0sq6cpadfjj3ky99w847ldl9s60-python3.13-sagemaker-mlflow-0.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 118 packages built:

- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.executorch
- python312Packages.executorch.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `aarch64-linux`

  :white_check_mark: 114 packages built:

- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.executorch
- python312Packages.executorch.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 108 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---

Error logs: `x86_64-darwin`

python312Packages.torchtune
<pre>
tests/torchtune/training/checkpointing/test_distributed_checkpointer.py::TestDistributedCheckpointer::test_save_load_checkpoint
  /nix/store/xd1k7wriglan0gz5hplwakndlbm51lai-python3.12-torch-2.9.1/lib/python3.12/site-packages/torch/distributed/checkpoint/state_dict_loader.py:160: UserWarning: torch.distributed is disabled, unavailable or uninitialized, assuming the intent is to load in a single process.
    warnings.warn(

tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
  /nix/build/nix-11892-800596967/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.5 in module Dropout(p=0.5, inplace=False). Setting to zero.
    warnings.warn(

tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
  /nix/build/nix-11892-800596967/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.3 in module Dropout(p=0.3, inplace=False). Setting to zero.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/torchtune/training/test_distributed.py::TestDistributed::test_init_from_env_no_dup - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
FAILED tests/torchtune/training/test_distributed.py::TestDistributed::test_init_from_env_dup - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
FAILED tests/torchtune/utils/test_device.py::TestDevice::test_world_size_with_cpu - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
= 3 failed, 630 passed, 100 skipped, 79 deselected, 11 warnings in 1054.66s (0:17:34) =
sys:1: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.torchtune
<pre>
tests/torchtune/training/checkpointing/test_distributed_checkpointer.py::TestDistributedCheckpointer::test_save_load_checkpoint
  /nix/store/vnr5m8gyih9xviwwdsxq62bbklgdld1v-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/distributed/checkpoint/state_dict_loader.py:160: UserWarning: torch.distributed is disabled, unavailable or uninitialized, assuming the intent is to load in a single process.
    warnings.warn(

tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
  /nix/build/nix-11892-800596968/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.5 in module Dropout(p=0.5, inplace=False). Setting to zero.
    warnings.warn(

tests/torchtune/training/test_model_util.py::TestDisableDropout::test_disable_dropout
  /nix/build/nix-11892-800596968/source/torchtune/training/_model_util.py:20: UserWarning: Found Dropout with value 0.3 in module Dropout(p=0.3, inplace=False). Setting to zero.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/torchtune/training/test_distributed.py::TestDistributed::test_init_from_env_no_dup - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
FAILED tests/torchtune/training/test_distributed.py::TestDistributed::test_init_from_env_dup - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
FAILED tests/torchtune/utils/test_device.py::TestDevice::test_world_size_with_cpu - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
= 3 failed, 630 passed, 100 skipped, 79 deselected, 11 warnings in 500.91s (0:08:20) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.executorch
- python312Packages.executorch.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 108 packages built:

- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.langchain
- python312Packages.langchain-anthropic
- python312Packages.langchain-anthropic.dist
- python312Packages.langchain-aws
- python312Packages.langchain-aws.dist
- python312Packages.langchain-azure-dynamic-sessions
- python312Packages.langchain-azure-dynamic-sessions.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-classic
- python312Packages.langchain-classic.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-deepseek
- python312Packages.langchain-deepseek.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-google-genai
- python312Packages.langchain-google-genai.dist
- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langchain-mongodb
- python312Packages.langchain-mongodb.dist
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.langchain-openai
- python312Packages.langchain-openai.dist
- python312Packages.langchain-perplexity
- python312Packages.langchain-perplexity.dist
- python312Packages.langchain-tests
- python312Packages.langchain-tests.dist
- python312Packages.langchain-xai
- python312Packages.langchain-xai.dist
- python312Packages.langchain.dist
- python312Packages.langgraph-checkpoint-mongodb
- python312Packages.langgraph-checkpoint-mongodb.dist
- python312Packages.langgraph-store-mongodb
- python312Packages.langgraph-store-mongodb.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---

Error logs: `aarch64-darwin`

python312Packages.torchtune
<pre>FAILED tests/torchtune/models/flux/test_flux_autoencoder.py::TestFluxAutoencoder::test_encode - AssertionError: Tensor-likes are not close!

Mismatched elements: 4 / 4 (100.0%)
Greatest absolute difference: 0.09091246128082275 at index (0,) (up to 0.0001 allowed)
Greatest relative difference: 0.14782513678073883 at index (0,) (up to 0.0001 allowed)
FAILED tests/torchtune/modules/peft/test_dora.py::TestDoRALinear::test_qdora_parity[True-dtype1] - AssertionError: Tensor-likes are not close!

Mismatched elements: 1 / 32768 (0.0%)
Greatest absolute difference: 1.52587890625e-05 at index (1, 31, 430) (up to 1e-05 allowed)
Greatest relative difference: 4.750630978378467e-06 at index (1, 31, 430) (up to 1.3e-06 allowed)
FAILED tests/torchtune/modules/peft/test_lora.py::TestLoRALinear::test_qlora_parity[True-dtype1] - AssertionError: Tensor-likes are not close!

Mismatched elements: 1 / 32768 (0.0%)
Greatest absolute difference: 1.52587890625e-05 at index (1, 31, 430) (up to 1e-05 allowed)
Greatest relative difference: 4.750630978378467e-06 at index (1, 31, 430) (up to 1.3e-06 allowed)
FAILED tests/torchtune/training/test_distributed.py::TestDistributed::test_init_from_env_no_dup - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
FAILED tests/torchtune/training/test_distributed.py::TestDistributed::test_init_from_env_dup - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
FAILED tests/torchtune/utils/test_device.py::TestDevice::test_world_size_with_cpu - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
= 6 failed, 627 passed, 100 skipped, 79 deselected, 11 warnings in 813.47s (0:13:33) =
sys:1: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.torchtune
<pre>FAILED tests/torchtune/models/flux/test_flux_autoencoder.py::TestFluxAutoencoder::test_encode - AssertionError: Tensor-likes are not close!

Mismatched elements: 4 / 4 (100.0%)
Greatest absolute difference: 0.09091246128082275 at index (0,) (up to 0.0001 allowed)
Greatest relative difference: 0.14782513678073883 at index (0,) (up to 0.0001 allowed)
FAILED tests/torchtune/modules/peft/test_dora.py::TestDoRALinear::test_qdora_parity[True-dtype1] - AssertionError: Tensor-likes are not close!

Mismatched elements: 1 / 32768 (0.0%)
Greatest absolute difference: 1.52587890625e-05 at index (1, 31, 430) (up to 1e-05 allowed)
Greatest relative difference: 4.750630978378467e-06 at index (1, 31, 430) (up to 1.3e-06 allowed)
FAILED tests/torchtune/modules/peft/test_lora.py::TestLoRALinear::test_qlora_parity[True-dtype1] - AssertionError: Tensor-likes are not close!

Mismatched elements: 1 / 32768 (0.0%)
Greatest absolute difference: 1.52587890625e-05 at index (1, 31, 430) (up to 1e-05 allowed)
Greatest relative difference: 4.750630978378467e-06 at index (1, 31, 430) (up to 1.3e-06 allowed)
FAILED tests/torchtune/training/test_distributed.py::TestDistributed::test_init_from_env_no_dup - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
FAILED tests/torchtune/training/test_distributed.py::TestDistributed::test_init_from_env_dup - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
FAILED tests/torchtune/utils/test_device.py::TestDevice::test_world_size_with_cpu - torch.distributed.elastic.rendezvous.api.RendezvousConnectionError: The connection to the C10d store has failed. See inner exception for details.
= 6 failed, 627 passed, 100 skipped, 79 deselected, 11 warnings in 638.81s (0:10:38) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
