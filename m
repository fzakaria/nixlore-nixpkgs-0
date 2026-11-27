From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprtoolkit: 0.6.0 -> 0.7.0
Date: Fri, 27 Nov 2026 06:26:03 +0000
Message-ID: <593386.c7211522898@nixpkgs.nixlore.dev>
In-Reply-To: <593386@nixpkgs.nixlore.dev>
References: <593386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593386#issuecomment-7211522898
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593386`
Commit: [`ae2257626fe2a6d94e909853e47614b7d99b66f7`](https://github.com/NixOS/nixpkgs/commit/ae2257626fe2a6d94e909853e47614b7d99b66f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae2257626fe2a6d94e909853e47614b7d99b66f7..pull/593386/head))
Merge: [`76a3f1299149bb526c11c0684d93b09a6a9f6b1a`](https://github.com/NixOS/nixpkgs/commit/76a3f1299149bb526c11c0684d93b09a6a9f6b1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939248908/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yl08knspfsqi6xf6g79qhy297sahdc36-hypr-darkwindow-0.57.2 \
  /nix/store/zmjk5f1f83njn5lvl4am12sgil4hp30w-hyprland-0.57.2-man \
  /nix/store/p27k22nqwdpkm8azac1wz5vqag1ycdgi-hyprspace-0-unstable-2026-10-30 \
  /nix/store/my7d2xw9xi0ac2s4nwik31wayf13sl0q-hdrop-0.7.9 \
  /nix/store/y8zya63h6c9wnig1lgszb8qxx3576r61-hyprland-0.57.2-dev \
  /nix/store/yff0bqxf859cmhcaf3g02b9kcrsfb2bf-hyprmoncfg-1.22.1 \
  /nix/store/1i1574h9dnadmkr66fdmc1dysgsn8lcy-hyprland-guiutils-0.2.2 \
  /nix/store/gjxbhnq7rs3x4vfzqb5zsdxq1ga0sq4i-hyprbars-0.57.0 \
  /nix/store/6pd4765xzlmm7ic399a9c37cn6f5xhxs-hyprtoolkit-0.7.0 \
  /nix/store/ck20fm0qlhpjx71y6vb7jl0470dkdsqg-xdg-desktop-portal-hyprland-1.5.0 \
  /nix/store/cwvs8mpigm3q03asrjp65sj6drsb1g7l-hyprlauncher-0.1.7 \
  /nix/store/xqpqkn2k92vbj072qkapwbn90vpwpqvm-hyprsysteminfo-0.2.0 \
  /nix/store/1xchfxb1brlp74xx934haxh3ba503r34-hyprfocus-0.57.0 \
  /nix/store/pwf8dxd325jpnwlzjllvykg1zjbfi2am-python3.14-hyprshade-5.0.0-dist \
  /nix/store/n5vr02v5q13lgn7j0y89dzfxrn7ngf5j-caelestia-shell-2.5.0 \
  /nix/store/wm0vhprxqc0qn4lixkai7xyylblyxl4f-nwg-panel-0.12.4-dist \
  /nix/store/k6jfmb79993a222wxbknl2nvsnjpvq65-hyprshell-4.10.10 \
  /nix/store/1pqhyb48xisfjxj0nfrm9vvljnsss8gv-csgo-vulkan-fix-0.57.0 \
  /nix/store/lc87mvn0x4y7jbg2f1ykyq1jvl7mwmpx-hyprshot-1.3.0 \
  /nix/store/8qwynj1fv1zpnnwbd95z3hdxvb28y90p-hyprland-0.57.2 \
  /nix/store/2fp072x903pyzjn8jcpcjzdw8845hki2-python3.14-hyprshade-5.0.0 \
  /nix/store/ca7xlr07h7lgpk470mq0yzvlvyv5slki-xdg-desktop-portal-hyprland-1.5.0-debug \
  /nix/store/yrcb028bwbq789576xmv3q6h2q2hmvr9-hyprpaper-0.8.5 \
  /nix/store/imvy1bf47gpn52x6ys80x23khvz7cs91-hyprpwcenter-0.1.2 \
  /nix/store/ypc3zv3jjy6xf2i7973ycsi7ybydkygf-borders-plus-plus-0.57.0 \
  /nix/store/rdpcm57vi5f7hridwri72i1v9h0yjjky-hyprpaper-0.8.5-debug \
  /nix/store/7a8v8y9f6qjp31vmslfnkbskfla18dj1-hy3-0.57.0 \
  /nix/store/56qnx15yiinb7s4dqam9gpgjcvzikw82-grimblast-0.1-unstable-2026-10-22 \
  /nix/store/n725j9ac7qm4y7y4bcxc3r9y95y9iwym-hyprland-0.57.2-debug \
  /nix/store/gxgjq08xqlk7wawak1yjrjc9m79rqf62-hyprshutdown-0.1.2 \
  /nix/store/mk3912fjypag2srxcpgpmiijmgp6cyhw-hyprpolkitagent-0.2.0 \
  /nix/store/5jkasvnx27m4qcv7mjzlb4awp8l82dm5-nwg-panel-0.12.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/agsxf7xskkp3xsnsbwr092bwygv3qixv-hyprpaper-0.8.5 \
  /nix/store/zhj9cvy30fb4b1d0g9j8wi20ly7hy7kc-hdrop-0.7.9 \
  /nix/store/fi4wdh0r6w838mxz5cdfiqm22imki9hd-hyprlauncher-0.1.7 \
  /nix/store/2kjva4vraq0nh1y58kqqivs4g5prqg5s-hyprpolkitagent-0.2.0 \
  /nix/store/g28k133kj1xrgc76m4ssfwcpwfrvx4pg-python3.14-hyprshade-5.0.0-dist \
  /nix/store/773k7flmdqzac7b229hkp7va7a7w360l-hyprland-0.57.2 \
  /nix/store/83i7wg78591pi77y7vw6a5rn93lkzag8-caelestia-shell-2.5.0 \
  /nix/store/gjfhnjapm4mbyn8p31v4wcc6b5h89pc1-hy3-0.57.0 \
  /nix/store/s5z0hil7nisgzqhhi6p4aphx0xvxbzkg-python3.14-hyprshade-5.0.0 \
  /nix/store/jid70sl5aav8pvm9bqy7pmm73g5a0fw3-hyprshot-1.3.0 \
  /nix/store/1mdndqgfrk9qnp4zwk6h45lj0b0byhvk-csgo-vulkan-fix-0.57.0 \
  /nix/store/ck1kqxl40x36ba58hsw8s7ws7zipgsqr-hyprshell-4.10.10 \
  /nix/store/pdb34gs0lwqybk8zhpgjggkv9n454mwk-hyprmoncfg-1.22.1 \
  /nix/store/nb9w2c8j270qz5bnvv0mbyszxaxl9hmn-hyprfocus-0.57.0 \
  /nix/store/41qnr513s6jxq9wzrajz4810fkhb0195-hyprland-0.57.2-dev \
  /nix/store/v47n71r58rlskz4qa9kckv4qmwbisfnk-hyprland-0.57.2-man \
  /nix/store/dpmly0yfwxkp277aqxz3d130v15fda3g-hyprsysteminfo-0.2.0 \
  /nix/store/cbkd620f2wxib85p05sijbvclf0y0305-hyprtoolkit-0.7.0 \
  /nix/store/gfd81sq46yqyjzxl7x1vmvykzp4l7wfh-xdg-desktop-portal-hyprland-1.5.0-debug \
  /nix/store/mmw1vbdfa4n49jygamwz3a3zvhwhyxwb-hyprspace-0-unstable-2026-10-30 \
  /nix/store/lh9xxizjwn65bkmzfmfv0mrkpa47xgw2-grimblast-0.1-unstable-2026-10-22 \
  /nix/store/rh7id8f9fm0224j2mknddjdgn1ffrv74-hyprland-0.57.2-debug \
  /nix/store/bsibh2rdsa6071zfq06470wqvn171map-borders-plus-plus-0.57.0 \
  /nix/store/px2rsawyvhybh3428jn0kqikghyqndmh-nwg-panel-0.12.4-dist \
  /nix/store/l4nzmmcxmjrpy73s9dyvpjg2r9akq21w-hyprpaper-0.8.5-debug \
  /nix/store/x9vh66ydxcnzvjjzv4bzcc3vhiarv08p-hypr-darkwindow-0.57.2 \
  /nix/store/mhry9r3r7s84g8s3rf59jxc5dq02anck-hyprbars-0.57.0 \
  /nix/store/n4pflwvslf393i1bh76s3l69n1dzwsvk-xdg-desktop-portal-hyprland-1.5.0 \
  /nix/store/w425185pcmr5yfknrb0lq6hxcdv40ckk-hyprshutdown-0.1.2 \
  /nix/store/m617hxn7f0qv6v3kjbh5p6z6h9100y9w-nwg-panel-0.12.4 \
  /nix/store/vbxn1d344fxfp7wgxfxk3isf5f53cpwq-hyprland-guiutils-0.2.2 \
  /nix/store/pvymz3prr1kjbcrzkjsqmpwhw7bjvpkz-hyprpwcenter-0.1.2
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders

  :white_check_mark: 25 packages built:

- hdrop
- hyprland
- hyprland-guiutils
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprlauncher
- hyprmoncfg
- hyprpaper
- hyprpolkitagent
- grimblast
- hyprshade
- hyprpwcenter
- hyprshot
- hyprshutdown
- hyprsysteminfo
- hyprtoolkit
- hyprshell
- xdg-desktop-portal-hyprland
- nwg-panel
- caelestia-shell

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders

  :white_check_mark: 25 packages built:

- hdrop
- hyprland
- hyprland-guiutils
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprlauncher
- hyprmoncfg
- hyprpaper
- hyprpolkitagent
- grimblast
- hyprshade
- hyprpwcenter
- hyprshot
- hyprshutdown
- hyprsysteminfo
- hyprtoolkit
- hyprshell
- xdg-desktop-portal-hyprland
- nwg-panel
- caelestia-shell
