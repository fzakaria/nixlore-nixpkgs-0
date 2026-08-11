From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.18.0 -> 1.18.1
Date: Tue, 11 Aug 2026 17:51:56 +0000
Message-ID: <551494.c5256842979@nixpkgs.nixlore.dev>
In-Reply-To: <551494@nixpkgs.nixlore.dev>
References: <551494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551494#issuecomment-5256842979
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551494`
Commit: [`e6a676bb1cb6ae22eb4d6264f598706cb07ab9e4`](https://github.com/NixOS/nixpkgs/commit/e6a676bb1cb6ae22eb4d6264f598706cb07ab9e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6a676bb1cb6ae22eb4d6264f598706cb07ab9e4..pull/551494/head))
Merge: [`0055168daaffad7de6be01073d06d64e6ae8ba14`](https://github.com/NixOS/nixpkgs/commit/0055168daaffad7de6be01073d06d64e6ae8ba14)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31503095373/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/piyqrqdkjxg07myz8anf1g8qr69d2qci-plasma-bigscreen-6.7.4-debug \
  /nix/store/mr69s3g0bic0c1ma08fqassj54gcanlm-kinfocenter-6.7.4-debug \
  /nix/store/4zffmsi95qiim89ciaq0spzpihiv5jr1-bazaar-0.9.1-dev \
  /nix/store/j8my9vv1n9py99apqvfnwy5icaw9q6kp-discover-6.7.4-devtools \
  /nix/store/2f6bp1yq8a4xs6vx4hv3xxh26hkvk3v0-plasma-setup-6.7.4-devtools \
  /nix/store/msg6izfdzffa45r0hnmld76i1l1p30ip-libfoundry-gtk-1.1.1 \
  /nix/store/wijgbd5xk65z217r8g5qq3j6k5hqck5h-malcontent-ui-0.13.1-dev \
  /nix/store/bqw14hrsj5mjcimkmrfb4p046alwwyfj-plasma-bigscreen-6.7.4-dev \
  /nix/store/a41wxbb2cajqpa39yr5p0ph7w4h97hkd-kdeplasma-addons-6.7.4-debug \
  /nix/store/km9cx9jmis72i92lvsa5ys4sdidq5gqg-nordic-2.2.0-unstable-2025-05-05 \
  /nix/store/c4lbznyjc220dgdxfllf0dr5v56k8rwa-kwin-x11-6.7.4 \
  /nix/store/w1zk2kg1a9lxcxc13r7ny8qwgrvgicp4-plasma-pa-6.7.4-devtools \
  /nix/store/4iihm3qmcmfjh0zj0md1b6walpiid9a0-flatpak-1.18.1-man \
  /nix/store/bw9a460kh6p5apqhznismhqshszr1xf5-discover-6.7.4 \
  /nix/store/2s3dxkbvjk8lgprklqcwx6dvn4ajrhqw-powerdevil-6.7.4-dev \
  /nix/store/zr48fi2mfn373jabhq1ziw7093alyrip-plasma-browser-integration-6.7.4-debug \
  /nix/store/kw5ym6bdv3zz37mw283vdygrpqm4llvk-elementary-onboarding-8.1.0 \
  /nix/store/n6d42pjzswyw71ym4b88ma76146j1j10-flatpak-builder-1.4.4-man \
  /nix/store/27bwxssr81al3ml50iidq0ca0nmswchq-kwin-x11-6.7.4-debug \
  /nix/store/xqfanmy8scmfy5pi119igs2izbz10fal-flatpak-1.18.1-dev \
  /nix/store/046dskczjwxxhqd97s9b0wswn6hwkili-plasma-workspace-6.7.4-sessions \
  /nix/store/i3zv5wgrb6ndr0gfqrs0gb0vx591frwr-plasma-mobile-6.7.4-debug \
  /nix/store/7sbahy1l2mws8arm1bp2n6g39hs7iq65-plasma-bigscreen-6.7.4-devtools \
  /nix/store/6jnl77mw7rrkpb998ncgz2imhydfi5wd-plasma-desktop-6.7.4-dev \
  /nix/store/4jlxkcrrcvnfjn4fagikiravrwf436ri-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/x5k4vplip3x4hv1jychvpbm7n0cp8ddc-nordic-2.2.0-unstable-2025-05-05-sddm \
  /nix/store/n80fx4w4kb1lbnx9yyaayfgp2r6ci33a-plasma-workspace-6.7.4-debug \
  /nix/store/xrpsfibnpyg8k96vmncmnsqkq0gsq8q8-appcenter-8.4.0 \
  /nix/store/y9b5ksy2wd3q2vsr637yhbab1q4da88a-plasma-panel-colorizer-7.2.0 \
  /nix/store/v5qhxqrp7vlvvna0263mz84rn6avizis-kinfocenter-6.7.4-devtools \
  /nix/store/pkficd4qhz49bx3hng6d4nc9di7bhw77-flatpak-kcm-6.7.4-debug \
  /nix/store/sdfw1zshjgag2xgl2gz42zcspsw5ad31-malcontent-ui-0.13.1-lib \
  /nix/store/j60795vj36nnaj6k6p36qlndlwkg6dg6-plasma-mobile-6.7.4-dev \
  /nix/store/mzwibiwqdyw8hnh4rsz7vwapk1xq9lgp-gnome-builder-50.0-devdoc \
  /nix/store/37ayjyi7xpi736awg0ipcrsplpgvs2y6-malcontent-ui-0.13.1 \
  /nix/store/pfjk607s2lshdr3jsnghsnw707jj0q0j-kdeplasma-addons-6.7.4-devtools \
  /nix/store/iwsgrl0ys3r5rgb9mravnqhmsyr1n2sx-discover-6.7.4-debug \
  /nix/store/ydw68wpb9647rv9isjvkvaq1gby0z323-xdg-desktop-portal-kde-6.7.4-devtools \
  /nix/store/d1d45fwzxpv1mr9632p1kcdbvmag5rmk-switchboard-plug-parental-controls-8.0.1 \
  /nix/store/a0p87a22qbc0y9csazs59n39pafvzbd8-switchboard-with-plugs-8.0.3 \
  /nix/store/5c0b1zphkadwlkq56lvgypmsa4hk830x-plasma-setup-6.7.4 \
  /nix/store/7v3sfzvzv498vb6as8xgk2dg9lbi6q9l-flatpak-builder-1.4.4 \
  /nix/store/8ypnmy9xyyrrg61xpvrryp4r9616gahy-plasma-workspace-6.7.4-devtools \
  /nix/store/n6vfr2s2g3sfapwjmdd829r637snfmv5-gnome-software-50.3 \
  /nix/store/bw9ib08x4fl5m54f5hy3h93693jwvw4k-kara-1.0.0 \
  /nix/store/ynyqqhgkswkc5za6yyb4kzbb8qpi5nim-bazaar-0.9.1 \
  /nix/store/bzwsmfry6zcl37ssxi717xfny97pbky0-discover-6.7.4-dev \
  /nix/store/8y4j978jf57gsxfg35avxy0z9a0mydkb-plasma-bigscreen-6.7.4 \
  /nix/store/96yl3lqj3k5308ihks1g2sm7ji7zci6q-gnome-manuals-50.1 \
  /nix/store/89my83ybycr5gb1nq6sw4qp06c11hfhz-plasma-browser-integration-6.7.4-devtools \
  /nix/store/m6yyjd9lcnj1s04rsdldr6n9lc6w1ff3-plasma-workspace-6.7.4-dev \
  /nix/store/q4b1bqn25bjcl9kn1wlqjywsm0b8hhr0-plasma-desktop-6.7.4 \
  /nix/store/nnzzz76jmapriqar2b0zvxp8sw5syr70-kwin-x11-6.7.4-dev \
  /nix/store/cifc4vi3iiczq5bdny4b2s4i51nr0wk7-cosmic-store-1.5.0-debug \
  /nix/store/8ifl41j7mxqmgvx67akr7ni9rcs3vi2x-kinfocenter-6.7.4 \
  /nix/store/y46cbdffx5g6kbfrnn0xg393y37q7mbq-warehouse-2.2.0 \
  /nix/store/d61205rrrjiniqr85v07fdhb16fgcrdv-wingpanel-with-indicators-8.0.4 \
  /nix/store/s9az92aca7bh5a4b3i1h52769v6c52g5-plasma-mobile-6.7.4-devtools \
  /nix/store/cnvz7ms5vwl49d1v8cxzjad13ddvwqfv-libfoundry-gtk-1.1.1-devdoc \
  /nix/store/8ihsh96sabrlcyyz3rd75xd4j5zh9axn-plasma-login-manager-6.7.4-devtools \
  /nix/store/nc2hjsqp40qhg5faz8asz5wmf64ikpsa-plasma-setup-6.7.4-debug \
  /nix/store/cvcx51xms2ihz52l6fc83qp51r0aymix-kdeplasma-addons-6.7.4-dev \
  /nix/store/ayd77k0kf2f651a14c27m2zrpdk9ybsq-flatpak-kcm-6.7.4 \
  /nix/store/bgajc74gg0cyl31mqcr4p6rjgwhpnl32-cosmic-store-1.5.0 \
  /nix/store/4lqbn274nbwgwa73hx35di03n1cf4rq7-bazaar-0.9.1-lib \
  /nix/store/r0gazk6znxq60gls4cjz8yfl1rvdygwf-xdg-desktop-portal-kde-6.7.4 \
  /nix/store/n277sxgjwsmsfjclwj8xmb276f2nfqpj-switchboard-plug-applications-8.3.0 \
  /nix/store/9miav9gap2wv6ycm44vcg12rrrrl7aw9-plasma-login-manager-6.7.4 \
  /nix/store/xq3rj5jilwml3s4mzadnyqn5abhn6697-plasma-desktop-6.7.4-debug \
  /nix/store/jp0x2jhkrlnpl9w2d9srb8y55g126iyb-plasma-browser-integration-6.7.4-dev \
  /nix/store/07ibq6d002b7nq6d6hq935zvx2shbav6-koi-0.6 \
  /nix/store/mlg4gj2bmab296qkidncjg9mhmbfqchz-flatpak-1.18.1 \
  /nix/store/wmlyjxzskjx1pmbiwckg6sxl5lc6vrdy-plasma-mobile-6.7.4 \
  /nix/store/am9p9w469qa7r9dczcjxavyx769llscm-powerdevil-6.7.4-debug \
  /nix/store/waj9pwn4bqvskdxxwr66y6b7m5wzw3a2-flatpak-1.18.1-doc \
  /nix/store/9ghpv8zn0w5kmnjnlj4n15420bhkdpn2-utterly-nord-plasma-3.3 \
  /nix/store/gbwicyxigg5wpbzjglvqa0dm23b76j4j-flatpak-builder-1.4.4-doc \
  /nix/store/ivjmwgqmzkpz7d2xybx9k28jpakljr0j-powerdevil-6.7.4-devtools \
  /nix/store/1mr45xp624rkls7bqkks0iiddkm3plys-xdg-desktop-portal-kde-6.7.4-debug \
  /nix/store/2r66i1kxva7c0rhl6x67ygzx83c28rwm-elementary-monitor-8.0.1 \
  /nix/store/55phy6m6i3vkvl1hhx4q554v0yzkxa7x-gnome-builder-50.0 \
  /nix/store/cs46dzr7qsvgjz8gclhzz7f2x0ix2qrg-vala-language-server-0.48.7 \
  /nix/store/jsfykmi67k8kxxcjq1af49xwgfvrzjsw-plasma-browser-integration-6.7.4 \
  /nix/store/pdz6g7rdgscsv03b3agpcczh770w98yc-vscode-extension-prince781-vala-1.1.0 \
  /nix/store/n3ms8qkl53bxk9igjql38cz9alihmh4i-libfoundry-gtk-1.1.1-dev \
  /nix/store/qms4gxpwnr8bpgdlmlwy67bsdyd86lqk-plasma-pa-6.7.4-dev \
  /nix/store/sz8sz18p814d63zyan8hwv74mqadh8z4-flatpak-builder-1.4.4-installedTests \
  /nix/store/d4ia5g4py9mv8vcmwik4gzqi2rjhbvyv-plasma-workspace-6.7.4 \
  /nix/store/i3k1hn4r0595k2ilqi5c4mi28h986k42-plasma-desktop-6.7.4-devtools \
  /nix/store/h9xyp66gys48q2nbqxpw8s6ib3mrzngm-flatpak-kcm-6.7.4-dev \
  /nix/store/5g91ls51ys7gpy5s6aanwmb856wi09xi-plasma-pa-6.7.4 \
  /nix/store/sfq99838n94933pyylskxpcjlcrvm5ly-plasma-setup-6.7.4-dev \
  /nix/store/4l1vw9vq31cmp2pv943xwwadrqz49xqq-xdg-desktop-portal-kde-6.7.4-dev \
  /nix/store/08y39sa93fblky8jvfprahf1p3aplg91-flatpak-kcm-6.7.4-devtools \
  /nix/store/85a0vpldc2fwl6l56njd6w69q2kxfcs0-flatpak-1.18.1-debug \
  /nix/store/f12rwa7dqllvfivqhj3jjdrz2lsl3hb3-wingpanel-applications-menu-8.0.4 \
  /nix/store/xqc1ig40ry60hw5n0p6dzr8k180l5mm4-kinfocenter-6.7.4-dev \
  /nix/store/a1lnhb567mlwlf9ylcda2j1f9vk2w4lp-autenticacao-gov-pt-bin-3.14.0 \
  /nix/store/5j4m0lccsc11kx2xz3sr3zd1zd1bjrb0-kdeplasma-addons-6.7.4 \
  /nix/store/49wavm45x9bzkbj1zy6d22yb0c2mbcj3-flatpak-1.18.1-devdoc \
  /nix/store/38d69gil1cffzfyjxgswj8kvj72kwlh2-plasma-login-manager-6.7.4-debug \
  /nix/store/hmy73pk6c91n77bjrss8n0k3467s5dq1-sideload-6.3.1 \
  /nix/store/fwag790f1fzma7gf1imaqa2r3xm6nvxd-kwin-x11-6.7.4-devtools \
  /nix/store/04w7q2aplrwxy4d2ax1awkl1vz548jaw-powerdevil-6.7.4 \
  /nix/store/y4gm3lnisrfik9wm275m7sb0k2ma2296-plasma-panel-spacer-extended-1.16.0 \
  /nix/store/r6lfl1ihgb5i8m3gjfcvf87k15x8rb41-plasma-pa-6.7.4-debug \
  /nix/store/m35gzv98zrnm42y4bjh7b3hwzcd4wvj4-plasma-login-manager-6.7.4-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/q4xsmq88r395yc2z9bp6qggw8bhab0w7-plasma-setup-6.7.4-devtools \
  /nix/store/lypfas9vas6h4v4n5mgqcj4jcc2vsa08-nordic-2.2.0-unstable-2025-05-05-sddm \
  /nix/store/hp0pwhv9s05xz768pxwgy0x2zpn52vi9-plasma-bigscreen-6.7.4-dev \
  /nix/store/ax77m5h2p3b92020xlpi9vc41kjwy2ym-plasma-desktop-6.7.4-debug \
  /nix/store/wia1zrllccmcxa9gfgv7h4wcr31mqy63-elementary-onboarding-8.1.0 \
  /nix/store/gcn8578ymj0ib5yazlrd045cxazvjr4m-plasma-pa-6.7.4 \
  /nix/store/cadbqv593jrbjsxa0lj32qrh0yzqi61w-malcontent-ui-0.13.1 \
  /nix/store/lib66g7gyysr2k744rsv5zyj13rgds7p-gnome-builder-50.0-devdoc \
  /nix/store/yx7wcvw2jazkjpa9gkbmvw48yhl6n9bk-libfoundry-gtk-1.1.1 \
  /nix/store/k9g0k4xmk4qwn4ky34gqfl00gxahfdr0-plasma-desktop-6.7.4-dev \
  /nix/store/7zp9cx9f8r4j8pi1npy4rvyz4n0f69qq-kwin-x11-6.7.4-debug \
  /nix/store/yk4xhfkiy46q2m6bapqw0fzdqp340hfi-kinfocenter-6.7.4 \
  /nix/store/sv9smamrjzk5c0pg8xy1yjwigx9q6ix3-plasma-browser-integration-6.7.4-debug \
  /nix/store/4h3r1n87h8yd8fqkrx4rdpa6qanfjq6d-plasma-desktop-6.7.4-devtools \
  /nix/store/d8wdavzbb7kcmsxkcnfsnfs3hmljzmra-malcontent-ui-0.13.1-lib \
  /nix/store/m3dq58p1r8jx0vzm0wwzib7iixckcnyh-plasma-pa-6.7.4-debug \
  /nix/store/z4px3hn8gvdgky62am5djl12d6g470hg-discover-6.7.4 \
  /nix/store/9hdb63bwm670xsqy2a25bqyld3a07fj3-xdg-desktop-portal-kde-6.7.4-dev \
  /nix/store/4msn57rw55lqa22whx4dzg4k1i1qmsfn-kwin-x11-6.7.4 \
  /nix/store/7ab30wwz34mhg45pn6y3qiwszpjx2afc-xdg-desktop-portal-kde-6.7.4-devtools \
  /nix/store/0ig2n6np1wsbfzfxgw88bni6f5537yhv-plasma-workspace-6.7.4-devtools \
  /nix/store/siv6if77x1rk890n729327hrir239im8-koi-0.6 \
  /nix/store/ba8x0qcz0a7kis1lnscjj2bs7jkmq82k-plasma-browser-integration-6.7.4-devtools \
  /nix/store/r431vm7ngb7lwaqk4fj61rlbyd4hdnd0-flatpak-builder-1.4.4-installedTests \
  /nix/store/bzq9i9wkx2x392ig3fd0vhc9v31c9lg9-plasma-desktop-6.7.4 \
  /nix/store/4zf6hrhs2j82jk4ld50r9dv43dcd7ibn-plasma-bigscreen-6.7.4-debug \
  /nix/store/cszidk7bm641lic6h9riqxfylffbfc02-flatpak-1.18.1 \
  /nix/store/qk974j42f3amrb4dlhcf3698adc5w3rc-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/vadmhy01w30dmja20cw0a883k5vbc8yp-flatpak-kcm-6.7.4-debug \
  /nix/store/a1d5jx4js8qsh47bs7ldfqiwqlnvf9c1-flatpak-builder-1.4.4 \
  /nix/store/lcrcanaxal0rpxig9c045a5kp0572bci-utterly-nord-plasma-3.3 \
  /nix/store/73q2hw4llfn0na8cmlc7xh6aclwnkbkw-plasma-browser-integration-6.7.4-dev \
  /nix/store/dqbc2hsi5rz39p4kchig4ravv7rkxnz1-powerdevil-6.7.4-debug \
  /nix/store/4bv7xfywx4619hqzmmsv2r7j60p165qi-flatpak-1.18.1-devdoc \
  /nix/store/xpx34rmbnm27155nzxxmk4d2pg9v3lki-kinfocenter-6.7.4-devtools \
  /nix/store/a6qlid6zp6w4v91qbljvjdmzapzvc131-powerdevil-6.7.4-dev \
  /nix/store/v5zjhz4an26jf4lk82ppy9d3k6d3g2vk-discover-6.7.4-debug \
  /nix/store/4p1pwkn6dqmaxwhrx09n5m6h1a2cnwlf-plasma-login-manager-6.7.4-debug \
  /nix/store/7m8ld40wm3i4wk6gypzk5jrxjy2bbm7m-plasma-mobile-6.7.4 \
  /nix/store/kx0dncc0bdbsmw5dxrnzdjfymwp5ig4j-autenticacao-gov-pt-bin-3.14.0 \
  /nix/store/fpnwjcmd86l2znbmvwkzvli6s45arwii-plasma-pa-6.7.4-devtools \
  /nix/store/wl1k3rcxc96w7lzlxcwm8qmj7x5pi7xm-appcenter-8.4.0 \
  /nix/store/amkydw1yg2rhxxrhqp793l4az8z1rad8-plasma-setup-6.7.4-debug \
  /nix/store/yag84fwpb9h8afx1l6i1b4rr1706l9qn-vala-language-server-0.48.7 \
  /nix/store/fz5jw755gx0frcidwy3byz6bifjp3swm-flatpak-kcm-6.7.4 \
  /nix/store/lrb9sby4ifka5bhcdax8jcz2h5rg8v4s-plasma-mobile-6.7.4-dev \
  /nix/store/dkab78c4dn3dkn04wjibvvqkl3ilnp5x-powerdevil-6.7.4 \
  /nix/store/ha04ny9gs97dm4wvz3f5p3i4l7xb6yzg-plasma-bigscreen-6.7.4 \
  /nix/store/jj2fid247cj2zgrdl98fga5fc2z8f7sp-kwin-x11-6.7.4-devtools \
  /nix/store/x8aggx1v5djv9klg47w858q8x3asp1sa-plasma-workspace-6.7.4-sessions \
  /nix/store/hkrwiwhvvnm0mhwnlbm3lynpyf8xgxxv-plasma-panel-spacer-extended-1.16.0 \
  /nix/store/i401cgbi6yq5z9vpa19spwzz8854zakv-bazaar-0.9.1-lib \
  /nix/store/l6336mfl1i82z6bkm3wn3qf6g2ldb414-wingpanel-applications-menu-8.0.4 \
  /nix/store/k1r5k2vmng8dsss42px1p98bcia1xv04-plasma-setup-6.7.4-dev \
  /nix/store/cizgjvv9kqcqj6igcivzf0i54b7qwf2q-wingpanel-with-indicators-8.0.4 \
  /nix/store/yfb9ay1x3n8igd1iq2b7jn9mcd6jyl94-elementary-monitor-8.0.1 \
  /nix/store/3mwv2pd79yd32ghjlyq6lfcqhmwp91ch-libfoundry-gtk-1.1.1-dev \
  /nix/store/amy68jj0ma55ndzf2c9gy8rxkwz9652s-switchboard-plug-parental-controls-8.0.1 \
  /nix/store/9793al4sxk6lq82avy1p2h1jn6d9k57s-discover-6.7.4-dev \
  /nix/store/6l8x22g278k4p1wjxs83jjxabqbml9hc-plasma-login-manager-6.7.4 \
  /nix/store/j932mrc7jbr3hr00k5518hvdqhibki9z-flatpak-1.18.1-dev \
  /nix/store/ckwxnav9iipzxfljj1vhg8m7qnq4f1gj-plasma-pa-6.7.4-dev \
  /nix/store/bq5xmsp958kjccjkf9vrl08f08k9fnar-flatpak-builder-1.4.4-man \
  /nix/store/i7n1vwkxkvz8z4hv9g9wp2z1vmi7kdfp-bazaar-0.9.1-dev \
  /nix/store/km98cvdd9kkzlmqywnmxf540x04b5w08-kara-1.0.0 \
  /nix/store/cr1bak1g6vvrcjkg305y29r5sawpsdlv-sideload-6.3.1 \
  /nix/store/vllqjkfiwi3bnqhy602c6mvbsni5ikgk-nordic-2.2.0-unstable-2025-05-05 \
  /nix/store/6ja6rg4mavqq7kmy6p4sc1bahn431kni-plasma-workspace-6.7.4-debug \
  /nix/store/2v0c43v01d1clw2zsnzwzi0f1bmxja46-plasma-login-manager-6.7.4-devtools \
  /nix/store/y98zdlpwjhvj69v5x97f97zm523yh1ng-gnome-software-50.3 \
  /nix/store/na6wpj7rhjqi8w1clsbmkarxvfppw6l4-cosmic-store-1.5.0-debug \
  /nix/store/jcxa26y9kqx6cypd6xcfxn6a25fbjxfz-gnome-builder-50.0 \
  /nix/store/qjqalqyqiz3qgn1zqgld4b2fvbfcm7al-gnome-manuals-50.1 \
  /nix/store/6hxwqjwq4wy845ihlad5h1rhs755fs2a-switchboard-with-plugs-8.0.3 \
  /nix/store/ph6il0cqzq268daf79f8plfmnanr1ba3-libfoundry-gtk-1.1.1-devdoc \
  /nix/store/zkxr08rsqmlf5d4g6l2yhxjaj5ib0002-kinfocenter-6.7.4-dev \
  /nix/store/4pxz3pm6qaq8z5yp8466svqyra4zvz10-plasma-login-manager-6.7.4-dev \
  /nix/store/w447k86b8j200jj1bm0d8inwxzpxa8zd-flatpak-1.18.1-debug \
  /nix/store/a9bprpz99m32j1b4j054gf9s0g0sq8gp-flatpak-builder-1.4.4-doc \
  /nix/store/swbb4sdz0ya6y3yhrqyh9hnyynxyb1hq-kwin-x11-6.7.4-dev \
  /nix/store/pwrm3jqfp8gpnja68p43bbngk59mqlzd-kdeplasma-addons-6.7.4-debug \
  /nix/store/ln96av9qzb5gfd2x0i480r0rphn1mxim-flatpak-1.18.1-doc \
  /nix/store/qgmpfylrlnzsywdplish16wjflahnfx2-plasma-browser-integration-6.7.4 \
  /nix/store/lxbg14rk7qy445v05v9qxga56898lc23-xdg-desktop-portal-kde-6.7.4-debug \
  /nix/store/kxwxqz55l1i0mcqq28pj28df1xiqssvg-kdeplasma-addons-6.7.4-devtools \
  /nix/store/j7x9svl1hi88ji1h6hx8zan1159j79nl-plasma-workspace-6.7.4 \
  /nix/store/75acpjlnb3z9niy1wl52df14g1f3jgyc-plasma-setup-6.7.4 \
  /nix/store/lshzn1d6zca84ji5wqb7xm47x8xis4fs-plasma-mobile-6.7.4-debug \
  /nix/store/0kqlk369mrw4h2a2x4z0jqyk0g7nj36a-flatpak-1.18.1-man \
  /nix/store/hd0ln55m8wsw8xgnb0mcjh7dai3ila1q-flatpak-kcm-6.7.4-devtools \
  /nix/store/rsxjr0qvyfy552n33al83cr4z5crm6g1-vscode-extension-prince781-vala-1.1.0 \
  /nix/store/8zcqxj3anrylp18cvhlllib0bbgbrc30-bazaar-0.9.1 \
  /nix/store/mjdxh2xsy3zab60hmdnv5rr0ay3pvpyq-plasma-mobile-6.7.4-devtools \
  /nix/store/7774y6hrkqnw3irkx1lbq8fkjmn3zfqm-kdeplasma-addons-6.7.4-dev \
  /nix/store/8kcg7421ki6kqlx5x4wrm20p45ljjdfx-discover-6.7.4-devtools \
  /nix/store/6hdh454080364p1145fn61s6jz723vrz-plasma-workspace-6.7.4-dev \
  /nix/store/hr2blx5cxix4av3hn5mrp2psfy4pvazr-plasma-bigscreen-6.7.4-devtools \
  /nix/store/0f44k066bkzilwk6khp9nl39isk87r0y-kdeplasma-addons-6.7.4 \
  /nix/store/ny2877djj9ilvbzvm895n93yjnx44zw7-xdg-desktop-portal-kde-6.7.4 \
  /nix/store/p503zprd51ng19m4p135b3s1p48y9k7h-kinfocenter-6.7.4-debug \
  /nix/store/n07gw6mk2fq0vp01m902y9mqvccb9ama-cosmic-store-1.5.0 \
  /nix/store/894mrkab1j2b9bfcw3cksf7d249qm1il-warehouse-2.2.0 \
  /nix/store/rv486kibvbcrnnvri39wkjgsx21sipsi-malcontent-ui-0.13.1-dev \
  /nix/store/nwfhyvpbx8b14055vmhl5mx1x6i1asa4-powerdevil-6.7.4-devtools \
  /nix/store/hphl1m56qrk7849i3pgcjs5yikd90lwl-switchboard-plug-applications-8.3.0 \
  /nix/store/52wpqv4gzs1wnvxm550hpvfnf37wnm78-flatpak-kcm-6.7.4-dev \
  /nix/store/214v740ipr6mgphsgqswkdizqhhqqzij-plasma-panel-colorizer-7.2.0
```
---
### `x86_64-linux`
:x: 21 packages failed to build:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- eloquent
- field-monitor
- fractal
- streamcontroller
- waytrogen
- wemeet
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-luminous
- xdg-desktop-portal-phosh
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
:white_check_mark: 44 packages built:

