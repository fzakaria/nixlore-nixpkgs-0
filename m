From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-sdk: 0.4.10 -> 0.4.14
Date: Wed, 11 Nov 2026 14:40:16 +0000
Message-ID: <585204.c6798776304@nixpkgs.nixlore.dev>
In-Reply-To: <585204@nixpkgs.nixlore.dev>
References: <585204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585204#issuecomment-6798776304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585204`
Commit: [`a6fe43720e5a1620dc2923580ef8fd1c941134dd`](https://github.com/NixOS/nixpkgs/commit/a6fe43720e5a1620dc2923580ef8fd1c941134dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6fe43720e5a1620dc2923580ef8fd1c941134dd..pull/585204/head))
Merge: [`f34f2b2731fe112526d5efeb8b0905028f737d4e`](https://github.com/NixOS/nixpkgs/commit/f34f2b2731fe112526d5efeb8b0905028f737d4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43029355224/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9vcr3gbgxvm99597kpji8kimvvvl134v-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/n6p7nc8whaa6f6m5lgy8nnp0x8yzb2ha-python3.14-mlflow-3.17.1-dist \
  /nix/store/kcndqq970d2j2ddpvbflawplkf1lpmhb-python3.13-langgraph-sdk-0.4.14 \
  /nix/store/50lmjsn2jki0g0a394j5zfa8fmqmgdgc-python3.14-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/panh4vs5bny34pkxnwld80crc6rzcrzx-python3.13-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/csr7qld01s0n475vw5hfg6kfg0rj5048-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/77vzkj0161drwcx6krq77wq09fq3vmvp-python3.14-mmengine-0.10.7-dist \
  /nix/store/l7zqlglkrczrk4j5lirdkxnw8hjqk681-python3.13-langchain-1.4.2 \
  /nix/store/zvgjqqfi5kjrpp0rh3rdax5i1l52jgv9-python3.13-nemo-relay-0.11.1 \
  /nix/store/si2jfql569ikj9lcvh15m903x7sxg1p8-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/vl5fjx79lqy0yvxpg9ga4gzalaq2frb0-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/8w0lzdc99bq9vyf7in8y38k3s43sjciw-python3.14-langgraph-sdk-0.4.14 \
  /nix/store/x3fw30nldmbay9ccyhs756c1ccblxxxa-python3.13-langchain-classic-1.0.8 \
  /nix/store/gkxr899rs0syjh3iv55ccrszsznz3psg-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/nhyj3457sagl8pgfa8sxdd1m4sqhnpbx-python3.13-langgraph-1.2.11 \
  /nix/store/mnk137liwha3i1yabr8667hbhb04iaxh-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/cs4g4dqx3glak573d9whizwlfi5cqbqi-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/hixqp0b8h8d6nkjsypi6pw26mg35l8w1-python3.13-databricks-sdk-0.140.0 \
  /nix/store/0zmpsqzd6jnipip3gy1xdwgqwnzmn7ad-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/8jr1qm60zvglfyyy51zxf7zwp9q9v9wv-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/h028gwlcph58v8h4w1bayc6s1l2j7kyz-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/m9sb7ga2iynl70pn913bs5qarik9yvgn-python3.13-langchain-sail-0.2.1 \
  /nix/store/v2rikchn2zaa3427q5n8sb6qmqbwng4h-python3.14-langchain-xai-1.3.0 \
  /nix/store/ck75s5r93q4asa1cv1dmv5vd71wq3p4z-python3.14-langchain-1.4.2 \
  /nix/store/gdg4sqin6l8bwd7pjrpfay8wc45hkpq4-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/5p142rfsqsinzf9gcxak800jai2bc8sc-python3.14-langgraph-prebuilt-1.1.0 \
  /nix/store/qg70ssywjvr17y7hnh7ssqba2a0qwpp3-python3.14-langchain-sail-0.2.1 \
  /nix/store/9502sglxcwx7xwk855ssf55y254sir0q-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/zppfj4w40ij98q7bd45lxangbskayj5l-python3.13-mlflow-3.17.1-dist \
  /nix/store/41w2m7s9xich9r6509h0a2j9nfvamnnr-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/05wmykba9831i9wznld33h2nl670vjkb-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/r2lmr94wi00l5nflpv9bzb5m2x5a1s3x-python3.13-langgraph-prebuilt-1.1.0 \
  /nix/store/chzlvw8y3qgczifldihg9hrfgybj8r5a-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/my8rl3nvanlzsdrr9r4snx0j1qc6131q-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/dhh0r0v0plp1ksar6vsq0f0y3gs1svcv-python3.14-mlflow-3.17.1-dist \
  /nix/store/84c02rqhbr7xmqyq5d4hpjgc45zhwv3h-python3.13-nemo-relay-0.11.1-dist \
  /nix/store/xhjl7a37dqb5sfcgvmni7g9wsag08p7w-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/bz2sy12i7b3bm3qc4y2aa8g29z4s2y82-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/p7zg2dj38aj43vib9xagdzgqgdg0x7v2-python3.13-langgraph-1.2.11-dist \
  /nix/store/a5x9facg586hhirp2r6sc0qfcbcrrmbb-python3.14-langgraph-1.2.11-dist \
  /nix/store/dlkh19k0grf5srg6wa4avkmnrsr2k9kd-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/702ydmnnd66202lxdrsf4nyyd77mw2z4-python3.14-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/6l9mfwkjf8fm9arl1vankp505x8jy2jw-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/wmfk4v9pbcdi6alrzv6vdm4f3pknlgl2-python3.13-mlflow-3.17.1 \
  /nix/store/r583s2gfn2p71qgbrl1075pf7ir8mgg7-open-webui-0.13.3-dist \
  /nix/store/2ns0sbpy5szqf8ydaxvf9qbwwayb7bfr-python3.14-mlflow-3.17.1 \
  /nix/store/wpxakxaqmzhysa9l3k9bn6m5wvfmgb8c-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/r1x0r0wqyw6akwjlmqs1dfi4r92x1js6-python3.14-langchain-openai-1.6.2 \
  /nix/store/r2ff0v9czk1j5sz0my6cjjar1b8a9rvj-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/nsafcha5z6yp618aii9vxp1gjhmsrrjs-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/bc3a6qyp3sn61264qa1w2004pz4nf478-python3.13-langgraph-sdk-0.4.14-dist \
  /nix/store/9cfrsggamy9827hzb31j0ma6igwkgarb-python3.13-langchain-1.4.2-dist \
  /nix/store/kdx0yd99f1m666bf3vh79qsn0w01yg0v-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/rmm86zqygh2z6vpldnm3k0z1di7957qg-python3.14-langgraph-sdk-0.4.14-dist \
  /nix/store/3619rljclzcc7kg9b89970nqzid6kwxq-python3.14-nemo-relay-0.11.1-dist \
  /nix/store/2iafvi52yk4sdyf0gxz456gilkb32ng2-open-webui-0.13.3 \
  /nix/store/k1m07zi7lgq865ab9mqq3374x8zarz08-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/k45i237qx6yjqnzmybrpjb6pqrcvrg6a-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/z5066w6sk51gb9yfsy74jfr9dhjk87k4-python3.13-langgraph-prebuilt-1.1.0-dist \
  /nix/store/drmwscxcbp6chvpd6b96l5ccq1icrbdh-python3.13-mmengine-0.10.7-dist \
  /nix/store/x4s6nw17dmd0zxywldjha4laqb298x19-python3.13-langchain-xai-1.3.0 \
  /nix/store/zysygyw1jppf0ywhwfkzkys9dxn2b90r-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/86y5x1fc3rv8mqqmdhw5pf5vfpy69y6y-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/01gmqkzyyv4r7kmpjrr2sv0d8v10kyn4-python3.14-nemo-relay-0.11.1 \
  /nix/store/z6x6vjpvammyfv67acj44fzln0x8abbd-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/qlw6whvm7x8y0ymmgqd77msi8dsq5i5k-python3.13-langchain-community-0.4.2 \
  /nix/store/vwai3bdmg16z64nhlx5psbhlrqahlh5d-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/lq2a8f7lrg68k5a9q4ppzbmrm5j1vpk8-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/qgmj55mqha60vzszzhixkbawfm124gda-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/sy395lpyk0q9jhjmybplwq3z0rj6rfa5-python3.14-langgraph-1.2.11 \
  /nix/store/qk17ximbqvlm35kj1699pbgqw825scjz-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/9pxmgzgpkaf7pbkyrqpa2jsmbg2f5n6l-python3.14-langchain-classic-1.0.8 \
  /nix/store/pnv39nxw61ff2bvhjil5r2srsmszz6fg-python3.14-langgraph-cli-0.4.42 \
  /nix/store/clz8znhmflfdxfpz2wv4kj6bv8spaqq9-python3.13-langgraph-cli-0.4.42-dist \
  /nix/store/f6srmalvsfpyippiy4gnzn07n07ysx30-python3.14-databricks-sdk-0.140.0 \
  /nix/store/56i6s9j9cvg6b5fam2n02dj2lp86hgd4-python3.14-langgraph-runtime-inmem-0.37.1 \
  /nix/store/yvdilnzaf5r6bsf9mc8dqjh9l45m9wb1-python3.14-langgraph-prebuilt-1.1.0-dist \
  /nix/store/h79q92ici0dsgqdjp4dhblj0204qs4yy-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/czmmzfk22ngiiny5320d8f09ac76baqn-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/8p81cjp2fqyszvj9ssb1vkpj9qmn2gwh-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/sdwwszd80f75s4zsx7xlc26gvl50w16j-python3.13-mmengine-0.10.7 \
  /nix/store/z28bjxxjdmi6rh8cpys7clv0lf46m274-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/i6knngz5d1qvdcmgsmgli9i4n8a5dxsc-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/d9c6qyi8m58iypsa5p28glp97r941dfa-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/x2vfbk18j0aw4jz6czja7vkndaq2513q-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/hc1yvyk59yq4xzg4xxm15hl4bazxqjcf-python3.14-langchain-community-0.4.2-dist \
  /nix/store/i2ha8aqism1g07fns8iv8a17d39vrhmv-python3.14-langchain-community-0.4.2 \
  /nix/store/ccka36h3aibjrv7a93xljymjpn4fkxx1-python3.13-langchain-aws-1.7.8 \
  /nix/store/ayg2pskf7439lhb3i0dhwybqxw9qx7qf-python3.14-langgraph-cli-0.4.42 \
  /nix/store/q9nzv2p3rxp1aqmvbsrjdy0fsv7h321c-python3.13-langgraph-runtime-inmem-0.37.1 \
  /nix/store/6fhivfi40igis1wgii31vk9l0llbk58z-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/akhjq1yq3f5rsy467fvlcl7b6gxa07s6-python3.13-langgraph-cli-0.4.42 \
  /nix/store/v5c9ldi6p1nb67q6f67n8vs4bz35b0q8-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/iy2nzrq0sjxgpkb0aryngivhs9i6fnxy-python3.13-langchain-openai-1.6.2 \
  /nix/store/yya84n42hj4jsvy9w8lvaf3dhbh0hsy8-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/71n8d13811hv588p5sql7c9fj5gw6319-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/fgjqjdwhxrybpv5hff3jidmm6d1d02h9-python3.14-mlflow-3.17.1 \
  /nix/store/kz6m6gv046fp51za9ncwrhiw68xcmhx8-python3.13-langchain-community-0.4.2-dist \
  /nix/store/vax8kgzmw4rrj6d05s386960kyl2d77k-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/79j56gfyqmjslwhlvh9spnwbc4xcsbbk-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/94a8ll1rbq4x27j9fzq6yjzr7awkzssi-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/fhyi5cyxwbw9p79kbyc81xw8jmw77fl0-python3.14-langchain-aws-1.7.8 \
  /nix/store/1bvlv8sdv40aldaa3a8b05lf895a81c5-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/4b6gad1d37ngcnrbynbbkbl7fqsjk101-python3.14-mmengine-0.10.7 \
  /nix/store/2agyv0xglxrnqajmx5g855q3hqyh0yv5-python3.14-langchain-1.4.2-dist \
  /nix/store/bvi4fxzc0vgxyvbqcbq4ha8lm4dj6b2b-python3.14-langchain-deepseek-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7krnrx8998dnxzjndr15qr0hwg09pf2h-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/ij08pcnrk0vybqf959s0gj4ww8n90ilh-python3.14-mlflow-3.17.1-dist \
  /nix/store/rk15fh0r2c3xvmgkpdcliww9qq31v0rx-python3.14-langchain-openai-1.6.2 \
  /nix/store/ikwvv6rvl4hiq3dr6w3qlp7yc96wv6ki-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/s6vnajvzs7ybfyqb59n2rvkc5z5qbw3g-python3.14-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/4klla7hmnb3rjzas1yd8s1b3176i8h1n-python3.13-langchain-sail-0.2.1 \
  /nix/store/9w16h182hpdmr5ya2m4a5yp6mlswyjz4-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/g4qhmrpjy2k0r57rqanawycidqqn8wfh-python3.13-langgraph-cli-0.4.42-dist \
  /nix/store/xii0dpf8xypsjd8hn6csb51512n91jll-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/3x2xlh0y3sfdsiic5dx4lcbib7h1qs5b-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/gpmwjmdrjjacxq488y5y95lr41mq9fk3-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/p89ik4i59wjni9hx42v99185689q43bb-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/xvamnysrkfs5h9z3xrn7gvxp7v1m2is9-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/a32fpm9s8dghjbwg3l2k57zn22w4kxdq-python3.14-langchain-community-0.4.2-dist \
  /nix/store/rsl6s912v7722sw5n1z5bk5smhykqy87-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/xjiinafgmk2wv0qx19k1p8yx78m3ccm7-python3.14-databricks-sdk-0.140.0 \
  /nix/store/aa8ww5rqcx10341ha4d5p980dfbp0riv-python3.14-langgraph-cli-0.4.42 \
  /nix/store/vmd0v50dyvq8alfdhrp14y7sky1ynhgd-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/ddwzvwbap6428wp18y837ybd1y2siv86-python3.13-langchain-openai-1.6.2 \
  /nix/store/1dcxb9b8j5v5k3bl2xyg3f6afgl26sdq-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/x3s23hbvyiq7cnp11jzmm8ff5c98zwd5-python3.14-langchain-sail-0.2.1 \
  /nix/store/shz2jpgq30db678vr23zfd2z5vxyj9zw-python3.14-langgraph-sdk-0.4.14-dist \
  /nix/store/ra9py943i5505y966259k9rpb7z42cgn-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/r7p7s5mgzfvvr8wpqsrmwz8pag182qw9-python3.13-mmengine-0.10.7 \
  /nix/store/yjh1l6bx9d8239fy0rlndcaq822lldgd-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/s1sppl4bh7yvbxl7i1bydwwq7d3j1vyj-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/9ynv5nff405wjnkjksirs6wqdvazz82n-python3.14-langchain-1.4.2-dist \
  /nix/store/6f2rlmkf3fy31465i90wnldk6ij0q4dc-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/r7kpcwrll8chzijvs6s0k71hn51r905m-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/i43ha8jyn0nzglpf5xv7mx9svv41zf0m-python3.14-mmengine-0.10.7-dist \
  /nix/store/xp57c7a9mf4mxlk9q5287g8w5xprdwmm-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/cahsvddl7hxn863xmi645dkr8178wnp1-python3.14-langgraph-sdk-0.4.14 \
  /nix/store/gx6jrxm1i2dkbamnxyyj2v18p0xx7snf-python3.14-mlflow-3.17.1 \
  /nix/store/j5fhyx0hb73gv2yrfhb633csc3byb78c-python3.14-mlflow-3.17.1 \
  /nix/store/vcsi3arw8qrzyjgshipvkir75z1552kn-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/w720jhmndj3s50dj3wxgcabji7vz1s5r-python3.14-langgraph-prebuilt-1.1.0-dist \
  /nix/store/qy7vyw72360w3mkgm1i7wi41y3zsqv76-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/bjbkqlmlw6bx5fk3jp37yydwaa6223wz-python3.14-nemo-relay-0.11.1 \
  /nix/store/nkw7zpf5n6246y67d37wdapdixpk3whh-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/3gijqwxi8ddd2mn07dv6jmb5h0iirki6-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/n12jkykw0gga54cix1cbfr6mlcsdhzfb-python3.13-langchain-classic-1.0.8 \
  /nix/store/yaaaiblizxbyjyjd41zbbc9aq9aijpd7-python3.13-mmengine-0.10.7-dist \
  /nix/store/zd95ckawifmzdk78sbf6vhhdwgyc9pwx-python3.14-nemo-relay-0.11.1-dist \
  /nix/store/iq5v76bm7gjw3vmlsbkmcx59zfd1ijq6-python3.13-langgraph-sdk-0.4.14-dist \
  /nix/store/xmq6ig43q9xkwl370aqzp5jr7vlxsgg8-python3.13-mlflow-3.17.1 \
  /nix/store/b018rjikvv09hrfaqdxbwffa2wrk27ja-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/4i4vf6fhmffdyw1qh2c85sp38mnzrcfx-python3.13-langchain-community-0.4.2 \
  /nix/store/6hbvnbx21hsjdfvw4q98xvjzyf7k8ar4-python3.14-mmengine-0.10.7 \
  /nix/store/bhb8l4g4q8pfi536f7sjqrxb0gvj0rjr-python3.13-mlflow-3.17.1-dist \
  /nix/store/1hh7m1s3jyhhfmcx6rm1888r18yrvpdd-python3.14-langgraph-1.2.11 \
  /nix/store/i63kl0ay34d4as6a99caj1rq30sywypy-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/jkgp8xxbsi8kzcf5qrlqy8632zv8072p-python3.13-langgraph-1.2.11 \
  /nix/store/qrviwrll5xvs2cyiasqvr691jzf1gx9h-python3.14-langchain-xai-1.3.0 \
  /nix/store/d3315h3iyq2ili48q7rkfc0rvy8rkjrk-python3.14-langgraph-cli-0.4.42 \
  /nix/store/8rn99vsm0yhdk6svngfvrgqv381k6psl-python3.13-langgraph-1.2.11-dist \
  /nix/store/7d6yjzghslad5h5bnh39kjb7nv04zgv5-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/fhyjjxf6l9v2fc40kcjlk5dmwnj96s19-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/sz8236i6cb2f0brfbh6477ricv7axws0-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/3f1daf3a5iap9w308fzqkdj5i1ishgjd-python3.14-langgraph-runtime-inmem-0.37.1 \
  /nix/store/2hkm8238fqix15ipklbwpqaskjmf0x0s-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/p54gyd8j1hsjrmjdsczc6nqc9xdyzhic-open-webui-0.13.3-dist \
  /nix/store/dcs6npgxnd769nczh7skk931mmlsw1mq-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/awqkpwl4lsmc1jacpgbnqk1dfp3az8v9-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/f6xv8ka9jqyh6qdc2cp1c4klc0b7y7sl-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/cdg61fh6w8r2r4l1ymrlqa1dhzfb4019-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/8bqg64y4llz64j6q77hlx30fb3jy9hf5-python3.13-langchain-1.4.2-dist \
  /nix/store/4cwq0rmjy4ij6mwrgd4byq3znwlmm703-python3.13-langgraph-runtime-inmem-0.37.1 \
  /nix/store/jzjangmiiivr1w3vbrj2g2w85ygyh82a-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/sfspy9xl6fafmq2rrlrkn6bksip3n8c8-python3.13-langchain-community-0.4.2-dist \
  /nix/store/dk2s5q9517xh0klwgbhvp24ip2s615z8-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/dr9byvr4pyxd26a2w4b5k21lzgsfdk0y-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/ya049dfva3s3r3l4wf2dbsk4ypdsgbli-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/6cfg4wndq0r05ysrh8zw1lp89scw7zzl-python3.13-langgraph-cli-0.4.42 \
  /nix/store/j7yia9ij0s8ylrgja705xxbjj4w4dcva-python3.13-nemo-relay-0.11.1 \
  /nix/store/3sp73jgkbm20ks9y5n4jk76jvl0rngx5-python3.14-langchain-1.4.2 \
  /nix/store/h65iwj2cqbp2n16w450m2vlvi66pnz37-python3.13-langgraph-sdk-0.4.14 \
  /nix/store/zmvmj76wf9wcimcpbq47xpk8wa04dj6h-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/31zdwmnyy9cg1brz3k0j9zg2w7ggns4h-open-webui-0.13.3 \
  /nix/store/1nvnvf4xkby0177fl9z18ks2h459c0h8-python3.13-langgraph-prebuilt-1.1.0-dist \
  /nix/store/19cbazc6rkpqx4m4rddqz738sw0j2c84-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/ddv7xpp3g52v57fd7qbxn25pabwmd20g-python3.13-langchain-aws-1.7.8 \
  /nix/store/fnj699ld04688bmlqpil4naza8hgddrh-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/j2saghrq6j35h8az7lz1pmk0vl22dqbv-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/v2jlp42a0gydzlwmj55svblqkppk7fax-python3.14-langchain-community-0.4.2 \
  /nix/store/vw1kz2hvv23z4gys89w1my5k022n3690-python3.13-langchain-1.4.2 \
  /nix/store/idaymwz8dfphgj2d0qdh2iypmj55qc88-python3.14-langchain-classic-1.0.8 \
  /nix/store/h5q502s8w1j1jm5lfs9rkvn8fqkllvv3-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/wd2zaq9m2nmfxf1ad9w1ylq9praf7gvw-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/2mmm6i6cbxipp37wclnwgxg5r7fh83pq-python3.14-langchain-aws-1.7.8 \
  /nix/store/sr4iwhq9v5gfn2wm98955qw9zx07f1i2-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/l22jdj96wkcg6h5a71hfyc6fkm6x66lm-python3.13-databricks-sdk-0.140.0 \
  /nix/store/05y757amcgjp8q4jys6b7grzw5prfl0i-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/hmhwpbnimys3cdrf070qym93x1j4qai2-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/kb6w3x4sh5jifip2j0dyv60cbp9iwyky-python3.13-langchain-xai-1.3.0 \
  /nix/store/d73983x8wd9057ildni414vqh5rl5amn-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/5k8qarnrmvn4iq719m8kwlc84pm38mwf-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/0cl4ihn19xb2blfy344nkhp7dq10ygdg-python3.14-langgraph-prebuilt-1.1.0 \
  /nix/store/q6rrnxkya3pw7k5j5d364c29wxyzkvgm-python3.13-langgraph-prebuilt-1.1.0 \
  /nix/store/597ksbq5kmflq88664hhbb9yycmga834-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/j16j71jdj3fg98bn96gmv2n3c12xr7nf-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/bx7ix7i2lb5wvk6jzihwgcd3q566xll2-python3.13-nemo-relay-0.11.1-dist \
  /nix/store/4a8w2gr1d5h75i785ybwxm27ylmab2dg-python3.14-mlflow-3.17.1-dist \
  /nix/store/z8d5wha4qybq8z09280labjywnsddp1l-python3.14-langgraph-1.2.11-dist \
  /nix/store/ck8rianxqkgi77v67q87k9ydr8qxphak-python3.13-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/dj674fi9x5fkcmxqrny7ygl8hlb9qlrl-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/2ryim5nfjqrbbkh9lg14fnc568nlbw35-python3.14-langgraph-checkpoint-mongodb-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mgwlskfl5shy0gaf27chkcacjxmhr5b3-python3.14-langchain-1.4.2 \
  /nix/store/mjwiy7kd5cdi5iqhdkhm06av70cf76gj-python3.13-langchain-sail-0.2.1-dist \
  /nix/store/7pw9w3dx8csm28cjxdbpdqxsd8vghxnr-python3.14-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/bh639c2x99s8gbxvhc10y84cmpcxzy9j-python3.14-langgraph-1.2.11 \
  /nix/store/yx913aabbh1lcpnvm96qndf2zqx242nz-python3.13-mlflow-tracing-3.17.1 \
  /nix/store/0bndsclvijnxa37ws21hph89086lbx9n-python3.14-mlflow-skinny-3.17.1-dist \
  /nix/store/wi536mmfg92yn9jf5ih6xwnj61j5y8ad-python3.13-databricks-sdk-0.140.0-dist \
  /nix/store/97pbvfjz6hcqfip6hrymbk0slgwdnxzh-python3.14-langchain-community-0.4.2-dist \
  /nix/store/b3gprmngdq3fqykggc88961rjw1dscim-python3.13-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/vp2azd3py563drbcd04gxrzd4bjc7cjd-python3.13-langchain-anthropic-1.7.2 \
  /nix/store/9zb8bhimcy194zjw9j4ikl1mjf9p6cd7-python3.14-mmengine-0.10.7-dist \
  /nix/store/2gzvdyyr1ysxldvsjnxx3qr8v0kl5z19-python3.14-mlflow-tracing-3.17.1 \
  /nix/store/5shqdnrg5zn8az8plqc60nyc3748fvph-python3.13-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/x62higzj1p5nxkgpclhrdgy6z68hbhqx-python3.13-mmengine-0.10.7-dist \
  /nix/store/3bg3frfjmhdlyy6g5q6ky820d4fz5whq-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/8c91iil0wrijlrvfi011vh47bg3x4ch9-python3.13-langgraph-runtime-inmem-0.37.1-dist \
  /nix/store/n2ixvlqshvmb6cgvjwskaym5jv4rnrcj-python3.13-mmengine-0.10.7 \
  /nix/store/d59rk19pp86g7van11zvihx749jzrzj7-python3.14-langgraph-store-mongodb-0.4.0-dist \
  /nix/store/zlahsxiwr4h6vqp9m84vkn75ywavp94j-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/lczmqzw2biaax9j4w0ay8ycqhy3hj486-python3.13-mlflow-skinny-3.17.1-dist \
  /nix/store/9gcc5pmfpcp1lvbag2s24ngx74qa85lk-python3.14-langgraph-runtime-inmem-0.37.1 \
  /nix/store/hiydiykkvvp8b6lh4ffxnc05d1npk08f-python3.14-langgraph-cli-0.4.42 \
  /nix/store/x89p1x72dcc1kmc05ksrd2x56dqnkngs-python3.14-langchain-community-0.4.2 \
  /nix/store/awag9mly197989gqvkmw9hn3blv5vg96-python3.13-langchain-anthropic-1.7.2-dist \
  /nix/store/3366pgiccznzcjnnqpxw0qq7ywgpm0ls-python3.13-langgraph-cli-0.4.42 \
  /nix/store/waszzq1ap32p0nlczip0nd3d60ad6ri2-python3.14-langgraph-cli-0.4.42 \
  /nix/store/sl92h9xkjh0yinfnchp2k8azz05nfrh3-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/c0pz6szzsrfkwlshj6v286kwv50bqs0f-python3.13-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/zl0vxhj2crk5bv0c8njmbdl2b7dyx7vw-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/c1dn3vpbwndxjznazhgaab74nmw4aql6-python3.13-mlflow-3.17.1-dist \
  /nix/store/zs7arlycqivbvnwss0mfaixk5yzd1wlz-python3.13-langchain-mongodb-0.12.1-dist \
  /nix/store/a3zp8sqa1zckmyvkrxbr2nlsadzw6pja-python3.13-mlflow-tracing-3.17.1-dist \
  /nix/store/x67djx8ry1yg8l1s21avp7qwhpbn8k4j-python3.14-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/y37bz1mlwiyj30kpk3580jkk242dlyls-python3.14-databricks-sdk-0.140.0 \
  /nix/store/3i0h94nvxaq98sghvz3cfivlaj3x27rm-python3.14-mlflow-3.17.1-dist \
  /nix/store/s7c33g5jch59zshnflsmlf1xi61j40af-python3.14-langchain-sail-0.2.1 \
  /nix/store/l2sjn5yynsj5grxba9jvvlnv9vx2w5rp-python3.14-langchain-anthropic-1.7.2-dist \
  /nix/store/1n8bbnz23wm9ghvg07xagib484dwg4g0-python3.14-langgraph-sdk-0.4.14-dist \
  /nix/store/xpfc66mw7whz5nq5d2c3jvvil4pxr1ni-python3.14-mlflow-3.17.1 \
  /nix/store/18n04d5glbdfp82fhw5bgfxx02byn7jx-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/hprylg1nll9vc9rbgzhdc884aqkdxqcj-python3.13-langchain-sail-0.2.1 \
  /nix/store/0xbnvqjv44wj8r61mvsfh0bnss5syk2k-python3.14-nemo-relay-0.11.1 \
  /nix/store/fv6vpahyz00rf9pkk71m5gm44bhvk20g-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/y41by3km32yq3d8krrmdqnfyy86hi22a-python3.13-langchain-xai-1.3.0-dist \
  /nix/store/dhc4ym5chsxa2dl7pkz5nrw148kn90q8-python3.13-langgraph-cli-0.4.42-dist \
  /nix/store/ldwvbzyiwp2gnnl14cd2gnjq1k3sscn3-python3.14-langgraph-sdk-0.4.14 \
  /nix/store/72g0h1csn2i6gz0nlda2fszjjrd774ds-python3.13-langgraph-sdk-0.4.14 \
  /nix/store/7bq48p9gd3d0p4f9flzg216ynmahswyb-python3.13-databricks-sdk-0.140.0 \
  /nix/store/d84yyzds0lns2a1ilyzmvhlhdr620was-python3.13-langgraph-runtime-inmem-0.37.1 \
  /nix/store/zh7v8wfilix2zw9biirl3kcm96a4ys12-python3.13-langgraph-sdk-0.4.14-dist \
  /nix/store/dgkpir97pbjqqhqmb43x5ssdhxdpc794-python3.14-langchain-azure-dynamic-sessions-0.2.0-dist \
  /nix/store/99h8cpll63m79glyriwh1hglgpb2661i-python3.14-langchain-xai-1.3.0 \
  /nix/store/8dwqlgbfy8g67qr2pgk2f0xkcnv4f7qw-python3.13-mlflow-3.17.1 \
  /nix/store/x236ji7z83x8icwd0wldcc3va1spyfgp-python3.13-langchain-xai-1.3.0 \
  /nix/store/l52rclazd903idd1kxja4p0xc4p23rgl-python3.14-langchain-classic-1.0.8-dist \
  /nix/store/ysi5hh9q5gblp2wmringhgvxsi1qbwxx-python3.13-langgraph-1.2.11 \
  /nix/store/4mm5hmr5l0z74414xm4c66z1m6yy90lp-python3.13-langchain-community-0.4.2-dist \
  /nix/store/3mhqqadis24hi28ac84p3ig4sfsq8qr7-python3.13-langchain-1.4.2 \
  /nix/store/8pgvx5ffg4sswf624sl8xp1k8zqdw3kq-python3.14-langgraph-cli-0.4.42-dist \
  /nix/store/kfkgk4ai1f4222g944m5kx5fvzm554k4-python3.13-nemo-relay-0.11.1-dist \
  /nix/store/1vllkk9bwxccy5dl4rnhhgpb5ijdw86b-python3.14-langchain-xai-1.3.0-dist \
  /nix/store/95ynlz1nh4qvk3y05q08i9z682l9nan2-python3.13-langchain-community-0.4.2 \
  /nix/store/yzmzib62yazmcxralscg4ijrgqyqryp0-python3.13-langchain-aws-1.7.8-dist \
  /nix/store/a8phpmzxg6ridbv5c0ilh528bdsc1bg2-python3.13-langgraph-store-mongodb-0.4.0 \
  /nix/store/ldkzrwgspj9i583wkhvnjwgyfhc9g73d-python3.13-langchain-openai-1.6.2 \
  /nix/store/qp4cm6v9in2hacs80zl1q7zd9y5i11z3-python3.13-langchain-classic-1.0.8 \
  /nix/store/2z6v30hpqjx3b360z7wv55vjxs009mi0-python3.13-langchain-openai-1.6.2-dist \
  /nix/store/1lds2sshd78j1ax3na0kp917a7rcf6g9-python3.13-langchain-classic-1.0.8-dist \
  /nix/store/6bvg4fby3caq58g7b412prz9x5bkhga9-python3.14-langgraph-prebuilt-1.1.0 \
  /nix/store/30qf7r05xq026v4npbhppy5ap0jg6jyk-python3.14-mlflow-3.17.1-dist \
  /nix/store/aajaxvai5c34qhgvk39mg9dy3i3p627g-python3.14-langchain-azure-dynamic-sessions-0.2.0 \
  /nix/store/6a27aqf5cnac4j24dnlfsqm1qjaavyvl-python3.14-databricks-sdk-0.140.0-dist \
  /nix/store/7hmlw0aagfglqk1ikyzqfrqnlyx7qfqk-python3.13-sagemaker-mlflow-0.5.0-dist \
  /nix/store/5fjgv6lnxcjckdlckbq8yqczlgz1wbc1-python3.14-langchain-aws-1.7.8-dist \
  /nix/store/0az0d4gxyhlcn8wkv3qhzc3akqshfh42-python3.13-langgraph-prebuilt-1.1.0-dist \
  /nix/store/x96h4jgcbbp2min082qi34fs82x71llq-python3.13-sagemaker-mlflow-0.5.0 \
  /nix/store/6sas2fa4067qiy3gz78h4ywkw4cgysd9-python3.14-langchain-sail-0.2.1-dist \
  /nix/store/3qxcyifw6gbifi4wc4n6csacijrmwlil-python3.14-langchain-aws-1.7.8 \
  /nix/store/0wll5l8i1wg03q340wvcakysmknaj5kg-python3.13-langchain-aws-1.7.8 \
  /nix/store/fb9sw6xw9d9cfccvrdkrd74q7zipwxlr-python3.14-mmengine-0.10.7 \
  /nix/store/xl19l5xh119jjaka9f1lvz7si5s9arvl-python3.13-langgraph-prebuilt-1.1.0 \
  /nix/store/f98jazqiviqgy5j59z04knd4i57xy3iz-python3.14-langchain-anthropic-1.7.2 \
  /nix/store/w9gw7s0r2aa2mqbzn2jdb2y1nfs44vqv-python3.13-langchain-mongodb-0.12.1 \
  /nix/store/fxslbn14bgip4500nyq5mhw8dx4l2jbw-python3.13-mlflow-skinny-3.17.1 \
  /nix/store/d18yvdsz90arj6v6ih4qnk69mr7blh5k-python3.14-mlflow-3.17.1 \
  /nix/store/ffjr7i2jf2inm1zy5jx8hc3i8zir9v1a-python3.14-nemo-relay-0.11.1-dist \
  /nix/store/ksj4j8razinihfi2vv02ld4vbmjl8s1w-python3.14-mlflow-skinny-3.17.1 \
  /nix/store/lmsh89n3mn9f6yhp27asjdrlk1n3zqfh-python3.14-langchain-mongodb-0.12.1-dist \
  /nix/store/6lwaizpp4lp08b2hzqc8xwpr1r7lpfbf-python3.14-langchain-mongodb-0.12.1 \
  /nix/store/2x6v759za1q1cw8v5ww86k9mvlq0bbg1-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/685wmily8yy36mzfwmfxjlb9fniiywxf-open-webui-0.13.3 \
  /nix/store/pdmknq2yfsg6mbqwxfzc0ydxixppp026-python3.14-langgraph-store-mongodb-0.4.0 \
  /nix/store/gig7gwsjy0gsdf0554575z9vczl2dlzl-python3.14-langchain-openai-1.6.2-dist \
  /nix/store/a2w3xa6csw0kdniympb7lwfa2jzdrqmk-open-webui-0.13.3-dist \
  /nix/store/s13bd9ck1mw3klk20v83ix0cp9q83hb9-python3.14-langchain-openai-1.6.2 \
  /nix/store/dmn6ywcz2p972j2nvvfl87kyb33wlc2s-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/zkphsp6aj47nq128v12ccd13jqmynqxj-python3.13-langchain-1.4.2-dist \
  /nix/store/1gp30gzin7mhzw3mjdqgq0b2mkg58v05-python3.13-nemo-relay-0.11.1 \
  /nix/store/b0vy7idg7xzsvrmsfv81vg7haqf3csfa-python3.14-sagemaker-mlflow-0.5.0-dist \
  /nix/store/m2galfr0mpgcnykzi0gz89im2rn1433f-python3.14-langgraph-1.2.11-dist \
  /nix/store/4w8ppd8iimlz8ad5mmvczddfkq8dd04l-python3.14-mlflow-tracing-3.17.1-dist \
  /nix/store/r4bxxnn49cpiya8bfdrw996y7n0fa97d-python3.14-langgraph-prebuilt-1.1.0-dist \
  /nix/store/5rvy6hajgfkf8w3ii0bal12bm3w0grf5-python3.13-langgraph-1.2.11-dist \
  /nix/store/zbx7n1c2lcs5apl1f6ajl8dzlzlhmkfa-python3.14-sagemaker-mlflow-0.5.0 \
  /nix/store/qpi3crvmqlcrlhsqps6mpackghpk8wyx-python3.14-langchain-classic-1.0.8 \
  /nix/store/c077a4zjvmjfj18lw2rjaxfsnjyi7bpf-python3.14-langchain-1.4.2-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.daft
- python314Packages.daft
- python314Packages.mmcv

  :white_check_mark: 53 packages built:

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
- python313Packages.langgraph-sdk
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
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mlflow
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
- python314Packages.mmengine
- open-webui

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.daft
- python314Packages.daft
- python314Packages.mmcv

  :white_check_mark: 53 packages built:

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
- python313Packages.langgraph-sdk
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
- python314Packages.langgraph-sdk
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

  :white_check_mark: 53 packages built:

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
- python313Packages.langgraph-sdk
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
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmengine
- python314Packages.nemo-relay
- python314Packages.sagemaker-mlflow
