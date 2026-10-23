From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-argparse: 0.6.0 -> 0.6.1
Date: Fri, 23 Oct 2026 04:27:34 +0000
Message-ID: <557908.c6357378830@nixpkgs.nixlore.dev>
In-Reply-To: <557908@nixpkgs.nixlore.dev>
References: <557908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557908#issuecomment-6357378830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557908`
Commit: [`c1285db75f43196ace97a80183a002dd04b6d1f4`](https://github.com/NixOS/nixpkgs/commit/c1285db75f43196ace97a80183a002dd04b6d1f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1285db75f43196ace97a80183a002dd04b6d1f4..pull/557908/head))
Merge: [`3594d40178e15f3b8889ce5a4d41e13ed7089c7b`](https://github.com/NixOS/nixpkgs/commit/3594d40178e15f3b8889ce5a4d41e13ed7089c7b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39899864517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zkh7plbv1667rlvbd9jzbr74lbjqja0c-homeassistant-test-august-2026.10.2 \
  /nix/store/paw5nhd50d1vrwam8x7ab2pl0dwbxj4w-vim-plugins-updater-0.1 \
  /nix/store/xixq2wcnd1wlr2wpps2r6zakm72gz3d8-homeassistant-test-withings-2026.10.2 \
  /nix/store/0fapj8955m3vynklqj16hzsjzhdh7wfd-homeassistant-test-cloud-2026.10.2 \
  /nix/store/47zj2a4wp6lb01wwjjq3giwgd5iinhdc-python3.14-nix-prefetch-github-7.1.0-man \
  /nix/store/210fvd9apn362cp05p4c8anb06l3n18m-python3.14-python-matter-server-8.1.2-dist \
  /nix/store/bdddx8m4l3p1s1411iq69vb9bnmg0s36-python3.13-home-assistant-chip-clusters-2025.7.0 \
  /nix/store/mdkgb4arx2m16wal7m9clkhmqy2khxzz-python3.13-sphinx-argparse-0.6.1 \
  /nix/store/ladzb3xz6wc7y7kbs603y65826vfkv64-homeassistant-test-loqed-2026.10.2 \
  /nix/store/4izr7drxgdm2q2si0348q3jzg3rlznhp-homeassistant-test-script-2026.10.2 \
  /nix/store/s9qr79m1rqwr7ap1p1j874r2ddn9b4fz-homeassistant-test-automation-2026.10.2 \
  /nix/store/0lnn7nwj4lpxwhlbj5hfzwjdk1h6blhi-homeassistant-test-onedrive-2026.10.2 \
  /nix/store/xlirpzrvzbv9svlx15zg5afhfcx3iymj-homeassistant-test-rachio-2026.10.2 \
  /nix/store/v82d4a31jirrm4zappdbyk9nx8hnbh61-python3.14-home-assistant-chip-core-2025.7.0 \
  /nix/store/mwy5hw5s9hgw0j30phd3qn75yad305ib-python3.14-sphinx-argparse-0.6.1 \
  /nix/store/ipplnh1d4ad0phnyic4hmhl3pvka9548-python3.14-python-matter-server-8.1.2 \
  /nix/store/4sics77sc2554117zlscz59pd679l78q-homeassistant-test-owntracks-2026.10.2 \
  /nix/store/a6asxp0ky6brpafj7v5llkkzhs1cha7w-python3.13-sphinx-argparse-0.6.1-dist \
  /nix/store/zsidimff472hgqn7mvxbp3ik3b59sy82-python3.14-home-assistant-chip-clusters-2025.7.0-dist \
  /nix/store/mjs1848bcnmcan3394xas8l6zsc24cp6-python3.14-nix-prefetch-github-7.1.0-man \
  /nix/store/i793i5aw198fbwzvvz6apad8xw88dryd-python3.13-python-matter-server-8.1.2-dist \
  /nix/store/ss9vr9kcsicppn6xxml733fipzn9n63n-python3.14-python-matter-server-8.1.2 \
  /nix/store/xaic3r1ad65kwvfd6z7133s3d91c17if-homeassistant-test-yale-2026.10.2 \
  /nix/store/nlk7x4npz9jlbi5cj3l4m68ds2jxrarz-python3.13-python-matter-server-8.1.2 \
  /nix/store/6baxpg2acj8zacis23ax239mqb8yiplr-khard-0.22.0-dist \
  /nix/store/58sg4y1ancg7dr4wb65a5sdl0b99982b-homeassistant-test-default_config-2026.10.2 \
  /nix/store/74lkan49kvp41s075afgf4hbvv92vv4w-homeassistant-test-switchbot_cloud-2026.10.2 \
  /nix/store/g4wn0px5sbjc1xb5nbw3h6h1fx6cpcbq-homeassistant-test-http-2026.10.2 \
  /nix/store/2gnbsx8afl4l273g9vzppjldj2447b0a-python3.13-home-assistant-chip-core-2025.7.0 \
  /nix/store/mw56nk61g49i7rbxplmjkm0kahn7a7dy-python3.14-nix-prefetch-github-7.1.0-dist \
  /nix/store/a9fsjd67v4krgjfwr3iy08di9a14h2xc-homeassistant-test-netatmo-2026.10.2 \
  /nix/store/j6c5rrblrqqnzbhvc9mhqgi2b9aji8n8-python3.13-matter-python-client-1.4.0-dist \
  /nix/store/q10aib6rwir93fg04i48n3fmna2gvw79-python3.13-nix-prefetch-github-7.1.0 \
  /nix/store/hvxji001s9l9hjvj4rigjjxfaljrh01w-home-assistant-chip-wheels-2025.7.0 \
  /nix/store/0g22pzvd6wm885fnk63jplisxcxnnf5h-python3.13-home-assistant-chip-core-2025.7.0-dist \
  /nix/store/swaszvx99s9by7dhggf6hd4mmi1jgpzh-homeassistant-test-watts-2026.10.2 \
  /nix/store/2jrzx9rs4m05zps86hykilyq6l69pk5w-homeassistant-test-plaato-2026.10.2 \
  /nix/store/8g9dsaa6x4afapw476kcf93zp69yw68f-home-assistant-chip-wheels-2025.7.0 \
  /nix/store/0cq9z0qwq6kddgxcwy274fb29jzkfh0f-python3.14-home-assistant-chip-clusters-2025.7.0 \
  /nix/store/0zc9c6yjvwc9sfyicw1f165fmfyzf0a8-python3.13-nix-prefetch-github-7.1.0-dist \
  /nix/store/7njwmfyzp3vyxx6a0qna7pxd7pv9dxiv-khard-0.22.0 \
  /nix/store/9v5v0k01s1v76lwavd3adcc6g2jkspp1-python3.13-matter-python-client-1.4.0 \
  /nix/store/p4gwhgrfrvn884kyqzk4zmiygn3i8ldg-python3.14-matter-python-client-1.4.0 \
  /nix/store/kd87rba2alhk3r426di1sbg04w3llg81-python3.14-python-matter-server-8.1.2-dist \
  /nix/store/pxacqic24ckqvayin9iwdpgnasn2abdi-homeassistant-test-miele-2026.10.2 \
  /nix/store/kiwcpzvdzyprxs6ny16nk6ji09b888a7-homeassistant-test-matter-2026.10.2 \
  /nix/store/vrbrwagnvcav4kfqjbdndhd98wpn6jb2-python3.14-matter-python-client-1.4.0-dist \
  /nix/store/d21alssflvm9s2vmzqfvmawrhh5dw5s9-python3.13-nix-prefetch-github-7.1.0-man \
  /nix/store/g24b630gsrn1fb1a3vnqngnzavfwxqmz-homeassistant-test-onedrive_for_business-2026.10.2 \
  /nix/store/wlbnxwyh46whklcay1xl14v4wcp4bq43-python3.14-nix-prefetch-github-7.1.0-dist \
  /nix/store/5kvybfyhf8ra9x3jfss6yxam92c5bc8a-homeassistant-test-yolink-2026.10.2 \
  /nix/store/10i3sgnlmx5cbka2x1nbrjrcr9iihx2v-python3.14-sphinx-argparse-0.6.1-dist \
  /nix/store/shg3j4ahcv57nbag5xgk9ia12fcbz47w-homeassistant-test-alexa-2026.10.2 \
  /nix/store/bszkxyr41ic6lhr8spqk6fwsspm0yapq-homeassistant-test-toon-2026.10.2 \
  /nix/store/r236d2hyn9zz54dqvhky47l9mwfiq3l4-python3.14-nix-prefetch-github-7.1.0 \
  /nix/store/syxa3i8bdcc34w80sqh1carjlmlvapjr-lbdb-0.57 \
  /nix/store/knbkl0gffcqyha3c3d69lh4m3jhzgdsx-homeassistant-test-cast-2026.10.2 \
  /nix/store/s9aw7hlqg6ad752banvrli1hi6a4ajf4-python3.14-nix-prefetch-github-7.1.0 \
  /nix/store/rpydmg6q5w00mwbs4ibfzpvs3qyfrh01-python3.14-home-assistant-chip-core-2025.7.0-dist \
  /nix/store/3id2wmnm9q2cwkr098zfjqbg6zjk4lpg-python3.13-home-assistant-chip-clusters-2025.7.0-dist \
  /nix/store/5gc0rczyxk3mgyph32wbmayj6j3dxp8z-homeassistant-test-google_assistant-2026.10.2 \
  /nix/store/srzvm7m44pqpby7s585df77p5kmr2wq7-homeassistant-test-mobile_app-2026.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0j01w4k88zsgmd3yaxj344l6ncggm49l-homeassistant-test-default_config-2026.10.2 \
  /nix/store/xxz6srqj85412905iksh5cp4cs19hx2m-python3.14-python-matter-server-8.1.2-dist \
  /nix/store/p7p89k6j3ddzw7y4ifpfqgb4rnka1ppb-python3.14-nix-prefetch-github-7.1.0-dist \
  /nix/store/gqv0ml7yds740m953yrxlhqxvg76c0dx-python3.14-python-matter-server-8.1.2 \
  /nix/store/68aynwj64dx7r562d89hcwkv7aijgjl2-homeassistant-test-onedrive-2026.10.2 \
  /nix/store/3j2z3fwa7a20kcyhmam41w7cijzipzxa-python3.14-sphinx-argparse-0.6.1-dist \
  /nix/store/b3w6n7c5hqcg4rrai7w1sg4qij8j3qc8-homeassistant-test-automation-2026.10.2 \
  /nix/store/59ypayr8g03j00wnbp87g8yx4ikzwiv3-python3.13-nix-prefetch-github-7.1.0-dist \
  /nix/store/fidbnx15ajwvhg6nxwx3fbxf6anyh1ng-python3.14-matter-python-client-1.4.0 \
  /nix/store/wvlimjld50pjbaizih896bvdyk7fp7qh-homeassistant-test-yolink-2026.10.2 \
  /nix/store/a90m2jz0wwnhm18bcrxb0852dbzcylp2-homeassistant-test-cast-2026.10.2 \
  /nix/store/gqgvbr8hyl0wkn47p3gl1d3c18m9f99q-python3.13-home-assistant-chip-core-2025.7.0 \
  /nix/store/26bsiinpi0mw6dws7s7gmlw6508v3kcw-python3.14-nix-prefetch-github-7.1.0-dist \
  /nix/store/a6ff87ymsa3zsbn7v69n2jy0shdhkxin-khard-0.22.0-dist \
  /nix/store/qiz29bkpkl8fa9y439zxlbijlzvz5b7y-homeassistant-test-plaato-2026.10.2 \
  /nix/store/irzpmi9pwgpn8j0li87x258y1pyvpscs-homeassistant-test-owntracks-2026.10.2 \
  /nix/store/5znphhm6ffw3877fw5czx9zkkny1vcwj-python3.13-python-matter-server-8.1.2-dist \
  /nix/store/gq5dwavz6b1gb3hk3s1x4y4h3g1m14cj-python3.13-nix-prefetch-github-7.1.0-man \
  /nix/store/bm3jy621r0gfmynh4n2mq990k6phdgli-python3.13-home-assistant-chip-clusters-2025.7.0-dist \
  /nix/store/14znminfvgyzmc22lzf8d4pi0lyix8lz-python3.14-home-assistant-chip-clusters-2025.7.0-dist \
  /nix/store/dlv6hcjy5zgxqnrv06dajmkc0q4sccy5-homeassistant-test-http-2026.10.2 \
  /nix/store/q05vgnnj4q1w48gjz7nlic6277808g5b-lbdb-0.57 \
  /nix/store/k4kwc8zkfnvp0wwcs625cp27nldvl9bj-homeassistant-test-google_assistant-2026.10.2 \
  /nix/store/nxaq7ac30dxwwd0ryrbysb72izj1wjcb-vim-plugins-updater-0.1 \
  /nix/store/sld8h8s0j0sx8k3ba6wkr1vds6rmv3pn-homeassistant-test-toon-2026.10.2 \
  /nix/store/0f2vvkyqpm7sdy9imkijjv9d1iabnfha-python3.14-sphinx-argparse-0.6.1 \
  /nix/store/710d5grjwjxf591wkn889kz37ql9mllc-python3.13-sphinx-argparse-0.6.1 \
  /nix/store/8avd5bv55lgznljlcv7qjayyabc5hn61-python3.13-home-assistant-chip-core-2025.7.0-dist \
  /nix/store/zw19zj8q9p4a54jy900nkldwz4ghl62f-python3.14-home-assistant-chip-core-2025.7.0 \
  /nix/store/kq26g99vkcb9h8vdjrsz48sily9dkamn-homeassistant-test-alexa-2026.10.2 \
  /nix/store/186zg3xgf0ddldpd86f3s4bcx546cfxq-homeassistant-test-cloud-2026.10.2 \
  /nix/store/n24lasvd8c7wgq9ks1rh9y5gnjcx4q7n-python3.13-matter-python-client-1.4.0 \
  /nix/store/jdzf9y1bjqg6plqac35g59fj1df4gb6i-homeassistant-test-rachio-2026.10.2 \
  /nix/store/lmnwv5flr7rrf4ky65j2f0kcdpc3j59g-python3.14-python-matter-server-8.1.2 \
  /nix/store/2h5cn8j2y5wjb80n8drkw3kgrkayvsql-python3.14-python-matter-server-8.1.2-dist \
  /nix/store/myrnqnc2dvj1zlvri264q5lb3xbxvlzn-python3.14-home-assistant-chip-core-2025.7.0-dist \
  /nix/store/iwfg2c2sv98vkr2n8ra2w8j5gdw3ldag-python3.14-home-assistant-chip-clusters-2025.7.0 \
  /nix/store/yjzsgg9rlwh267icrrrfzr42vp5khnsh-homeassistant-test-withings-2026.10.2 \
  /nix/store/8mcqv4kdg2pf2h6w046pzyj9iym9b3j8-python3.14-nix-prefetch-github-7.1.0 \
  /nix/store/j1ynzjkarm0vb22fn0g6h40aya7hylhz-khard-0.22.0 \
  /nix/store/lmg84zw1l131kv33kvka3ksgk7hx33aw-home-assistant-chip-wheels-2025.7.0 \
  /nix/store/1bjq370r8409zwqxmmz1ckhq2bkrv0g5-python3.13-sphinx-argparse-0.6.1-dist \
  /nix/store/fcfwdfn1pcapws5nxd8z4r4p3insbmjm-python3.14-nix-prefetch-github-7.1.0-man \
  /nix/store/brxwdx1m7n6l15yym8zykdr89ab22c7j-homeassistant-test-mobile_app-2026.10.2 \
  /nix/store/1drdhvdjksbjz9n3j4mqmr3vfy8dcrz6-homeassistant-test-onedrive_for_business-2026.10.2 \
  /nix/store/cjs96r78ys1fk3g8w01lnm6cj2pmx9h3-homeassistant-test-matter-2026.10.2 \
  /nix/store/m5yf34xbpxanm7yrpswlh3l7qjcdh91h-python3.14-nix-prefetch-github-7.1.0-man \
  /nix/store/svmn83pk6zcdplp717fxw4pwqpi8m5yn-homeassistant-test-miele-2026.10.2 \
  /nix/store/88j885dvwfj7r23k9g56x5jg2x29cbd2-homeassistant-test-switchbot_cloud-2026.10.2 \
  /nix/store/mwnv0kp7fw2cbmsld4s7gv0k00da6ish-home-assistant-chip-wheels-2025.7.0 \
  /nix/store/bm68hkxyncgabgsp1mnrzyndcwcp7cnl-homeassistant-test-loqed-2026.10.2 \
  /nix/store/46ais1x897yh4hqr5pn80cnqk12pzk3y-homeassistant-test-august-2026.10.2 \
  /nix/store/qz5rnl57bkk2x2samip9ghi85jiq250x-python3.13-python-matter-server-8.1.2 \
  /nix/store/ds0ysmq8b7vab8i8ig58dj6ya0x76pa0-homeassistant-test-script-2026.10.2 \
  /nix/store/nm0wy3l89g3n6jjrbbvqszrpbjb94sgh-homeassistant-test-yale-2026.10.2 \
  /nix/store/mhhnksh7q7c7aixfh6p6914p0pb8fvr1-python3.14-matter-python-client-1.4.0-dist \
  /nix/store/91r1sicnx5lyhckh9yy3zjakpndf0vps-homeassistant-test-netatmo-2026.10.2 \
  /nix/store/lcmqf2xf9hkyl5cams075pjzhqcbd2h8-homeassistant-test-watts-2026.10.2 \
  /nix/store/izyib2wnplhvv0wjbm2rqhxr94qbfgam-python3.13-nix-prefetch-github-7.1.0 \
  /nix/store/3qq2gj8csx77sncpfjmf5mjcdvs9rm4h-python3.13-matter-python-client-1.4.0-dist \
  /nix/store/xrmnr5bv77n82az7vk4p5qxm7627mdfa-python3.13-home-assistant-chip-clusters-2025.7.0 \
  /nix/store/diqqxl5dazvm6fam2nw4bbjs54h6kzbn-python3.14-nix-prefetch-github-7.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4m2qgf76asfw9a1089vnf2kwacrnzs0x-python3.14-nix-prefetch-github-7.1.0 \
  /nix/store/pz6rx7d9mk0ar4lz8q4xpw73js24zgck-python3.13-sphinx-argparse-0.6.1-dist \
  /nix/store/p7sfx07xr9gp00yxb19ykl5qcf08sf7x-lbdb-0.57 \
  /nix/store/nkhs4cpkbv0vbz9fvd87y1563q910dfw-python3.14-nix-prefetch-github-7.1.0 \
  /nix/store/m16lb546clj05zxi4why5nlw4x3i5gv7-python3.14-sphinx-argparse-0.6.1 \
  /nix/store/jfqv75hrvqfxay08pc8dkp4z8rsmsrhf-python3.14-nix-prefetch-github-7.1.0-man \
  /nix/store/mw3rdc1qh4pj65dd5f6gz871p9ikyz8g-python3.14-nix-prefetch-github-7.1.0-man \
  /nix/store/kgikjz0507x08dmlfrnn5qy1rlm5d7a1-python3.13-nix-prefetch-github-7.1.0-dist \
  /nix/store/hg9a5gsgxcafa030b0gd16mhgplf9m0j-python3.13-nix-prefetch-github-7.1.0 \
  /nix/store/iy94g6x37q7cfnqczl0silbv95cpa0bi-python3.13-sphinx-argparse-0.6.1 \
  /nix/store/x1bpc0fm8dhfqiypxzmljfb8v9dgqs1f-vim-plugins-updater-0.1 \
  /nix/store/56l0f63zr1m8v1bz5d19slybwgvgsfnp-python3.13-nix-prefetch-github-7.1.0-man \
  /nix/store/9ghmw4x9mwkd9z263ir8iq3yq8crcrrx-python3.14-nix-prefetch-github-7.1.0-dist \
  /nix/store/82m64xmkqzdfk9dyn919l5majh1dnkw1-khard-0.22.0 \
  /nix/store/akj70j0llnyw7c5da6mv26q0gvw2x3sd-python3.14-nix-prefetch-github-7.1.0-dist \
  /nix/store/lm3f630kbk68xb84krdjzw9ib8brg35m-python3.14-sphinx-argparse-0.6.1-dist \
  /nix/store/3ygdfyps9ivb4fqji79cjszch8344kvr-khard-0.22.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.overseerr

  :white_check_mark: 44 packages built:

- khard
- nix-prefetch-github
- python313Packages.home-assistant-chip-clusters
- python-matter-server
- python313Packages.home-assistant-chip-core
- python313Packages.matter-python-client
- python313Packages.nix-prefetch-github
- lbdb
- python313Packages.sphinx-argparse
- python313Packages.home-assistant-chip-wheels
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-wheels
- python314Packages.matter-python-client
- python314Packages.nix-prefetch-github
- python314Packages.python-matter-server
- python314Packages.sphinx-argparse
- python313Packages.python-matter-server
- python314Packages.home-assistant-chip-clusters
- tests.home-assistant-components.alexa
- tests.home-assistant-components.automation
- tests.home-assistant-components.cloud
- tests.home-assistant-components.cast
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.default_config
- tests.home-assistant-components.loqed
- tests.home-assistant-components.august
- tests.home-assistant-components.http
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.miele
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yale
- tests.home-assistant-components.yolink
- tests.home-assistant-components.matter
- tests.home-assistant-components.toon
- vimPluginsUpdater

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.overseerr

  :white_check_mark: 44 packages built:

- khard
- nix-prefetch-github
- python313Packages.home-assistant-chip-clusters
- python-matter-server
- lbdb
- python313Packages.home-assistant-chip-core
- python313Packages.nix-prefetch-github
- python313Packages.home-assistant-chip-wheels
- python313Packages.sphinx-argparse
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-wheels
- python314Packages.matter-python-client
- python314Packages.nix-prefetch-github
- python314Packages.python-matter-server
- python314Packages.sphinx-argparse
- python313Packages.python-matter-server
- python313Packages.matter-python-client
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.alexa
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.default_config
- tests.home-assistant-components.loqed
- tests.home-assistant-components.http
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.matter
- tests.home-assistant-components.yolink
- vimPluginsUpdater
- tests.home-assistant-components.august
- tests.home-assistant-components.yale

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- khard
- lbdb
- nix-prefetch-github
- python313Packages.nix-prefetch-github
- python313Packages.sphinx-argparse
- python314Packages.nix-prefetch-github
- python314Packages.sphinx-argparse
- vimPluginsUpdater
