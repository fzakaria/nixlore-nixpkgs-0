From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-tools: 4.26.270 -> 4.26.287
Date: Wed, 18 Nov 2026 19:35:24 +0000
Message-ID: <589897.c6989393487@nixpkgs.nixlore.dev>
In-Reply-To: <589897@nixpkgs.nixlore.dev>
References: <589897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589897#issuecomment-6989393487
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589897`
Commit: [`1e1f101fe5f73371af84425db1a368ac91a61f9f`](https://github.com/NixOS/nixpkgs/commit/1e1f101fe5f73371af84425db1a368ac91a61f9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e1f101fe5f73371af84425db1a368ac91a61f9f..pull/589897/head))
Merge: [`4ecfa6ecb45de5df1892b8d6101585776030e765`](https://github.com/NixOS/nixpkgs/commit/4ecfa6ecb45de5df1892b8d6101585776030e765)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44368356918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lv9acgwf9km47xvr94daa466mip2vm3k-coretoppings-5.0.0 \
  /nix/store/6llb9bmifp6hsg8if0pnc757krbsdkbn-dovecot-pigeonhole-0.5.21.1 \
  /nix/store/10i4w3rfwsybmvkvg0pkwx7x29s7dmd8-dovecot-2.4.5 \
  /nix/store/wwqib53wjyzw6q0aj03ny5rwkhnlbnir-dovecot-pigeonhole-2.4.5 \
  /nix/store/d4kcqgc335wkygymc58gp3c31bzznz5c-gerbera-3.3.0 \
  /nix/store/3iv5yd9a4mxnzrq9clh18gygq72mjm02-dovecot-fts-flatcurve-1.0.5 \
  /nix/store/wizzxjf7v190bsq1bg38yviv1bx51h4l-git-sync-0-unstable-2025-06-26 \
  /nix/store/5z8vwdfjsgjn5gbnvbhh8vdin8i2gy05-miriway-26.08.1 \
  /nix/store/0kwv8wj08h309wfbdkc0rgvv3xnb8q2x-fragments-3.0.1 \
  /nix/store/jvkbdgw5mly5ikbdmb397fbsvh99gfyr-nixpkgs-lib-tests \
  /nix/store/wz27ncja9qxjajznl0awf3pr48r6w0kc-sshlatex-0.8 \
  /nix/store/6fbqr47igs04ayiw79k1bakj5cja20c2-transmission-4.1.4-apparmor \
  /nix/store/4ynh72k05js69hp385q527f2dkyknz7q-transmission-4.1.4 \
  /nix/store/gyy009q1iq32zm961frk786660lnyp6v-dovecot-2.3.21.1 \
  /nix/store/rrvsyg0zhhrcqqzgaljlq8wqq987rpnm-kmscon-10.1.1 \
  /nix/store/4v2x6hgyxk1lzpn32ywga8laz8rallci-transmission-4.1.4 \
  /nix/store/h868f2p03skbwjxl2ncczp22bpmwycdz-lomiri-session-0.4 \
  /nix/store/aw1brr467ph7s4qz6ran02s002abnz1r-gitwatch \
  /nix/store/kj7ir70wzcf725s1rdra2dcvvahxxdgh-transmission-4.1.4-apparmor \
  /nix/store/3pqy60a2liib5sb3y8pa9abc4xwjhxjp-nextcloud-client-35.0.3-dev \
  /nix/store/42rpnfr6s4p7by9rqxkzacfscja8nann-kmscon-10.1.1-man \
  /nix/store/m70xhg4h1y8szjmic300zxsfn4fd91g2-inotify-tools-4.26.287 \
  /nix/store/1fdqjipgd1jf5ilgmqs7pkg1g4mgkv4l-transmission-4.1.4 \
  /nix/store/4y74qyhnf55pdqxrasd3n6qicbpvbdjc-expressvpn-3.52.0.2 \
  /nix/store/zi9icb46b65wy25zr95bmkpp6ny7bq2y-transmission-4.1.4-apparmor \
  /nix/store/qs4hzpcsah8n07p9zzi1g5s82cabvn3i-transmission-4.1.4-apparmor \
  /nix/store/87d477l739i367x2qv78nj0fzpsl9vhv-llpp-42 \
  /nix/store/6ci7bcmf0bcx5dm522r57l0lx2ayshza-transmission-4.1.4 \
  /nix/store/9ykzjzyyli0hhrv32hnbxwxhsy0bp7qw-nextcloud-client-35.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b357sjbnfj45dp1k7hr8vdchb57501qv-dovecot-fts-flatcurve-1.0.5 \
  /nix/store/fap6q6pdl94cwswg2gzj1haqrf4vrfpn-gerbera-3.3.0 \
  /nix/store/sx1xbwl0h1dyfjvcxa5vizcs0r4na094-sshlatex-0.8 \
  /nix/store/vw3lpx1jgr6wx3askmfifhna4585i6vm-git-sync-0-unstable-2025-06-26 \
  /nix/store/sa44xddw98xcsgyzvgh7ci59zfxkqjj4-nextcloud-client-35.0.3 \
  /nix/store/wbxaz5kpm6xnmiizr7kzgx17hvamc89p-transmission-4.1.4-apparmor \
  /nix/store/8q60laa9rxl1ww55vg3ir0s7lg5mzq83-nextcloud-client-35.0.3-dev \
  /nix/store/vb1w98fkl65ap9af28ns0w0sf1mvavm6-inotify-tools-4.26.287 \
  /nix/store/n1ynnx2xzdxng52dnaj0mcrnmvz38x8n-miriway-26.08.1 \
  /nix/store/8rmj0lfrcxnkmcn8d3kfxvxac0pfbs2r-lomiri-session-0.4 \
  /nix/store/9ncqi90xs8jmsj431nf1r01jhvb4a273-dovecot-pigeonhole-0.5.21.1 \
  /nix/store/665ay8d7rcpmlsy393s5yzms0s8sq8jj-nixpkgs-lib-tests \
  /nix/store/n5hss6hmk17d9hwgbb9d7zkcpkf9lnh5-transmission-4.1.4-apparmor \
  /nix/store/nj51drcas17c99m11b0aa21cmhhxakh9-dovecot-pigeonhole-2.4.5 \
  /nix/store/va0zjng1m39i76glrs5km0h6591jlaar-llpp-42 \
  /nix/store/kfgw49i7pjcsay93fjqzy9q06gcbcq6n-transmission-4.1.4-apparmor \
  /nix/store/pankcbh9fdq7md1zvzmd8fq892bv2ac0-transmission-4.1.4 \
  /nix/store/vw547jja3qszgaghkkg9majn9b59hfx1-transmission-4.1.4 \
  /nix/store/wzy89smz7gkvms79sg29sa794rj96wmz-kmscon-10.1.1 \
  /nix/store/0j3r1x5k76r00fdf43ks5kr52y1n26y3-coretoppings-5.0.0 \
  /nix/store/lzrl4d7p3dl9l1iny97jrk4yl92dhv48-transmission-4.1.4-apparmor \
  /nix/store/1gdrxsmjjhklbz2x4gybgcaa8zig4jhv-kmscon-10.1.1-man \
  /nix/store/d25fcwm3d3jqci1b9vzxa7kpr8q4ahcp-gitwatch \
  /nix/store/snw419gdsxr5m8dwvv031364wc5nnf9y-transmission-4.1.4 \
  /nix/store/87byjd2hwk7vzzbm1ancpd9adymm0mrh-fragments-3.0.1 \
  /nix/store/5q6imlc3k3j7xliysc4vqicpd9b7h2af-transmission-4.1.4 \
  /nix/store/d1kf88crrpz858yjgykd3gw0bskhbqil-dovecot-2.4.5 \
  /nix/store/qavjlkinnr3wja0saz6q7wznsazrlypw-dovecot-2.3.21.1
```
---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- dovecot (dovecot_2_4)
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5
- dovecot-fts-flatcurve
- expressvpn
- gerbera
- git-sync
- gitwatch
- inotify-tools
- kmscon
- libtransmission_4
- llpp
- fragments
- CuboCore.coretoppings
- nextcloud-client
- sshlatex
- miriway
- transmission_4
- transmission_4-gtk
- transmission_4-qt
- tests.lib-tests
- lomiri.lomiri-session

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- dovecot (dovecot_2_4)
- dovecot_2_3
- dovecot-fts-flatcurve
- dovecot_pigeonhole_0_5
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- gerbera
- git-sync
- gitwatch
- inotify-tools
- kmscon
- libtransmission_4
- llpp
- fragments
- miriway
- CuboCore.coretoppings
- sshlatex
- nextcloud-client
- transmission_4
- transmission_4-gtk
- transmission_4-qt
- lomiri.lomiri-session
- tests.lib-tests