- autenticacao-gov-pt-bin
- bazaar
- cosmic-store
- flatpak
- flatpak-builder
- gnome-builder
- gnome-manuals
- gnome-software
- kara
- kdePackages.discover
- kdePackages.flatpak-kcm
- kdePackages.kdeplasma-addons
- kdePackages.kinfocenter
- kdePackages.koi
- kdePackages.kwin-x11
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kdePackages.plasma-desktop
- kdePackages.plasma-login-manager
- kdePackages.plasma-mobile
- kdePackages.plasma-pa
- kdePackages.plasma-setup
- kdePackages.plasma-workspace
- kdePackages.powerdevil
- kdePackages.xdg-desktop-portal-kde
- libfoundry
- malcontent-ui
- nordic
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-parental-controls
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- utterly-nord-plasma
- vala-language-server
- vscode-extensions.prince781.vala
- warehouse

---
### `aarch64-linux`
:x: 21 packages failed to build:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- eloquent
- field-monitor
- fractal
- streamcontroller
- waytrogen
- wemeet
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-luminous
- xdg-desktop-portal-phosh
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
:white_check_mark: 44 packages built:

- autenticacao-gov-pt-bin
- bazaar
- cosmic-store
- flatpak
- flatpak-builder
- gnome-builder
- gnome-manuals
- gnome-software
- kara
- kdePackages.discover
- kdePackages.flatpak-kcm
- kdePackages.kdeplasma-addons
- kdePackages.kinfocenter
- kdePackages.koi
- kdePackages.kwin-x11
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kdePackages.plasma-desktop
- kdePackages.plasma-login-manager
- kdePackages.plasma-mobile
- kdePackages.plasma-pa
- kdePackages.plasma-setup
- kdePackages.plasma-workspace
- kdePackages.powerdevil
- kdePackages.xdg-desktop-portal-kde
- libfoundry
- malcontent-ui
- nordic
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-parental-controls
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- utterly-nord-plasma
- vala-language-server
- vscode-extensions.prince781.vala
- warehouse

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
