From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] Update LXQt to version 2.5.0
Date: Wed, 18 Nov 2026 14:46:42 +0000
Message-ID: <588718.c6981956364@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718#issuecomment-6981956364
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 588718`
Commit: [`c922efbf0ab1e95a01a8d9064d9802b7793f95de`](https://github.com/NixOS/nixpkgs/commit/c922efbf0ab1e95a01a8d9064d9802b7793f95de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c922efbf0ab1e95a01a8d9064d9802b7793f95de..pull/588718/head))
Merge: [`694efca8c99c62ba5b04b9c3ecb82b74bd59e637`](https://github.com/NixOS/nixpkgs/commit/694efca8c99c62ba5b04b9c3ecb82b74bd59e637)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44323967785/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/5ik3lk42fy4sl93b33v0x6d6020arwcx-lxqt-session-2.5.0 \
  /nix/store/3lgkdh7ra92zssjiii2anjggh6n3d90q-lxqt-globalkeys-2.5.0 \
  /nix/store/mncz1p2xc5ha5smbcka0vi6p3622isim-lxqt-archiver-1.5.0 \
  /nix/store/q6xx7awc5rhvky1s5v8zrzwlzn5pwbqi-qtermwidget-2.5.0 \
  /nix/store/dzqvisx818cq9w0kcw0ydrwlsdylkv87-lxqt-notificationd-2.5.0 \
  /nix/store/y9i1n605pcjqwi6ydpjnqnpymjs8icyf-lxqt-about-2.5.0 \
  /nix/store/7mm7xkpil4rxxd60163a28l162wqx6ia-libqtxdg-4.5.0 \
  /nix/store/x2vpa4jizv6fcnp6marwi5c5p0dc918v-qterminal-2.5.0 \
  /nix/store/g4fz98r0zayxijqf70nyq5a8sh8zqlr6-lximage-qt-2.5.0 \
  /nix/store/cdy5pp1i3fn8hqdl87hvpbqkgsvkg5y6-xdg-desktop-portal-lxqt-1.5.0 \
  /nix/store/zd4h4w9aw6mj9mwdkk94bgxjjhf0cr3k-lxqt-sudo-2.5.0 \
  /nix/store/gxncijdw63xxr5hdmv4vxx2cbdq2hcgy-obconf-qt-0.16.6 \
  /nix/store/rb7c3fb7bhcjl2arbraci051xxr3v7g6-libsysstat-1.2.0 \
  /nix/store/wbxzp2h86bc654yf2s1k6k0kb1xr3jrh-lxqt-build-tools-2.5.0 \
  /nix/store/jrqn0da87p4pjz9i6f7v7x7pnqly66x2-lxqt-admin-2.5.0 \
  /nix/store/kn904hn9f0dkfj4l2l690x32i1y6a4mz-libdbusmenu-lxqt-0.5.0 \
  /nix/store/1r1n58yyqvn8m8rpbdv9frpdjgikhflv-lxqt-config-2.5.1 \
  /nix/store/d44vw9g9h1j88wzkx482g7ia4rg4b2rj-lxqt-panel-2.5.1 \
  /nix/store/7f8ac1z1hwfnky9jbh2v91i4gl1b0cf0-liblxqt-2.5.1 \
  /nix/store/ii8200zavi1hqkx9dnwsyrl6lgg9dmrs-pavucontrol-qt-2.5.1 \
  /nix/store/abhc7wk4wq18g2skh541lrn76k8ziz4b-lxqt-themes-2.5.0 \
  /nix/store/w31lnqv9ix7vgx3kblzdnqmrayz2whhg-libfm-qt-2.5.0 \
  /nix/store/2rnckxzv3zy52d8z1xdfgw9q4skg6sy2-lxqt-wayland-session-0.5.0 \
  /nix/store/yaa954zi9bw5rqrs7br4zr5jd3r997fi-coreterminal-5.0.0 \
  /nix/store/jw670fk13yz3ss7fdhgfgavw4cprhlq9-lxqt-powermanagement-2.5.0 \
  /nix/store/20yf3yyp319naz5gdir888p4j5g01nj7-lxqt-qtplugin-2.5.0 \
  /nix/store/h3pgwx61qwhk0nbrgrkb0rk74z7ilqmw-lxqt-openssh-askpass-2.5.0 \
  /nix/store/v35s9hgwqv66lhjpra5qkbvknv5nvkby-qps-2.14.0 \
  /nix/store/z232r244f1i95lx79g6gn4l1pls3akc6-lxqt-policykit-2.5.0 \
  /nix/store/bjwnzwilxhi5b2ck347dq76ylibypjxf-qtxdg-tools-4.5.0 \
  /nix/store/d07820qxdyd7jypmil5yg2kz3x8r63ny-screengrab-3.3.0 \
  /nix/store/jjd7qkvmqrrqypdmdprfyb5dkalr1b0f-lxqt-runner-2.5.0 \
  /nix/store/aq66yljmw301l57vhj1ws0sx17sfvnlj-lxqt-menu-data-2.5.0 \
  /nix/store/wpmcx8lqhazka76fzsfdixynrlq97pxi-pcmanfm-qt-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/6a1cn1ipl5ymylgrinmzl42myqzylsbb-lxqt-config-2.5.1 \
  /nix/store/zi0yhwzj480mra2ck68h7dqqkjspmzcm-libsysstat-1.2.0 \
  /nix/store/py2q7zay4x5c2k1819yl07cld43agxq8-lxqt-notificationd-2.5.0 \
  /nix/store/7wgy5gwpqkg996b1pviilxkj9p0z9gys-pcmanfm-qt-2.5.0 \
  /nix/store/xs1k0s87vfsw990g5ssd6bd5iybs24m1-qps-2.14.0 \
  /nix/store/0hz3dp3imp9xihsk0x72vl6xwzf70m53-lximage-qt-2.5.0 \
  /nix/store/7azs2pzbiyz5wbg6n7vv0s0li51z3pv1-qtxdg-tools-4.5.0 \
  /nix/store/8wfw24g7s973pi3vf7djw5bbns6rmv6z-lxqt-panel-2.5.1 \
  /nix/store/h7f7dkqanpxjr1prd759irq11n5ly49z-lxqt-menu-data-2.5.0 \
  /nix/store/1naly1qnsflq84wxw7z3dm4258af303p-libfm-qt-2.5.0 \
  /nix/store/i439rn20agj4aaykc3ji3axd7427cfii-obconf-qt-0.16.6 \
  /nix/store/c2sm7wnx415ny7gbd0d9z07zi6cz7qc0-qterminal-2.5.0 \
  /nix/store/vim9drgcgxq0iq6b8mmqy4dliqskwczj-lxqt-globalkeys-2.5.0 \
  /nix/store/0gin1j329pnh1k7a5g9x81ywr1d12k9z-lxqt-policykit-2.5.0 \
  /nix/store/g1vzj0pjd86g3p59kdgkimcrlnhdi6cs-coreterminal-5.0.0 \
  /nix/store/nx827pfb3xk67q8n9s7vmqfw0f8iiaab-libdbusmenu-lxqt-0.5.0 \
  /nix/store/6gz1p2xcfjc1g649mzvf6prjriw9vb0s-xdg-desktop-portal-lxqt-1.5.0 \
  /nix/store/yf990q0db8csqfyldk0vzhw6hff6jpfg-screengrab-3.3.0 \
  /nix/store/djw83yrps9flr34zb052fihkyl997rfk-lxqt-openssh-askpass-2.5.0 \
  /nix/store/a6jrn9cx68h3yhxxl4l6dw1wxw56c02b-lxqt-archiver-1.5.0 \
  /nix/store/jnq4w32ci01mcc1virs7hjc98p9v14a8-lxqt-runner-2.5.0 \
  /nix/store/kzylw801r3vwkwxc3yzf4na48dfzl1lp-qtermwidget-2.5.0 \
  /nix/store/aihzw6gkljp9j15a4i77r2vmdxddhnhp-lxqt-build-tools-2.5.0 \
  /nix/store/nvj74ph02xxpcq95jb02rxydkg4d9293-lxqt-powermanagement-2.5.0 \
  /nix/store/yfbb98ww464acp7zfzfpcnzzhjqmzjyl-lxqt-qtplugin-2.5.0 \
  /nix/store/vg5vxl82iyrq77icl4qsclbjk94xbc5j-lxqt-about-2.5.0 \
  /nix/store/dxf9il2k6wrd7pv1c82a2gigk60mhql1-pavucontrol-qt-2.5.1 \
  /nix/store/zyknvr62g2zxz7cz4alcf1zd4lghra07-lxqt-themes-2.5.0 \
  /nix/store/a9dypc04mafpw2yr22yyb911i53p89dk-libqtxdg-4.5.0 \
  /nix/store/mcr42yg4ia1yqcfcky4m1b7fy3jkms3m-lxqt-session-2.5.0 \
  /nix/store/p5syb0pvacsn79fzh65dr4ggbi0ixzrq-lxqt-sudo-2.5.0 \
  /nix/store/5dm8bhvn4946iyk7ph7phk812jlxrnw4-lxqt-wayland-session-0.5.0 \
  /nix/store/s2gmw3r32mihf9gwgcz4g7y5psk1n4d7-liblxqt-2.5.1 \
  /nix/store/zqjjw95yz3s5ixcixps2434a72fmyawq-lxqt-admin-2.5.0
```
---
### `x86_64-linux`

  :fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- lxqt.libfm-qt_1_4
