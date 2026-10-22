From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain: 1.4.0 -> 1.4.2
Date: Thu, 22 Oct 2026 03:33:59 +0000
Message-ID: <567057.c6332025333@nixpkgs.nixlore.dev>
In-Reply-To: <567057@nixpkgs.nixlore.dev>
References: <567057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567057#issuecomment-6332025333
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567057`
Commit: [`4e4f309e67a432074248464223691808e0d8be0f`](https://github.com/NixOS/nixpkgs/commit/4e4f309e67a432074248464223691808e0d8be0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e4f309e67a432074248464223691808e0d8be0f..pull/567057/head))
Merge: [`0b74953390b124bca460469a1177f3b3179f88e0`](https://github.com/NixOS/nixpkgs/commit/0b74953390b124bca460469a1177f3b3179f88e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39695523246/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4zpvpcm1y66119y6l1kf2lipm953r07x-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/5jbmpqx9hsfwk3nhf10plmhf34z6g7gj-python3.14-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/fcwf7ib83fqvhin2yhp2wn9za3910sbm-python3.14-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/6q7jj7455m9syjmv5mg56f4fgjqzimsq-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/g8jk91xaz7smxjh1d6v5n35yn1si5azg-python3.14-mlflow-3.17.1 \
  /nix/store/9s7xkc2z3a47xn69j5x8jxwzz895y1yb-python3.14-langchain-1.4.2-dist \
  /nix/store/54dfyl81qkxb8hqxzj5r3s9c8lx12m8w-python3.14-langchain-deepseek-1.1.0 \
  /nix/store/z7hvcqcb02dxx6kdk08giaw1nm19k2v6-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/37r9qhap7gdf14iiba1pbaf7qk2vx7nb-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/5lkrvdya37d08pm48vpf4vnz0m3a0hac-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/ii20c1dra83m1i013vid220xjq9iljrv-python3.14-mlflow-3.17.1 \
  /nix/store/h3p3df39fbr9aggbmc2x10dkl6ddhbww-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/2rgbdciy12q6i2xkiqqiflir7gxps2y9-python3.14-mlflow-3.17.1-dist \
  /nix/store/8v9n5pljdvhc84vxv8jjx89fwywhcglf-python3.14-mlflow-3.17.1-dist \
  /nix/store/x156m19y5z9vys3fb0d8xsnfwa2li4l3-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/cq8fyhn92db3q8pbc4sqwh9qd1sb70cy-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/ay9malq2s5zszk64fllhhpbxnira9j5y-python3.14-mmengine-0.10.7 \
  /nix/store/2911fhc3qs7jqgpqb7p8vxpywyhh0ric-python3.13-langchain-deepseek-1.1.0-dist \
  /nix/store/izh62k7j9qi46np9hv8mygy08q0b22sp-python3.14-nemo-relay-0.7.3 \
  /nix/store/34n9h2jj53ankj9slrirh304a1756yag-python3.14-langchain-classic-1.0.8 \
  /nix/store/8avcr4bx0wg6z5d29rvpk71v3p6cqlvc-python3.13-langchain-xai-1.3.0 \
  /nix/store/jdaxvxkb02bfz0jpwqj8rfm1qf7cszli-python3.13-mlflow-3.17.1 \
  /nix/store/6a63yk83mpxjvn2491ihkdvcf58v4lih-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/bigm55hxzf2xd7q8wy8v8zc8cysy42qc-python3.14-langchain-openai-1.6.2 \
  /nix/store/v4kqnz719nvs9vyig87j7wid22gdqkr6-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/030rygks1rx0gdzs5vgchxiwjia8yg11-python3.14-langchain-1.4.2 \
  /nix/store/5r6zp85vjqmlwi0y0197zv60sp8f9kzj-python3.14-daft-0.7.25 \
  /nix/store/cjvy67g33s55llnb8rwbmpakxn3rlg9x-python3.13-langchain-classic-1.0.8 \
  /nix/store/jls5igiisi8hpbd9dklbfyih61mm4qgx-python3.13-mlflow-3.17.1-dist \
  /nix/store/20sw62gjf5nkcnsdzxp33j843mx6ik6x-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/x25zp7hivqiqcwzikvkgyk5v7jm5n33v-python3.14-mmcv-2.2.0-dist \
  /nix/store/9wlvimbck82m5k9n89719qgxgfsqdgzp-python3.13-langchain-community-0.4.2 \
  /nix/store/gdzsgmlfmbh4l9p2g9va4jdrrj0impiw-python3.13-langchain-sail-0.2.1 \
  /nix/store/vfwdw95h4p5l8sgagyd73q020cyhbmdx-python3.14-langchain-community-0.4.2-dist \
  /nix/store/9jxkgmgqi9517dw4k1k4iyiw81nnmfhg-python3.13-langchain-deepseek-1.1.0 \
  /nix/store/l2bjqvs8wzjy2mjrnw7xx218gk2g5vzn-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/l8qck7b45pkp5q0z5l74q5qy00qy98yn-python3.14-databricks-sdk-0.140.0 \
  /nix/store/s5d3qsmrrv62bg7zkmcqdxvv9xd4mlxm-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/a0bsdb22b5jc92ja26fwvwxqqfsbp7bg-python3.14-nemo-relay-0.7.3-dist \
  /nix/store/cx6c599zj31z940h22196ic2rxxkn15j-python3.13-daft-0.7.25-dist \
  /nix/store/x2mz5640w9njyx51ckvz3qagvigirr9w-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/fimlxdm79y9ihs49nhy6004xrxn3w61r-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/cmdgw09zm0g0c8s3qqyiprfkfna94nca-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/4rrhqiikih0c81csyl4r3yr6vhr57khh-python3.14-langchain-community-0.4.2 \
  /nix/store/ghzsjkdzqy85npamz6cxc5012jlnnizc-python3.14-langchain-xai-1.3.0 \
  /nix/store/p2avd7dap8ay722357nri6p7hbrv8n6x-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/ndgc9w0h0xwmlzaxqip0giqjiqg9z9hp-python3.13-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/kb0zcvv5854d14c0h0c4izzj6h6dz29a-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/yrbmz3mrzvndjgfy4r6vhd28pmryfyzz-python3.13-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/8r1d6i60bzcwysk75wq8hjd88zj2bxkz-python3.13-mmengine-0.10.7 \
  /nix/store/l5zji0kpdzayhnlgj1qsr9lwvnd40j4n-python3.13-databricks-sdk-0.140.0 \
  /nix/store/f1csa4lprz3j9mf5dq234cr0jsj11w4g-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/g458z5hzbww1yfxr6a4lk69h9sh7c9wp-python3.13-mmengine-0.10.7-dist \
  /nix/store/72i15r46zxcwh4sjhlss35vsi3ycajqg-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/k31yd7z02nrycjlyp5dc207mwfisf10b-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/40q9nsrnfxdq76c4kv6c1swwrh5p4q7a-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/aphbclkwj1vbj99izbmlzwdv0gflwivk-python3.13-langchain-openai-1.6.2 \
  /nix/store/lvjax6wwpfgpjsq6cz5mjr571np7y4qg-python3.14-langchain-sail-0.2.1 \
  /nix/store/rzdg9rgc4yzl2qf9j2wvh0xifah13awr-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/q30lm060ric65nagdxyl8bnnll58g8xh-python3.14-mmcv-2.2.0 \
  /nix/store/p83b5qlx9fcl2k8z7a6ispfi5q13g66c-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/bv4dhgqnlbdp5qns8k5q87nyhyy3cyhg-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/4wwrj3i8qflq2rl29i3r3kwvrzplxgsz-python3.14-mmengine-0.10.7-dist \
  /nix/store/9dc6ad27gd3j267s14pgix4f4y4qkq4v-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/jc547jdnkk1c4vija3grqkyb4v8rl19g-python3.13-langchain-community-0.4.2-dist \
  /nix/store/7sc32zgak76air4fs2wlcnw628mwdyna-python3.14-langchain-deepseek-1.1.0-dist \
  /nix/store/psz77pbjgggxyysf83p9mf18f5frk6mw-python3.13-mmcv-2.2.0-dist \
  /nix/store/9s0nwnxjjpsvsz3gz7074gjalarakg9k-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/dkw14zn9021q0mkhsnni4ww879q947hw-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/57wykgyy3nvgniv93f3vb85g8cnz4hjd-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/mxi77a0z6fqphlsfj0lypsxqm8vyklck-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/62zns1z6xz25l6g16s1arfgqrbpb9c28-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/4yhxdp3p25309n9ldkmrrn1kr9ydrgri-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/nf1cv0yd1fwc9bs9w5n8yx8hb74mcjab-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/rb1jdn5wpbk4dgsa7w05mi45akzdbmzl-python3.13-langchain-1.4.2 \
  /nix/store/ficnn7l8acahqw5m0s98imjwgp7x2b8r-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/yhi71yb1qn9n4pq1s0igv9h0w6lyiw6c-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/0fc4nbkg6vspggmpxmd4cwipawc244hb-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/dlgp31sx6g47pyjdm2qkb5g52qvcliln-python3.13-mmcv-2.2.0 \
  /nix/store/4wwbjwk6ci5xbgmlxv7p2si7kpny185m-python3.13-daft-0.7.25 \
  /nix/store/2zkz3zmnazxbxr0q81c4gdi04a2x1qkm-python3.13-langchain-aws-1.7.8 \
  /nix/store/5mv152n168w5cibnxbaj2hs57kga9018-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/1nw5s69hy7hm81002l85hxcyq1irh33r-python3.14-langchain-aws-1.7.8 \
  /nix/store/ri4r4j3dn61mzr7bi699v4crvag0pr1p-python3.13-nemo-relay-0.7.3 \
  /nix/store/d31rbph5vlis7rvn1ryrb3v3nckbrz52-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/yzk299z0apr3qpb5q990fw0nyqgjszi9-python3.13-nemo-relay-0.7.3-dist \
  /nix/store/6xmf84xihdhinf2wc255pwq0daihragv-python3.13-langchain-1.4.2-dist \
  /nix/store/zhf55c96czf4s6pwn97xjz5rkg4a9n38-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/f80gcchmb7n47bcg8jmry0zprzfz7ffw-python3.14-daft-0.7.25-dist \
  /nix/store/djk0s0aj5g5m1nifrp1pk5x7c4qkyqvk-python3.13-mlflow-tracing-3.17.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3csfqj0cji28k7ynasmnmy2h9g4azj8l-python3.14-langchain-xai-1.3.0 \
  /nix/store/r0h5zbygqaqxicmbay1g1ywyc6zn0wi1-python3.13-nemo-relay-0.7.3 \
  /nix/store/jz5zb8cviya4ny7hsxfg72iljznml4b7-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/1qnbk39hqx3p03m1mb4klwmb1ldzk77s-python3.13-langchain-deepseek-1.1.0 \
  /nix/store/fzp6gbd5rqv2r6gziyjg6y2q7hpiv8a2-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/i1j917rv8gygm9iivg4p8v3jaz8sql55-python3.14-mlflow-3.17.1-dist \
  /nix/store/13g4v80x4yyfbd1h2z3lix5xsilgp2zv-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/lbkczfkl0f46gpqdwmmavj2ydx6c158k-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/s2j7n974crcf8x5r4is1hr0dncn8v0wg-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/gfkr0v3rin0gwn5gdmvjff7dsci0bg24-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/l9h2v3547lgz3hvhyzapcyw1mav4c3f9-python3.14-daft-0.7.25 \
  /nix/store/bbmxw6gi5k83gaw9hbf5ldzs9hzbvp2x-python3.13-langchain-community-0.4.2-dist \
  /nix/store/d5wqrgxp4ni7mp4sdpv82k3243ml9qxs-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/ylvzw5ycd31d1r815pda8922zmnksvjw-python3.13-langchain-classic-1.0.8 \
  /nix/store/ss1g1hgywnwa9s0hbmxhnn5kpslnbahg-python3.14-langchain-1.4.2-dist \
  /nix/store/h2qvm6s35icshx6pjvpr11k52sww8f7d-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/ryn441sragwbkmf8a4ykc9kf12kzf5by-python3.14-langchain-sail-0.2.1 \
  /nix/store/jx0404cb1vznr5x4jvb2c0wis9r72nlv-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/17zpapp3cqm1ixiinmkchm9gadl3jb9z-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/87wb6r1gp0397hpfdxnp36hb5qpyfgq0-python3.13-mlflow-3.17.1-dist \
  /nix/store/52kqg4g5pf9nmkxbi82a68vwravlqsf0-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/113lkqzp188qlhm1jdwah6zjw2ddxdmy-python3.14-langchain-openai-1.6.2 \
  /nix/store/3bprcw1m9vqy7mdlc14gdkkbxicqmkpd-python3.14-mmcv-2.2.0-dist \
  /nix/store/4s96lm8bziw0rf7306slxmi50rwzcr03-python3.13-langchain-sail-0.2.1 \
  /nix/store/bxb0jkspgjmwy1n33kwvlgdx31y9cl37-python3.14-databricks-sdk-0.140.0 \
  /nix/store/2ksq8vri7aqjk3l25jwh57chlf3iad99-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/bfv4jhbmdv2qhbkjic0lf62xcwlb26a2-python3.13-langchain-1.4.2 \
  /nix/store/vik88irk1f2m5njgyqlxvk8r3whnxzgr-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/zds4ih6gmdzprqkam4kzvb8giazcfk59-python3.13-daft-0.7.25 \
  /nix/store/25zs5j72g23yz3j0f8k91j70lbbpb5gk-python3.13-databricks-sdk-0.140.0 \
  /nix/store/yw2cbf2495mridgi58f6ch9x1g9bi4dz-python3.14-langchain-aws-1.7.8 \
  /nix/store/rr8llpi1r15502z2g6f0f8a799db369j-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/zjcsv6y8imj7s9ylqflj72a0p9k759j1-python3.14-langchain-classic-1.0.8 \
  /nix/store/bql6hyyq1igyl5n9hrj8h2h25650wfrq-python3.14-mmcv-2.2.0 \
  /nix/store/9d9fdzl2fb88jg48vv7s3xpyp5y58wcq-python3.13-mmengine-0.10.7 \
  /nix/store/89vk82vcyclzgqf9jk3zg97xp6imhl05-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/c8mim4i8m4n9wnq881gb3shpgzhk5fxx-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/k6cgmgfhk3ggbawws787cxjwp8h0djf9-python3.14-mmengine-0.10.7 \
  /nix/store/ixppsbvxk4vql986ixgm1b3k5agnrywf-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/p1n1m48hr6zi9bh1paqf8m55v9wb7p6a-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/brc8kaan13pwy8l964lgps67w47vvbwn-python3.13-langchain-aws-1.7.8 \
  /nix/store/kr2ds4dyqwxycxcw7bxs7dvryd85y4rq-python3.14-nemo-relay-0.7.3-dist \
  /nix/store/pxxqhypwqllrvr8mjp01rvnp9r7jlld9-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/csmivp09q26ffby79qds39cj6pj4ljqc-python3.13-langchain-community-0.4.2 \
  /nix/store/w8myajcyy2przawvjnx9a75wgwc1f84v-python3.13-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/4xrg6vy18jh6pzd2czmml57vb8kjmfzq-python3.13-langchain-xai-1.3.0 \
  /nix/store/f4bma8qqkxr24y00whrqpdsr380a17z7-python3.13-daft-0.7.25-dist \
  /nix/store/rvpxpwxr91i1882q4vwsipdrvf5y4lkk-python3.14-mlflow-3.17.1 \
  /nix/store/6isbywlpb2d4p5id8s0f5jqc3ya1k7pg-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/llnd1lyn4c2wsbvsyz4myhjgilhag686-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/fhw22nk1sxbpx11a14vx3agl10ncf5ma-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/wzcs7xpwvbjadfxyb60kxqgxrmzdc75f-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/np6rqcqi4b84bapjbl6nfpjvkcyk4ri1-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/7gdn02gpkd9bawmkhrqyna6dhihywjjs-python3.13-mmcv-2.2.0 \
  /nix/store/198565v4yi4hmg3m6dga8x16kzh33hyb-python3.13-mlflow-3.17.1 \
  /nix/store/1bp4a9cg0yg89qs505dda8d5l8q3fsjp-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/qlzhsis59xkx2zwj0p2pv08s13kf4nya-python3.13-mmcv-2.2.0-dist \
  /nix/store/qbb5v0wlj2sk4r8f2w30cqp7q33s45q3-python3.14-mmengine-0.10.7-dist \
  /nix/store/6rpp03iyb4m9disqbnfd6axx5f535n54-python3.14-langchain-deepseek-1.1.0 \
  /nix/store/bjah13p76azgmkkhmhf38q8wls7idkn5-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/420iaqp0156cw8df3l3swp7a6d6y8d4l-python3.14-daft-0.7.25-dist \
  /nix/store/gghriylr1si2dfds60h9rd94h7xvwk2r-python3.14-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/m941x0ldp7wirplcgndyr0x9wjqk9mf5-python3.14-mlflow-3.17.1 \
  /nix/store/syir9irsaf7pl5h2rgg8a6ql907iyxiv-python3.14-mlflow-3.17.1-dist \
  /nix/store/x62hpak0637vxybrxbybfpb5gh0r44qp-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/pvvfaj48hwswsmwl86hzsd644sg5j61a-python3.13-nemo-relay-0.7.3-dist \
  /nix/store/n42dczwkp71479v0sxvhd803fqszbv58-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/70vbj0g67hrkmyv23nimwvnynr0qhy2f-python3.13-langchain-deepseek-1.1.0-dist \
  /nix/store/kf0hp374i901xcgvxxsm8m12h4hbvmba-python3.14-langchain-community-0.4.2-dist \
  /nix/store/kx600s51rbp8jv2l4kpkxmh75nxmmpkk-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/9s0jqvg9s6nw24anqmlk2sxhqsg5b6lc-python3.14-langchain-1.4.2 \
  /nix/store/imssv8b1bvvvk3hki4260hg45457l9yp-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/2213y9p9jfxs1jncqwkg33qypv4d3zxi-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/2r8zs028jij7ynnlr7qbqyrhzw3prk4v-python3.13-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/lv605sgsshc85d92568yxm2f5p3apwka-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/hn7x3gv1lzyja21zxh580mfdl79md6zp-python3.13-mmengine-0.10.7-dist \
  /nix/store/54v5ziga307ybgc4icplrrf2vh69cib9-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/bh996dgdwzrzb2baj0ymgy4a1n53f40l-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/6akwzqjni74xljmc9jng7j69kxjgal6k-python3.13-langchain-openai-1.6.2 \
  /nix/store/8nd48mz95adk4yisaiqrrq0fdwzv1k2v-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/dw1jiaq8ac4vhwh9afsfbp763237dfdi-python3.14-langchain-community-0.4.2 \
  /nix/store/mclz3ibc78zlxsfx9ilx9kpfis728ilv-python3.14-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/5cw5bvj9ladpk9lgi6kkc0ainsziavkb-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/x7gb6i5yx8rz6ghwgzbk62yxrncqcwrf-python3.13-langchain-1.4.2-dist \
  /nix/store/l36lvccy2hd7hq6ihpmys7hjyddxi3yn-python3.14-nemo-relay-0.7.3 \
  /nix/store/k6kpxplgd6jhsvz15g6rsnvdyi02zkgc-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/7pbix6vqk7b7fcci5a9qr66wgndd55qm-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/yncmx0lar5xy2hwr1p6lmcwmhrxal51b-python3.14-langchain-deepseek-1.1.0-dist \
  /nix/store/fy1divw8im69p8l6gmkh7jlgn90il8bd-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/9zwsf5xi0c0x0qq748mn4zrsk4wr9spx-python3.13-sagemaker-mlflow-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/78sy8719c0d2dn188dv85qjkdxymcm2x-python3.14-langchain-1.4.2 \
  /nix/store/4gza2cklx2x9baz1s79qyc057zyrvwnl-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/lpcd7f6rj7gzvdwl9z1bisbqxa6jdfm3-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/n91d69s8r5628swpjbi82f4g5wpm07q7-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/g49zz5aljpfp164pw3hryykp814njac5-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/afvwq407ml0fl75ghfxg0zhrwrwhh5zr-python3.14-langchain-community-0.4.2-dist \
  /nix/store/86gwb6m04cbbadvzdzfdqm8dnmjq8icp-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/xi35d584l4f2mkpgybgm21hh7899wip9-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/dkb06qxd05pf6xjsvpzmcgah485pcj6z-python3.14-mmengine-0.10.7-dist \
  /nix/store/2jhmnzhj7lxj5ayfamyl93x2m8iy67nj-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/a8mr112sp7k7dlrw0vb88ck8xdjx8apk-python3.13-mmcv-2.2.0-dist \
  /nix/store/pfhf9qjv5bq5v51qpk6xpn4v3mhzndkl-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/4djdlipkp7ixh9hmji3p5q0i0zzxvwwz-python3.13-mmengine-0.10.7-dist \
  /nix/store/prrahj2jyh7dkw36m0w17z6kdwb8vqk8-python3.14-langchain-deepseek-1.1.0-dist \
  /nix/store/rdsfqs1wdvi1q2462rkk4qjzxyyh54ap-python3.13-mmengine-0.10.7 \
  /nix/store/mfq0sk68d7w2z61b0ic056mhpbyrs96y-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/rgjv0xk7yjskb5b47p98abm95l331iih-python3.13-langchain-deepseek-1.1.0 \
  /nix/store/qrc199lgp0qjwc3qhvvhgb5pg9qsjfmy-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/pcz04s173q5br2ld3ar05jpzpwkrg5kr-python3.14-langchain-community-0.4.2 \
  /nix/store/4d8y2vslz11ra4149nbkqhlsfwkirlvd-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/hd69anjrdnq4v8ipcxlr1w9613sfjynv-python3.14-langchain-deepseek-1.1.0 \
  /nix/store/ddbih87zd32kn198amjd4b2jp5a455wa-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/6n2g15fp2ck8k5mkd78wg5sjq92apc1q-python3.13-mlflow-3.17.1-dist \
  /nix/store/k71xqscia4lb4087ksjh7dd1b0mzs4wd-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/1l7pb1da9lsgmnihqm4jh7g0xbfbx2xp-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/8mi83wm0m3w5c2hiya48w110qgb4jvqr-python3.14-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/hysx3izsmp5zl1wal2xws7gj2186v8k6-python3.14-databricks-sdk-0.140.0 \
  /nix/store/ywb2fypz4c3kyf07ab8nbd9vrahfbd3q-python3.14-mlflow-3.17.1-dist \
  /nix/store/85fdiv2i71jddcc9l60i087faw8wg5z9-python3.14-langchain-sail-0.2.1 \
  /nix/store/8adcq5prb8jz27lskyka10d90sbizq5q-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/2fmic1mkzwrq7wmk9kwhb0fp2rym9qgx-python3.14-mlflow-3.17.1 \
  /nix/store/89iqyyz7p15sg0p98hvsfsa2ls35vprs-python3.13-langchain-deepseek-1.1.0-dist \
  /nix/store/hln5bvhv9sbjhdkcmva7j32ywaakyz73-python3.13-langchain-sail-0.2.1 \
  /nix/store/ax9qz9nxz4yhglfmhxw6x99wly6s0a4i-python3.14-nemo-relay-0.7.3 \
  /nix/store/mbjmq36mylmgzpd0ddk5b7hsgln5yciz-python3.13-langgraph-checkpoint-mongodb-0.5.0 \
  /nix/store/br7fcspavjv621h6dgf4y896svgrkl4h-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/87wg0a2k89l7rlkbq66b2nhhj3da3zcc-python3.13-mmcv-2.2.0 \
  /nix/store/1lcsb9074ipxz7li53c5hmqjryc2jw85-python3.13-databricks-sdk-0.140.0 \
  /nix/store/6gd0wffwxsyim2si147a6vs8kdb83hpn-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/1yi7ha2wbjj9vqfwkph7bzjbq1bzvsb0-python3.14-langchain-xai-1.3.0 \
  /nix/store/gf0r4i26cw4646qwg9z18hldq54hj1b1-python3.13-mlflow-3.17.1 \
  /nix/store/0a6pkpcy7zab75y7z55x81jcz9s07zav-python3.14-mmcv-2.2.0-dist \
  /nix/store/jksy2nhm81crpim6sn588i41v60j5i9p-python3.13-langchain-xai-1.3.0 \
  /nix/store/xmxapa1pannx1zh004rxqhksmdgb9sb5-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/wyfawr455anfgjq9rb8fv2jf11816729-python3.13-langchain-community-0.4.2-dist \
  /nix/store/dzp1gxs9066b531qhlmlr0i82vzwplfq-python3.13-langchain-1.4.2 \
  /nix/store/0av3pb2473xxb4dil78vb9wia8xysbbs-python3.13-nemo-relay-0.7.3-dist \
  /nix/store/w995kx19bncl4zqmw9cznhlmjn60qh7f-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/i9ykv8135kgz8xapxri266jhb3ba8y54-python3.13-langchain-community-0.4.2 \
  /nix/store/v5xc4cfdzfvy09crndfa0dz2mj5z8jv3-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/6gdf81dk7k181znc3fvivl93269m8iv5-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/4v0wdhxfdbi5jwxgzw0k4fywp23d9hnc-python3.13-langchain-openai-1.6.2 \
  /nix/store/x3l9aw5fqv24za9ndsmq2arikag5vznj-python3.13-langchain-classic-1.0.8 \
  /nix/store/bfrwxvd5gpx05jyh9n1knsi5719mnh35-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/bgsfsfq1d7fkvvmgc8c2pn2g01xvyg2m-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/k593vkss3dbaa550bbjy9zkd6s13cxpl-python3.14-mlflow-3.17.1-dist \
  /nix/store/2b8fkf7anck19yzbxhnam69sqg00yzlb-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/hzn02szv9ajmwlpm35wggffzlvgi3n4n-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/zc48hcl8x0xx1db1h5a7r2i1n73yxr96-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/nysqwfw0fc9051wnvl13nmhabgd8sl2d-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/zilabkdn4cz7g32zhbgb378garhsmspf-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/kpj1yhizqnvxwb0ay6gnrjlcfn8bixqq-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/88q9krxy38566lsnvki56sl5py2ch4qq-python3.14-langchain-aws-1.7.8 \
  /nix/store/7klbswlmzp865vbm8p9v8w6ac3h4qw7r-python3.13-langchain-aws-1.7.8 \
  /nix/store/7xhl7qb6ya714k9qjj4vhrmg5lr3kaw0-python3.14-mmengine-0.10.7 \
  /nix/store/20izwzhq960y9aywsr0gxxl2vf7kx1in-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/7km4rnbhxpkjipx870gzinz8dg2d9p1z-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/spi3y3kj9jy7631jwmqq4zhcq07xvyb6-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/fsgrryvadma3qihyal71cd6f68iqi21n-python3.14-mlflow-3.17.1 \
  /nix/store/binknd2nhypg8j582sfyx5f6qkla2wwv-python3.14-nemo-relay-0.7.3-dist \
  /nix/store/6hsr7ap9rnw5vj23mznrd9m8575pqnfk-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/y2hsn43lb1qn3gqjrfjhsmvpisz2kc0k-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/68sgsj4b922n8i3bhwsxzzi0dg0j20yn-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/bh0xk1ahdprlzg0m7j5df3y8if6cn7lz-python3.14-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/fxad6xzpzpccrxwhppws0jiicifga5xy-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/1barnnmkn1iqp03c517bjbrc4hw0r9q0-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/i1v8d3ppiz5wf4qia3bd3sq358cd36iv-python3.14-langchain-openai-1.6.2 \
  /nix/store/5z0wbcnrl6rgp4fzdfk62x0kbnyj4w5m-python3.13-langgraph-checkpoint-mongodb-0.5.0-dist \
  /nix/store/7iic1f4ykyac6kq41fki8pv7v9lf9pkp-python3.13-langchain-1.4.2-dist \
  /nix/store/vl9sqdlvlpj1fydg7f25ivch15vqprxm-python3.13-nemo-relay-0.7.3 \
  /nix/store/rn4v56yj30h441w49q81an35hhn94ada-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/6h69hcxc783i8ma8i3azr0982ghrwd52-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/h5d96pimq1acvwqkxfyvcgyj473pw1yd-python3.14-mmcv-2.2.0 \
  /nix/store/a5f7z1nrk9kxlhn9pnq84bvha5m65rvy-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/7ljmzkrksxbby11ff3hxdj2qipacjsjn-python3.14-langchain-classic-1.0.8 \
  /nix/store/c4h3s4611ncwbhwp8wxh1gixj5mrphpn-python3.14-langchain-1.4.2-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- open-webui

  :white_check_mark: 45 packages built:

- mlflow-server
- python313Packages.databricks-sdk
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
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-store-mongodb
- python313Packages.langchain
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mlflow
- python313Packages.mmengine
- python313Packages.mmcv
- python313Packages.sagemaker-mlflow
- python313Packages.nemo-relay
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
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python313Packages.daft
- python314Packages.mmcv
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
- python314Packages.daft
- python314Packages.mmengine

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- open-webui

  :white_check_mark: 45 packages built:

- mlflow-server
- python313Packages.databricks-sdk
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain
- python313Packages.langchain-sail
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langchain-xai
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mlflow
- python313Packages.mmengine
- python313Packages.mmcv
- python313Packages.sagemaker-mlflow
- python313Packages.nemo-relay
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
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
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

- python313Packages.daft
- python314Packages.daft

  :white_check_mark: 43 packages built:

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
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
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
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
