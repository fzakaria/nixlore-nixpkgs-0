From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matter-ble-proxy: 1.4.0 -> 1.5.5
Date: Fri, 30 Oct 2026 06:04:53 +0000
Message-ID: <580433.c6516187534@nixpkgs.nixlore.dev>
In-Reply-To: <580433@nixpkgs.nixlore.dev>
References: <580433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580433#issuecomment-6516187534
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580433`
Commit: [`c7b780930a9a6bc066443b6f0029a13ec6f798cf`](https://github.com/NixOS/nixpkgs/commit/c7b780930a9a6bc066443b6f0029a13ec6f798cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7b780930a9a6bc066443b6f0029a13ec6f798cf..pull/580433/head))
Merge: [`e47e404ba7d07953ee1625aaa5c2227c88f7fd5c`](https://github.com/NixOS/nixpkgs/commit/e47e404ba7d07953ee1625aaa5c2227c88f7fd5c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010991323/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4p8dgxnx5sfiii9dnxj93cgrh1c4cvkc-homeassistant-test-yolink-2026.10.4 \
  /nix/store/5wm5r5rd2iymg3yqvql6fs985pr1z8gr-homeassistant-test-overseerr-2026.10.4 \
  /nix/store/fpizn947sy9iv5k4psgr501hw2pw6i5z-homeassistant-test-matter-2026.10.4 \
  /nix/store/h1i2a8lnrrqymzvdyd5fvj2z1bzqx6m0-homeassistant-test-cast-2026.10.4 \
  /nix/store/54q9bdhgzbzfh50ky07iq9yix87lzjwp-homeassistant-test-onedrive_for_business-2026.10.4 \
  /nix/store/y4wc7dwl2z9jwcfbf8lkjdbbiiymfg50-homeassistant-test-onedrive-2026.10.4 \
  /nix/store/h8532s33dwv259lzhkcy01aj8dl1x7sk-homeassistant-test-switchbot_cloud-2026.10.4 \
  /nix/store/i2lbgn2h3xywfm5il1v45nijxn4xqyfx-homeassistant-test-default_config-2026.10.4 \
  /nix/store/igan5k7d8l57xd0f3fqvc84qlfk97f8i-homeassistant-test-watts-2026.10.4 \
  /nix/store/2lqz0cac7g7v2m7iqn1iipblcmr5mi0c-homeassistant-test-mobile_app-2026.10.4 \
  /nix/store/2n94y450mxifvrr9jmanijscplczl2s7-homeassistant-test-google_assistant-2026.10.4 \
  /nix/store/zpqs3wn2wzjakdmr4vydnzv8qaqy0azp-homeassistant-test-automation-2026.10.4 \
  /nix/store/ngg5n057ivc18m46m0rpzypw5cv4877f-homeassistant-test-loqed-2026.10.4 \
  /nix/store/6i26wybhn9k177fdzp607k808rf1fx73-homeassistant-test-yale-2026.10.4 \
  /nix/store/d9c136sa3j00kgsvq9skcxl82gh0ayqv-homeassistant-test-monzo-2026.10.4 \
  /nix/store/x6rvyff8qlwjrpwnmi10x65acziy4psw-homeassistant-test-august-2026.10.4 \
  /nix/store/39qyy98x91pn6kl6pj869ya7b5kmkvgn-python3.14-matter-ble-proxy-1.5.5-dist \
  /nix/store/wjcfj76j0dd0rk6i2wy3dmjj41wl6mi6-homeassistant-test-rachio-2026.10.4 \
  /nix/store/rk7zqjqavnwppw35hv2wzg28dga5qxaq-homeassistant-test-cloud-2026.10.4 \
  /nix/store/a66s3q8h6p0ligjg8wl1ijx4yabz01sa-homeassistant-test-miele-2026.10.4 \
  /nix/store/32sff24ys4f9lv94zvfdkbpxjsxijcir-python3.13-matter-ble-proxy-1.5.5-dist \
  /nix/store/yn6wfm679h0n0p5cc45l1nvxp0fmq9zf-homeassistant-test-alexa-2026.10.4 \
  /nix/store/ymsnhq6s99vybsdnswpnvlxkc33naf37-homeassistant-test-owntracks-2026.10.4 \
  /nix/store/i23gajsn46ywwyzsycsqpsb4wvgnamrb-homeassistant-test-script-2026.10.4 \
  /nix/store/32khdbz7x1blm3y5n5vlgsc6b7ym3d9z-homeassistant-test-toon-2026.10.4 \
  /nix/store/1cw2klyiaf6yh0ki0v82zkm1pzpxwnbi-python3.13-matter-ble-proxy-1.5.5 \
  /nix/store/yi9dz6ixqh30cwd1cdw6sha9frkh58rn-homeassistant-test-plaato-2026.10.4 \
  /nix/store/2jjcn9jj9ryz4ac6z11wy1p03w2mz0r8-homeassistant-test-withings-2026.10.4 \
  /nix/store/370yjbvvgd88fsc01l72s6x2lrbi4a32-homeassistant-test-http-2026.10.4 \
  /nix/store/g493ydxnb4cs9jxyccsivzd5m80gmh6q-python3.14-matter-ble-proxy-1.5.5 \
  /nix/store/b4mrs44h047kyi2djkm053hjfxn1nawj-homeassistant-test-netatmo-2026.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y7cwbi33wdwjrm8bpqbc88nsgkwa9byn-homeassistant-test-yolink-2026.10.4 \
  /nix/store/bryjdgrm14zmdmv1jb4j987mcb7lsy1j-homeassistant-test-withings-2026.10.4 \
  /nix/store/08ii8pqlald0imxirp4ky9hfsdah61xd-homeassistant-test-onedrive-2026.10.4 \
  /nix/store/kdhp3ibisdwv7bd0p0rcq7ddxhfxc2jx-homeassistant-test-monzo-2026.10.4 \
  /nix/store/iqyahn1b9m54r330npfsm5r7mlil68zy-homeassistant-test-switchbot_cloud-2026.10.4 \
  /nix/store/710v7w7d4klppr4rxlj00bgp9yhappd7-homeassistant-test-watts-2026.10.4 \
  /nix/store/c2myyx1fwxy0cdss4h7cdqrxn5vydfzc-homeassistant-test-miele-2026.10.4 \
  /nix/store/ylm3v6zz2r7vh24dw5sa5s8zwprdpikp-python3.13-matter-ble-proxy-1.5.5-dist \
  /nix/store/0fl1al7p9382wbjnldpwqa2lppksvqxs-homeassistant-test-toon-2026.10.4 \
  /nix/store/0b548rskiwkg708vc85vk7clf4lcrsb9-homeassistant-test-mobile_app-2026.10.4 \
  /nix/store/apl93q017gkzw0qdr27qrc200i9rmks5-homeassistant-test-cast-2026.10.4 \
  /nix/store/8y7mlzc8aybwdhwhlv804qyp01hrqlq1-homeassistant-test-august-2026.10.4 \
  /nix/store/1mrdbavfb8j7vs04gv7j1xjg9rbj3y83-homeassistant-test-matter-2026.10.4 \
  /nix/store/3238y6b7nz7mrb9xwadb37fqn8bfanqr-python3.14-matter-ble-proxy-1.5.5-dist \
  /nix/store/j3q573dfxyi3c13vkgssskk1a553gwa8-homeassistant-test-script-2026.10.4 \
  /nix/store/n167gjicnmpp8vnikyaqbc8dwhav5nk7-homeassistant-test-loqed-2026.10.4 \
  /nix/store/dvfjjl0wz3xh4wgkz3a4lzh07q83zycg-homeassistant-test-owntracks-2026.10.4 \
  /nix/store/anf6mvy06s7h5vh909p13bkya7bvg0qh-homeassistant-test-overseerr-2026.10.4 \
  /nix/store/ykcfwfm08n6xkqsgjvmmi4ipbx8awpz6-homeassistant-test-rachio-2026.10.4 \
  /nix/store/xsfh42slrskrqr8kcyb6zdnwrcnkfh2s-python3.13-matter-ble-proxy-1.5.5 \
  /nix/store/x3lmss7y2z4l7c6awzfjg580am6y3ids-homeassistant-test-plaato-2026.10.4 \
  /nix/store/4y8x2y8j877x1jd6bqjcfzaca9x242zb-homeassistant-test-google_assistant-2026.10.4 \
  /nix/store/74c3v68wv8npny8f9f4in7qrnfmigxii-homeassistant-test-alexa-2026.10.4 \
  /nix/store/pl7q1pz2ka6vr28sw19jq5w50sk0vd91-homeassistant-test-netatmo-2026.10.4 \
  /nix/store/56vv05s4na2ahzyyyslpsj7nyy74q683-python3.14-matter-ble-proxy-1.5.5 \
  /nix/store/1ww7939fxfsr16mdvjjslblq3bi6w4qs-homeassistant-test-automation-2026.10.4 \
  /nix/store/4rl1g0d9izx0xi04k17md8ppdinb20px-homeassistant-test-cloud-2026.10.4 \
  /nix/store/d22656j6x5p5b052xznzbmqdzaa0s0rw-homeassistant-test-onedrive_for_business-2026.10.4 \
  /nix/store/ybhrgf5gqc0ddsllp7f7afbp0i6x34d7-homeassistant-test-yale-2026.10.4 \
  /nix/store/jphvsl7kin0i1ljz7kqn2g06xj7haj8x-homeassistant-test-http-2026.10.4 \
  /nix/store/bwj6qas236x3lsj0b2lx0ww1vd6x3fy5-homeassistant-test-default_config-2026.10.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqm06pg0hp3mwwpgyjkn9536x6za129c-python3.13-matter-ble-proxy-1.5.5 \
  /nix/store/w01zcpqh6ayvfgra7fj7i0k4phw7g0jz-python3.13-matter-ble-proxy-1.5.5-dist \
  /nix/store/2bhbk0sb2mdisdymdrfhslqzs64q6ms7-python3.14-matter-ble-proxy-1.5.5 \
  /nix/store/rn055bg6nfj0fkhp9xg1475yx2phz9k2-python3.14-matter-ble-proxy-1.5.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- python314Packages.matter-ble-proxy
- python313Packages.matter-ble-proxy
- tests.home-assistant-components.alexa
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.automation
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.august
- tests.home-assistant-components.yolink
- tests.home-assistant-components.default_config
- tests.home-assistant-components.yale

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- python314Packages.matter-ble-proxy
- python313Packages.matter-ble-proxy
- tests.home-assistant-components.alexa
- tests.home-assistant-components.automation
- tests.home-assistant-components.cloud
- tests.home-assistant-components.cast
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.default_config
- tests.home-assistant-components.yolink
- tests.home-assistant-components.august
- tests.home-assistant-components.yale

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.matter-ble-proxy
- python314Packages.matter-ble-proxy
