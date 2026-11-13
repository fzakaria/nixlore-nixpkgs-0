From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioshelly: 14.0.1 -> 14.6.0
Date: Fri, 13 Nov 2026 07:16:33 +0000
Message-ID: <587466.c6846730023@nixpkgs.nixlore.dev>
In-Reply-To: <587466@nixpkgs.nixlore.dev>
References: <587466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587466#issuecomment-6846730023
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587466`
Commit: [`88c18fcba463ef3405fa2b87e98f96480bc20abd`](https://github.com/NixOS/nixpkgs/commit/88c18fcba463ef3405fa2b87e98f96480bc20abd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88c18fcba463ef3405fa2b87e98f96480bc20abd..pull/587466/head))
Merge: [`bdba7a719f8afd42d6631308348ceecb78c706c5`](https://github.com/NixOS/nixpkgs/commit/bdba7a719f8afd42d6631308348ceecb78c706c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382587388/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gqzrc6fm2kkr8dvp5574j6vr2ag6cm37-homeassistant-test-motionblinds_ble-2026.11.1 \
  /nix/store/wnb9s2bn90clgdxpr71pdg1j6k27jl6i-homeassistant-test-chef_iq-2026.11.1 \
  /nix/store/i2b28b6p44p9q05n43ga7y6f7r9vzas6-homeassistant-test-ruuvitag_ble-2026.11.1 \
  /nix/store/7jbdya3k5r2nlzwkigw46gxc21f8haqp-homeassistant-test-bthome-2026.11.1 \
  /nix/store/njfsw5rhgz6a9hl3nlqa4jzw0mbmqkfh-homeassistant-test-sensorpro-2026.11.1 \
  /nix/store/fvylgw64scr6bpd0x86jl7fm1k1xrg2n-python3.13-aioshelly-14.3.0-dist \
  /nix/store/p3d8379f52m22hjyvrjh8qwd33mr7va6-homeassistant-test-bluetooth_le_tracker-2026.11.1 \
  /nix/store/fxc0pl51rvqfr1z403y8jiv1s9p1p2df-homeassistant-test-avea-2026.11.1 \
  /nix/store/9qnjmkb5k10l1dlwds8gwvhrpmyi6xg8-homeassistant-test-melnor-2026.11.1 \
  /nix/store/5942sl62yk6l9bba1g0lixql6ylrh0s9-python3.14-aioshelly-14.3.0-dist \
  /nix/store/f5ik0skj7xw7aah9r1qyaqk38qq6gxin-homeassistant-test-fjaraskupan-2026.11.1 \
  /nix/store/pl1laxhq64r1mzqfsrh2g6b9m01ggrjw-homeassistant-test-kegtron-2026.11.1 \
  /nix/store/xzndadc1lrx1lbpqzby5w1n1ldkgyk5z-python3.13-aioshelly-14.3.0 \
  /nix/store/dxfllqm7s0i2pw084plrjcx0lm6874y4-homeassistant-test-kulersky-2026.11.1 \
  /nix/store/7ynrssfmj9bh36wbhyysqdisqjdxnah2-homeassistant-test-mopeka-2026.11.1 \
  /nix/store/byvpsglz7xihbvhc5xvwlzkn8cd1vswj-homeassistant-test-leaone-2026.11.1 \
  /nix/store/g0asmpvaa9n4hnbdyq06i9r58zxgd3gn-homeassistant-test-sensirion_ble-2026.11.1 \
  /nix/store/f0b5a9rnn1jgn0jkj8n7gi7j25cfqakk-homeassistant-test-bluetooth-2026.11.1 \
  /nix/store/2wacp1pi11py2i1l0f2gm1ksbc7ih8d6-homeassistant-test-gardena_bluetooth-2026.11.1 \
  /nix/store/n1ka8plaqrxz2w636nw1b0vg08daic70-homeassistant-test-keymitt_ble-2026.11.1 \
  /nix/store/p5v9p5id15jvarm09xbiq9hz9yp3j2l3-homeassistant-test-dormakaba_dkey-2026.11.1 \
  /nix/store/6b845679xh8bzkd5bs6v9cn17lql71hc-homeassistant-test-moat-2026.11.1 \
  /nix/store/sjq40yn8n1r5f132kpwz07w081r9qzxl-homeassistant-test-homekit_controller-2026.11.1 \
  /nix/store/0lm744w5plsi9m8634gskqil2c2y654j-homeassistant-test-iron_os-2026.11.1 \
  /nix/store/yq83h8l28psk04jfcpyfhf0chyqh076r-homeassistant-test-thermobeacon-2026.11.1 \
  /nix/store/wwq3c6qpz6cj1hpymvw862d1kafahl28-python3.14-aioshelly-14.3.0 \
  /nix/store/x21bbdvapqhv7g1mysrwpwcimhamvdy0-homeassistant-test-ibeacon-2026.11.1 \
  /nix/store/532a4ifw4vvxfp7nnm494bha6h9vgqlc-homeassistant-test-besen-2026.11.1 \
  /nix/store/d25p1njgmasd6yh0rkiqlmkgqgdz5x9d-homeassistant-test-iseo_argo_ble-2026.11.1 \
  /nix/store/i9lsrvq0jl3iicg3izvlmfa6mw7vaskq-homeassistant-test-private_ble_device-2026.11.1 \
  /nix/store/v1qmnbjjs99bh7ak245hn8rnc8rc2r0s-homeassistant-test-snooz-2026.11.1 \
  /nix/store/mjpyihfgydz21p0nkc8dx2k0wfk48ilm-homeassistant-test-oralb-2026.11.1 \
  /nix/store/5c70a1rj52c785d7n5rgdbkacg9c0v1a-homeassistant-test-ld2410_ble-2026.11.1 \
  /nix/store/dw7bis0n25g4padqfqm2wg33zf9rzg4q-homeassistant-test-airthings_ble-2026.11.1 \
  /nix/store/4cjzx4rcx2p95jg2fpc4dcx114658iqy-homeassistant-test-aranet-2026.11.1 \
  /nix/store/1k3mmxxp8rr531pca2rr7v4w14169f0m-homeassistant-test-led_ble-2026.11.1 \
  /nix/store/63rcrnyxlap957zs2sis3imn3zld9d41-homeassistant-test-thermopro-2026.11.1 \
  /nix/store/459xyx8m8pjrmg9dhfilg0bk0lb4x2fh-homeassistant-test-bluemaestro-2026.11.1 \
  /nix/store/gcr1pbl9m1qiqjrbzswbmf0kqshn793s-homeassistant-test-shelly-2026.11.1 \
  /nix/store/9fxi4wya1wqzrhvamfh99plz5i294i64-homeassistant-test-opendisplay-2026.11.1 \
  /nix/store/q2k3p9day4pa6m7yxbr1dkj6mi8li59g-homeassistant-test-idasen_desk-2026.11.1 \
  /nix/store/jwz8529wk5d5gwaaxq8qj5lqdiagqmhj-homeassistant-test-govee_ble-2026.11.1 \
  /nix/store/z6wrxzlzk2k7kvs9aybgmbx67jl7cm90-homeassistant-test-inkbird-2026.11.1 \
  /nix/store/nh3nrlif4mmg9hmhgjw37ik237ch8slx-homeassistant-test-teslemetry-2026.11.1 \
  /nix/store/q753wf5abc8vf9vlf7ri4dzpbc25c4f7-homeassistant-test-bluetooth_adapters-2026.11.1 \
  /nix/store/ghbyya97dffca5l929mq666plnc3dr41-homeassistant-test-probe_plus-2026.11.1 \
  /nix/store/g5ckj4z0xs6q4a0dyfg37y6hbbfljawb-homeassistant-test-hue_ble-2026.11.1 \
  /nix/store/bygn23b8q9s0wagrf9d82mkf4h319azy-homeassistant-test-rapt_ble-2026.11.1 \
  /nix/store/cypsbymd6ja5cd3vf6m75vx8pyrkgqn2-homeassistant-test-eq3btsmart-2026.11.1 \
  /nix/store/c8m7fj2yjja4ibr57v8kj5szyqm9jlds-homeassistant-test-eufylife_ble-2026.11.1 \
  /nix/store/c843x0lvilsc570ybmsg21vaxbkxcbma-homeassistant-test-acaia-2026.11.1 \
  /nix/store/nail8jcbhjb3l4sgvmx9m46mzwyjpxm9-homeassistant-test-specialized_turbo-2026.11.1 \
  /nix/store/vpfjnnip4k07lmc510nnlwi4bp92w0hs-homeassistant-test-casper_glow-2026.11.1 \
  /nix/store/lmplfb7w38ncm7iyrj9c4qvdlgcix5xi-homeassistant-test-sensorpush-2026.11.1 \
  /nix/store/ypn2yjw1265gwsl6rchsy0s43hy2bfwl-homeassistant-test-xiaomi_ble-2026.11.1 \
  /nix/store/29w6z1vvyh75jr1ly7wnz13f84dpvkf5-homeassistant-test-husqvarna_automower_ble-2026.11.1 \
  /nix/store/13gn9xwf0x5gplj0dya1jz3g571bja7c-homeassistant-test-medcom_ble-2026.11.1 \
  /nix/store/vyvpzz2lw0ig22kyhyd1lslqjy3w3dy0-homeassistant-test-yalexs_ble-2026.11.1 \
  /nix/store/p6dks9763z6g5w5fyk2m19rqhwyhw681-homeassistant-test-zeroconf-2026.11.1 \
  /nix/store/ifcqrv7xfsna1shy199w61bi27w0j04q-homeassistant-test-qingping-2026.11.1 \
  /nix/store/0bcvissprn5fkn1sbs8n0jl8q46abcay-homeassistant-test-improv_ble-2026.11.1 \
  /nix/store/4abx29i7vlga89mxsla2c29lkl3bkb5d-homeassistant-test-switchbot-2026.11.1 \
  /nix/store/bpakkvfg883rlm3gi1r5qwgsh1abqlcf-homeassistant-test-tilt_ble-2026.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ml6k8q3nhziz7rdky9fl09y28jjqas4-homeassistant-test-keymitt_ble-2026.11.1 \
  /nix/store/0rll6zwzx6vqmxc2hqvanjl6cqjfxg3y-homeassistant-test-sensirion_ble-2026.11.1 \
  /nix/store/bsdzxww3jmbggm9agjw677bcdh4srpq4-python3.13-aioshelly-14.3.0-dist \
  /nix/store/ga71drzqs9njg9vkxs46clk7lbhrnkx7-homeassistant-test-melnor-2026.11.1 \
  /nix/store/74nmy8jh3na4jdkl6adz9hwkhv5xbhlp-homeassistant-test-bluetooth-2026.11.1 \
  /nix/store/5mrhzfyvnij311zm6pxbxyjhz0dbq1wn-homeassistant-test-rapt_ble-2026.11.1 \
  /nix/store/wrrb1ndaphszbdyal7ms3d35w8wf9qfn-python3.14-aioshelly-14.3.0-dist \
  /nix/store/17cl421n0zndxlxy0h666scm4bx04gg5-homeassistant-test-idasen_desk-2026.11.1 \
  /nix/store/gwv0iinigsx1drfvlg5p9pqyfjc5ggkp-homeassistant-test-besen-2026.11.1 \
  /nix/store/992rg22is4nkimpmd15xdqszndsgz5r6-homeassistant-test-eufylife_ble-2026.11.1 \
  /nix/store/543av8xn5v2qxw7y31glwbmpgpi2izbl-homeassistant-test-shelly-2026.11.1 \
  /nix/store/gvg1md937d7ydkvmnqh60wa913h70bpj-homeassistant-test-hue_ble-2026.11.1 \
  /nix/store/xqfn0syg8cwly61hds817x4r5v7c1fjc-homeassistant-test-probe_plus-2026.11.1 \
  /nix/store/ai1ipzf8s3srh8m0shs3q7gsrv691hdx-homeassistant-test-specialized_turbo-2026.11.1 \
  /nix/store/q2wnac1nrz618jkbrr5qi8i6id37h8rh-homeassistant-test-bluemaestro-2026.11.1 \
  /nix/store/mq2gaqjj2xkfl4f3xwsvk202d050z861-homeassistant-test-tilt_ble-2026.11.1 \
  /nix/store/vlpv8rhr4d95m9l08v0bclylxrnavvvs-homeassistant-test-leaone-2026.11.1 \
  /nix/store/dwhxaan5lws20w7qab2pvliysqkg5lin-homeassistant-test-qingping-2026.11.1 \
  /nix/store/fyb3qbdnnyhwswx1rd3jncfvbhz9lh73-homeassistant-test-acaia-2026.11.1 \
  /nix/store/nzq2rz15r21s5yz0ydz31a8g50vbywrs-homeassistant-test-motionblinds_ble-2026.11.1 \
  /nix/store/lg5i9ldnvyz6xxz08iw69qhgm1kyav9r-homeassistant-test-govee_ble-2026.11.1 \
  /nix/store/mk4pj8fzc9q0phfrdr0h2jp8h99hi4ny-homeassistant-test-husqvarna_automower_ble-2026.11.1 \
  /nix/store/pfmrl4801ps6fpjfzric9xfnsyczm565-homeassistant-test-airthings_ble-2026.11.1 \
  /nix/store/gm6hfjn8vsvxwa1y4sm1ydnhxr8d68yn-homeassistant-test-bthome-2026.11.1 \
  /nix/store/5085xzpkyk7gpzvyhv41wagzyx0609ql-homeassistant-test-led_ble-2026.11.1 \
  /nix/store/a0wvpfm9pf4nqghz1pbmxhfygj6prnk1-homeassistant-test-thermobeacon-2026.11.1 \
  /nix/store/sa0glmddqi3yl50wzi8gfal8ci3kp4a2-homeassistant-test-improv_ble-2026.11.1 \
  /nix/store/w0yvhls9707clgrvsyjg12p7hpn72wf5-homeassistant-test-oralb-2026.11.1 \
  /nix/store/vrl61k3y7dmv0jwhbvxn0lhzvc3x6l77-homeassistant-test-snooz-2026.11.1 \
  /nix/store/id68jyp4rdnkv6qfgj5dsns87w36jmwl-homeassistant-test-thermopro-2026.11.1 \
  /nix/store/pghlj7wqkfm13rrg8p72kcw79zmcqwlc-homeassistant-test-switchbot-2026.11.1 \
  /nix/store/bqjy6rl8r8xyl8mjk34p9kvflxdmml4s-homeassistant-test-private_ble_device-2026.11.1 \
  /nix/store/6mylv473d2vkv3il0nlj8zasd2qvpwdh-homeassistant-test-casper_glow-2026.11.1 \
  /nix/store/fga5q34lpdmldc3xnhmn1jra17g8k4hi-homeassistant-test-homekit_controller-2026.11.1 \
  /nix/store/km3g48q3c0cqz253ikx0lv9a99xnjz5s-homeassistant-test-gardena_bluetooth-2026.11.1 \
  /nix/store/8yy9p8v5667lnc7jb9vy79n26spp248l-homeassistant-test-moat-2026.11.1 \
  /nix/store/bhd0irds2601yq0yxr3g99nzf4rfi4nr-homeassistant-test-kegtron-2026.11.1 \
  /nix/store/mjbv5kk853h52b3g4ddva1l4qqik65fz-homeassistant-test-xiaomi_ble-2026.11.1 \
  /nix/store/bv8g8rf170dymbvfda7jbszqllnjnid2-homeassistant-test-mopeka-2026.11.1 \
  /nix/store/hpfw8dfww72wzwpwnqv1fnahrxba077a-homeassistant-test-ld2410_ble-2026.11.1 \
  /nix/store/1p6hzrj1x75ix6j1yajdn219jfs8y99l-homeassistant-test-eq3btsmart-2026.11.1 \
  /nix/store/sfbcy4ad01kn9x77vcnb8ywp8b9vqfwn-homeassistant-test-sensorpush-2026.11.1 \
  /nix/store/dhp0r3dnfnlzq5qn45mcjy182zdjpi8d-homeassistant-test-bluetooth_adapters-2026.11.1 \
  /nix/store/d3six32s26iychdrfqnjh96kh55bfpm9-homeassistant-test-dormakaba_dkey-2026.11.1 \
  /nix/store/9mp28cvlfqwklpd7xrsm872wxqldj13k-python3.14-aioshelly-14.3.0 \
  /nix/store/r1b32z7linfdqwc1q46c4j2bwbj24ff8-homeassistant-test-iseo_argo_ble-2026.11.1 \
  /nix/store/ghdxdnp5dnwkz196lxd7jzsqa4d4nf2y-homeassistant-test-teslemetry-2026.11.1 \
  /nix/store/l4ady6vsidm2n8xq6ll1zq2l84x4pdds-homeassistant-test-ibeacon-2026.11.1 \
  /nix/store/q2sh1mwk7mgnyzgkpzyfan9lj4acvaa2-homeassistant-test-opendisplay-2026.11.1 \
  /nix/store/a2cy7lda0yb9nq9k3xmqxwpj5zv90ryn-homeassistant-test-iron_os-2026.11.1 \
  /nix/store/4z2lzdjy7db6glal919m5xwwx3s3g629-python3.13-aioshelly-14.3.0 \
  /nix/store/p9h38arkywgmca001bfjqrrbx7xxflps-homeassistant-test-fjaraskupan-2026.11.1 \
  /nix/store/91d1nyrxcph9p3nx9v8568pnsbf56kvj-homeassistant-test-kulersky-2026.11.1 \
  /nix/store/4i72230ld4y9lky6i05y9rj2blw5jmip-homeassistant-test-ruuvitag_ble-2026.11.1 \
  /nix/store/11966a4shdfdjna454avg8cffx6qy310-homeassistant-test-bluetooth_le_tracker-2026.11.1 \
  /nix/store/m8phalln97x3ry5gnl5m6wx2hz8nard1-homeassistant-test-medcom_ble-2026.11.1 \
  /nix/store/4s44yk6h5gh9vs62l9b77aipzxrw2msj-homeassistant-test-yalexs_ble-2026.11.1 \
  /nix/store/flvgkpwz2bbmwhkp6il1g1jzzskx662i-homeassistant-test-avea-2026.11.1 \
  /nix/store/dlb4z4vv49h5s95b0vbrcy9b0jllzrny-homeassistant-test-chef_iq-2026.11.1 \
  /nix/store/hxswwnm7dlic5nd72gvlcf0py36kxf23-homeassistant-test-zeroconf-2026.11.1 \
  /nix/store/zl2w69hkf5kz8829jq7ix08vpm8h0iap-homeassistant-test-aranet-2026.11.1 \
  /nix/store/rg8drba19xanicpmhl50831p3l582fp4-homeassistant-test-sensorpro-2026.11.1 \
  /nix/store/k89xwl9x6hxyb5iidpmv1rahs1pkha4w-homeassistant-test-inkbird-2026.11.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.victron_ble

  :white_check_mark: 61 packages built:

- python314Packages.aioshelly
- python313Packages.aioshelly
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.avea
- tests.home-assistant-components.acaia
- tests.home-assistant-components.aranet
- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.casper_glow
- tests.home-assistant-components.chef_iq
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.bthome
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.besen
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.eufylife_ble
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.iseo_argo_ble
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.leaone
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.melnor
- tests.home-assistant-components.moat
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.qingping
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.oralb
- tests.home-assistant-components.specialized_turbo
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.shelly
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.zeroconf
- tests.home-assistant-components.teslemetry
- tests.home-assistant-components.snooz

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.victron_ble

  :white_check_mark: 61 packages built:

- python313Packages.aioshelly
- python314Packages.aioshelly
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.avea
- tests.home-assistant-components.besen
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.acaia
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.casper_glow
- tests.home-assistant-components.chef_iq
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.aranet
- tests.home-assistant-components.eufylife_ble
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.iseo_argo_ble
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.bthome
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.leaone
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.moat
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.oralb
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.qingping
- tests.home-assistant-components.melnor
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.shelly
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.specialized_turbo
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.zeroconf
- tests.home-assistant-components.teslemetry
- tests.home-assistant-components.snooz
