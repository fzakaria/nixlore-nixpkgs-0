From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cohere: 7.0.4 -> 7.0.5
Date: Sat, 31 Oct 2026 00:14:18 +0000
Message-ID: <541126.c6536322495@nixpkgs.nixlore.dev>
In-Reply-To: <541126@nixpkgs.nixlore.dev>
References: <541126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541126#issuecomment-6536322495
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 541126 --eval local`
Commit: [`84e087f4ee6cf7eea5db90620f0f8889bdb26aec`](https://github.com/NixOS/nixpkgs/commit/84e087f4ee6cf7eea5db90620f0f8889bdb26aec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84e087f4ee6cf7eea5db90620f0f8889bdb26aec..pull/541126/head))
Merge: [`8c774cbb391dd9bc1ac088f31b23183fd43be7c4`](https://github.com/NixOS/nixpkgs/commit/8c774cbb391dd9bc1ac088f31b23183fd43be7c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41137295102/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p94vlkzinpn6063s651qcnaw9vq0kw0z-python3.13-llmx-0.0.21a0 \
  /nix/store/1s0pdlbk9bpl99prbzaalxxks3mmglm4-python3.13-lida-0.0.14 \
  /nix/store/pynfi90f3ccyijpcrxjbd6aqg0pswji9-python3.13-speechrecognition-3.17.0-dist \
  /nix/store/i9pbl6j33f638s1ffrnixcinhhjhwxms-python3.14-markitdown-0.1.8-dist \
  /nix/store/dh3zxkxxl858r8bb8llmhgn7kkj3kb6q-python3.14-lida-0.0.14 \
  /nix/store/zdf28qcsybb8zbzmc6030593gw3615iz-python3.14-llmx-0.0.21a0 \
  /nix/store/dh1s38j6xmyz0v9xpcwxwgigknxl7vdy-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/fhhmiyxxnn6y4ck1hcgx0srhn1r54zpi-python3.14-speechrecognition-3.17.0 \
  /nix/store/vvcz4ivifhqznxsy31jf6fgid8zis968-python3.13-lacuscore-1.26.1-dist \
  /nix/store/1h5qzy8643sv95hvz05556dzqzrshym9-python3.13-llmx-0.0.21a0-dist \
  /nix/store/pk7kk1vj2lf53rcvpsqyavysbphhsr6n-python3.13-markitdown-0.1.8-dist \
  /nix/store/95hi0kbzg9qrr7k7jgxr79sgr4n2ikgl-python3.13-markitdown-0.1.8 \
  /nix/store/w6vwmnp1clnqfkakxdb5axspcvsnk2hz-python3.13-cohere-7.0.5-dist \
  /nix/store/333a31gl27icaqqq6hwfjbl5szpwir6k-lacus-1.14.0 \
  /nix/store/48r93h0canm696zrzlsrwxgalxz527if-python3.14-lacuscore-1.26.1-dist \
  /nix/store/bjqjvvwzvkjnip0l61d87y8nkq3rryvk-python3.13-lacuscore-1.26.1 \
  /nix/store/hjl8xbn5nzk4zwsbr8ch4k16gfk8s9l8-python3.14-tami4edgeapi-3.0-dist \
  /nix/store/j65ypg9wn0f0lymn1z84gc9y7sc5fn0r-python3.14-llmx-0.0.21a0-dist \
  /nix/store/v05a6li2frnyfwg9dn31n95q4m38nh5h-python3.14-markitdown-0.1.8-dist \
  /nix/store/lzmg2wgfwh797jf167ah8wr5hdj3r124-python3.13-pypasser-0.0.5 \
  /nix/store/r3zdbbsf31gwgnzg5frm7j7m1qxdmdf8-python3.14-llm-command-r-0.3.1-dist \
  /nix/store/dlal13amjpq84m8jmg2vic27f0xxgmj8-convertx-0.20.0 \
  /nix/store/9kzmmlmpb86k1vkzfx9f9lllwjmmpnjk-python3.13-llm-command-r-0.3.1 \
  /nix/store/fx8rlra63mb8xzxxk8v7h6clr0cs1hqi-python3.14-markitdown-0.1.8 \
  /nix/store/rd58hh5dkmfa8bq2mhn05jrh2qy7s874-python3.14-tami4edgeapi-3.0 \
  /nix/store/knf0dlc7r3x63m9fbawkska6hbm2g78w-markitdown-mcp-0.1.8 \
  /nix/store/2jb013r1g46nlic1ym2ha87b62yfsjlj-python3.14-lacuscore-1.26.1 \
  /nix/store/wnyc4g63grxl48jnlwjpqs8pmqx6caba-python3.14-pypasser-0.0.5 \
  /nix/store/lva9zpms285r1svj0xnbr0sa9wcvxj2k-python3.14-llm-command-r-0.3.1 \
  /nix/store/kf21i5z9xi5lb91j1f5mnvlqpcp3j6w6-python3.14-markitdown-0.1.8 \
  /nix/store/y797ik8zpm6p2b29wggjckxg60k6p3zl-python3.13-llm-command-r-0.3.1-dist \
  /nix/store/bly8vclg6svc08yg41kc0r118mfc9p4n-markitdown-mcp-0.1.8-dist \
  /nix/store/c333xy28zmpd0xvj4n1mix82qldrcmin-alpaca-9.2.5 \
  /nix/store/xkars87494z7y65fgbvyfpnivpm2wvs8-python3.14-lida-0.0.14-dist \
  /nix/store/8fvwyhmrxh1vxmg8lb08v13niag4rd0d-python3.14-speechrecognition-3.17.0-dist \
  /nix/store/rwlax99ipkjnghjfvfxagkyh7iqqiq4n-python3.13-tami4edgeapi-3.0 \
  /nix/store/crdif0yh0981gnrdxbk08wy9c9yzr6lp-python3.13-cohere-7.0.5 \
  /nix/store/gbvy6ff8h853c3y6wg0ii5r32yapvzz4-newelle-1.5.0 \
  /nix/store/vcnd3ns3n3fdjixr0xcw9rfx371dnqpp-homeassistant-test-tami4-2026.10.4 \
  /nix/store/wqj7nbhr4kds8nqkbdlqb72a6si65d07-python3.14-cohere-7.0.5 \
  /nix/store/1z6i58q9grlj3vvi5qficbpzkvk3drbp-gpt-cli-0.4.3 \
  /nix/store/4x1p8g9525mn9zdj1ayxlzb36r6w0qi9-lacus-1.14.0-dist \
  /nix/store/0wa210p1x5jcq72a1hk7v16ihdjm7zhv-python3.13-speechrecognition-3.17.0 \
  /nix/store/ngn66207m7xbwdyq9ilv7mrrqzkgpb03-python3.14-cohere-7.0.5-dist \
  /nix/store/0m76a0z7mq97683pn8fpjwbi1igjga8n-python3.13-pypasser-0.0.5-dist \
  /nix/store/8r3026n5qa4z46s0mk17m6anjrbasigy-python3.14-pypasser-0.0.5-dist \
  /nix/store/rw5irj639yvyhgf0hpg0d87glqfakrkm-python3.13-lida-0.0.14-dist \
  /nix/store/hm16zyg810vkm3kjgq8hmjr16npbjj1p-gpt-cli-0.4.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkadl73r4lg2cvjxijdif3ax62immxp9-python3.14-pypasser-0.0.5 \
  /nix/store/8xwks96w11wsjngd095p9zb8w7gdhyc9-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/0v7pxwp38kxb5ir8jpc3k08jlmkhzfz2-lacus-1.14.0-dist \
  /nix/store/3fbk1jwna6gmi34aqy01i7x9wn2p528s-python3.14-llmx-0.0.21a0-dist \
  /nix/store/y7sgx266lakhs6k6vzcf5w5fg1vzanxn-python3.13-lida-0.0.14-dist \
  /nix/store/z03bz9nlybg4l2677g651pgs5qkxw2m9-newelle-1.5.0 \
  /nix/store/dlqk1lnzq9v9fr9mr7vdah0gb2xnv3wr-python3.14-cohere-7.0.5 \
  /nix/store/wxyhy5kl1w8a54bsqqkfhgkqs5yx8vcm-python3.14-pypasser-0.0.5-dist \
  /nix/store/753ha3jvb32rc903ljrcbclv41kds96z-python3.13-llm-command-r-0.3.1-dist \
  /nix/store/7z4jq25mnclx4y35bmzc7hdlx1cskfxm-python3.13-llm-command-r-0.3.1 \
  /nix/store/qgr3c7bnpxsld43qxypc390960x5yz9h-python3.13-llmx-0.0.21a0 \
  /nix/store/8pz62qbgsyc3b9wf3x8l11z22cxpys0k-markitdown-mcp-0.1.8-dist \
  /nix/store/cl42s41lr06wnci5fs6hy80ynv2mj2f2-python3.13-lacuscore-1.26.1 \
  /nix/store/s0zq2x2nh7ah8asg1pscv4s85xg2zs8k-gpt-cli-0.4.3 \
  /nix/store/dbyjim9lb3jz3izdcjacwf6nj9ngwdy7-python3.13-lacuscore-1.26.1-dist \
  /nix/store/qilsyizjkcazbxygy4wbq6ymdkdd5ys2-python3.13-pypasser-0.0.5 \
  /nix/store/a6d19zivh7cpgcy0z5spbnpckky8hji7-python3.14-speechrecognition-3.17.0-dist \
  /nix/store/qkcn581hpsmqg8ny1mihjpa499s9wlc8-python3.13-cohere-7.0.5 \
  /nix/store/qikdh8pvrhags26jala6gg5rmcw5hr91-convertx-0.20.0 \
  /nix/store/05j7b75y3j34dshfdd17hmhgyninhfi8-python3.14-lida-0.0.14 \
  /nix/store/9hvp81dv9raf1jm8q2liramqcn3zdmzx-python3.14-lacuscore-1.26.1-dist \
  /nix/store/50pafglkjc01lyxbabp03mampkdfmgkk-lacus-1.14.0 \
  /nix/store/fsrvb1yq8s67nm7633rkdpii3z0344ck-python3.13-pypasser-0.0.5-dist \
  /nix/store/fn18v725ipbr506zvxfc25hbc5blf31r-python3.13-llmx-0.0.21a0-dist \
  /nix/store/nm2h4czykila47rz6dl0sl9lwpz3bsz5-python3.13-speechrecognition-3.17.0-dist \
  /nix/store/4q3hgmgmis8spnqn6q9m8d3vyziwxd1y-python3.14-tami4edgeapi-3.0-dist \
  /nix/store/lsfnngx9nf3594zqsaxs2abwzzm5zb9p-python3.13-tami4edgeapi-3.0 \
  /nix/store/cbk72hmmnlf2mq5p2xqlazdisiyy4v0k-python3.14-llm-command-r-0.3.1 \
  /nix/store/0zry2bfhv1ndqdcllampc9sgds6f7g07-python3.13-cohere-7.0.5-dist \
  /nix/store/vdxrysdim3xq8b5bvcjs04822mzwdzw7-markitdown-mcp-0.1.8 \
  /nix/store/pavlg6n9wnq4x2v3yym2xjdjc37jc10b-homeassistant-test-tami4-2026.10.4 \
  /nix/store/j04k3574ymgd2bd6hfgq98hj08bqccan-python3.14-lacuscore-1.26.1 \
  /nix/store/5lddpl939wy5rcyx00dixvbqb2996x3d-python3.13-speechrecognition-3.17.0 \
  /nix/store/a1695xf106zik5sg59ksf6y0izfa3x0x-python3.14-llmx-0.0.21a0 \
  /nix/store/gbv380vb3rm1rb8z74z88573y46aj47j-python3.14-llm-command-r-0.3.1-dist \
  /nix/store/6alsgzlqk8lp7fywv0szzwa50gjp2jfm-python3.14-cohere-7.0.5-dist \
  /nix/store/v411qrk1g24s8v3qih0yva520w18gp0d-python3.14-speechrecognition-3.17.0 \
  /nix/store/zz4spa4qcpl84cq5vx10c7spik7cppgg-python3.14-tami4edgeapi-3.0 \
  /nix/store/cirz0g1n5cr7yj63lqd9r27p0ycf3bvf-gpt-cli-0.4.3-dist \
  /nix/store/1fma35as1sapc5rdq13ygbc55337nv7q-python3.14-lida-0.0.14-dist \
  /nix/store/byhbm539n0lb2r2fr8bdadaz7l7ji7d0-python3.13-lida-0.0.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28n4kf1a4ks06802zc5c10glzdh6w77w-python3.13-tami4edgeapi-3.0-dist \
  /nix/store/21h859kix9jlw8r53zwkfpw5sm0p7ziy-python3.14-markitdown-0.1.8 \
  /nix/store/qawfdmpknhszgdchjzhyv9rnzk7gy0q2-python3.13-speechrecognition-3.17.0-dist \
  /nix/store/0vifrf1s9l3334frgmaj62niwfkdw477-markitdown-mcp-0.1.8 \
  /nix/store/80s0bk4jjjl3ijnlg7c284akl8npcpjz-lacus-1.14.0-dist \
  /nix/store/2yv0nmr5yn4visc3piabrydrzs7231rf-python3.14-tami4edgeapi-3.0 \
  /nix/store/igdhdm7g4vvy67zxizr01anm6b0k5fj8-python3.13-pypasser-0.0.5 \
  /nix/store/bmlihi2x77yzi9pllvsj2qzzpiwqyw1w-python3.14-markitdown-0.1.8 \
  /nix/store/21ib4wxk40wdhia7cyvxx58vx0wxfb7k-python3.13-pypasser-0.0.5-dist \
  /nix/store/vhhayrkj57vfg9zrb50vvq5kvj4bjfny-python3.14-pypasser-0.0.5-dist \
  /nix/store/vdridjqwg5nzqqpl4xi3hsl5s3riqh1v-python3.13-llmx-0.0.21a0 \
  /nix/store/g8q4g2y9xmsdhx50my7gdz6i8yygppbr-python3.14-markitdown-0.1.8-dist \
  /nix/store/vyhbwnlyaq4ch9x55c89m50pldqhdj2z-python3.14-tami4edgeapi-3.0-dist \
  /nix/store/1apbdwcs6rvij433i1ns55lr1ksljpr1-python3.14-cohere-7.0.5-dist \
  /nix/store/k46fyhcc4mlzxmq9sq0whldba29wa306-python3.13-speechrecognition-3.17.0 \
  /nix/store/zy80fx7ldjsw8r9ikhnlzya70j41wm29-gpt-cli-0.4.3-dist \
  /nix/store/bwp1gwjn7sg0vcbqg0x71wn4yqj5m0zx-python3.14-llm-command-r-0.3.1-dist \
  /nix/store/pgjf7nqq6l718ydqw286gma8nki93g85-python3.13-lacuscore-1.26.1-dist \
  /nix/store/cvnjpqlg58h54gcsmrplqksl90nzw7ng-python3.13-lacuscore-1.26.1 \
  /nix/store/hmgks8r1ch6mvghrnqaxrqa70347nm04-python3.14-llmx-0.0.21a0-dist \
  /nix/store/kp01xqxr4nc6s3gdd267hw1z8j21parg-python3.14-llm-command-r-0.3.1 \
  /nix/store/agjxs8a19d0zsydf284308yapb8vlbx4-lacus-1.14.0 \
  /nix/store/0fh1b6ixzb791qjr9xh2lsv0marmdyhs-python3.13-llm-command-r-0.3.1 \
  /nix/store/91snzxkikqnh67xbdlcn7d2dlxj0pqqc-gpt-cli-0.4.3 \
  /nix/store/jrm3avf6ihy961aba5wxj2bvapgpmkbx-python3.13-llm-command-r-0.3.1-dist \
  /nix/store/aggjkfpzcnp8nh6d5ymyg44bjis64sif-python3.13-markitdown-0.1.8-dist \
  /nix/store/2v2w9p97imi20ff9jri22smdisfjd9gi-python3.14-lacuscore-1.26.1-dist \
  /nix/store/vw0lcnmk2vmqs7vbxqbgd2q6wjk016fm-python3.14-cohere-7.0.5 \
  /nix/store/kp0k8kd4hb5bdn57kmrxvaxrfsvjjvli-python3.13-llmx-0.0.21a0-dist \
  /nix/store/qs09mz6hmijzf213fi2wwqpxp9rap1qg-python3.14-llmx-0.0.21a0 \
  /nix/store/dwgzl0y1hms1g9l9xh6l00md1primbg7-python3.14-lacuscore-1.26.1 \
  /nix/store/3z9qqy077bmhsa156axixksiacl7n83h-python3.13-tami4edgeapi-3.0 \
  /nix/store/hp6b3bnishdcq66nwiqrhsmvfh9lcyp0-markitdown-mcp-0.1.8-dist \
  /nix/store/9m3rv05mpbz789bjvgcb80w900zlq81w-python3.14-speechrecognition-3.17.0-dist \
  /nix/store/ay4i6wkv881w372540ap4cxvmyx32f18-python3.14-pypasser-0.0.5 \
  /nix/store/x2qx74i0cb668lx80v3inhkbbmra4nh8-python3.13-cohere-7.0.5 \
  /nix/store/368180fw7q8g3q4jwz3b3gb9bidvffbd-python3.14-markitdown-0.1.8-dist \
  /nix/store/pyqa06aa5bmpbf2mhny89v84fmnls12d-python3.14-speechrecognition-3.17.0 \
  /nix/store/43f56mdsv2sqfgg9lr09ciljyn2212mi-python3.13-markitdown-0.1.8 \
  /nix/store/yhjql6scxhgy40dqrljsdcf0k2jkziqz-python3.13-cohere-7.0.5-dist
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- adscan
- hindsight-api-slim

  :white_check_mark: 26 packages built:

- gpt-cli
- lacus
- markitdown
- markitdown-mcp
- newelle
- alpaca
- python313Packages.cohere
- convertx
- python313Packages.lacuscore
- python313Packages.llmx
- python313Packages.llm-command-r
- python313Packages.lida
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python314Packages.cohere
- python314Packages.lacuscore
- python313Packages.pypasser
- python314Packages.llm-command-r
- python314Packages.llmx
- python314Packages.markitdown
- python314Packages.pypasser
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.lida
- python313Packages.markitdown
- tests.home-assistant-components.tami4

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- hindsight-api-slim

  :white_check_mark: 22 packages built:

- gpt-cli
- lacus
- markitdown-mcp
- newelle
- python313Packages.cohere
- python313Packages.lacuscore
- python313Packages.llm-command-r
- python313Packages.llmx
- python313Packages.pypasser
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python314Packages.cohere
- python314Packages.lacuscore
- python314Packages.lida
- python314Packages.llm-command-r
- python314Packages.llmx
- python314Packages.pypasser
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python313Packages.lida
- convertx
- tests.home-assistant-components.tami4

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- adscan
- hindsight-api-slim
- python313Packages.lida
- python314Packages.lida

  :white_check_mark: 20 packages built:

- gpt-cli
- lacus
- markitdown
- markitdown-mcp
- python313Packages.cohere
- python313Packages.lacuscore
- python313Packages.llm-command-r
- python313Packages.llmx
- python313Packages.markitdown
- python313Packages.pypasser
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python314Packages.cohere
- python314Packages.lacuscore
- python314Packages.llm-command-r
- python314Packages.llmx
- python314Packages.markitdown
- python314Packages.pypasser
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