- lxqt.libqtxdg_3_12
- lxqt.qtermwidget_1_4

  :white_check_mark: 34 packages built:

- lxqt.libdbusmenu-lxqt
- lxqt.libfm-qt
- lxqt.libqtxdg
- lxqt.libsysstat
- lxqt.lximage-qt
- lxqt.liblxqt
- lxqt.lxqt-admin
- lxqt.lxqt-archiver
- lxqt.lxqt-build-tools
- lxqt.lxqt-about
- lxqt.lxqt-config
- lxqt.lxqt-menu-data
- lxqt.lxqt-notificationd
- lxqt.lxqt-openssh-askpass
- lxqt.lxqt-globalkeys
- lxqt.lxqt-policykit
- lxqt.lxqt-powermanagement
- lxqt.lxqt-qtplugin
- lxqt.lxqt-runner
- lxqt.lxqt-session
- lxqt.lxqt-sudo
- lxqt.lxqt-themes
- lxqt.lxqt-wayland-session
- lxqt.obconf-qt
- lxqt.pavucontrol-qt
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.qps
- lxqt.qterminal
- lxqt.qtermwidget
- lxqt.qtxdg-tools
- lxqt.screengrab
- lxqt.xdg-desktop-portal-lxqt
- CuboCore.coreterminal
- lxqt.lxqt-panel

