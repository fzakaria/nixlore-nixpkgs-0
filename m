From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcursor: 0.1.13 -> 0.1.14
Date: Wed, 18 Nov 2026 20:57:45 +0000
Message-ID: <589419.c6991433653@nixpkgs.nixlore.dev>
In-Reply-To: <589419@nixpkgs.nixlore.dev>
References: <589419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589419#issuecomment-6991433653
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589419`
Commit: [`e9e4931d75a74a4d45e9f59a5a39535d2b66c99f`](https://github.com/NixOS/nixpkgs/commit/e9e4931d75a74a4d45e9f59a5a39535d2b66c99f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9e4931d75a74a4d45e9f59a5a39535d2b66c99f..pull/589419/head))
Merge: [`a62aee4251233bbafbb24bd865839396b73dd569`](https://github.com/NixOS/nixpkgs/commit/a62aee4251233bbafbb24bd865839396b73dd569)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44372286774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4yg0gykxgn15iad5rsm9m4f3br2s5hjf-hyprshell-4.10.9 \
  /nix/store/gm9cz9wy8sclvpgy1l368mdajs90sdfv-borders-plus-plus-0.57.0 \
  /nix/store/yck0s537n7n1qkxj6cfzhkvgw6y90qhh-hyprspace-0-unstable-2026-10-30 \
  /nix/store/yx3imbzbwvm29k6icyrbkl8l3zh91y9h-grimblast-0.1-unstable-2026-10-22 \
  /nix/store/s1rz653h03341nblffzazhbhm5ap21ga-hyprshot-1.3.0 \
  /nix/store/6pzagvgvif1ddf0ygnmnilri8i488yqf-hy3-0.57.0 \
  /nix/store/9ib5vq4650rarmynlsw092dchnz1vc2c-caelestia-shell-2.5.0 \
  /nix/store/vdd2jk84r6y88lzr0kxmbqzsq9ph3rfy-hyprland-0.57.2-man \
  /nix/store/7rrp26p0g8g4iipm8prmbv19k3zaxbqj-nwg-panel-0.12.4 \
  /nix/store/0zacgda45gg2fg66hj0a8y0kzb4bm2wj-hyprcursor-0.1.14 \
  /nix/store/lqn8v2qb3mqqmamvbjfwjnhdphgy29fy-csgo-vulkan-fix-0.57.0 \
  /nix/store/dp63dvvsf9j83sini9j603kx1igf3wdh-hyprbars-0.57.0 \
  /nix/store/qymrnvbiawzggqqs62mnr8dkmk13dww3-hyprcursor-0.1.14-dev \
  /nix/store/00440c9k9i7rdx03q2i1n12alym66zvj-python3.14-hyprshade-5.0.0-dist \
  /nix/store/96l1diiiw19sw7iy4i0qwkmr0s007xc9-hyprmoncfg-1.22.1 \
  /nix/store/bfvz8wrx2srnfaw9i8qbhc75lkwfz4g5-hdrop-0.7.9 \
  /nix/store/x2binbg83ck7w4yd37xgxdvsh3656gdr-hyprcursor-0.1.14-debug \
  /nix/store/bikgvs8j4a9rai9id4jm0hanwn3ajbjv-hyprland-0.57.2 \
  /nix/store/nsqxqylhb575wj61mrijgb6r7h72xpzg-bibata-caelestia-0-unstable-2026-09-05 \
  /nix/store/rpaj1hc0v6vfgbzcvl1qaf31mrq1d6jd-python3.14-hyprshade-5.0.0 \
  /nix/store/yh04xw0x4dpz79lpxrapjhj2xhdmrljk-nwg-panel-0.12.4-dist \
  /nix/store/6fwg599prvd8f9y0bggjzzpds52qwnkd-hyprland-0.57.2-dev \
  /nix/store/wvrqyw45s0kx1491msq94cnzwzms29y2-hyprfocus-0.57.0 \
  /nix/store/x9lsdzgr4ixi1j2wb9jblljj62d5j4yr-hyprland-0.57.2-debug \
  /nix/store/gggm7wp8xvqh1i6lha7wwl2fhyqnsm7g-hyprcursor-0.1.14-lib \
  /nix/store/99smy6hlvi0apm5fcjiipxi1wb4firch-hypr-darkwindow-0.57.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zy9mxx0c1hm1r2s08w377wxhf3z9rrhz-hyprcursor-0.1.14-dev \
  /nix/store/ck64qsmj5g2yyx2z4i0qq0qarwzw9vy5-hyprshot-1.3.0 \
  /nix/store/qsnxkbycihwvczj3xcjallfz4i3hi0l8-hypr-darkwindow-0.57.2 \
  /nix/store/g68mn1355cc6j3xhj3mhajy7mais3p56-hyprspace-0-unstable-2026-10-30 \
  /nix/store/zliyv9f6rrlpn05grv6n33bf9k2lfp8g-python3.14-hyprshade-5.0.0 \
  /nix/store/lx6g6fz8bdpsn8ididl16kbjrzz5c7k0-nwg-panel-0.12.4-dist \
  /nix/store/p4hbamrfzz617sdkzhp3dpcjr87amf2j-grimblast-0.1-unstable-2026-10-22 \
  /nix/store/xhd7mq9shpkb3axzy0sv3icjv2q0mhly-python3.14-hyprshade-5.0.0-dist \
  /nix/store/qkpk99q7cy9x2jvpr6kiid4v91p90x5f-hyprcursor-0.1.14 \
  /nix/store/934ki08n2h0yyndl0n4nwz34zzacvahn-hyprland-0.57.2-debug \
  /nix/store/2lvqrhyyz4dcvvipnahk8pwg0985xgvf-hyprland-0.57.2 \
  /nix/store/dfxky9zvqpsm22436kh4r0jw44dyjc73-borders-plus-plus-0.57.0 \
  /nix/store/bxfy5qqmzpxim9qxj90axf2afcn7i3g0-hyprland-0.57.2-man \
  /nix/store/k9y2j1lji90pmb1n7q7q3zx3cy1gjp3c-bibata-caelestia-0-unstable-2026-09-05 \
  /nix/store/w4xfgfc39k8n84xr7y78nr66yqk1yknc-hyprshell-4.10.9 \
  /nix/store/xppg8gi6dz3484x9z9ipjpm1gjdppbmn-hyprbars-0.57.0 \
  /nix/store/v5fy8z0iazprnacmn65icnylqjvf1rys-hyprcursor-0.1.14-lib \
  /nix/store/6lmb7wk5fcjbxha5pxk9pk1nwl55y5ab-hyprmoncfg-1.22.1 \
  /nix/store/wi9ylx0kh4r8h8081xpyz8r2h4m824sl-hy3-0.57.0 \
  /nix/store/pmqv69670xqs0413g6b1q5vf51dxd7ar-csgo-vulkan-fix-0.57.0 \
  /nix/store/afc7wq44ngz2c0h99xy4w0f4lxb0104p-hyprland-0.57.2-dev \
  /nix/store/mw2hrvwcmn2r67gx8q9739ddjfq7ws3d-nwg-panel-0.12.4 \
  /nix/store/2w8di23a4cviakfg7i063vs23wfq1pxy-hyprcursor-0.1.14-debug \
  /nix/store/vwgbwnknx3spdlkl7yxnr3ifn27za6vk-caelestia-shell-2.5.0 \
  /nix/store/5wgnhpr3izf32hgak8fy9bga6g8hpf3d-hyprfocus-0.57.0 \
  /nix/store/qrh6hpfymga5m4b9j95wij64q0sdm1k3-hdrop-0.7.9
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders

  :white_check_mark: 18 packages built:

- bibata-caelestia
- hdrop
- hyprcursor
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprshade
- grimblast
- hyprshot
- hyprshell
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

  :white_check_mark: 18 packages built:

- bibata-caelestia
- hdrop
- hyprcursor
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprshade
- grimblast
- hyprshot
- hyprshell
- nwg-panel
- caelestia-shell
