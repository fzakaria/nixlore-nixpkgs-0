From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-checkpoint: 4.2.0 -> 4.3.0
Date: Sun, 25 Oct 2026 05:29:38 +0000
Message-ID: <576726.c6393929187@nixpkgs.nixlore.dev>
In-Reply-To: <576726@nixpkgs.nixlore.dev>
References: <576726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576726#issuecomment-6393929187
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576726`
Commit: [`53cb1febbf129d5d36d4d41f7fd964cab5e43a4f`](https://github.com/NixOS/nixpkgs/commit/53cb1febbf129d5d36d4d41f7fd964cab5e43a4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53cb1febbf129d5d36d4d41f7fd964cab5e43a4f..pull/576726/head))
Merge: [`399bdabe5d0baa54bb2e41055d0564638fa49b25`](https://github.com/NixOS/nixpkgs/commit/399bdabe5d0baa54bb2e41055d0564638fa49b25)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155166846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s6q3dh7yhdvwzwbzmjn3hdr4zidrwr30-python3.13-langgraph-prebuilt-1.1.0-dist \
  /nix/store/xgbkwzj9hxxqvxjylhw31h3cv13s0m7d-python3.13-langgraph-1.2.11-dist \
  /nix/store/a61ava6sfaigvh0jg98mcfq7h2cm7bnp-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/x3mz7dq6idqrsnynxl3wqr1r6zzl6wcm-python3.14-langgraph-checkpoint-4.3.0-dist \
  /nix/store/sn0fy5qlcs6i021sdjf11jfaiwj3giff-python3.14-langgraph-runtime-inmem-0.36.0 \
  /nix/store/p6cgfh23b64r4jan0hxp8swi2f7lic33-python3.14-daft-0.7.26-dist \
  /nix/store/cqzrxg5vln2lf2pqpjk5ijghlprm7iw0-python3.14-langgraph-checkpoint-postgres-3.1.2-dist \
  /nix/store/a20ymdmd354rgjbn5szwx0j2lchvdyyd-python3.13-langgraph-1.2.11 \
  /nix/store/pw3xcqc0jmfavsw8vdg20mqxmgykr4iy-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/074lqn6pnr0m5f9h4sdsb5b3cy2a7pdq-python3.13-daft-0.7.26-dist \
  /nix/store/fp2vnkn5d7fha9r118baip6r77193w3g-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/xks5vjhdm38h7qbanid38xln2iizl25y-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/iprn2yjravg20ndaa4idxkl35309983l-python3.14-langgraph-checkpoint-postgres-3.1.2 \
  /nix/store/8gvb4kqyffhdb1h4awd5b723k8hl07xm-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/50akzw2ah0giravyw50isr85rpqdqxds-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/8siixng5zfn4fkwzxi4rf6l0b2jns3pw-python3.14-mlflow-3.17.1-dist \
  /nix/store/kp62h43vdlc1apbzs6pq02xfv3vh7jh1-python3.14-mmengine-0.10.7-dist \
  /nix/store/72yviksml9hrkrgapbfq2d56i84pn8ri-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/cw95zv2mfjb1z7w7igqizpy4zyqfx190-python3.13-mmengine-0.10.7-dist \
  /nix/store/62fhdinxirqm5kxz6arnfc4b96nxbhh4-python3.14-langgraph-cli-0.4.35 \
  /nix/store/05p491iw7frhy5y1rqj136f2avdcb9nd-python3.13-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/9xqbfh4gl6fh6sqp0dkxs88pncmc71ga-python3.13-langgraph-prebuilt-1.1.0 \
  /nix/store/s6cl059zmv06zwxzymysk732vz9n32xm-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/7lhsg76hf5yqnhdghy1b1rmkm2ik2n7g-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/r1qms2xla4s4q8fawadmnkvbi51m4q6h-python3.13-langchain-openai-1.6.2 \
  /nix/store/h9k0daa06lyvkxzp959awwixbm51iwy3-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/f02rv868lz550cz45z1mvxr9g7r6m73p-python3.13-langgraph-checkpoint-sqlite-3.1.1-dist \
  /nix/store/v8gm5dkrzh6lndsqhj3gzb7yd0p32cyp-python3.13-nemo-relay-0.7.3 \
  /nix/store/gx3g3q2llc9m46lli2bm1palqm4hmsla-python3.13-mlflow-3.17.1 \
  /nix/store/j9dwf5mxas41bk91fdkrsg1wwh6xf1id-python3.13-langchain-sail-0.2.1 \
  /nix/store/21s1m020szak4qf6kjgf3mwylgham04c-python3.14-mlflow-3.17.1-dist \
  /nix/store/2yx920hfdcfs8m7km31pbb9s521rf4ff-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/v2pih8h6a7i5lsr4iznwr4xvjrf5phc0-python3.13-langgraph-checkpoint-4.3.0 \
  /nix/store/x7kadjxcb14qvc755x6k44gns4jfj0qn-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/43hkxi39z7ggs0p9m8azf6jjpa9zk3xw-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/6iji7yvbk89yrv88by7vm77fr87119f1-python3.14-langchain-1.4.2-dist \
  /nix/store/gixg8qmww6zyz9xb5fkivplisj092gh8-python3.14-nemo-relay-0.7.3-dist \
  /nix/store/cwnr6a2qfr42zavzzb0pn69cwalli2i8-python3.14-langchain-community-0.4.2 \
  /nix/store/c62g0gxhy8ph4103rki9im529947jsqq-python3.14-nemo-relay-0.7.3 \
  /nix/store/aj8yd4m9pk0ig469ii9qk3wyarrdm1nr-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/m7vp9367s9nc15ahg1vdl6sxqqb0vg0q-python3.14-langchain-xai-1.3.0 \
  /nix/store/gal474kfb8mb2dn602yr4qz6rc6ifyab-python3.13-langchain-1.4.2 \
  /nix/store/9rvp3y68jv7p6vssg8bnsz9f307k4i7w-python3.14-langchain-openai-1.6.2 \
  /nix/store/3vidh5sxrabpmi5cpfz4fdsamnig6pg0-python3.13-langchain-1.4.2-dist \
  /nix/store/5mj7zs1c5ssrp39hs227fnph8d3kf1rp-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/p2sihy5ixvb90zsgrrhjiljnnz7jx2dc-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/bw7faavdsdv3bcznndilpkf5igkdkf0g-python3.13-langgraph-checkpoint-sqlite-3.1.1 \
  /nix/store/qd7ndcpqnkyjca44c0g7933rrzfp8b35-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/bbrwcsi8qw6wz2aclaghj3k30vyc25nk-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/95fhq4wa3n3vq4xpj15n4ysylsvbv8kk-python3.14-langgraph-1.2.11 \
  /nix/store/aw7kl0fh71cfpblj02zkhppmc0ssmgd1-python3.14-langgraph-prebuilt-1.1.0 \
  /nix/store/2rhfzgk31r3slxwqjra8652j4wr314df-python3.14-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/lb1x9lrr1zw260a936n599h3pdvc9ar7-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/j580w71035320kq2xyfswfyh26cx9b15-python3.13-langgraph-cli-0.4.35-dist \
  /nix/store/69d71wp4rl8vjlss5wjjvda8zvq759in-python3.13-langgraph-cli-0.4.35 \
  /nix/store/bhmr0gqzw8rr3362qhjz225di4l4w6bh-python3.14-mlflow-3.17.1 \
  /nix/store/9bz052yzd66pvf4ws0kry0cdi4rq0zbn-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/r0kqfyw515192scsq670psf0891lic1d-python3.13-langgraph-checkpoint-4.3.0-dist \
  /nix/store/hp3i3sn7sgxpi5r5m35k6kdvl5yx96hv-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/80a6y8vnj4znm1h3rdqf7rgi2rwi9fd7-python3.14-langgraph-cli-0.4.35 \
  /nix/store/kyrgq786f72f8ycdgq82c8gz0w06dqv9-python3.13-langgraph-checkpoint-postgres-3.1.2-dist \
  /nix/store/gzx24vsgv0cxyd9nxpn7yrww744p6wk4-python3.14-daft-0.7.26 \
  /nix/store/vxc2s6zccviyn5p1bhxsk7cdd70cz0nv-python3.13-langchain-community-0.4.2 \
  /nix/store/w45ww366zc1yjcxzj90z06grgplvb9nx-python3.14-langgraph-checkpoint-4.3.0 \
  /nix/store/b3wcgjb1wgqnzchs6bvwj27b9xc0mjd8-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/l8g6xxn5indmv2f4xdxdvs92qvb7hsdg-python3.13-langchain-aws-1.7.8 \
  /nix/store/347v9g8mxsw5xfxdhn08ih5nwnapnlya-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/yicxc5m6s7bhdjqpd4r56i59fjc5khdj-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/mlxis7aqqf0y00l5xkrpcggjxdp3zb1b-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/q6bw73y5lib5qdcfxkg0023qz3nwcry2-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/70mzldzcwahygs69y0ih40xl0fkdfn75-python3.14-langgraph-1.2.11-dist \
  /nix/store/va5nczp04rvjv85zks9z73jv3kj2sqyn-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/avryx5pr5ca3j9k9h2nhx8p9c3jij680-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/0w8nvdbiv7rra8pm61r045yxfwbqh9l3-python3.14-langgraph-checkpoint-sqlite-3.1.1-dist \
  /nix/store/jxgmam6qs8jd2z4smp83p2qxrhyysxs1-python3.13-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/gjjpzn2igp00jl3h19x83z20n68qqma7-python3.13-nemo-relay-0.7.3-dist \
  /nix/store/3qyxpqwiqsrf0kl526w0m5415fl9lcvd-python3.13-mmengine-0.10.7 \
  /nix/store/pbpnzy2b824zsqy3z425q5xdski86mql-python3.13-langchain-community-0.4.2-dist \
  /nix/store/n5amkxkjlgzaccbswr22n1wrm5mwk217-python3.13-daft-0.7.26 \
  /nix/store/0nbda8ph378c50zg9alkn7wvvzhij3x1-python3.13-langchain-xai-1.3.0 \
  /nix/store/gd7hcyhg2fgwdjxaqhkvixbrgcmj3x4r-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/wm37qsib1bvpygjnzzs0gn9pk6kqwdhm-python3.13-databricks-sdk-0.140.0 \
  /nix/store/s9drdbdl2370s71f98z1gakjxn4xx0fp-python3.14-langchain-classic-1.0.8 \
  /nix/store/864r2g3m4r8yd8famynd70ckb4ll9bwj-python3.13-mlflow-3.17.1-dist \
  /nix/store/aavx4wswahr946rr3670dyl559xjkm5c-python3.13-langgraph-runtime-inmem-0.36.0 \
  /nix/store/5dzdv19a19npm1i7rgjvbp6aixcf5sg3-python3.14-langchain-community-0.4.2-dist \
  /nix/store/lcmn067mk3yb16ndh39r7xkg1lsz4faq-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/rrzrvzckx8gi874pv024v15ggipx265s-python3.14-langgraph-checkpoint-sqlite-3.1.1 \
  /nix/store/1d668p34r73jjbbsbcd2y61qpcfh9x94-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/qplgbhdm4d7w9cijzr3v7xcbg8xfv3xq-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/bls0d9ak059zdi90nraqm7mah9zli62q-python3.14-mmengine-0.10.7 \
  /nix/store/3i3ixk53cypnbxpq7f61pyfh2jmjb2v6-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/6ph29dl291jycr9i0m519bywlw1x91qv-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/72vn2c8ajv0g2vahnikdds2b68ljfg3a-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/11gawcinjr80wqj7d46i59043mdmy7n0-python3.14-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/ipr52as0s66cqvqppl5wnljm7m8k0k9z-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/34v4n62xsyghckplicdmkh02hrzigm5a-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/1y6lk8jkdl3a45bb3zvysjv5khvqlaf8-python3.14-langgraph-prebuilt-1.1.0-dist \
  /nix/store/j8f61x8k7ck0rzzfwfk4i0wmdhci22b1-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/qg6f4ykxpggw3fq89ar68nr108y0a2d5-python3.13-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/qv499q4jjpi478agdjj2dfi3pmqbhmdm-python3.14-langchain-sail-0.2.1 \
  /nix/store/dhyic0c313zklslvbr70djsigw6zw257-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/q4zafdkxdg7230r6za217dd5gmk3sigb-python3.14-mlflow-3.17.1 \
  /nix/store/5n9p99j7f4gzc1nqbl37mickwb1mlgm8-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/yvdafc1iz2gryc5xxmnbvjm4hvr6pl09-python3.13-langchain-classic-1.0.8 \
  /nix/store/mi45ys4jiz0j2yfg3qcwz32fwj586ndk-python3.14-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/xszhjb2jg6n69pd57bmrxjaziyrmdpc9-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/b4bwmzn9s6cw5flr8bv72jns0rpcds28-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/l1lg4s14rzkcpkwa2vkgcmmhm08l6wiq-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/3bs4nmg67rbw9s08xyrr95q2p1zw7mi9-python3.13-langgraph-checkpoint-postgres-3.1.2 \
  /nix/store/4y4xfd6hxvls3wvh57cmlnw8cg1hpz0s-python3.14-langchain-1.4.2 \
  /nix/store/qn0prv50ms6z4am9bwl4n5w6hgvfc35x-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/cfbq0b8v2z88fwymfp47bcbp1dcs9bpv-python3.14-databricks-sdk-0.140.0 \
  /nix/store/k2s6z9gdbjzb8ni7n85bj7hf0bnvmf0r-python3.14-langchain-aws-1.7.8 \
  /nix/store/a0rbsn3c30n5ksicyzi7h8n9g8xxmnyi-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/j1iwmxlx7rq2q3zf6rv0fcvbf0qqc4ka-python3.14-mlflow-skinny-3.17.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71kslbfvr8l67jwjzm371smz8bwcpmv3-python3.14-langgraph-checkpoint-postgres-3.1.2-dist \
  /nix/store/qnmwdvrwgz2gkxawr5kpp6prv1mqry5i-python3.14-langchain-xai-1.3.0 \
  /nix/store/1qdpf564n8as048f5ffh0ss3wbws8qn8-python3.13-nemo-relay-0.7.3 \
  /nix/store/90w6szcpmafykz15fzqh08435qdrvxz6-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/vli0ihkq6667nhhpk8qhfv5q687wfy5r-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/s9m1cs7pfb5abwvf5r48frj0ph16wpif-python3.13-langgraph-checkpoint-sqlite-3.1.1 \
  /nix/store/ym7xnq9ms7n7pp37zci4sc4p7pwwixfd-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/v47pga90gab7n2x6851wbrmr61wyz4ys-python3.14-mlflow-3.17.1-dist \
  /nix/store/hcg96n77n954p6jqkz4jlm42sdz555lp-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/n9w6nr3acvhgaqfxvly82rjaap90zq0g-python3.14-langgraph-checkpoint-4.3.0 \
  /nix/store/vcs2z5ciwr2r996lqdqvghwnxrwayik1-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/ms1m1pw1r9w7h6i64pa7xk4qv79dlrwb-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/06906k232sa7ppdjlfp5mv9lck3vhpyf-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/w8dkq2qg5i4y3armlkp8cw7px64b7b7k-python3.14-langgraph-prebuilt-1.1.0 \
  /nix/store/i6yasajskc9mbz5qx87705w5r571r3rh-python3.14-daft-0.7.26 \
  /nix/store/fpmgbnj62jj56w6pmx9kgx9cdjra4qd5-python3.13-langgraph-prebuilt-1.1.0-dist \
  /nix/store/8i0cqf1bqvhnycb3085m72cv242g0fp0-python3.13-langchain-community-0.4.2-dist \
  /nix/store/hc1g5yd6z4rngdcffg1zn4mx8arwngjg-python3.13-langgraph-cli-0.4.35-dist \
  /nix/store/50g9c1fv9d71jblb7vdn4lwc2yyhhycp-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/dsbd1nl8bz46hh6g2c1kmvn05h43mvv5-python3.13-langchain-classic-1.0.8 \
  /nix/store/jc5dq4a5gmn59bwgk5am1hmjxwl9wg26-python3.14-langchain-1.4.2-dist \
  /nix/store/l05n7wwpypfh1cvq6j2v2j1chpnhsqbs-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/3djcb7yamjx33wpzbyrzjp1g0m7761sn-python3.14-langchain-sail-0.2.1 \
  /nix/store/k1gfi8lwwhqc0i7g2nbhwh9b56xpcgxy-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/1z1hhs1n68ypdwsqsbbkv1bdgxd54lg9-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/rmf4xdlml9zzqb08mbx1qw5fvnpc3391-python3.13-mlflow-3.17.1-dist \
  /nix/store/y0xa58k32cxic15f2igy1isrscd4pag8-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/hwgafjqj7wzgb5ql152szc3120vpqfjg-python3.13-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/6r91x74vpqjgp4ln9pbq0xsyqp80y3qx-python3.14-langchain-openai-1.6.2 \
  /nix/store/4z943p23wn2qpbzlgqsp2w8ixyplfx2a-python3.13-langchain-sail-0.2.1 \
  /nix/store/4dl2ghyjfzv2jbwr0cl34nnbjkf45sj1-python3.14-databricks-sdk-0.140.0 \
  /nix/store/dx2jl9lh1bd0g1npcasa3xlvrqp2p6r8-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/877inwks1jr25xmqzpqzmimw2qm5001x-python3.13-langchain-1.4.2 \
  /nix/store/41clw860wnc0zw7vpvapcavxk2fxrprp-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/34vmf1h04vzhpss93nq14kml0gs8ppik-python3.13-daft-0.7.26 \
  /nix/store/wqyxbdykwfglqcp10wl031fbhd1jxr7q-python3.13-databricks-sdk-0.140.0 \
  /nix/store/fh7bp8naqg1b05nk83x8zcyk2081z2kk-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/mibzmki77qwz8l75lihzanx7id9gqfmy-python3.14-langchain-aws-1.7.8 \
  /nix/store/dnj109byf0rn2ddkzvddvarcqy8pc385-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/rlwzsn41a204kpm45a0gqfmdddj0zvlm-python3.14-langchain-classic-1.0.8 \
  /nix/store/cl5f1xv6d2bpzrnw3zw2fcbdvscpalq6-python3.13-mmengine-0.10.7 \
  /nix/store/x6j9ji8dng43gd7vbx40dbjh7m3vq00s-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/lp37jdvlkf709sxcb39iwn6ba9j71njb-python3.13-langgraph-1.2.11-dist \
  /nix/store/lid47qfwkxa6mwbb8qryyvvssc1lzw0c-python3.13-langgraph-1.2.11 \
  /nix/store/fbmc0vksa73v761k7x7vav6ffj9d3a6d-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/wfjccalkhla30p3avd5fzjcm9wx0nkxf-python3.14-mmengine-0.10.7 \
  /nix/store/lk1sah66zg87ig4k6g7rszfwj5jxzhh8-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/fxdr5wwibwd470z0hpynzfdqfyn0j4mh-python3.13-langgraph-checkpoint-4.3.0-dist \
  /nix/store/dcc4wmf1j3v0hc1r25p97kw9w1djwikq-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/id3pf6579n243cfzbmyr0mnsk2g9a5sv-python3.13-langchain-aws-1.7.8 \
  /nix/store/whq0abra5waiy529fb6z4mpk93cjjds9-python3.13-langgraph-prebuilt-1.1.0 \
  /nix/store/981azyyll6af1drck75h75xvv8a9x2h3-python3.14-nemo-relay-0.7.3-dist \
  /nix/store/c5w06vh3pnb17pb313q5k86d05cvgbx8-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/vgc8xbdd8nm0qifa1n4a22bc4f6075av-python3.14-langgraph-1.2.11-dist \
  /nix/store/l6ki35cb3ahlp0vjhf82ysbn1d15f5z7-python3.13-langgraph-checkpoint-sqlite-3.1.1-dist \
  /nix/store/121ir4b1nwgz8arcviixfbkidd1j2fi8-python3.13-langchain-community-0.4.2 \
  /nix/store/rllxnqlq56i7inh4fqf4gmaplslh98c1-python3.14-langgraph-prebuilt-1.1.0-dist \
  /nix/store/x2sp9x690s4n73bhz1sgrq6a9860z8g6-python3.13-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/9xmsd82fzyyi6kd0a1pw3jfjds6rl29x-python3.14-langgraph-checkpoint-postgres-3.1.2 \
  /nix/store/kyw447clj27amckpca0vfiwn5achk7ha-python3.13-langchain-xai-1.3.0 \
  /nix/store/slrjs8zk1879qhm7ksdljb5x4ffka2ll-python3.14-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/gl7v9yznbgvdafn9jf8hxmlj9mwszsxv-python3.13-daft-0.7.26-dist \
  /nix/store/fark97f4c9p7bwmqszg9qlgf4pvlqd6h-python3.14-mlflow-3.17.1 \
  /nix/store/v9d440rdvl8diy18iwxpvzq0f6n7c41z-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/2r039avch6dcrxpnsszr9ld249il3bj5-python3.14-langgraph-cli-0.4.35 \
  /nix/store/rswnr8i3nkc349yam3zrwjw0pagas4cp-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/xprxx70i8050w2mfmxdpchiaabhnikkq-python3.13-langgraph-checkpoint-postgres-3.1.2 \
  /nix/store/xxyrb3hp346xwxaf05rf99ilps9rsi4q-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/6l40g4sj8p6v4pa3yn3wgsgi36bslgj9-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/jjngih8dfwpla6n1qz1a2hpy9yn4vlgk-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/lf6cw7a67v01zss06zfiw5qvjkxhf5fa-python3.14-langgraph-checkpoint-sqlite-3.1.1-dist \
  /nix/store/aa3ykfgg7n2gsk4gb3zzk21by25smncd-python3.13-mlflow-3.17.1 \
  /nix/store/26ixy14aw6hgvq8n72ixnm51y8ahqvhz-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/jv22j7ww81sc688rk45xvz2asq8zhjph-python3.14-langgraph-checkpoint-sqlite-3.1.1 \
  /nix/store/ybcbq7ay09c88iyddf6160hyivkpfc5w-python3.14-mmengine-0.10.7-dist \
  /nix/store/vqbzsl3hwvzld8xsnq6xv4bdf0184b08-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/s1nwc5x5srjbblc0hx6kk3jsnffdg1d0-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/dx7fa5q1jd6dcfng5a9622b5xrkslal4-python3.14-daft-0.7.26-dist \
  /nix/store/sdaf70anbv44r22pffdl3p2g8224wn3z-python3.14-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/3ksxdcnx12anlga4538alpj0ixa24jr2-python3.14-mlflow-3.17.1 \
  /nix/store/y60l4lf131wg8fkq2n3qbi0rh8i45z9n-python3.14-mlflow-3.17.1-dist \
  /nix/store/hv58bdd041cc5al0xb190gz63rmsak1c-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/yyg0lyap9y1llixxd9lknwqg436wjy6l-python3.13-nemo-relay-0.7.3-dist \
  /nix/store/jyrfs69wvdxb0icsn3sh9r43r23f7hs1-python3.14-langgraph-1.2.11 \
  /nix/store/llv44awdm8p8ikyynnfqisjsfzfaackp-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/rqcb2czrrxvbhy0m9gi5gaba5p2ibr0s-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/cpjr00mm2977w1a9vxnxz84zx9i1wvmf-python3.13-langgraph-cli-0.4.35 \
  /nix/store/qc727y0m6pvwnj6s9avm4lvbjslvkj9b-python3.14-langchain-community-0.4.2-dist \
  /nix/store/ygq86sasbdgw65ilkndz7wy2k0mqnmiy-python3.14-langgraph-runtime-inmem-0.36.0 \
  /nix/store/7d7y40w3qjx6hfcgwhnd3z0gnp9qlssy-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/m4qdmjr5l8hjw60y27lyv29va1jdlkgn-python3.14-langchain-1.4.2 \
  /nix/store/05p7dm8vvijw1gc1519asa6rliyz1lvj-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/6sa1msnfz8wx4rk2picjl0hhkzcxrj2x-python3.13-langgraph-checkpoint-postgres-3.1.2-dist \
  /nix/store/xd3y6npviqbscxvz792paliwjh2cgp87-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/vd7s86kab3n74jr2ass4sf5fvvvwn8r5-python3.13-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/gn9akikg6hbdpnhvlpyr00frycyq9lnp-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/2xj098j2bi689c0q1qndzbn09kk4j2sm-python3.13-mmengine-0.10.7-dist \
  /nix/store/8h0c932akwqxniykyq513685qhiki5dk-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/f09majcrw37isj4m6hp99inpwa68bs91-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/5l2jpp0hpm7niyhdfr90n0hpmp341p6f-python3.13-langchain-openai-1.6.2 \
  /nix/store/mniidj8kya48fx0zgd4dprm8bm0xb30g-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/vj3b9v41bajdxs79drfhypc62y9vkgsk-python3.14-langchain-community-0.4.2 \
  /nix/store/db86sknavg8jmp2f78sra21zni7w4s5p-python3.14-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/f66fxfx0d5b6dmg9prfcq2ikg47r3yyl-python3.13-langgraph-checkpoint-4.3.0 \
  /nix/store/88hcnip2fc6dghspwn9krzzxqllvli7i-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/kkgc907jzmsc9j3c310c9kwznwn4mlj8-python3.14-langgraph-checkpoint-4.3.0-dist \
  /nix/store/y14i1w23hxci6qka9im1fcjksih359kx-python3.14-langgraph-cli-0.4.35 \
  /nix/store/agg92xr6mx4j0n7j41l1023m6ywjmync-python3.13-langchain-1.4.2-dist \
  /nix/store/9qw2jshvk1570ahbwc7vv72zp2sfxxpg-python3.14-nemo-relay-0.7.3 \
  /nix/store/czrr00clpmvavczdn3z6w7x2x682cabn-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/i8nzj0nm0xhs3wkfvrcrfbrfiifm0sjg-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/gnjz7wfycla2yix8nj9nwgpspbnrfdf0-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/cxb6csfw353jd694y30j7pr2na0ycxrf-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/sj5wjl9kfgmr8gzcr4l8d4v35190jp84-python3.13-langgraph-runtime-inmem-0.36.0 \
  /nix/store/jlvs4zxdy94qv2ni4nhq08mcjgvl87cr-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/9ri9bd3zbzb8nzhxny64rabp3c42h8qy-python3.13-sagemaker-mlflow-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hmypfwmv7lk2323wfwzb3hqylygk48q0-python3.14-langchain-1.4.2 \
  /nix/store/d9y53rjzgmnc5v6gyri711siyly1c49q-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/g1cpnrg0284yff1y0511kwalvag06nbb-python3.14-daft-0.7.26-dist \
  /nix/store/3846112rwp4drr08rf5wgw81dhfyd1d3-python3.14-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/00044p0ip6da7rdby0lsf74r27hby7i6-python3.14-langgraph-1.2.11 \
  /nix/store/6dnk0qw9vzapi4p856z1mlbfanb4ffl4-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/mj68imp12k44rfcksspjmdb9kcpwcby9-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/m4id8wkifrlhybrdkkbpkql9yz4apz8i-python3.14-langgraph-checkpoint-4.3.0-dist \
  /nix/store/yhxpwbjf5v63ss0yn0kp7am3kghjdafh-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/1cbpl6lswhrvzng5m8496cn8llsizq74-python3.14-langchain-community-0.4.2-dist \
  /nix/store/n6hsisjawk4qcgdx6q2ijqyi40h1iip7-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/lqr2ra2fs0kjc7zkny4nywm3cwjq7jxs-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/5mx7lzlabf20nygy8dqgyh9vyj9hkaks-python3.14-mmengine-0.10.7-dist \
  /nix/store/vkvxsgzczw957s9h4k62ri5gj3p5y801-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/qdv4r2hhrmzmlqs84d3qk9fbff8h96xj-python3.13-langgraph-checkpoint-postgres-3.1.2 \
  /nix/store/09l97lrcfilmyh7iqsrc71dw95a11pj8-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/pcrhsz07z6kd2mhqzajrxwgj7fm9jic8-python3.13-mmengine-0.10.7-dist \
  /nix/store/qicrybf3i5i5hrap6ps9fmg4w0chlki2-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/2xcbw6ja9z0i8dayacar8rvcfw0ihlip-python3.13-langgraph-runtime-inmem-0.36.0-dist \
  /nix/store/2c2qalawjhvmrkprhfx0gdcffq6qzry8-python3.13-mmengine-0.10.7 \
  /nix/store/bnlgr8cdl68djrd3z7g5yzvwh8vg6hzj-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/5nwxmfiyvyw2432z24c5vdh83s62bjfs-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/52jg23xk66pjsz786c89vmrg29nf1im7-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/m2p0yasi19bafyf2xnrk0ic3x1bhv5z4-python3.14-langgraph-checkpoint-postgres-3.1.2-dist \
  /nix/store/myhrrrvp2xaqp7pa8ymlslg748fsknzp-python3.14-langgraph-runtime-inmem-0.36.0 \
  /nix/store/c16jwx2aj54s972h13mlzzrcihr2k89y-python3.14-langgraph-cli-0.4.35 \
  /nix/store/xpqpjqvclqvlqkcajba9q49nbjmczqsj-python3.14-langchain-community-0.4.2 \
  /nix/store/c2gfjr6vxyyn866jll7rz9x9khbf1xwc-python3.14-langgraph-checkpoint-4.3.0 \
  /nix/store/vnb25hx58izvafzvpcw4ql65fg3q4kk8-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/hm3sq5gjkmv58yizxm5xr1x22yijni61-python3.13-langgraph-cli-0.4.35 \
  /nix/store/mcvhkilcdwrhbya5hibsxbccxyyv09d3-python3.14-langgraph-cli-0.4.35 \
  /nix/store/6plkahmzj6hwcm36fmiv76069yimq20i-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/rvmi6wy6c0r2p865ba8mn9qkhv4hns94-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/24ylmgx7w47p13lq4njbw2p28rbll9vy-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/n4c6g8h758mq95b1c1p089fnwm8yi25b-python3.13-mlflow-3.17.1-dist \
  /nix/store/v4r25cw8gkxpaqr96xw11nas9w95gxm4-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/0fg6bclrksz5rwljhshz84b4r1m937rr-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/0hf6sgv12drz9dyzl61phfzbna25vhg8-python3.14-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/7yljszxxag2nh43lcmzmn2z2zig81cnp-python3.14-databricks-sdk-0.140.0 \
  /nix/store/j1qphybk9s79dss7gli3b89l4xsmw1zb-python3.14-mlflow-3.17.1-dist \
  /nix/store/xz9mjvvfapl7gpa17wxhyr04wvgw8wqk-python3.14-langchain-sail-0.2.1 \
  /nix/store/b2smggjqpr1v504cv3f8a2yavkxh6gxs-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/dcyvdgd9vav0d9yhpj917cv29kgbyqm7-python3.14-mlflow-3.17.1 \
  /nix/store/cdzzbnwszy5f33k4q0k8jryq7sish348-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/cclk19xmiblgq10yiqmf1q892wgslycg-python3.13-langchain-sail-0.2.1 \
  /nix/store/mc5jjfi2llc2qh2vzil8v2dhg71jz0bg-python3.14-nemo-relay-0.7.3 \
  /nix/store/47yviccfk9jvn8pljid18phnv4x55xl8-python3.13-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/jnm0x1yhhznr1l0fxlsdksf7jgfjdclx-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/dw0znbnswqxh1jwdr2anpmayrpcq27l4-python3.13-langgraph-cli-0.4.35-dist \
  /nix/store/rp80617z3qfxi8skdp4k3gb77cgc0j37-python3.13-databricks-sdk-0.140.0 \
  /nix/store/vbifhk1iqgjfvqidmp8w4ih1157nghi5-python3.13-langgraph-runtime-inmem-0.36.0 \
  /nix/store/ypczrrz66jikxq7cvx1x5iv7wkyz6mx5-python3.14-daft-0.7.26 \
  /nix/store/25hqd6in9kid59z4r8wpjxd9fwcczim5-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/zmsgmwl7qg44h545mg8mdj0gqsrwd56j-python3.14-langchain-xai-1.3.0 \
  /nix/store/cmdj3jpdvpv7g1icd287k6v0235l72xi-python3.13-mlflow-3.17.1 \
  /nix/store/ks3h849jr9c5llmw10l028h7yrkwrz7v-python3.13-langchain-xai-1.3.0 \
  /nix/store/ih182qibxjl4wlmv79400sz5dnyfc5x2-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/bzwdg6xzkcykwryh3508ipjay67rffv2-python3.13-langgraph-1.2.11 \
  /nix/store/6mxbxmchw1aa88xv9b6g2sfy2567qhym-python3.13-langchain-community-0.4.2-dist \
  /nix/store/jzph99jy397qqpp8zanikhxbcz88gjdq-python3.13-langchain-1.4.2 \
  /nix/store/mycq0m57897wnmg5na09kbwczhdp2pr0-python3.13-langgraph-checkpoint-sqlite-3.1.1-dist \
  /nix/store/hz5g4mlwkp3qbannpdvwrwq58xbn7466-python3.13-daft-0.7.26-dist \
  /nix/store/6hl965n675aq455bbl9nbmz9gxb6149n-python3.14-langgraph-cli-0.4.35-dist \
  /nix/store/88i66p5nc1srg9rcsxcgxcmgkpp295kx-python3.13-nemo-relay-0.7.3-dist \
  /nix/store/4m6mgxji1gjbc9p3fm1r6rnkx3bybyms-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/1gn90d2cabnv55sg6xsddr2rsqfrk6x9-python3.13-langchain-community-0.4.2 \
  /nix/store/zc7smpk9g1ww7109ampb4mwgvsd4q6wa-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/m9xnwbcdc88hk1mw6ivilrpfr08vq2x3-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/1y8ar9y5iyxrlwis38niv22n3ms64yxb-python3.13-langchain-openai-1.6.2 \
  /nix/store/2hfyggx5zcnri4n8z9qchnmma2dhd7v3-python3.13-langchain-classic-1.0.8 \
  /nix/store/mnq9vcrxdw044ksq0ssqzxm1mxynz3s5-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/h8s8zibcbrhqk37ya23yqsc0bmk4ckib-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/wbdy7yws4zr01263nkln57gily06iix2-python3.14-langgraph-prebuilt-1.1.0 \
  /nix/store/f8vbzn292ns709zkqisji5rjvb6591k9-python3.14-mlflow-3.17.1-dist \
  /nix/store/z0n57bq08yl5wnga5hhq5m70v3m2jfkp-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/zcv80pn72rg75ihj1wlz0zbmc4lvrgvv-python3.13-langgraph-checkpoint-sqlite-3.1.1 \
  /nix/store/24zskk0yxn5454xrpnbxn3ks19pf84ls-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/vnsa9q1glc2w5csmwl5xzmg1hbsjml3v-python3.13-langgraph-checkpoint-postgres-3.1.2-dist \
  /nix/store/5nsswvx1akp6636s67k2gdhxzcwjghaf-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/ywhfprlbcjlz8mcbzw7ajqkdpp0zhz7p-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/hp1jlysg26h8s1440zjpln0s2pbxava3-python3.13-langgraph-prebuilt-1.1.0-dist \
  /nix/store/4m3a72h6ang18an316l7mc0kljcwr7as-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/ms24y7lg2jmpmcy7fr08lpazkfq9zyh6-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/ha0s9kisbc9lravn9zr5l5rdb389myrl-python3.14-langchain-aws-1.7.8 \
  /nix/store/3h4azziz7p39l3pqfjq53jjz7nlpq4rx-python3.13-langchain-aws-1.7.8 \
  /nix/store/v8z0gd5m453ya6s2ncjkf2ggm2ppjn32-python3.14-mmengine-0.10.7 \
  /nix/store/sdkhx8v7awvajz3p4lki4qiwm33kfbmf-python3.13-langgraph-prebuilt-1.1.0 \
  /nix/store/fxam7wa1x6aw6jh4x4g10gzfdzjchm4v-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/dhhbv58pfg8wx53n723wvfbsj1p4vli7-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/17fg3fhk4kj8x0r115mpfkr0lx32766l-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/ycb6vkxa6jj46n8ridj8lkfs8zjfg46p-python3.14-mlflow-3.17.1 \
  /nix/store/lb2wgqvc9rm2sj0vaygbglsm65dz26ip-python3.14-nemo-relay-0.7.3-dist \
  /nix/store/sqb3fbgv4pnabwmnnfm9pvci1akcqlgv-python3.13-langgraph-checkpoint-4.3.0-dist \
  /nix/store/vpp8gf3zap5b0xm1871fzi6cjf24yf7z-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/7g2admrc5k74b1ld94p4mr96hiqrlzij-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/nz3l8i3zn6z1sy4i52k79vy8pl16nd9y-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/19qmhcx960zyn83926517l3glzdk629k-python3.14-langgraph-checkpoint-sqlite-3.1.1 \
  /nix/store/443zz1slv5y7pwfdvmx2rc1iqa8jb84n-python3.14-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/b7f64ldbixdwkc7n1w9c9d3vpif3zlsl-python3.14-langgraph-checkpoint-sqlite-3.1.1-dist \
  /nix/store/2xw76b7dbp6iq5av1m316x151zl7j0g1-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/qr7p13bxbb5g6y8by09ppjywc32alafa-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/ah6wpczb1mhdys26mm8a8z5zmfzpjm95-python3.13-daft-0.7.26 \
  /nix/store/hzs6xn0dnjgrxq257pnd65668dfd0pn4-python3.14-langchain-openai-1.6.2 \
  /nix/store/lpvxhqma1nbg82qhsw2clqcjddvx5j21-python3.13-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/kdvgjqbz4mz5ic95nlxgnv3p6fpvmpyd-python3.13-langchain-1.4.2-dist \
  /nix/store/z32c6y1lq2bqana48431k3pdvkqm77fg-python3.13-nemo-relay-0.7.3 \
  /nix/store/qx04ml774jsb1hyi4z5g6advx9dslbcm-python3.13-langgraph-checkpoint-4.3.0 \
  /nix/store/ws648sdwq15f4p7fi49x217a4gbwd0gr-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/68s3mj916gsz68j55m3ybp1lymcn65la-python3.14-langgraph-1.2.11-dist \
  /nix/store/n351vs5lxsxclclpr9zvg7ij7zzyk7wr-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/zjij037j1wqdik1xda82mm638lrxqibx-python3.14-langgraph-prebuilt-1.1.0-dist \
  /nix/store/6lw3fixi7qxafkxckh216mcicnk6qrlj-python3.13-langgraph-1.2.11-dist \
  /nix/store/9kh9jxmjbiq1wvm6j6q76lv9ax99nh4r-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/3hfw0g10ma3k4mdi6085si26hq3rj8z4-python3.14-langchain-classic-1.0.8 \
  /nix/store/s557ws6r05g6x2m1jrbcq7wirf5sip1r-python3.14-langgraph-checkpoint-postgres-3.1.2 \
  /nix/store/0y0knr9rm9jj5gyrdhb3rhgs8rp1kfh3-python3.14-langchain-1.4.2-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- open-webui

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 58 packages built:

- langgraph-cli
- mlflow-server
- python313Packages.langchain
- python313Packages.databricks-sdk
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mlflow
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
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python313Packages.daft
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
- python314Packages.daft
- python314Packages.mmengine

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- open-webui

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 58 packages built:

- langgraph-cli
- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.langchain-mongodb
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mlflow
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
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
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
- python314Packages.daft
- python313Packages.daft

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- open-webui

  :x: 2 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv

  :white_check_mark: 58 packages built:

- langgraph-cli
- mlflow-server
- python313Packages.daft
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
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-sqlite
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
- python314Packages.daft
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
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-sqlite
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