---
### `aarch64-linux`

  :fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- lxqt.libfm-qt_1_4
- lxqt.libqtxdg_3_12
- lxqt.qtermwidget_1_4

  :white_check_mark: 34 packages built:

- lxqt.libdbusmenu-lxqt
- lxqt.liblxqt
- lxqt.libqtxdg
- lxqt.libfm-qt
- lxqt.lximage-qt
- lxqt.libsysstat
- lxqt.lxqt-admin
- lxqt.lxqt-archiver
- lxqt.lxqt-build-tools
- lxqt.lxqt-config
- lxqt.lxqt-globalkeys
- lxqt.lxqt-menu-data
- lxqt.lxqt-notificationd
- lxqt.lxqt-openssh-askpass
- lxqt.lxqt-about
- lxqt.lxqt-policykit
- lxqt.lxqt-powermanagement
- lxqt.lxqt-qtplugin
- lxqt.lxqt-runner
- lxqt.lxqt-session
- lxqt.lxqt-sudo
- lxqt.lxqt-themes
- lxqt.lxqt-wayland-session
- lxqt.obconf-qt
- CuboCore.coreterminal
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.qps
- lxqt.qterminal
- lxqt.qtermwidget
- lxqt.qtxdg-tools
- lxqt.screengrab
- lxqt.pavucontrol-qt
- lxqt.xdg-desktop-portal-lxqt
- lxqt.lxqt-panel
