From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.21.5 -> 2.22.0
Date: Wed, 11 Nov 2026 12:51:44 +0000
Message-ID: <585918.c6796312019@nixpkgs.nixlore.dev>
In-Reply-To: <585918@nixpkgs.nixlore.dev>
References: <585918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585918#issuecomment-6796312019
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585918`
Commit: [`75186a3c0de59aad5b24c67dbfa6ffce91de06a3`](https://github.com/NixOS/nixpkgs/commit/75186a3c0de59aad5b24c67dbfa6ffce91de06a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75186a3c0de59aad5b24c67dbfa6ffce91de06a3..pull/585918/head))
Merge: [`f2b9482e1c82e009bb081da2aea27c85ea9177bf`](https://github.com/NixOS/nixpkgs/commit/f2b9482e1c82e009bb081da2aea27c85ea9177bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43020901013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pc2jw2zsihrxshv9g57qf3479dj7a6a-python3.14-ansible-core-2.22.0 \
  /nix/store/x28fw4qiggbybyz0gd3g6zhsw525c5r3-python3.14-molecule-26.8.0-dist \
  /nix/store/6xy8p0byzp64j5bd8v56bfakg5x895m9-python3.14-ansible-kernel-1.0.0 \
  /nix/store/qvi8qa9r5w82jn5ikkrjn428cymywqbs-python3.13-pyinfra-3.9.2-dist \
  /nix/store/njh0s9lyldabjlz17dkmdz214nhrd3xp-python3.14-ansible-core-2.22.0-dist \
  /nix/store/3panbvhb2ghm82yq02vfasxfk1h23j77-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/qbx2mz4cn7f94rwbjzpsic93n1hlxwz0-python3.14-pyinfra-3.9.2-dist \
  /nix/store/4v1fq61m4zwbb8pncxy8gzyycdlm2k7g-bbot-3.0.2 \
  /nix/store/iqzsfz9sxnljnbyqqp2v8kx1mdj9gs5m-python3.14-molecule-26.8.0 \
  /nix/store/mqq9kdbf8n4vm8n64b4cmm2drfjx8xay-python3.13-molecule-26.8.0 \
  /nix/store/baplc0spm82c6vwa31rvgbdrfgwfi2x9-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/7w356xxb14jssnq3x8fhknl81v28627f-python3.13-molecule-26.8.0-dist \
  /nix/store/x6325vn9fzq3cy36sk6wywjlrc0099dz-ansible-navigator-26.10.0 \
  /nix/store/9rs02dayhxz3hy65a6zm7kk6qw31zs0b-python3.14-ansible-runner-2.4.3 \
  /nix/store/yi8nx6a84jclmvfj0c0pks9xi4cnn5sn-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/4syzlf90cjp1ymwglywgyb30qvgg1wb6-python3.14-molecule-26.8.0-dist \
  /nix/store/31zsh63q854gmn7h4jbiqmbzkvnm7xx8-ansible-lint-25.8.2 \
  /nix/store/cvnzj22jln04rcbg99kmj4prkb6wf0gb-python3.14-molecule-26.8.0 \
  /nix/store/gfwhwfa70iflwji1565jx694ncds3zi7-python3.14-dynaconf-3.2.13-dist \
  /nix/store/yiwafkji4l6jr45gqfbhqjr4p29jjkfn-python3.14-ansible-core-2.22.0-dist \
  /nix/store/mbldvv2dnnrxi8zffgfb8qz5q1j493wg-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/08kd1hgsyjdh75a7ljvv0lrdlc2saryh-python3.13-ansible-runner-2.4.3 \
  /nix/store/5wblgnwwqdksqlrzqaq05lswdlybwp80-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/34x0jmdw2mypgpp5xyr1g1p46gzjnksk-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/7fzgdfhr10kz0dbmpv869vrh8g3cr75k-python3.13-ansible-vault-4.1.0 \
  /nix/store/89wawrr5riai0fhmc84pvps52s0c02gz-python3.13-ansible-kernel-1.0.0 \
  /nix/store/7315ds6ixwamzfvia7ss8prbk9fv65bs-python3.14-pyinfra-3.9.2 \
  /nix/store/2cdw9bgjhqf7fxsb96s68lbpvknw756w-ansible-doctor-8.4.3 \
  /nix/store/z96gw7kxqvafn4z1q2i69bnli6x5aqf7-python3.13-ansible-compat-26.11.0-dist \
  /nix/store/7308rdz6mqj0bl9gmm1qlyx5xr33pg93-python3.14-pyinfra-3.9.2-dist \
  /nix/store/awjyxww9vjvmby6pkx2dsawmlryqdc31-python3.14-pytest-ansible-26.6.0 \
  /nix/store/pagw8qax0kh4ajww54r1l3sv23zr6vhw-python3.13-pyinfra-3.9.2 \
  /nix/store/7wcqibc2r95a84wm0p9zsz72g1q2369x-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/ihbzi9g6r2h2d8sz7c8842kgccl0bq3q-ansible-doctor-8.4.3-dist \
  /nix/store/wy3pblr9vcnq98ka9akyjd2jr5v00hyx-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/rx2j1scmjpij2p0img5kzkn56f8knavj-python3.13-dynaconf-3.2.13 \
  /nix/store/p09hl9l5nsa6zm0sc3ipsip8ngljcph5-python3.14-ansible-compat-26.11.0 \
  /nix/store/cqljsc5r8qq2bj45wcns66sbj3k2ib6l-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/fg7mwx4kikk5h2s0zbpw8k28xh8srhcq-tft-cli-0.0.40-dist \
  /nix/store/svfhljhyhzx6jc6dpw9fc2v3akkr4qgk-python3.13-ansible-core-2.22.0-dist \
  /nix/store/mg1j1d1qap6xxkdk7bl5in9d37qwmqqj-python3.14-ansible-compat-26.11.0-dist \
  /nix/store/2fr56fapfy5qzb4azwp3v4baghvdwxi6-ansible-lint-25.8.2-dist \
  /nix/store/widbpps68mfwx2dvfxaav87wbgjjxbbk-python3.13-ansible-compat-26.11.0 \
  /nix/store/ng3biwdin7y0bnr4w56bsxc5dq3fg7cc-python3.13-dynaconf-3.2.13-dist \
  /nix/store/2pls64bi70nigirwwnwfix5aw5h6vzz6-python3.14-pyinfra-3.9.2 \
  /nix/store/dfq09iz8pfi03vqflpflhhcfv850fn0z-python3.14-ansible-vault-4.1.0 \
  /nix/store/4bh81w5s63gsybi29xrlq2wxcy7abksi-python3.13-ansible-core-2.22.0 \
  /nix/store/63kmjr6g9vd88ayzcc9rvdhbgmgwbwsf-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/5ap7cfkjkyw8sk29fp3rakm9bwdgcgn2-scap-security-guide-0.1.82 \
  /nix/store/lnq4s4ymwp9r5nz3iv2w9hxzhlh914rk-python3.13-pytest-ansible-26.6.0 \
  /nix/store/kbglb2s844mjrzxlvll2l29ilmg7pibp-bbot-3.0.2-dist \
  /nix/store/l1yc5p8rw1rfjhjbs0xbgk3hy7wd9f26-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/rmi90p40j9n5r76lfmikppbn5xbzcihy-python3.14-ansible-core-2.22.0 \
  /nix/store/zgvzzad0jny4iq3iqaxyrd5r1fbw7rr1-python3.14-dynaconf-3.2.13 \
  /nix/store/xrwi8kk977q7mlby2sr7h710yy022wy7-ansible-navigator-26.10.0-dist \
  /nix/store/xb1ahrh8rs3ifdxidf1f2ja99izn1m0j-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/1rwlxyqjln6qqz91lh26m51cb718fza9-tft-cli-0.0.40
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45pvhw928x9c5zdv3w1x16bkbg1qbv7r-python3.13-pytest-ansible-26.6.0 \
  /nix/store/2j8z99mpfg28z92p6xii174x7rc0b3y4-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/yj5d1pk98j10vjcg5q2fbmcx140ix7xa-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/xbwsx4h2k1k1yx5j67ssfn37a475h6di-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/sfmgy5fnazlvr6lf3vi17nx3srsa9agr-tft-cli-0.0.40 \
  /nix/store/bjvikizs4xbgabbb436rf72ri5bwvl2x-python3.14-ansible-core-2.22.0 \
  /nix/store/ibj45c0xahcixkvmllyd5v33drxqjq5c-python3.13-dynaconf-3.2.13-dist \
  /nix/store/8v3fv47qblha560jankqylsjwf5kfd1p-bbot-3.0.2-dist \
  /nix/store/cc8brad7f4a3yycwlrgd3vx1c5p3631l-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/3a0ws439msl0r6cmq170h5vmgzl5qf2b-python3.14-ansible-core-2.22.0-dist \
  /nix/store/fgclm9gklvi2i5w4lbwjzxccz3456f66-ansible-doctor-8.4.3-dist \
  /nix/store/01nbb5nr9snf0k07s0rww3qcmydx3kbj-python3.13-ansible-kernel-1.0.0 \
  /nix/store/bxk9rbd3srl2m4sjxy4bskhylilb2acb-python3.13-molecule-26.8.0-dist \
  /nix/store/v3lpqfi67vm9y5aq2pzys3inbmlk541n-python3.14-molecule-26.8.0 \
  /nix/store/i1gcva6qr07xmw6fyhpwr8frwk4hhnrs-python3.14-ansible-compat-26.11.0 \
  /nix/store/r4dqw6g8b05x931cbbscls0xv6749wla-python3.14-pyinfra-3.9.2 \
  /nix/store/2r23z61crlzc355b0p58vr2gdc2a35m6-python3.14-ansible-core-2.22.0 \
  /nix/store/rpzw47qq3hyw5qwvl2wvyyn1rwpqkpjk-ansible-navigator-26.10.0-dist \
  /nix/store/mlpvrmcad3yp4xx9h4b5904czy16mafk-python3.14-molecule-26.8.0-dist \
  /nix/store/p8q68pcslfs68j3897srg0z5070cgccg-ansible-doctor-8.4.3 \
  /nix/store/yqsa88z4vl3wvl3d9fkc011qhzzwg3s5-python3.13-molecule-26.8.0 \
  /nix/store/4vqkvlamfd62df1653nnmpld7gw860x4-ansible-lint-25.8.2-dist \
  /nix/store/6rxbc1s4ysdsyp95pvvrng0y0dd8c08a-python3.14-ansible-core-2.22.0-dist \
  /nix/store/c68d24v09n6gdm11g7g1nnvdndap7mxn-python3.13-pyinfra-3.9.2 \
  /nix/store/962gg2dyni0zdqbav0z54v1jhl9vc223-python3.14-ansible-compat-26.11.0-dist \
  /nix/store/mnj7rqjfk56jdzai9pw2k4d1l693mggx-tft-cli-0.0.40-dist \
  /nix/store/sl70l2gxwmaymb2n5xmgl1vh4kkmfmgg-bbot-3.0.2 \
  /nix/store/6dy95lx0192hdx0j5cfci7hsnhmm123n-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/wjpa645fv9k2946m4ik28f0f6gfjzpgx-python3.14-ansible-kernel-1.0.0 \
  /nix/store/5pq62rdzd1jwimq8g9hk9ksfc4fl26fl-python3.13-ansible-compat-26.11.0-dist \
  /nix/store/anjc6329chyll1gf60l42pgnai9kw22q-python3.14-dynaconf-3.2.13 \
  /nix/store/pdp5i9bw89qv2ma2wfv5hx3k625h5cag-python3.13-ansible-vault-4.1.0 \
  /nix/store/7zqf0iqhkz5w1hpw272qjqqlm6bzv491-ansible-lint-25.8.2 \
  /nix/store/lcnikl2j9k11rqv0rpixgi7hp0fx2cs0-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/9ywgg5icwy8k1x341y6a3lv3c38qwq7j-python3.13-dynaconf-3.2.13 \
  /nix/store/60avysqa86gs65kchap5rnp4rmb2qdbr-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/86r8yc8b549nkx9v08z83bn7ykldbxiq-python3.14-ansible-vault-4.1.0 \
  /nix/store/dasanc109s1d83qf04vhbx3976j7k5mz-python3.14-ansible-runner-2.4.3 \
  /nix/store/1868kl4aqrnbrk39knznc087j03mw3dq-python3.14-pytest-ansible-26.6.0 \
  /nix/store/bgyl8f5ls2npc98c7ll6yy7bfyn2gpxk-python3.13-ansible-compat-26.11.0 \
  /nix/store/1imgp8gaxkmac5w10w4rpyl5sfjr637l-scap-security-guide-0.1.82 \
  /nix/store/a5w3prix6qai9isp1dpl2f2l8cpymv0j-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/x9ky6n7ggiy412334vnv0mwwr0q0d4j8-python3.14-pyinfra-3.9.2-dist \
  /nix/store/0wnbvcla7zy8mz001rs50rah5nsv1rxi-python3.14-molecule-26.8.0 \
  /nix/store/69ni56a5573i2zbbawgy33iljyjgnckc-ansible-navigator-26.10.0 \
  /nix/store/b3sdl264swghlc62l9nb1k3f9jc1faxr-python3.13-pyinfra-3.9.2-dist \
  /nix/store/7zxsfar2nh4632mr7x4c0fcrrrlgih0h-python3.14-dynaconf-3.2.13-dist \
  /nix/store/c9ki91irr0amdlqlmq3mhkmmh6lpcza4-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/lj3bfjq44i46w2kgfxf3gf4jp8sf2h9k-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/ajhs65ajy834zzhqkxzcvm31ml9mah2d-python3.14-molecule-26.8.0-dist \
  /nix/store/0xhsvs97dsc8ipnxwczl4sgp8rr6syd9-python3.14-pyinfra-3.9.2-dist \
  /nix/store/36phkvgxfy8bqrdybqkizf5nfsv3r8l9-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/pc4g7yyidb65d9pdg08cw7xzbqnzzl1f-python3.13-ansible-core-2.22.0-dist \
  /nix/store/ffik722g73ygzdcfplyapbfpmaf25gvq-python3.13-ansible-core-2.22.0 \
  /nix/store/3f9ypcylr7wj1kvg08a5w4sq4jyhcg87-python3.13-ansible-runner-2.4.3 \
  /nix/store/55zw54qsxr50vrr8jhanfjj2mi6gpngc-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/wwmwziyyh9g56rqxznsi60sskvbib0ap-python3.14-pyinfra-3.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9f9ws1p16dl2vcalm4fw93n2nazakgy-python3.14-molecule-26.8.0 \
  /nix/store/bi1g3wiwr108j40sddvswhzscr4dzb37-tft-cli-0.0.40 \
  /nix/store/y1hx8sx3v9x9h0jlpvzg0ghwh2aidyp0-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/vk0dgcfmarhajrnlm4pmy1sspzd8a6q2-python3.14-ansible-compat-26.11.0-dist \
  /nix/store/2bzf9sdjmwm0ayynif27rlqh7hrd93d7-python3.13-pyinfra-3.9.2 \
  /nix/store/388gpdkd1zvbaffqs1lz788zbpa2hxi3-python3.14-ansible-core-2.22.0 \
  /nix/store/q6i6injh59b9z0plbqwbffxmsa6kqxkz-python3.14-dynaconf-3.2.13-dist \
  /nix/store/42jpdg1qvc23xmdsyg072yamxrjfxgs1-python3.13-dynaconf-3.2.13-dist \
  /nix/store/yxdqm7xwy019mxlpr5if6f3i5gf93ccn-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/7m565a9sqp3mb7p4x2pslz8p496cymnk-ansible-lint-25.8.2 \
  /nix/store/dkc554a7v7zk823i3h9d6ypmhspk5igp-python3.14-molecule-26.8.0-dist \
  /nix/store/z42p0dpmp6cwhh84cm3spy5ql5841a90-python3.14-pyinfra-3.9.2 \
  /nix/store/fzdsm620zkrpz70phghqqcmzrb7jv1fy-python3.14-pyinfra-3.9.2-dist \
  /nix/store/iffllh4d58schykwvzmnnfmm31pw4bkq-python3.14-dynaconf-3.2.13 \
  /nix/store/a5mmfq0sw4p2ipmsd0kjmnnghaqwlyzi-python3.14-ansible-runner-2.4.3 \
  /nix/store/lzfkygd9abirxl3mm6hc30sii71j385h-python3.14-molecule-26.8.0-dist \
  /nix/store/4g95m5cw4vgcbhmgfi2fy2i2gj1f1fia-python3.14-pyinfra-3.9.2 \
  /nix/store/ywri6jzsn983vlp589cn9kq57nzzw42r-python3.13-molecule-26.8.0-dist \
  /nix/store/phz18252wsiaj6bglcj4c6mrj75h1q77-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/27vhh7sqwacs34sw9yap50izlpn317wy-python3.14-ansible-kernel-1.0.0 \
  /nix/store/cwmcsx5azci122vald89py8xd9yk800x-ansible-navigator-26.10.0 \
  /nix/store/55x8cmwi4zpj0bm6216ab84l6a4yb2ml-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/7az3yww2ynkcq9nlgz8pjwgyag0y5kln-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/1p64ssqyi9pgv5n7zxvjhqxqq82baqr2-python3.13-pyinfra-3.9.2-dist \
  /nix/store/0pwqnj10hspy006f6f9942xcs9wi7arq-bbot-3.0.2-dist \
  /nix/store/4wg18dfi2m1sakx5dxys99gw9v3lkqr2-tft-cli-0.0.40-dist \
  /nix/store/jh2hl7z1awdnd12jrwkjhqy3lcnnzgiy-python3.13-ansible-core-2.22.0-dist \
  /nix/store/49qvkghdbas7p032gvip69kwmljilbw7-python3.14-molecule-26.8.0 \
  /nix/store/fpz0n9fhq9mbqn5dk78hvhrmrq924gpg-python3.14-ansible-vault-4.1.0 \
  /nix/store/dg36nh0dch3072951dq8jfh2rjgzsymx-python3.13-ansible-vault-4.1.0 \
  /nix/store/2cp6sjim5n8zb00qc1x9ch4flrjymn6l-python3.13-molecule-26.8.0 \
  /nix/store/fnzdyb07xw3f7m32g58hvmp7mf8a8vdw-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/dri5hf1l499zh38q4ljh4njs96k5ilp5-ansible-doctor-8.4.3 \
  /nix/store/0ah389kx37w1aqp3b873pzyzxzk9rjfp-python3.13-ansible-compat-26.11.0-dist \
  /nix/store/82v47v5j403jmhgzw2qspyikyvhairpi-python3.14-pyinfra-3.9.2-dist \
  /nix/store/hkpn04frwwdis00c4hlnz8hzwihwha9m-python3.13-ansible-compat-26.11.0 \
  /nix/store/sbd6j8nln85mmkpjh6xabh61sh5ca5yl-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/3p8k6ga43wp0njnc2ziyg0vv2j2ci24r-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/lzb5q8pwrf3p1k0gcg09yh6s4pvcgbjp-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/15a6cidz7586sym028ww4ihblww0m6zl-ansible-lint-25.8.2-dist \
  /nix/store/gdk507mq2hbd2hvpb01a65pgk9v48m8b-python3.14-ansible-compat-26.11.0 \
  /nix/store/nqb6vcxk83iw5dhi6fjx1yvlf2v7z2lb-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/q15cm4qm20xj5izwbwjva86j6ipyl081-ansible-navigator-26.10.0-dist \
  /nix/store/anvgvls6day74gm17la8lrcz5krix9dj-python3.14-ansible-core-2.22.0 \
  /nix/store/6s3xvy23cllb7cgp3zjaxr6c928c8fx5-python3.13-ansible-core-2.22.0 \
  /nix/store/ivw6lwgfmkprgzd1ms1ilmdzcw62hflw-python3.13-pytest-ansible-26.6.0 \
  /nix/store/ab5x3xfwjhpwg3fi2la7v6gl0z1ixja8-bbot-3.0.2 \
  /nix/store/y3aqd8d0j35ai6nby3zg0layg5f1kmyg-python3.14-ansible-core-2.22.0-dist \
  /nix/store/yl96mp68gpkbpgllvyyqi2nan89riwam-ansible-doctor-8.4.3-dist \
  /nix/store/3c3i7jb481x8nplc43y8jgmhaf31183g-python3.14-pytest-ansible-26.6.0 \
  /nix/store/qr49vql8w1ypalfspbndv1sf4cvryxx7-python3.13-dynaconf-3.2.13 \
  /nix/store/10kgxwcsvjrzccg92s9fi4jirl943dca-python3.14-ansible-core-2.22.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- bbot
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible-compat
- python314Packages.ansible-core
- ansible-navigator
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ansible-kernel
- tft-cli
- scap-security-guide
- python313Packages.ansible-kernel

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- python313Packages.ansible-compat
- python313Packages.ansible-core
- bbot
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible-compat
- python314Packages.ansible-core
- ansible-navigator
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- scap-security-guide
- tft-cli
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.ansible-kernel
- python313Packages.ansible-runner

  :white_check_mark: 26 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- bbot
- molecule
- pyinfra
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- tft-cli
