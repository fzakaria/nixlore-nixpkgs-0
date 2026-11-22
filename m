From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: 0.24.6 -> 0.24.7
Date: Sun, 22 Nov 2026 09:08:03 +0000
Message-ID: <591584.c7076953608@nixpkgs.nixlore.dev>
In-Reply-To: <591584@nixpkgs.nixlore.dev>
References: <591584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591584#issuecomment-7076953608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591584`
Commit: [`9a6ce58e48e8a825b12d077e67fcd0d70ce1a6f9`](https://github.com/NixOS/nixpkgs/commit/9a6ce58e48e8a825b12d077e67fcd0d70ce1a6f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a6ce58e48e8a825b12d077e67fcd0d70ce1a6f9..pull/591584/head))
Merge: [`6619e1a60592545fce41e175eacf0e3975ae96c9`](https://github.com/NixOS/nixpkgs/commit/6619e1a60592545fce41e175eacf0e3975ae96c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45004192220/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sli1j18i0amd5pnxg2j630vns7z7j80q-obs-studio-32.2.2-debug \
  /nix/store/ws0lxk3h6zas6zvvsvnypxwswhwiv9lq-obs-vkcapture-1.5.6 \
  /nix/store/74f5k54li1yam6qr9xsw65rxxdrihgg0-obs-recursion-effect-0.1.0 \
  /nix/store/9ycfh25i9nkzjbmq5dx48bqil2abp8dd-obs-pipewire-audio-capture-1.2.2 \
  /nix/store/2xgx1nws7vyvx9pbbw1rlr41zxbzbbv7-obs-scene-as-transition-1.1.1 \
  /nix/store/iiijmaw7vap2pyw0ndm4j1i1gmnaz3q9-libdatachannel-0.24.7-dev \
  /nix/store/k82dy17f2aqan5gawxfl1k56mm359prs-obs-source-clone-0.2.3 \
  /nix/store/0z6maj91yr7gcxwk4yzqikh0z9kvbflb-obs-3d-effect-0.1.4 \
  /nix/store/gi2w36b4zrdrxlmisfpk131q0dh45xn7-obs-livesplit-one-0.4.1 \
  /nix/store/f0dywbb7jvrgik459lii7q7m92vk2y8b-obs-source-record-0.4.8 \
  /nix/store/mzqngj7q138kka9mqziiki3q4vrlsyqn-obs-dir-watch-media-0.7.0 \
  /nix/store/44lkh8z2jaak1wrmpa8qh15c80507hs5-waveform-1.8.1 \
  /nix/store/151p48p7xcbmrki5k602f0if0dznl1g1-obs-websocket-4.9.1-compat \
  /nix/store/z633l8q9jkb62ljl42hajp4b8w14pswj-obs-rgb-levels-1.0.3 \
  /nix/store/bfy4dcsm61pdkfd5h2735f5g0nxx7qb9-webtorrent-mpv-hook-1.4.6 \
  /nix/store/4689bzchk6ckvqmy3rljfqi6m1l81mc1-obs-composite-blur-1.5.2 \
  /nix/store/iv0ik62k7a2dhcvlxadpn7ckphcsd63r-obs-freeze-filter-0.3.5 \
  /nix/store/yanbl0nhdw2c1r4yj1z1dbv38my4x40d-pixel-art-0.0.4 \
  /nix/store/r1m7m9wb5svfs1zihcqvsw932r1xsasm-obs-noise-1.1.1 \
  /nix/store/qqyh9zl0my61bc57fm9j7zgbd9sxmj9r-obs-hyperion-1.0.2 \
  /nix/store/8c6gncym80j721cwapkhzd705yyyn2vp-obs-vnc-0.6.2 \
  /nix/store/cxx8s0xpa7hhgdr8gjv51ah9vdzpn3q0-obs-scale-to-sound-1.2.5 \
  /nix/store/18awwl6bqj7kx2680wv8v9x6amy87xzi-httptoolkit-server-1.27.1 \
  /nix/store/bibac2l946n3d3q2166c3hccqaa6gib8-obs-plugin-countdown-2.2.1 \
  /nix/store/smjwj134c6v7zmfa5awzic7jji1ki9kx-obs-browser-transition-0.1.3 \
  /nix/store/psndqliiphk5x3n4alibv6c3rxfq3kkk-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/35ih9fj53scyxd1l0mivpx7izfdr04vn-obs-input-overlay-5.1.0-unstable-2025-09-23 \
  /nix/store/505vbgn2a6gqzcz22a2jj9yvfm5z1p7v-obs-markdown-0.2.7 \
  /nix/store/gvg95vbbm795wbm0ffyw4pnl59d7igkh-httptoolkit-1.27.1 \
  /nix/store/fa4n338ns6v1mlgwgwwlnzdrkqp9bxxz-advanced-scene-switcher-1.36.1 \
  /nix/store/jrb9zzmkv4m1s3n69cg2zkqx0kn1yhwk-obs-bilibili-stream-2.1.6 \
  /nix/store/anxr96i81d44c11p42gyna3n61ss2wx3-wlrobs-unstable-2024-12-24 \
  /nix/store/wqwjylxk6kpmmpcijr56njwcbgphq2s9-obs-multi-rtmp-0.6.0.1 \
  /nix/store/v082k1xg4dway5h8lc0mqyiaadi7d64y-obs-vaapi-0.4.2 \
  /nix/store/fv9pxxhglnhwq21vlxq7r2bny6pb9c7g-libdatachannel-0.24.7 \
  /nix/store/gyd3ldzvj048s20shk59vd6psbmi36q4-obs-retro-effects-1.1.1 \
  /nix/store/i68sy90s56k6c8czj2h51hlnkvq17c06-obs-backgroundremoval-1.4.1 \
  /nix/store/m7vhmgn2s4xv815pz6hrbkgznc1ng5bs-obs-color-monitor-0.9.6 \
  /nix/store/27x8zbapkydkh966gj7q6pav5m7j5xg8-obs-shaderfilter-2.6.1 \
  /nix/store/zsqq6iaz6413pl1x1lccgimlpsli26hx-obs-vintage-filter-1.0.0 \
  /nix/store/1l0rcivs726421h969np11gj15rhzv43-obs-studio-32.2.2 \
  /nix/store/bdaxg9ynr6id1n26vsfn901mz4caxzcj-obs-text-pthread-2.1.0 \
  /nix/store/9g5ahbs4fa3rqryjir3ns36l1wwsa884-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/fl83nanyp8nfags491aqfl7fs9azlhvw-obs-tuna-1.9.11 \
  /nix/store/f6l0d02nfa7dgvzpwxjsckn45ck9907y-obs-vertical-canvas-1.6.8 \
  /nix/store/h332cq4763p32yb597dswgm4xnznzn5q-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/hj5z80dpr555hsfwhcjy5b9wzfdxcr8f-obs-source-switcher-0.4.4 \
  /nix/store/hf2y166a5b6pf3x9mhf1kz7np819zc1v-obs-wayland-hotkeys-1.1.1 \
  /nix/store/2ln7l6l46c9d7b84ib9n3rlzmwaaynjl-obs-teleport-0.8.0 \
  /nix/store/fkplhim667p7yak2n80xjr2arkvd6nk7-obs-gradient-source-0.3.3 \
  /nix/store/dhb0b22sg176c8bmnaf4h1n4c36hj9mb-obs-command-source-0.5.1 \
  /nix/store/8ll0sjq0qscq546f4fh7h9b2j0aavfh3-obs-mute-filter-0.3.0 \
  /nix/store/59yrdp1zawkkiyjzz54c5vcsg6bv8pm8-obs-gstreamer-0.4.1 \
  /nix/store/mzkg0wf0zab2m8rmmwpsr6mjg5rh6bk6-obs-media-controls-0.5.0 \
  /nix/store/49prbhszbiflp9pjsxbyfk0yj4r89k1c-obs-aitum-multistream-1.0.7 \
  /nix/store/d0c4bxan9slrz08k3vvvkagv1kc8yrcw-droidcam-obs-2.5.1 \
  /nix/store/rg8z2ncb5r8911jahdfpsk26caxhlga4-looking-glass-obs-B7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gpma5frdr9s0m964dvfnxxpvycmp3i3q-advanced-scene-switcher-1.36.1 \
  /nix/store/c8s6kzxpx5qm8v1rxaslk04ahrmvnv3i-obs-3d-effect-0.1.4 \
  /nix/store/0s1axpf4d7kxa7lnw84fk6478ljb7kid-obs-hyperion-1.0.2 \
  /nix/store/qm4xvsvprd1zlsh14dml9axw689k8q3p-obs-backgroundremoval-1.4.1 \
  /nix/store/smjv4py9s6p3f52bc5vjnxd6f59js9d3-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/rizz0zzpc2kwlvvhvwixbhs315n9zd7h-httptoolkit-server-1.27.1 \
  /nix/store/fnqz352ngf2rj2vv0rlzgsk0adwfxnzn-obs-freeze-filter-0.3.5 \
  /nix/store/3s6z3rjv6ks5cjp2rlczb7bw4yh77sxk-obs-shaderfilter-2.6.1 \
  /nix/store/yyq2sh4sxk61h88isj1ljhsg6nga5357-obs-dir-watch-media-0.7.0 \
  /nix/store/as4x2hbkpcsbgbk5447ijjk5waph99ij-httptoolkit-1.27.1 \
  /nix/store/q0pi5cb2999v0halvxw5kis5f4l3wh6m-obs-multi-rtmp-0.6.0.1 \
  /nix/store/blgcni728ykgshh1lkjq8prkykc4n8r2-obs-scale-to-sound-1.2.5 \
  /nix/store/6qqs8vfr5j7za2b0wy8r29rhlf7scrbm-libdatachannel-0.24.7-dev \
  /nix/store/ms8k43g2hh2jcan02pz2p4na1cf8fasz-obs-tuna-1.9.11 \
  /nix/store/xl2fdvi15p11w4hl2yd3ijfj9dndkb6v-webtorrent-mpv-hook-1.4.6 \
  /nix/store/17m30f5v59ipxpf58vx122c467rsn0jc-obs-gstreamer-0.4.1 \
  /nix/store/9zyzx8iz6z4hd4jqqg9b1b7pxigbm1la-pixel-art-0.0.4 \
  /nix/store/nkpz4zsa1priq5wdm26z47j33pnhjwgn-obs-color-monitor-0.9.6 \
  /nix/store/il92c4cl23zs1n8ac7jmgl66d6whvgxh-obs-scene-as-transition-1.1.1 \
  /nix/store/rv1frmbbvxbdj67b01f5y5rrylp975fh-obs-studio-32.2.2-debug \
  /nix/store/qygjr890shway7gy7dxban426k7sgpsv-obs-websocket-4.9.1-compat \
  /nix/store/2ywqf22zrbb51xycra2l0hypw8yz17vf-obs-command-source-0.5.1 \
  /nix/store/plmq84m1y6z7adry7lxpglz7g8b92q17-obs-teleport-0.8.0 \
  /nix/store/1h6x2kjwwib1dpps8rjwjncaipdqgdb9-obs-retro-effects-1.1.1 \
  /nix/store/yg4xcjl9p2r9qs5y1yv3pwlsj4nkzf4j-wlrobs-unstable-2024-12-24 \
  /nix/store/qrx9wz3di85zilw2pwjfy6d43h6k5kcn-obs-livesplit-one-0.4.1 \
  /nix/store/4gfmdfh153lyv6ydazpv9yc99v7ck1i2-obs-plugin-countdown-2.2.1 \
  /nix/store/xy8v0q24h23jv813v9va2d3yms30xzd7-obs-source-record-0.4.8 \
  /nix/store/ywc92hshzbwrllm2xrgq2c0pkv9zz62w-obs-vertical-canvas-1.6.8 \
  /nix/store/6jgvhxpd7vb7ya6ywcnpv5mnjlaspgsv-obs-recursion-effect-0.1.0 \
  /nix/store/ss2a5zjvbdr55rjv4zln1w5lrx6rjc5y-libdatachannel-0.24.7 \
  /nix/store/smmkckhsxac1h7znfiavylibgqmklih3-obs-text-pthread-2.1.0 \
  /nix/store/pdzdhds700g0vkv1fm0fmdjd98kzbijw-obs-aitum-multistream-1.0.7 \
  /nix/store/x804k9j41s87s5k2ypfn03742icl6y22-obs-input-overlay-5.1.0-unstable-2025-09-23 \
  /nix/store/f074w3bp45kznzi124hnnzsabdhfypmm-obs-wayland-hotkeys-1.1.1 \
  /nix/store/bijgr0lamky5g9091x5z3ixh43h1iari-obs-mute-filter-0.3.0 \
  /nix/store/wql4vyhgcihdkvjymii43szhni68024p-obs-bilibili-stream-2.1.6 \
  /nix/store/6wq0v4lssf9cbjzzrvgdgc7aifqh2yav-obs-composite-blur-1.5.2 \
  /nix/store/1kp1235j1lvcr1pfpih26hapn4n7snkx-obs-studio-32.2.2 \
  /nix/store/aqmji7drgsgq5lzj1kmlsadbjp63hja7-obs-noise-1.1.1 \
  /nix/store/fdsaiwl8gy5b0gv6nnj84dakc64d78ig-obs-vaapi-0.4.2 \
  /nix/store/xz0ysqpr7lcbsrd6j7ixz0b3cicpz2f7-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/biijslhbvjix4nzmsqjx888n2hz9z4dh-obs-source-switcher-0.4.4 \
  /nix/store/anamgx8p4i0mr5f070gzdzhc53nnr60d-obs-vnc-0.6.2 \
  /nix/store/dj9ylg9d5rvpc25i87f0xsrgg85pkcgl-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/659rbrdipba7hapd97x8gps5l9c2k5gb-droidcam-obs-2.5.1 \
  /nix/store/k6gzqc6764bdn80dmmyy8a235if0b45s-obs-vkcapture-1.5.6 \
  /nix/store/nw5l6q23qnkwmfb29k4bpg6kvyhsprfz-obs-media-controls-0.5.0 \
  /nix/store/na2i74lbi7qv2m1x6903iwk5ap12wzqv-obs-vintage-filter-1.0.0 \
  /nix/store/8bhxyfrzpjhrxgzlyrk9j87l5cigm22b-obs-source-clone-0.2.3 \
  /nix/store/8hf66gbdh00qnb8yxb95sj14zzf8i1mv-obs-markdown-0.2.7 \
  /nix/store/lpkcx89x59p0il3vzbqmfdmqzjwzzs82-obs-rgb-levels-1.0.3 \
  /nix/store/q3j2p98ik7wfvz63hacb5jvvc59va6fz-obs-gradient-source-0.3.3 \
  /nix/store/65zam28m9jqy7m1ikrnbl4vbpxggq8al-obs-browser-transition-0.1.3 \
  /nix/store/i063fjci5zpzycbq9ldwf4g7l8f18ikj-obs-pipewire-audio-capture-1.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a5j9qy075qfsv2w35n43q9y0qmm75dca-httptoolkit-1.27.1 \
  /nix/store/9p3ajymw015b3w7a2l8gxpf9xzf247dv-libdatachannel-0.24.7 \
  /nix/store/491j7nl0md9qyv0ssqks32w5vmdk5bw8-httptoolkit-server-1.27.1 \
  /nix/store/vj0zyvz5cy50jqrlq06862bhrz628p6b-libdatachannel-0.24.7-dev \
  /nix/store/dgj4zs5fsi1znvnvm0jr0mf0vhrmzpl4-webtorrent-mpv-hook-1.4.6
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-stroke-glow-shadow

  :white_check_mark: 55 packages built:

- libdatachannel
- httptoolkit-server
- mpvScripts.webtorrent-mpv-hook
- httptoolkit
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.obs-bilibili-stream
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
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-vkcapture

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-stroke-glow-shadow

  :white_check_mark: 53 packages built:

- libdatachannel
- httptoolkit-server
- mpvScripts.webtorrent-mpv-hook
- httptoolkit
- obs-studio
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-bilibili-stream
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
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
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
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.obs-backgroundremoval

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- httptoolkit
- httptoolkit-server
- libdatachannel
- mpvScripts.webtorrent-mpv-hook
