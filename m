From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.91.3 -> 8.4.0
Date: Sun, 29 Nov 2026 07:47:39 +0000
Message-ID: <594919.c7252694537@nixpkgs.nixlore.dev>
In-Reply-To: <594919@nixpkgs.nixlore.dev>
References: <594919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594919#issuecomment-7252694537
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594919`
Commit: [`55dfce1fc38b4fb6186b598e7778b2507961ee10`](https://github.com/NixOS/nixpkgs/commit/55dfce1fc38b4fb6186b598e7778b2507961ee10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55dfce1fc38b4fb6186b598e7778b2507961ee10..pull/594919/head))
Merge: [`00574c8834c13cacfeda4ba7c2be5195b746a1a4`](https://github.com/NixOS/nixpkgs/commit/00574c8834c13cacfeda4ba7c2be5195b746a1a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238264006/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/546z1c495x7m5lqz8j717g8g33drfg82-aider-chat-bedrock-0.86.1 \
  /nix/store/yynqaajf2byakw18sq7bh7sylsrhi0wz-python3.14-jupysql-plugin-0.4.5 \
  /nix/store/a8ji4wwxlhdqdz447whhdjvckkc884v3-aider-chat-bedrock-0.86.1-dist \
  /nix/store/y9kf85kqmqf3dfvif20p22gbr63nq61z-python3.13-ploomber-core-0.2.27 \
  /nix/store/rl7yaqn52bd2hsrd5wx7r7r6b5nmrsxz-python3.14-jupysql-0.11.1-dist \
  /nix/store/nddwgbrvkljdqsflx774m6g6npw5fqyj-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/3gcs6wir9lhy1266g3drqrf3p0q800hf-python3.14-ploomber-core-0.2.27-dist \
  /nix/store/s2if0cc02pd4lc9am5b5dck4dwg808b1-vectorcode-0.7.20-dist \
  /nix/store/2qvahl49zmf7f7gdd1wgzhzh8yawrii4-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/zg0q65szg4v4kk5mc2dmkqg1h82w21s6-aider-chat-browser-0.86.1 \
  /nix/store/qg3fxrh7hzc3yyizcrfsrssagfxb9snl-python3.13-posthog-8.4.0 \
  /nix/store/d96gpvfyym3xmvjg0yk12l9chyxzx0jh-python3.14-posthog-8.4.0-dist \
  /nix/store/lgr8vjrya6cx5lb4pn52c5lwy9ayy8m7-python3.13-jupysql-0.11.1 \
  /nix/store/9gj5cpirkgsxf9dk8qk8hvikwvjmwl5f-python3.14-ploomber-core-0.2.27 \
  /nix/store/y8rxhwy5lrlgidn9dr4s2dwy1b5alknv-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/9x7s9wc5i5f1n0pb80azdqlgqb462j8n-tftui-0.13.5-dist \
  /nix/store/d6d0nv0254fjjvzaszp43d1xdqdjzapz-aider-chat-help-0.86.1-dist \
  /nix/store/ybn2wrac557j74v4mwcg5xbxqq28rxaq-tftui-0.13.5 \
  /nix/store/52waig1jp77zzls7l9vkfs7yvpcnqnii-vimplugin-vectorcode.nvim-0.7.20 \
  /nix/store/06pskvskl1wbvprzw7fkdw0xm4wqrzjx-lasuite-drive-0.19.0 \
  /nix/store/8zp62zcak1dqhi4fyapskk47wgpnmj29-adscan-15.0.0 \
  /nix/store/w8wxyw4na27wjqi8x9ak092mjwja27lx-lasuite-meet-1.38.0 \
  /nix/store/i2d5zhv71qpld5knb7l2vfp0cxplb93c-python3.13-jupysql-0.11.1-dist \
  /nix/store/q8980r8qnkmp6fbxcvsiwnwvzvvzdn2y-python3.14-humanbound-2.15.0 \
  /nix/store/awlnl9wmivk0zgjdq9g3ndxdng0ad8sz-aider-chat-help-0.86.1 \
  /nix/store/ifvpnhhfl98sjhnkdg1isl9glqzfs1fa-gnome-frog-1.6.0 \
  /nix/store/mrjmggn9ccwrq5jq2c3dd2sg08qv9br2-lasuite-drive-0.19.0-dist \
  /nix/store/wzzbnsyll417kgfxpcjkrxs29n471v6d-python3.14-posthog-8.4.0 \
  /nix/store/s99748fgyjvjfnw62rwys1zsdhd3ghgg-python3.14-humanbound-2.15.0-dist \
  /nix/store/8sp0xxfi97nbr59y5szww62b0jfqr32j-python3.13-posthog-8.4.0-dist \
  /nix/store/dzvmrgygx08d824csjx9hik5l7885wil-aider-chat-0.86.1-dist \
  /nix/store/qmg3yn46mjx2w76r2fc5g2hhhypv2y8s-aider-chat-playwright-0.86.1-dist \
  /nix/store/hmnlvdhiwcm0d5p1hx04fm5wr4lnq9js-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/5xjn83j9d2ks719bkjlw61fmdyzqsk96-aider-chat-0.86.1 \
  /nix/store/dqs4mxbn2x00pbc8zff8k41zvs8m63hw-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/c5iinbc0fimwzkyhfdgidm66ig2jxvf3-vectorcode-0.7.20 \
  /nix/store/9il141lgszl491zxbhpkf8blh94bdyyf-python3.14-jupysql-plugin-0.4.5-dist \
  /nix/store/6bbxskfsdc939kn6q54l0zqqvv8s6z7r-aider-chat-playwright-0.86.1 \
  /nix/store/zpll0w27hzsh0a0grbni9pzbn6mqpbdp-python3.14-jupysql-0.11.1 \
  /nix/store/yl8xn75jbg0ys1l7fm8kh4z4rwg4hj1p-lasuite-meet-1.38.0-dist \
  /nix/store/7cn6yx94aff7w2sxvvdjdl00j2ajkjhv-adscan-15.0.0-dist \
  /nix/store/g9xjhv3v6hc5lc7i7mckmqlv3gjn2baz-lasuite-docs-6.1.0 \
  /nix/store/qsajc5mqk3ypkqzcn858sjbz3cg7j8j4-lasuite-docs-6.1.0-dist \
  /nix/store/4jnyml2wi9gh16qqd7vzbgazybm7gxzb-aider-chat-browser-0.86.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1dvyd4k95klvcdd05kkx566hjni13hcs-lasuite-drive-0.19.0-dist \
  /nix/store/ddbpp8zpcsq1jqv3al98liif5qjklp43-python3.14-jupysql-0.11.1-dist \
  /nix/store/0n2vp62haln8y7yq59lns7yhl782dr0a-python3.14-ploomber-core-0.2.27 \
  /nix/store/vj1z6w74bvi6yzqzzmpi374fsafyq68s-aider-chat-browser-0.86.1 \
  /nix/store/shz9kd1a99xvmrqsd871cd7xqfmglaw4-gnome-frog-1.6.0 \
  /nix/store/hisg2pzkx67qxwbjp0a7pn835p26b00k-aider-chat-bedrock-0.86.1 \
  /nix/store/k9ls6qcv3zrik6zyq32l62vyh1cgwip1-python3.13-jupysql-0.11.1 \
  /nix/store/pw767kz3szccjm4dpw3a6pjjz3bkylfq-aider-chat-browser-0.86.1-dist \
  /nix/store/nqz6j2pmpbpjlc6sxzi5qxrv566n36i0-python3.13-jupysql-0.11.1-dist \
  /nix/store/nndwrpdwvcs3nardhnyllm576swpnarj-aider-chat-0.86.1-dist \
  /nix/store/lvxjqxa0znmvdb1v89h5jzw94g5yx12v-aider-chat-playwright-0.86.1-dist \
  /nix/store/31v34rmzspffwzrcjw651b81vjgca1zg-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/jrs2anhfgx2mqhp1fdg64s55lqcw9y7w-aider-chat-help-0.86.1-dist \
  /nix/store/s8pli3iyr7g1qvv7ipfa45d7vc8agczw-lasuite-docs-6.1.0 \
  /nix/store/dhnxqxqy8lnfdkz0x2d5ybwyfv40wd3p-lasuite-drive-0.19.0 \
  /nix/store/iihhhy9klfvn60jv7j3agm3q1ixn520a-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/q2r8l2c4d84yxlaa1xnvrwmy7d9v6q2i-aider-chat-help-0.86.1 \
  /nix/store/x098cqmixncmx5gxqf89cl4bifdc11d5-python3.13-posthog-8.4.0-dist \
  /nix/store/k1ncgn28inq5ifc93hbywp2wjx9va917-python3.14-posthog-8.4.0-dist \
  /nix/store/wkvmv5xhcwyxpig5cxdima2nkzzgb2nj-aider-chat-0.86.1 \
  /nix/store/2za2an0a3d138lrf4x3nf336w5yff8ss-python3.14-jupysql-plugin-0.4.5-dist \
  /nix/store/yjy61nkva2jlpybnxgrdb1mb34xg3f5p-tftui-0.13.5 \
  /nix/store/vm21xpfs74g04ndqwgpr6kpphgi0p99w-lasuite-meet-1.38.0 \
  /nix/store/z4xj5417dl69yy42h40vs34cy9y8lhhh-python3.14-jupysql-0.11.1 \
  /nix/store/5l6yqaxy289mr9xlsanr2d610jhs825m-aider-chat-bedrock-0.86.1-dist \
  /nix/store/gpxdpyi1bivqr74ymh125prd65lrlir5-python3.13-ploomber-core-0.2.27 \
  /nix/store/m6jjm102qsfvcnby2rc0sjc5ikw06iyx-python3.14-ploomber-core-0.2.27-dist \
  /nix/store/g0j5vqjb6y98z12d5n31s1c6bynlc263-python3.14-humanbound-2.15.0-dist \
  /nix/store/df1qa7ns253g6bpsi2i5ap7ii8vxyfjd-aider-chat-playwright-0.86.1 \
  /nix/store/g24fqqg21mx9vrl0bqw8inrwj3kyq17l-python3.14-posthog-8.4.0 \
  /nix/store/jslpyg5qn13bq4vmiqdzn73mbl9qvdcz-lasuite-docs-6.1.0-dist \
  /nix/store/abr35kdlg11q7vf7fjpm23cmy8m5y17b-adscan-15.0.0-dist \
  /nix/store/yrzldfcmnv2wfzv7ka82xdayp9hb7jv5-python3.14-jupysql-plugin-0.4.5 \
  /nix/store/kz75wsijr0wbsybzg6pylxf42qynn7fb-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/h322nljysdrylpvnlx80rhd13j6l46bd-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/cc0dk3sq2zb2lxz2sknn1lkswaj2640z-lasuite-meet-1.38.0-dist \
  /nix/store/rczm3h9fxglvyca3wi1253yh9vsd363h-python3.14-humanbound-2.15.0 \
  /nix/store/r18lh0rk5p80ffsij8wkvl0z2y9sd9ar-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/6h7wbbqqr98iyxdlhl1abih5x8jly129-tftui-0.13.5-dist \
  /nix/store/9bjcs2nz3qhmdqlc6f4krh7mby6sgcc6-adscan-15.0.0 \
  /nix/store/c78nxnm9acvjm0pgwh6psf4p4bya2c44-python3.13-posthog-8.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x223kjj5xqzhwnhqb5a9yp1jdqwvd0jn-python3.14-jupysql-0.11.1 \
  /nix/store/yna205jgbl5fzzpg1sy7cgd5qhgdbx3z-vectorcode-0.7.20-dist \
  /nix/store/ygylf6hndiwa52g0bhxi0mr4r5zk208p-python3.14-jupysql-plugin-0.4.5-dist \
  /nix/store/lzi42lxr8457wbq93ahjfh7m5yjp09qv-aider-chat-browser-0.86.1-dist \
  /nix/store/khxxa7qzsk7hyax8vb702lacihdpkvsg-aider-chat-0.86.1 \
  /nix/store/8715df99g9j3gbn5mb3l23z8rp5crzpr-tftui-0.13.5 \
  /nix/store/hwfq9d6avjwcgdid3rz2raivdl5wma4f-vimplugin-vectorcode.nvim-0.7.20 \
  /nix/store/qj4svx9qqgrypnzv6axw2i47cx8lri0r-python3.13-ploomber-core-0.2.27 \
  /nix/store/7zhgrflx4g2ldrvzzn5p2d84xnir18jv-aider-chat-0.86.1-dist \
  /nix/store/0gwl76sxhi7n8bsvwasfm6hjmx3dvvvn-python3.14-posthog-8.4.0 \
  /nix/store/gvmcrmis8lh280y1l3wh1blljzwzvjbv-python3.14-ploomber-core-0.2.27 \
  /nix/store/ibgvnizgyzpd3pb0d7yrf34p1m76ymaa-python3.13-jupysql-0.11.1 \
  /nix/store/nsx5nj2kbyyww70qbdba8m1sn4lp9vr3-python3.14-jupysql-plugin-0.4.5 \
  /nix/store/isckx86viig8lbqxsm9r706cqz0ca0m4-python3.14-jupysql-0.11.1-dist \
  /nix/store/xpw1lh3bn9l2wdbciil4lvk3r0nzcvdp-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/5di5hhlj5r00x1n6mkym5j98kp07zl7q-python3.14-ploomber-core-0.2.27-dist \
  /nix/store/yy4pvpff9mczy7pk0iinlf9rhv5s02nk-aider-chat-help-0.86.1-dist \
  /nix/store/2ny7pmw1wbrmbqkk733dfncifavrd06q-python3.14-posthog-8.4.0-dist \
  /nix/store/j5d9x2q2gm924rpxm1xbmbaqbivyb5la-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/fk3g3hx69vrwsp32rvdj17b1whsad74z-python3.13-posthog-8.4.0 \
  /nix/store/j99byn23c6himpm1c0b3cx8f2f1xhdmj-aider-chat-playwright-0.86.1-dist \
  /nix/store/sgl3x6pdznk77q8ggdg0dya5wiijz0gh-python3.13-jupysql-0.11.1-dist \
  /nix/store/hb1wcwzib8hs3zp1n2dhcrwrbc7xkb30-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/pvpwsgy347y93h8yschk07n0w8aa3blh-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/284qkgpnygrbprfdx4k8ahlnh9qyga31-aider-chat-browser-0.86.1 \
  /nix/store/iyv8is2k2k31q6cgr13kk9npw5psb4mz-python3.13-posthog-8.4.0-dist \
  /nix/store/4w4cr5b8yc2w396yaf67cg34nh7jzcr8-aider-chat-bedrock-0.86.1-dist \
  /nix/store/mgvli16akwmlmz81mr0jjrzm92fwwjkn-aider-chat-playwright-0.86.1 \
  /nix/store/b8gjd4n1cw8sn056d30lczvb3sxqlkdi-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/y9yk73nkdni5012gbzdjxxyc9k4m8mpr-vectorcode-0.7.20 \
  /nix/store/hf9r41p77ai2iipdv424nsvsfnx2w8f0-aider-chat-help-0.86.1 \
  /nix/store/fkfqaf6fgzxfykzkfjwz17dmbqxxy3rn-tftui-0.13.5-dist \
  /nix/store/q5khvz4ximd62309i4dgr73pn7xiwh6z-aider-chat-bedrock-0.86.1
```
---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- adscan
- aider-chat-with-help
- aider-chat-full
- gnome-frog
- humanbound
- aider-chat-with-playwright
- lasuite-drive
- lasuite-meet
- lasuite-docs
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.jupysql-plugin
- python314Packages.jupysql-plugin
- python314Packages.ploomber-core
- python314Packages.posthog
- tftui
- python313Packages.jupysql
- python314Packages.jupysql
- vectorcode
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :white_check_mark: 21 packages built:

- adscan
- aider-chat-with-bedrock
- aider-chat
- aider-chat-with-browser
- aider-chat-with-playwright
- aider-chat-with-help
- aider-chat-full
- gnome-frog
- humanbound
- lasuite-docs
- lasuite-drive
- lasuite-meet
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.jupysql-plugin
- python314Packages.jupysql-plugin
- python314Packages.ploomber-core
- python314Packages.posthog
- tftui
- python313Packages.jupysql
- python314Packages.jupysql

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- humanbound

  :white_check_mark: 17 packages built:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.ploomber-core
- python313Packages.posthog
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.ploomber-core
- python314Packages.posthog
- tftui
- vectorcode
- vimPlugins.vectorcode-nvim
