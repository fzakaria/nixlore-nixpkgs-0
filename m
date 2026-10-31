From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: 0.24.1 -> 0.24.6
Date: Sat, 31 Oct 2026 08:26:13 +0000
Message-ID: <504698.c6541133384@nixpkgs.nixlore.dev>
In-Reply-To: <504698@nixpkgs.nixlore.dev>
References: <504698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504698#issuecomment-6541133384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 504698`
Commit: [`b7f27d713f2b11074a60d592fd4d6c518272924f`](https://github.com/NixOS/nixpkgs/commit/b7f27d713f2b11074a60d592fd4d6c518272924f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7f27d713f2b11074a60d592fd4d6c518272924f..pull/504698/head))
Merge: [`7df470935d18515d1b2fa82fd707dfba268e391b`](https://github.com/NixOS/nixpkgs/commit/7df470935d18515d1b2fa82fd707dfba268e391b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41182737405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7pvli1a0nvm8yl5k86fa9vc7nd115jyd-obs-vintage-filter-1.0.0 \
  /nix/store/8zdw41jfwd9p16c1zc5izz6aaxv348kn-obs-color-monitor-0.9.6 \
  /nix/store/12s2fsqg9rsa9dzck51991xb504hc7df-httptoolkit-server-1.27.1 \
  /nix/store/ixm1gqbjywgsk8bnpg3b4cb3h6ska7m5-obs-text-pthread-2.1.0 \
  /nix/store/wjp1sgl8vfrx7khc67rin62hqyfqqanl-obs-vkcapture-1.5.6 \
  /nix/store/vbpysf2nzarfk82wf7b366g3al8ywa8q-obs-tuna-1.9.11 \
  /nix/store/7ifb30qvl0b4lk862s6lyycw4p5dl43n-pixel-art-0.0.4 \
  /nix/store/71lykkfkfmy757r54zvhxc17gbsqm8x1-httptoolkit-1.27.1 \
  /nix/store/0iwqbsynrh0mxvm0ykw74zvp8ny7r8vg-obs-studio-32.2.2-debug \
  /nix/store/i531v750r124pv72lvqr6h5vgrkc5vrb-obs-command-source-0.5.1 \
  /nix/store/pbm9k7v2bbacl2ivvdgjb6sszyqafcpw-distroav-6.1.1 \
  /nix/store/xm24dk1d0g54q60xq7vjdvsn5fz7i5g4-obs-studio-32.2.2 \
  /nix/store/jl19php8jzf3zw4w3aj142mpfzby99qg-obs-shaderfilter-2.6.0 \
  /nix/store/cal85m2azfwqhmcl71g4zmhi4kv6i652-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/481kwi4yj62pykmd7p5vdyjnnbmw57ax-obs-rgb-levels-1.0.3 \
  /nix/store/wjwpmav7azrf2ipn21gvaadfpv7ij879-waveform-1.8.1 \
  /nix/store/a2slan7f5vc209pw839h563amchizpd7-obs-plugin-countdown-2.2.0 \
  /nix/store/93gm7gi1a71jbxph7g6s8z4gzk60xqfa-libdatachannel-0.24.6-dev \
  /nix/store/6sp2nxhpx56fcyzbzkq8h67chq6d237d-obs-scene-as-transition-1.1.1 \
  /nix/store/mriqqksglg2ql848vrw62rc00pslhmqd-obs-websocket-4.9.1-compat \
  /nix/store/1r5g68sfgd78ysk15d2m29jhiijm23fp-obs-vnc-0.6.2 \
  /nix/store/xv4ga29lbp02hxfnvdn10c5mn8v4bci0-obs-mute-filter-0.3.0 \
  /nix/store/mwg8szwgdgg03mmdximfyri7q4man83y-obs-hyperion-1.0.2 \
  /nix/store/830fqbcb2mszvs5yn3ivp1kn4pqh3yl1-obs-gradient-source-0.3.3 \
  /nix/store/l6mdcpf2f87q8dhi6i2ivqy2ra8z71np-obs-teleport-0.8.0 \
  /nix/store/s7jfxla32wpmq6jdjgm2n7lwj65h1vaw-obs-source-record-0.4.8 \
  /nix/store/3r9zkgzy4sfas7q533y7vk8lixnabkb6-wlrobs-unstable-2024-12-24 \
  /nix/store/h9m6k4b345l0cd214n26yx1fyl7nh1sj-obs-multi-rtmp-0.6.0.1 \
  /nix/store/q1gvm1b4dxgcxawv7ww7lq7a9sq5nbac-obs-livesplit-one-0.4.1 \
  /nix/store/j6z8bqx3i7g98xzggl3s63rz9q4jn79b-obs-pipewire-audio-capture-1.2.1 \
  /nix/store/silrrvzx68z0ivh8jzylcvncjfaq7gjn-looking-glass-obs-B7 \
  /nix/store/gkfmf79zi6zxw6zcqda9pahk0674c0kx-obs-media-controls-0.5.0 \
  /nix/store/3yf7jwafld09rprswsfw2v6cgphnz23q-advanced-scene-switcher-1.36.1 \
  /nix/store/p7wbssv5ndc7jhnmrd8hvgrfvys1qhvq-droidcam-obs-2.5.1 \
  /nix/store/6mssfp3fl3drrmhmgi3jd28wnybfrzc5-obs-gstreamer-0.4.1 \
  /nix/store/m777gnmiqisk6vsd9hfhh67m7ysxlhbr-obs-recursion-effect-0.1.0 \
  /nix/store/7vmi55wp0c0dkcj366i1hbnjyyxw5ny2-webtorrent-mpv-hook-1.4.6 \
  /nix/store/ankmkpwzzayqbax3ym58g2q1wj65484d-obs-browser-transition-0.1.3 \
  /nix/store/i83ypmf6vpnwbk200hzb0bxnyjz3a03f-obs-freeze-filter-0.3.5 \
  /nix/store/jf9w9x1jx1fjrzmdfllvdv8xwmrr7lg1-libdatachannel-0.24.6 \
  /nix/store/0vssf8riiz1q0i4lw7a1bppk7maap2k3-obs-composite-blur-1.5.2 \
  /nix/store/r3pgv7gnd0ixvq984b0cr12zbl35qi2q-obs-dir-watch-media-0.7.0 \
  /nix/store/fw3mdcw4a0qxhsd4bf5jkw8kmcjw85ck-obs-3d-effect-0.1.4 \
  /nix/store/kbmz33w5j8kcn0a9f1d65sxsnyf5zqwv-obs-input-overlay-5.1.0-unstable-2025-09-23 \
  /nix/store/clz4nkmjgckj3lzk6si26gmglk3nih0c-obs-vaapi-0.4.2 \
  /nix/store/a3wcak7n75v4bl1xyjmbkcjf6wqsidig-obs-vertical-canvas-1.6.6 \
  /nix/store/i17dy9z84hgljk92xh8016c6njqrsi1p-obs-scale-to-sound-1.2.5 \
  /nix/store/8kfjrwa1v3m9wf3xd13n9jcs660q6hf5-obs-markdown-0.2.7 \
  /nix/store/vc2cm7jhs37krd3wszqmwfnp0w2gf2if-obs-wayland-hotkeys-1.1.1 \
  /nix/store/kc9q1ag7qds3b4v76yy0lmfmby3wx390-obs-backgroundremoval-1.4.1 \
  /nix/store/aq9j5krkz73984r3rvyk2a1dji1vxnj6-obs-aitum-multistream-1.0.7 \
  /nix/store/zwl0qk0a3fnn0ncpn51sviv8vacgyp87-obs-source-clone-0.2.3 \
  /nix/store/fcfj2wl5fsvmfl6m76xrs06b2jywgl1h-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/j6lsqg9lli37fw5j0x9dc1hx00bx4yyf-obs-replay-source-1.8.1-unstable-2026-09-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4vb5w0576va0263ih9lk5266xidslhh-obs-media-controls-0.5.0 \
  /nix/store/r3czz5zw14jxa9fa6nc54bfh2q61c9mb-obs-websocket-4.9.1-compat \
  /nix/store/fl348jrqrbacah4ark5fnv8bj32k763q-webtorrent-mpv-hook-1.4.6 \
  /nix/store/6ya0ippxpaksixmggw4z5bgk0n2kz5xz-obs-plugin-countdown-2.2.0 \
  /nix/store/74fijpalnb6zii598ph5kdvchzr5a8xq-advanced-scene-switcher-1.36.1 \
  /nix/store/44vkgigbj2sxr3glgr6bd7xfayxkhv90-obs-wayland-hotkeys-1.1.1 \
  /nix/store/wixpiylpglcdazx1ns5ykgxg44cwap7a-obs-vnc-0.6.2 \
  /nix/store/6rvm1h5c45i51y5pz6y3rjcpjlbghxri-obs-teleport-0.8.0 \
  /nix/store/j3dslxh47lz3b07gy907iqfpgck5la19-obs-gstreamer-0.4.1 \
  /nix/store/bqs1i8absx9nlbv79rv1j3d7b44q7fl7-httptoolkit-1.27.1 \
  /nix/store/yjr7yw6acavrjb1hzwm5d3l9cql32d91-obs-3d-effect-0.1.4 \
  /nix/store/ydifwkmh4jj4snw5k4frm36isqfhi078-obs-color-monitor-0.9.6 \
  /nix/store/0v1j4rws6qw3f193m5l0in83ffdb1x6r-obs-rgb-levels-1.0.3 \
  /nix/store/m274x80731518vmlpg0nz84gxpqk80kc-obs-mute-filter-0.3.0 \
  /nix/store/0zbs6mcyyy0yshyqx55axpsw9sy23bkf-obs-vaapi-0.4.2 \
  /nix/store/gc00yjhg0c7sw6jblp7w703ps1wsgyrh-wlrobs-unstable-2024-12-24 \
  /nix/store/9mmd3dlbrvm31yfj0xwmr2vdc5al81dw-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/plmfyl1qb238gyrnry0v6wviqh1854cs-pixel-art-0.0.4 \
  /nix/store/8gwai2hd25qlzhxyax8hl0rl8hpwqh25-obs-studio-32.2.2 \
  /nix/store/jic4cakxdv2l2lazplnyrrp3pq4f5241-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/6cwajdn39p0fq4qmg7zpp4imwwj2lnwz-libdatachannel-0.24.6 \
  /nix/store/gahbq9bk8y5p8y3458nfnnfws9805ll2-obs-input-overlay-5.1.0-unstable-2025-09-23 \
  /nix/store/wj6ds5zlgg2spjp9bpswh4rxb9x3pm7v-obs-browser-transition-0.1.3 \
  /nix/store/c1b80djb774mhn7n9k4ydwszly8nxvzz-distroav-6.1.1 \
  /nix/store/0nmadgs02964iwpmpy9fpmq6ca75f7mk-obs-studio-32.2.2-debug \
  /nix/store/790l4zn4313r6ypmikx5di3pjbiqr0fg-obs-pipewire-audio-capture-1.2.1 \
  /nix/store/vwspwp7w11z0m5361h3jl7sjnqd4f0l3-obs-tuna-1.9.11 \
  /nix/store/s09jcydvbpiqpfwfbz6n00gql2gq02fj-obs-gradient-source-0.3.3 \
  /nix/store/dqqk7dchm9jxggg29p1mmpq19papbz66-obs-freeze-filter-0.3.5 \
  /nix/store/r4f5xdi163vrfsp6kp7pwy9xa868s7rl-libdatachannel-0.24.6-dev \
  /nix/store/hjkrsysw5rznz5y4sn2idnahmy9qzcm2-obs-source-record-0.4.8 \
  /nix/store/iwsmc11x1gr3y9rrcgy33ilw0ig1ny98-obs-livesplit-one-0.4.1 \
  /nix/store/vpcnir7sl3yi8g5hlfg7vw5fmkfn1gpr-obs-command-source-0.5.1 \
  /nix/store/yc0rsxqc7ifcd7lg4lkz4bmwkigwiy2k-obs-vkcapture-1.5.6 \
  /nix/store/360vlrry4b2306ss3i9a2ds2fszhyhap-obs-backgroundremoval-1.4.1 \
  /nix/store/wxf98kyszlvy4jy777bxiamlw4zsvik0-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/1qmgvxj60b02x08p61kswiys53zg5iz2-obs-text-pthread-2.1.0 \
  /nix/store/jp4amqzbnkyasq7qdrv5bzv6ymrknhhk-obs-scale-to-sound-1.2.5 \
  /nix/store/n1vwp54sby2xa1mss0450nm2zcbldd8p-droidcam-obs-2.5.1 \
  /nix/store/inxqrchfi6pi2d8pblp9kf2icpjv8y1f-obs-composite-blur-1.5.2 \
  /nix/store/wr6a2w1hjrn0nz27hcc115lrl8c8sjxz-obs-multi-rtmp-0.6.0.1 \
  /nix/store/l0wi78zfw5mln3l3hha0nb2v09bsjavi-obs-hyperion-1.0.2 \
  /nix/store/3c17wl0mb870z4m5yv1gr6zv8fqx18wd-obs-markdown-0.2.7 \
  /nix/store/r1j49bcv7s3bnjmvzhqqg81flzwb27yh-obs-dir-watch-media-0.7.0 \
  /nix/store/lfh7vhhpj32ppxr9aivxqh55sxy5rsjk-httptoolkit-server-1.27.1 \
  /nix/store/qh9ms0kcqpv4s34c5hvmkwzyfw05a6bl-obs-scene-as-transition-1.1.1 \
  /nix/store/fhnikk01ghbsf2nlvgn7pjk3w9hqy0fy-obs-recursion-effect-0.1.0 \
  /nix/store/66971z15ki9v3m3nz674f5mdmfb124hl-obs-vertical-canvas-1.6.6 \
  /nix/store/7dgly1ii7ivyk8qv0h9d84rn4nv1x2cp-obs-source-clone-0.2.3 \
  /nix/store/x2zngc2i52x3hcibdw2rggx3zlwgd42p-obs-shaderfilter-2.6.0 \
  /nix/store/bmw02yag5j48290i99mq5flvcnqlcq99-obs-vintage-filter-1.0.0 \
  /nix/store/6gw7alvvi64jrlzdmcxx1fc9ddx7w2d9-obs-aitum-multistream-1.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wdh7k9yk0nw7lf428cv66fpra6fg6c0d-httptoolkit-1.27.1 \
  /nix/store/7ic6xnmnay3r33mglz27svp15dxb5077-libdatachannel-0.24.6 \
  /nix/store/n8fck4r1vqycbg6gwz5r1ym6i1pvbdzy-httptoolkit-server-1.27.1 \
  /nix/store/948fknfxnjx9riav9dsm62czwc3k9n83-libdatachannel-0.24.6-dev \
  /nix/store/621mp1sy969jwck7phffswissdwqmkp4-webtorrent-mpv-hook-1.4.6
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow

  :white_check_mark: 52 packages built:

- libdatachannel
- mpvScripts.webtorrent-mpv-hook
- httptoolkit-server
- obs-studio
- obs-studio-plugins.distroav
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- httptoolkit
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-vkcapture

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow

  :white_check_mark: 50 packages built:

- libdatachannel
- httptoolkit-server
- mpvScripts.webtorrent-mpv-hook
- obs-studio
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- httptoolkit
- obs-studio-plugins.obs-backgroundremoval

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- httptoolkit
- httptoolkit-server
- libdatachannel
- mpvScripts.webtorrent-mpv-hook
