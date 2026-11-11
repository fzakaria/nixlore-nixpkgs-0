From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-prebuilt: 1.1.0 -> 1.1.1
Date: Wed, 11 Nov 2026 13:10:00 +0000
Message-ID: <586084.c6796704820@nixpkgs.nixlore.dev>
In-Reply-To: <586084@nixpkgs.nixlore.dev>
References: <586084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586084#issuecomment-6796704820
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586084`
Commit: [`1f216d748ac05937b49182eca109eaa22f3fc425`](https://github.com/NixOS/nixpkgs/commit/1f216d748ac05937b49182eca109eaa22f3fc425) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f216d748ac05937b49182eca109eaa22f3fc425..pull/586084/head))
Merge: [`e36d1d61d386961950d018b129e0d952af876d3c`](https://github.com/NixOS/nixpkgs/commit/e36d1d61d386961950d018b129e0d952af876d3c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43016680074/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pis7i5yk1c7wsvwnqlp45xnxymdf72yv-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/xi2g0q55r3c7fkmwsldsba3nja0gl997-python3.14-mlflow-3.17.1-dist \
  /nix/store/jgq8ia6qjfhc85r088w88yy5lc07n6c2-python3.14-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/hfbvzyn7bkzshl7r069125sxhc9yc1pc-python3.13-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/v3f3av2kqys8rgjxdr6jch8rm80ffqwn-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/mmvd2x80a0vqbg20qcbq53kvr90w701h-python3.14-mmengine-0.10.7-dist \
  /nix/store/qg67riza962whp3s4vcziw581k35mq70-python3.13-langchain-1.4.2 \
  /nix/store/z5l3hays1g1k9mg0j83c2ya7x1dikahd-python3.13-nemo-relay-0.11.1 \
  /nix/store/fbk940l7zddwd1n2vf8ahvr27jmabpch-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/7w6hvi8g9dvk2y0q9arwp6q6cm19i4ac-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/8jnfa2p2r5kawx0hyds69132s5xv1sz1-python3.13-langchain-classic-1.0.8 \
  /nix/store/bwfwcc9ld87xjam1xa6zh7qawwjsyc1g-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/y15h3xh0cbf8pdvjhg18hc9jnvlgq3nn-python3.13-langgraph-1.2.11 \
  /nix/store/fy62m3jn4gc4z5haf3nnbri568hmhvrz-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/yh9v03vvwk95lcllny76mz7dh5aqvdp9-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/6jk5411m0qlqcgs5krr123kgwziyjbkr-python3.13-databricks-sdk-0.140.0 \
  /nix/store/7fvisn8z6wjgz6jjiw3md262hagkp91z-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/lri4974522g8pzicipy3dg21y9jsgy97-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/dmmqz9alyy2g4m18aaw8iqxfza2kqkdp-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/a2pb6dhn31hfsna003288c9ykf26x3l6-python3.13-langchain-sail-0.2.1 \
  /nix/store/fay4qdz845ypd8m1ndhb5hzzqfl9qsq1-python3.14-langchain-xai-1.3.0 \
  /nix/store/4sncbnigyxzld06snan6nvzgwbpl7z25-python3.14-langchain-1.4.2 \
  /nix/store/4mym1ji4gxmz0zal3hwf6ng134mmp0jd-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/gnv5z3d7a9n46f777g4awisaklv3nbm0-python3.14-langgraph-prebuilt-1.1.1 \
  /nix/store/kybbqcxlwdcgkdf7hys5f6kw0l8d9phn-python3.14-langchain-sail-0.2.1 \
  /nix/store/vq4rcd0sa9673kx609r62ka7hf0daaaw-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/7489363n5py4q88hyxryy5nwy6iw6s32-python3.13-mlflow-3.17.1-dist \
  /nix/store/qr2j1hzvhl2w2dzrnkqnigxmz7lzfl81-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/8pzfcpjir6pyhby826cfgfhlqz5rf6yn-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/ngi7srbbb48a0p9sfd8qqz02kcqxkkg2-python3.13-langgraph-prebuilt-1.1.1 \
  /nix/store/q1d73hp2vn61cxy2kx5db42i6c4kznk3-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/s479nvccp68a9wpb6d9c94xp6g3ndrlv-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/6r93pnnac0q6pkv9dvmp6b22qhngllya-python3.14-mlflow-3.17.1-dist \
  /nix/store/gss0r9ad8kfkg807ck02ydgzskcnf909-python3.13-nemo-relay-0.11.1-dist \
  /nix/store/lyr56165wn09bmxx05838rpfic8h84hd-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/jk19wsf4jah4lla0jl5l91cvl06ndjqx-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/fqr55j5kphac18cxba72r137mzpz1w4d-python3.13-langgraph-1.2.11-dist \
  /nix/store/f0fm2hyy7z8ympmmixib1c0hq46bp4il-python3.14-langgraph-1.2.11-dist \
  /nix/store/b9byzvimm8wgkjn63jz381jciypsi50x-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/cb1x1y2m6g40v58bypbc5jbvw9nc66bx-python3.14-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/drfq4cq5k28wxr48djipn81hbz6qz4bf-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/k9a358hdrzf8s5zahps2wrr0jlk7ml2g-python3.13-mlflow-3.17.1 \
  /nix/store/49whzv0vsprlphlsr9yzx5h57rz5cxb7-open-webui-0.13.3-dist \
  /nix/store/q8szwyhlr2lwyqn1b2k5yl0w5qanp64m-python3.14-mlflow-3.17.1 \
  /nix/store/pc368lwsirn60ws91q7j3z1fr8q2x7cr-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/sv4wyzcab6rmv1n17j4wmyhdf50y1zlm-python3.14-langchain-openai-1.6.2 \
  /nix/store/skiw1jlqq1a7l55d1bww8d8h6ms22qhc-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/3z2y3zwmsnr32444202mlyvi4rkacpp7-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/lpjybwr2g545p5zagks1nis4avc51v96-python3.13-langchain-1.4.2-dist \
  /nix/store/dv0n6z647ijy835awcj7kccs7g3qlgdn-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/2g44kp927l7f677834c9xyfrbpiycb1r-python3.14-nemo-relay-0.11.1-dist \
  /nix/store/idn11z12f11ayphi8499mbnq525rdhgm-open-webui-0.13.3 \
  /nix/store/y2wn3q7zdks6k671hd9pwk3ckmxa0ddv-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/n342003xw3j1gjnn033f80xpa816y9fr-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/kj3dy2mj7pn6h18gapgriky6fklqgsh6-python3.13-langgraph-prebuilt-1.1.1-dist \
  /nix/store/0f7ycm13qp5r9n8f7rx5d5m3r8niqbvm-python3.13-mmengine-0.10.7-dist \
  /nix/store/ljqy810qb74v28irl2sn7jkc0xn12wz4-python3.13-langchain-xai-1.3.0 \
  /nix/store/ddbvgcyp7qm4jqkkg9vb6dj7w0l785yw-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/dhsdinw5c0mvd11hn95s3wg3qzb5rfhg-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/4q9mybcz0dam262g5f49rkjcj9vk24sj-python3.14-nemo-relay-0.11.1 \
  /nix/store/lxbvsddjqvmdgyq0717sr2karjqyz0sj-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/1r3kngn75bszdy8c91d0p2mnz6rp0480-python3.13-langchain-community-0.4.2 \
  /nix/store/x2b2dhcw4zgkxh6gr07b6aq05sfch2ga-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/pawsmyzvlpp7m1mihfqamgq8xzd5rdmq-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/2gxgavnk36rr0k81z3g31az1glkmpzj5-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/6hwda11mb2z5m6l3g1mpw726jzgd1v6y-python3.14-langgraph-1.2.11 \
  /nix/store/17sqbmflk5kcmwdhr45mifyvxniqiyyg-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/8iqxzkbg0p940l4c4nliw2czwgf9a6gb-python3.14-langchain-classic-1.0.8 \
  /nix/store/bswxrvxd9n0bm1y9mb6y2ajkdrd1y1i3-python3.14-langgraph-cli-0.4.42 \
  /nix/store/2zmadlmy7jlcnmnr87ycxxjjc6j854bv-python3.13-langgraph-cli-0.4.42-dist \
  /nix/store/6qdpjffn77n5lz90nn9swk6fji065sy1-python3.14-databricks-sdk-0.140.0 \
  /nix/store/lan6yhfds299iyzn22plvmjz9b3r4csg-python3.14-langgraph-runtime-inmem-0.37.1 \
  /nix/store/960nssackc0j00grnxg9sj5afyvxkkcj-python3.14-langgraph-prebuilt-1.1.1-dist \
  /nix/store/cs9zl81nmrgz76glzqkqkzmzmlb65dsw-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/0n82k18f4vpwirbcq1cjirwiysy6bpbi-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/5b46xsaax402xhhgyh6q04dgvvgqqkqk-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/q42afaqw2x5dfihpkp5q9vp4h1c7ag1y-python3.13-mmengine-0.10.7 \
  /nix/store/ryh66qhx3aqi5fj2mj7ccixcr06i26dk-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/861d90hn3r5fbph90v6wbm9r7dzvjkim-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/fiml32fwh7n1y06x64gkpaf264sl3l3k-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/6vk6vqfn1glliqqgzzc0sgr2j8whlpza-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/zgcdhg11l3g6c8jxdvrb43sqmx9crsfi-python3.14-langchain-community-0.4.2-dist \
  /nix/store/k6ca4hiac8pjw4z7jl9jz4wx1fdl8z99-python3.14-langchain-community-0.4.2 \
  /nix/store/464r72jry1plblpc8jjgqacxzmrnk418-python3.13-langchain-aws-1.7.8 \
  /nix/store/14cpwjyvzimgspyhhi1dw8n2a5scs0l4-python3.14-langgraph-cli-0.4.42 \
  /nix/store/w7lbqwxn7mcfcx6dils9hpsd4mx16rka-python3.13-langgraph-runtime-inmem-0.37.1 \
  /nix/store/vcnf3ih5jsqxs92x2czq5i31sbmrnx63-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/ha096wlsj1x2p74x6mp57805bn7a8k8h-python3.13-langgraph-cli-0.4.42 \
  /nix/store/xwyywi3fnnz381ibg4f30gf7vmzk3gqy-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/s9rg0zd23bl05m7kc312a7mrjzy5lrrf-python3.13-langchain-openai-1.6.2 \
  /nix/store/xfj6yi8jpa2ip6gh5fr5y0989y98l8b7-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/2ngfffq1n874a56gjg7yq8j0hvpqvbaj-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/aa0255dlk4h2i0ranv8a8dfrj5bmjz9z-python3.14-mlflow-3.17.1 \
  /nix/store/083x2w1g8byq6hnh2c09snlxllasp1bv-python3.13-langchain-community-0.4.2-dist \
  /nix/store/f0q2l76k1hfl0q7jpmc0djqvpxv5x4cv-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/gh3s0avv73mzbw48dcn7x4vfk8p97x05-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/9jh781vx1hzvjf5ccapkchqcmzcnrm2l-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/yam9p545s73vzmsi3mi9jybhp7pzgm0l-python3.14-langchain-aws-1.7.8 \
  /nix/store/aw2sphqjdim1m8canc465v761jvb4s26-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/milbw8q8liz3byvhajv2732szym1swm2-python3.14-mmengine-0.10.7 \
  /nix/store/b5f2557gq8gclpg2d02k8l2s51xvmnv2-python3.14-langchain-1.4.2-dist \
  /nix/store/0x812p2w8l8fxz3ifc8v9s1nvbdwrr5i-python3.14-langchain-deepseek-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0frhi6vfzpin2j4v5876n86mcf6bigkv-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/4mq225iz62d4pr87w8m6xsyzhkkrl9gc-python3.14-mlflow-3.17.1-dist \
  /nix/store/82r7k63dpniq3pl5al9xdr448raprr6n-python3.14-langchain-openai-1.6.2 \
  /nix/store/bl30whi55bn4nw7ln57sg9mjd01xpizd-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/y51rjdki4xsra959f05plx6i7xkl6n4b-python3.14-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/jnp6snksmx2ckx4apfxwrqn9d0n1q02s-python3.13-langchain-sail-0.2.1 \
  /nix/store/msbw919dhz81mskv0mvqj6ms330qjq17-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/p894h94c323cz8383vvxcla9spdmpm8a-python3.13-langgraph-cli-0.4.42-dist \
  /nix/store/0jbi01mxf24001dlk1jfjsdcsaw99j73-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/9p70r175p3h9hqbz16h6073ii2c9jcf0-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/r3y6kws30zvbqmac12c43ps1dw4627q7-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/i417v4v2xwdrfxra46nkjj2ghzr2bbwx-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/9gx4892lp7fcs0p44zgn3zdcv7jzk1jw-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/4g8wg814ynrj8y27a36x1jcs5zx9zkw8-python3.14-langchain-community-0.4.2-dist \
  /nix/store/wpb4vbh03kvg41vzrav1k954b440fby6-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/g4plnsifsvhl1gfccbw1njjz85xh21b3-python3.14-databricks-sdk-0.140.0 \
  /nix/store/k94pr8y9m43z3ix8gmz7qib23lbsl0z8-python3.14-langgraph-cli-0.4.42 \
  /nix/store/2bdvgzn4jhazfrdnx3j9r16fijv75fnd-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/p9qivcsbrgpd83fx94pldzvs24ydgsrx-python3.13-langchain-openai-1.6.2 \
  /nix/store/vq507i5agsdl877wj74k6bbskpy17m94-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/86ll1xwr6a7xdrdjhz4qq9ii95nww6mv-python3.14-langchain-sail-0.2.1 \
  /nix/store/fw1y75l91b72wdmqdfpx7dgwapbrigwh-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/rxiclqrzjz3117kad087z2kphn51p3hx-python3.13-mmengine-0.10.7 \
  /nix/store/m2b2glk47kp7k90vil9h1sqmgkp31f1j-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/assnl15c2vyps7kpv0pibzhwwsblswjg-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/ai54wkm98s5wiqxgacy4ahyz14zy52xl-python3.14-langchain-1.4.2-dist \
  /nix/store/4rh2nbjm57mmsd6rzvz2z6a5n22srycc-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/kh745kxalvsicw010q538rjha8z7cc88-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/570nklsll69n07cz1a3zsq8x6a0m4b2a-python3.14-mmengine-0.10.7-dist \
  /nix/store/zz1xp33v5cli4khkcmy7h59n95ghn9a5-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/9878zjhv2rrmd3wjc6yas6gbr8h4b09f-python3.14-mlflow-3.17.1 \
  /nix/store/pdjpy0bnq0csliy7ihh9ggm0bxq6isly-python3.14-mlflow-3.17.1 \
  /nix/store/qbmj1visg0hbw49yr5sk8c788k2jl2q0-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/7z7k9ffnvjvcr7yldcpm578l0ib03s0y-python3.14-langgraph-prebuilt-1.1.1-dist \
  /nix/store/0jgyc9mpmwlrv2cgpkn7lxn6iq4xjkpq-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/bykzid96yln6fzdb4cqlywrvn7achcrz-python3.14-nemo-relay-0.11.1 \
  /nix/store/7lik5bn8lgzcdzig4rl5l072qg9p23j8-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/s5mpq07x08nnabx1bhgyskph2sd6fvjg-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/nwai58805im9bjh9lswrn46w4cppw7kd-python3.13-langchain-classic-1.0.8 \
  /nix/store/fqg14jlpkv5scwmigzn7rdmmw2p3qcia-python3.13-mmengine-0.10.7-dist \
  /nix/store/vmrvl57q9pkd5q39qqm3y0r103c75izy-python3.14-nemo-relay-0.11.1-dist \
  /nix/store/zj942iiahf9bwkjwzjzhbmrj8mhrk9cm-python3.13-mlflow-3.17.1 \
  /nix/store/rln5527vsl7ljd1skfs7ygwhiibq6n08-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/2kcrdyp7llsva6xw0pd6qyr3va3hjzxn-python3.13-langchain-community-0.4.2 \
  /nix/store/h42294p98whj5br56w73iiypz6grfqz5-python3.14-mmengine-0.10.7 \
  /nix/store/iy67civv1x5g549r13hi52nqin6k2kkj-python3.13-mlflow-3.17.1-dist \
  /nix/store/98hq66faw2psk17kfyy6hx1k7ld2b6pq-python3.14-langgraph-1.2.11 \
  /nix/store/pbkdp988p6xqdwc67hic1chv732sgn0n-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/5qgc0l7h5fj0s07r63xr8hxf4y5r56c9-python3.13-langgraph-1.2.11 \
  /nix/store/d8d6grww871g1hf4xhv2mn92hg39a8sb-python3.14-langchain-xai-1.3.0 \
  /nix/store/bhk0aqzscndpqlwz63a2q5xyfj20b89a-python3.14-langgraph-cli-0.4.42 \
  /nix/store/38yb51rlkdil9h3cgk7x6fjvp75d5a0l-python3.13-langgraph-1.2.11-dist \
  /nix/store/63wd779h8a1rwnv4l0yg93hz2rvvhqly-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/di3ndc0m736m3dibzl6pix5jddvfmq6g-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/gmz8cjd6yg0vnrgqy5ac0pgq4k770mkf-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/yjjnxi2qy51r4sfbyjkfzrrhxzgg8yw2-python3.14-langgraph-runtime-inmem-0.37.1 \
  /nix/store/03jiwzhf9wrj7ycl31qmvj3v27798x4p-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/k888j6ks56wiwn6isv1c2s5a7inkv90m-open-webui-0.13.3-dist \
  /nix/store/fq9h7mf3804i7dsbdkglms96yn5qjxgl-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/dq8j36rgfacr6f7qfsg0si5sz1cvg4nh-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/b77w4an2vmcdhhyrpch24w5zpn1b4dhq-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/pgrsanqig0mqkycihhdamkdg7lwqqb6j-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/pf7q6bixy1vkbyjd1kik489py43gsxs6-python3.13-langchain-1.4.2-dist \
  /nix/store/gv81zh42jj4kqx5dz3n0sc41c9vpv6dy-python3.13-langgraph-runtime-inmem-0.37.1 \
  /nix/store/kkh4fzndblra1xxb814i6kwdrarm3yji-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/3bfmn111aq2s2sh1rc0pd5bsr59m1haf-python3.13-langchain-community-0.4.2-dist \
  /nix/store/3vx2r5ivqkczzilff3k8b305517jfdsj-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/3rv2024b0ym9qrp8jg394v8zj77xkpsr-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/i3gc4mv52kbba19l4k981a659cr54mb3-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/girjq6dlmhgasqvlrfnvbf0x1si9n7wi-python3.13-langgraph-cli-0.4.42 \
  /nix/store/aasl963apdvlmdnlr8xz4l29qx0pfkr3-python3.13-nemo-relay-0.11.1 \
  /nix/store/cgn7fs1vashxs6mfzk8w65amy99qc28x-python3.14-langchain-1.4.2 \
  /nix/store/x69fbkc2570w6p1lhigwl2hyjkd0lrz5-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/g29h7ndc3bhg0mm5fifi4fk9b0fsl2ki-open-webui-0.13.3 \
  /nix/store/hvj5fzyhq03723m205gjs3k2s9sdb3wh-python3.13-langgraph-prebuilt-1.1.1-dist \
  /nix/store/8d2y3nvzl03ddpchyi998xvxrvl4c94q-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/r9sxr0fg3lk7ksicv4g0bjisxhvsggsm-python3.13-langchain-aws-1.7.8 \
  /nix/store/5lmahsjb6nw1l6krfmsc2ln8d7nvmhim-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/4682p5aib7sv0f41mbpsm2l84i6c3b0q-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/nlb14nlcrpr7hpib35jg5cjlzwl2cnfr-python3.14-langchain-community-0.4.2 \
  /nix/store/irxhi41i3khgrf8n8mk2jhblr9vd4fmv-python3.13-langchain-1.4.2 \
  /nix/store/id3sm6mgjxl0v1303zg8d184xw8m0ihs-python3.14-langchain-classic-1.0.8 \
  /nix/store/7g7vgqw0kzrr979zxkwpb3nw3k171di2-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/iyslmqld452hqns1v0k2kv659dcf2b0g-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/cflnnjk0bzwhy8z1092rclhz1z03hrc5-python3.14-langchain-aws-1.7.8 \
  /nix/store/4l4a048yca9r9sikicnl9qxlqkbvvmip-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/r635g3aanjz7iwaar0gkmn15pqaikk2c-python3.13-databricks-sdk-0.140.0 \
  /nix/store/h4h7n8zx61q3wcb7di101x3mzrm2ynca-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/j2x9qr3mfbbjhivjcb37dw4w4g8pmf4a-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/8i4k2r8avg9zq2sncjhn8lycpz9gp2zs-python3.13-langchain-xai-1.3.0 \
  /nix/store/bfmhjcm6jyaalzl6w5paq725d60iz4ih-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/ai1v07gwmigmwrnagcj1ijpd3bnvla9h-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/mklv1yi9fyk30znvpadkg9rg15v2nzx8-python3.14-langgraph-prebuilt-1.1.1 \
  /nix/store/if49bf586npyz0wcy1gbc6x0krlhfmq5-python3.13-langgraph-prebuilt-1.1.1 \
  /nix/store/l899zsc51xjnaq13v12z8lwx5cmq3x0d-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/fczgvbch85fybwri0kn42l7c3am0y883-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/54y19x4lv9ik8jsaq5b05c50v99pz187-python3.13-nemo-relay-0.11.1-dist \
  /nix/store/bcjvb1mjlkc35r66r00dr6wr7k87ga79-python3.14-mlflow-3.17.1-dist \
  /nix/store/q9zmpp9igj8wkg4w9bi22cv700p7f2iq-python3.14-langgraph-1.2.11-dist \
  /nix/store/g5briliafanpkz4qnjkgaafj3r8ymwdi-python3.13-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/xfn6wavq9zd7hdnwfg5z15668d6wv5xf-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/lylflh9074yhsp0daw59iw40l2p8rplm-python3.14-langgraph-checkpoint-mongodb-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0rhgmgv29zj5xyjqiqy7i7ybb8vfpqy-python3.14-langchain-1.4.2 \
  /nix/store/g4ii7h041ndy2w9ii7l0p8q59ryk84b2-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/dyi02zhp9qpm7vwb089zc9qb3lymv958-python3.14-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/zdqkgikz448grqd0i4q90kdy5nr26jsl-python3.14-langgraph-1.2.11 \
  /nix/store/snqyf2sc2q9b8mrkh8nlz8sy1382hkgn-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/i37j2gijkh9krx8v6isvhax50sk188nn-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/d6pwkwlpvy5k8p4nzxr5hcbp53m8mw7x-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/v8yskmlj77vkj0qk3fpj5a6sgzckivkb-python3.14-langchain-community-0.4.2-dist \
  /nix/store/gah44pk7xzc8idysf0s16z34y4p2c29f-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/1r1pln0s9l8k5mdykww9wpnyy02fr7d6-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/6zzkvvldh3yg5lv0nngn0m01v5w0a0zn-python3.14-mmengine-0.10.7-dist \
  /nix/store/9xibdd9q0ri069f2yk5b0bfk16n9ww7b-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/4fx9d6shww9j2c9zj7cq0lm2x37dxqzi-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/zcs50rzg4fg94d6cvmqrqn164m1lxngm-python3.13-mmengine-0.10.7-dist \
  /nix/store/kg54rvf1zgjn76sb0i1zvpsypvcqzcc0-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/5fhn8ianfnhc75p057whbga0hkyhjqj6-python3.13-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/qncm63jc0hg736s4zdqx3pvfr00l0xc4-python3.13-mmengine-0.10.7 \
  /nix/store/5a0y80qiqc9c8xi3d4l8ks8b2lwvdvqb-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/p6bh0c2fx1c03xsc5g7apqlz22h30kv5-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/6dhg7x9k7y6pfsc1ihk3ipmrn7yxg0q4-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/3wb2z9ypyz3vm3amxl0zmpwdzagbi2qj-python3.14-langgraph-runtime-inmem-0.37.1 \
  /nix/store/32bz73wm0iazhk7a40r51y1pm9f9ly5k-python3.14-langgraph-cli-0.4.42 \
  /nix/store/l0c43iwq6jyd2905zbm26mi9209wpk49-python3.14-langchain-community-0.4.2 \
  /nix/store/9wrj2kpvbzwkap8vf9z74rxgyhy2d91m-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/gfk87xr9ji8arb1bvbvx6j949zrwrs73-python3.13-langgraph-cli-0.4.42 \
  /nix/store/cvxyyw8gv4nka6cic8bqpjxww2h8jplm-python3.14-langgraph-cli-0.4.42 \
  /nix/store/2i3j6mcakba0psdwspn4cfwfkb9xzx6m-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/7dk0dy5rq4ianw3c22fc9i4zn5d3xviw-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/qixxcflzaz2wsh3kic8yb5n2prj59rss-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/gh4j2xml3gh2dj9lnzycw7q2dwh4mik2-python3.13-mlflow-3.17.1-dist \
  /nix/store/hyp8bal8n30zj9dwsn3wji5jzikcnm40-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/kxsayqagd22fgj8fngji36m67mccmfj7-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/6d4qscwnq05gn5xxf599wwpvlzscksf0-python3.14-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/di1mr44z7j0kdn37q1qj9zyydbsyhgcf-python3.14-databricks-sdk-0.140.0 \
  /nix/store/nix1cgycks3nq1mg6bnri9n5g382qmwi-python3.14-mlflow-3.17.1-dist \
  /nix/store/zbsni2jcssrmcz4c7hgicac55kjk0f4g-python3.14-langchain-sail-0.2.1 \
  /nix/store/v5p42j8va7k7r6hfx30rx26p3h5hb8g9-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/i37awzixhxnp86skkvscqqz4wr0q3ckn-python3.14-mlflow-3.17.1 \
  /nix/store/i90vzws6diz3aqgj7m1irp0j38smyih9-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/6gk694linwln0mfs37jx2a6y1rfa3bp6-python3.13-langchain-sail-0.2.1 \
  /nix/store/x3bzk222gs7qyc7nn1rrb5gm3lvbvqb4-python3.14-nemo-relay-0.11.1 \
  /nix/store/0g7xqjdhg72f0rlzs8h0j72app02xdf8-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/k14acnj4idx0wx4hv65wfjpaz8y6654k-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/ipc1ks4m63ks8cp91sp2cbhwvig853kw-python3.13-langgraph-cli-0.4.42-dist \
  /nix/store/3pq9kd65zqy4xhvlhmyhlfybr0s7jmgc-python3.13-databricks-sdk-0.140.0 \
  /nix/store/yfy1f1ww50w71klh7gv459y6rvh56cx3-python3.13-langgraph-runtime-inmem-0.37.1 \
  /nix/store/szkrsp6g6xcxvia0piyyz2gb4hn092dc-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/d8fa09h9gkizvhgk4wkjifr8l4w2ww59-python3.14-langchain-xai-1.3.0 \
  /nix/store/x5q4ci7hak3jpl8p744glk854xi4lis8-python3.13-mlflow-3.17.1 \
  /nix/store/kwv96cc5y08akiqj0kbk5x92qzmma502-python3.13-langchain-xai-1.3.0 \
  /nix/store/cknfk22zid30ijsa4r513gyc9gfq66az-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/vknkaqnd7w2dgpmb42xphk588ylzsyz9-python3.13-langgraph-1.2.11 \
  /nix/store/v5ms1xz46ak76bgrnfnnlxzrd03a1dp5-python3.13-langchain-community-0.4.2-dist \
  /nix/store/lr6c2pvf8m7vcfldb1wipdrgjcxqcrca-python3.13-langchain-1.4.2 \
  /nix/store/qqczqsmf2anfbs4y4i188jx59cxcb0q6-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/jdaz3czpk8r4s6rmc5z45y5w9ciansmq-python3.13-nemo-relay-0.11.1-dist \
  /nix/store/gh68xni3w6h7pw4hvy6l0pwirxv8hcnb-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/nzg4x9ag11178z7pqiav79vd5l928xmz-python3.13-langchain-community-0.4.2 \
  /nix/store/z4fzcvl9i903alb29lmkw36l2hlzwywv-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/bx9q9yh8ga69bi1akmrinl634p9njyzw-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/g5bg8dl7hgbjxaz2frf42fz9x16dwb17-python3.13-langchain-openai-1.6.2 \
  /nix/store/sqfbd8gaygmbzda6bjh0x10i52r12pp5-python3.13-langchain-classic-1.0.8 \
  /nix/store/wcrr9zprj6vgay1vmg38shnlsvfn31j0-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/hxmhvd8y39yyck18aqlrlh7rcz1glcs5-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/ckryxkfjfjs9p4kjkwn0qpkxfdcciwc8-python3.14-langgraph-prebuilt-1.1.1 \
  /nix/store/ygbwqlbrx8jm8z4bq3735v4kgmr1y181-python3.14-mlflow-3.17.1-dist \
  /nix/store/gxm0h41p3kpcqqb4yhc5z90n46lnh357-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/1il1rk009k3zf9mhdzdrvhllzvv3jssp-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/lyj20qg45mk71wfa4nqgx4i7ha6qzccw-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/k8r1hk13fximrsc7pj32whwa89w2fmvw-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/2pyajyxj9c7001ia77g79rjgcxpmagl2-python3.13-langgraph-prebuilt-1.1.1-dist \
  /nix/store/i3qg02ylfnkpshjcmj8cx6h873q7lhis-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/5a5x0sgn7rnkxqs4ciskm3rqif7kjrdd-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/5h8g8q8p7iks5d61hpbypx8z2agy8v27-python3.14-langchain-aws-1.7.8 \
  /nix/store/j90x4rsjzrvphn4ww1iqn8lr5q0mfbpl-python3.13-langchain-aws-1.7.8 \
  /nix/store/n1bnw66s98a7cij78212xxjhqd6dv6zv-python3.14-mmengine-0.10.7 \
  /nix/store/035yzz2s94p6pg7lk7agpxl808zx9ykw-python3.13-langgraph-prebuilt-1.1.1 \
  /nix/store/8q9zr3pbdy123cfmrwfzs1jb3npmg9n8-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/3gkqqmqbxrh1bdqz20f917vd22grc0in-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/k7bszb64aikp06v4zivi7ama3zb1mscs-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/9sralynynmlmgbm4vjfm4b7blddrdxqa-python3.14-mlflow-3.17.1 \
  /nix/store/766n1f95xjd7za5qsqjaynjwdj5k7zsp-python3.14-nemo-relay-0.11.1-dist \
  /nix/store/244jvvkl42lp10xdgzmlvbfsmlm8wg8y-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/mz0qipnhwim6z06wy2qwgmmbky4s6zlj-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/2cgr7qmv0lcayfyscys95rn1smm1w0iw-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/pyj5rwmg4jl4wybinhswhgidc3y8mwvc-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/0i9lkl6ckc1ml7yrx26hkzz389bpmj9h-open-webui-0.13.3 \
  /nix/store/z982mnw9q5rqvzzwm3baijiw98bnyg58-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/6zmwwa9p2bxbbn9dxhzbanv1smzfh73i-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/bah39rkd1xg7vm1x2yrkrfd817ly7sna-open-webui-0.13.3-dist \
  /nix/store/lcgxvi56ca5mzwp85593i164pg75s9vg-python3.14-langchain-openai-1.6.2 \
  /nix/store/qsnnr2lgg1b53diagjf995gg788d42wh-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/y4slmssw46wkd73srwsckmmar03cqpr5-python3.13-langchain-1.4.2-dist \
  /nix/store/jhh81l1xlr0dzzjgj4zkkw6zg91s05z7-python3.13-nemo-relay-0.11.1 \
  /nix/store/mq0ff56884w5134zvc75m6r3pb2s06ar-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/cblsngnf59b49pn8ffl3s3nj6rf5h248-python3.14-langgraph-1.2.11-dist \
  /nix/store/zfi9cqhfh14cgq4j0b35qhlcyrj2yzpg-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/csi7iqq8lggjxs2qlnwk1l58i4rk45wc-python3.14-langgraph-prebuilt-1.1.1-dist \
  /nix/store/6i9pi70qzdknvk02ss7827748bxmbh7z-python3.13-langgraph-1.2.11-dist \
  /nix/store/yr9frc3212ifrj84y9yfi7w7wrqqyv60-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/cd0kzxdfkhdivwcirk1azgmq37xjnrq4-python3.14-langchain-classic-1.0.8 \
  /nix/store/b95lwyxhvmlp724l5wd7ncq3x776lkvq-python3.14-langchain-1.4.2-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.daft
- python314Packages.daft
- python314Packages.mmcv

  :white_check_mark: 51 packages built:

- langgraph-cli
- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmengine
- python313Packages.nemo-relay
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmengine
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
- open-webui

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.daft
- python314Packages.mmcv
- python314Packages.daft

  :white_check_mark: 51 packages built:

- langgraph-cli
- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmengine
- python313Packages.nemo-relay
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmengine
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
- open-webui

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.daft
- python313Packages.mmcv
- python314Packages.daft
- python314Packages.mmcv

  :white_check_mark: 51 packages built:

- langgraph-cli
- mlflow-server
- open-webui
- python313Packages.databricks-sdk
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmengine
- python313Packages.nemo-relay
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmengine
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
