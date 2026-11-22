From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.4.0 -> 1.4.1
Date: Sun, 22 Nov 2026 00:05:26 +0000
Message-ID: <591325.c7071306230@nixpkgs.nixlore.dev>
In-Reply-To: <591325@nixpkgs.nixlore.dev>
References: <591325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591325#issuecomment-7071306230
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591325`
Commit: [`ed33c341e7134f3374f71ffb15b1589d5d124dd1`](https://github.com/NixOS/nixpkgs/commit/ed33c341e7134f3374f71ffb15b1589d5d124dd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed33c341e7134f3374f71ffb15b1589d5d124dd1..pull/591325/head))
Merge: [`6e8cf9949cd31c5a3ea462bb35c53d5113383389`](https://github.com/NixOS/nixpkgs/commit/6e8cf9949cd31c5a3ea462bb35c53d5113383389)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953618273/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7p1sikhcv3h287ymy8qz0m9ba6w0b0n-dolphin-plugins-26.08.3-dev \
  /nix/store/pcqkf8yq5scvz1hji6q47r87adbclwmd-plasma-mobile-6.8.3-devtools \
  /nix/store/inhd6bz4ybm6bxpczcqbxxxa5n26yr4f-kwin-effect-geometry-change-1.5 \
  /nix/store/vgqrkhih2278h23520n47m4xyz4pkgs9-powerdevil-6.8.3-dev \
  /nix/store/507yi61v977y7k77sc1x7zcxgr5y8dj7-plasma-pa-6.8.3-dev \
  /nix/store/sb7nxljsq9ndjg2gp526zlhdxmk8vq0z-powerdevil-6.8.3-debug \
  /nix/store/93j550bhm14iaib1kqrikx2gniam4z2m-elementary-settings-daemon-8.5.0 \
  /nix/store/d8a5cshakmf4gxsdk5mpf00469818ycp-plasma-browser-integration-6.8.3 \
  /nix/store/ylz9jhakafkq9lxa920dbdyg512c09f5-kinfocenter-6.8.3-dev \
  /nix/store/b64vydq5zxrb1vgafpizpqdy3ahcdxqk-dolphin-26.08.3 \
  /nix/store/hfw22xfy72vglzcb5z4vpwh2cdnrlr10-bluedevil-6.8.3 \
  /nix/store/6llf2y5jinbk4gimijlgv3xrq09d70k4-xdg-desktop-portal-kde-6.8.3-debug \
  /nix/store/60bly13ckfllzn6zsxsp8sgq789h2ssq-plasma-panel-colorizer-8.0.0 \
  /nix/store/7svkniqdwcqpm8w13kid3dv70ab67mgh-kara-1.1.0 \
  /nix/store/ljcp6iab12zgzxmpg9lcf5g968amrp11-print-manager-6.8.3 \
  /nix/store/vqaggb90hcqz5dg3nv997s14bqq7x8xs-plasma-desktop-6.8.3-dev \
  /nix/store/imkiazxfz1rafmidxpnn4nh2ggdkbwys-bluedevil-6.8.3-dev \
  /nix/store/dr6bgfxp9bjg54gvw07jzpfwx90ncivk-plasma-pa-6.8.3-debug \
  /nix/store/s5b2wcnbn61fqnfa2wwxkvy62nvccw2c-plasma-desktop-6.8.3-devtools \
  /nix/store/hans3izcgqxdyizg24jwz4l8lz4j4zgw-plasma-browser-integration-6.8.3-devtools \
  /nix/store/mq1npb2q4vafdqn4q952m9ik5lv0rz21-kinfocenter-6.8.3 \
  /nix/store/vb2akxx8k06a34rki5fxmi4hyzag0y58-kdeplasma-addons-6.8.3-devtools \
  /nix/store/pbmd4rpsn9k9lmycm79fhx9b2m9c81w0-plasma-bigscreen-6.8.3 \
  /nix/store/pl1knyi3rx8622lr3xlngy3d5avmcb2a-kdenetwork-filesharing-26.08.3 \
  /nix/store/vc5ppr0imwr5mkb469lsay45zl16v1xp-bluedevil-6.8.3-devtools \
  /nix/store/d6lvvm6cna2afmciycywazbshracdp8g-kdeplasma-addons-6.8.3-debug \
  /nix/store/8ahyrj137zyv7w4n8mrcfl1dd6jhkvwq-packagekit-1.4.1-devdoc \
  /nix/store/m7ahal69026cfj78y8213048hghw1161-kwin-6.8.3-debug \
  /nix/store/bc92k5fqv8syhwx4ir18wzdc527wwk3x-plasma-browser-integration-6.8.3-dev \
  /nix/store/8hqbgligckqp0v8mnfr86rg2q9pmf61d-switchboard-plug-pantheon-shell-8.3.0 \
  /nix/store/pync62p1z17bbdjcklif3mmg3jwx30kx-powerdevil-6.8.3-devtools \
  /nix/store/5rpph8a3j0llg7zicc6nb0a177shv8c8-switchboard-plug-power-8.1.0 \
  /nix/store/qljb7w1kn38qgbzd6qgvp7jxqd2a8im4-dolphin-26.08.3-debug \
  /nix/store/g0l67mx7fk3dysq0zripyr1yky8bavrd-oxygen-6.8.3-qt5 \
  /nix/store/57hn9mp57155fsh5mzcyiplh6iydyf92-dolphin-26.08.3-devtools \
  /nix/store/zzgd8w0z0bir8x9yj38hj499g6hi771z-kinfocenter-6.8.3-devtools \
  /nix/store/c2dbgbn2srxlr3ag99rzh2wllrb1ffx6-kzones-0.9.2 \
  /nix/store/hm6wv3p9xd4km72g2wgyjwcbjsfhdij9-plasma-setup-6.8.3-debug \
  /nix/store/avv7fsqy4ibgxnmnz63sf69gjcwq2f5a-plasma-workspace-6.8.3-sessions \
  /nix/store/xvyfn2iqgg6xq9a0sf61axi9rcbpjnih-easyeffects-8.3.2-debug \
  /nix/store/p7fvjxaygn1n9gzii977x9jlm5bkm9sq-breeze-gtk-6.8.3 \
  /nix/store/38xsnf5dyr9qjqy9rjs2x0fr9ch0jcr7-karousel-0.17 \
  /nix/store/mqv5lfmhpylbhcd8yj3gwa51bhz5rrmc-breeze-6.8.3-debug \
  /nix/store/s506b68nrynbiwy3k3j8rpd219kwk9sk-plasma-mobile-6.8.3-dev \
  /nix/store/g1vfzknfqfkv9wzwr18v95kyq8b4n49p-gnome-packagekit-43.0 \
  /nix/store/kjznbvaqnp5k7xa08b5d9fl3dfxyvvv3-system-config-printer-1.5.18 \
  /nix/store/c7k7k1ibz9k6b24gr90c4hgnjdkn50dw-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/yyyrxh3gxszhywj7bihlays2vl4vkwgb-breeze-gtk-6.8.3-dev \
  /nix/store/npd3c612mvksn7f1gbs8iaj3y0w6c4jl-nordic-2.2.0-unstable-2025-05-05-sddm \
  /nix/store/jrgcc6726i5wisnx77rjbzyn33wzgymz-plasma-bigscreen-6.8.3-debug \
  /nix/store/3c3h7591a0ih06iwkzva6zw32mjn261p-plasma-login-manager-6.8.3-devtools \
  /nix/store/1b67gpwgqy8hxd8lnip2l99pryjajgg0-wingpanel-quick-settings-1.4.0 \
  /nix/store/74xsm5gnqdz088ki7hxxkkffpirg17bp-plasma-welcome-6.8.3-debug \
  /nix/store/1g55cbj411v915qh5clmk6ddr9gbgi03-kdenetwork-filesharing-26.08.3-dev \
  /nix/store/jsyxk3kpx97y3kwbvvjyrigazzlbh9j0-plasma-mobile-6.8.3 \
  /nix/store/1c8d49kl24xzmify3snc62bhk5fjxbz0-wingpanel-with-indicators-8.0.4 \
  /nix/store/9ybcnhabjmjkqg4l8qa4f8y21vlxiw97-print-manager-6.8.3-debug \
  /nix/store/4653sppvs475dywy711m4kvnxa31x9wh-plasma-welcome-6.8.3-devtools \
  /nix/store/9mf3hi8jcixzv10kd6z28v6881808gxn-plasma-integration-6.8.3 \
  /nix/store/08v8cxqkhmkzds4lgxqd31qbkm2w8g50-easyeffects-8.3.2 \
  /nix/store/xhcidiw3fjvqqyc6p6anvcffvkaqh5ir-dynamic-workspaces-3.2 \
  /nix/store/5rnlsbhnzbbkcph6m4g4n5c7mfl914aj-switchboard-plug-keyboard-8.1.1 \
  /nix/store/dgm6fy5n0aj71l0rl6pfghvf6jbyzh75-plasma-bigscreen-6.8.3-dev \
  /nix/store/2cv6ssjq7w88qlcb840r3hk46jzlsada-kinfocenter-6.8.3-debug \
  /nix/store/4g056ifdid8cy6ing251mwwdxssna7x7-gnome-software-51.0 \
  /nix/store/zbfsrplibjx99prnxf2j0p4hwafsn3g3-kdeplasma-addons-6.8.3 \
  /nix/store/dhiqah0xnbhmp5sj6rnx2p1vba791czx-plasma-bigscreen-6.8.3-devtools \
  /nix/store/939jwdq92siw6w9jw8lg12isv34y5lnf-packagekit-qt-1.1.4 \
  /nix/store/2d6ff67pi6d5mscv2xr2lwz00wyf8pn5-kdenetwork-filesharing-26.08.3-debug \
  /nix/store/svn0q4h6bm01qf7d7hzpx6j7r8sbij5g-koi-0.6 \
  /nix/store/2wnny6pwk40hcykihna2a9nmz86djv3w-kwin-6.8.3-devtools \
  /nix/store/zksjixihvvx9amvcdch5y1gk6llwdyf2-bluedevil-6.8.3-debug \
  /nix/store/lmjg7l4agp0jkhhhz260irk4kn2nm1yl-plasma-login-manager-6.8.3-debug \
  /nix/store/85kbjwqh8i0m308l1vc8ahd4dxs1kwbm-frameworkintegration-6.32.0-debug \
  /nix/store/2d98gacd67f9i9jg7zkcajiz5cwgkspp-frameworkintegration-6.32.0 \
  /nix/store/fvd2cwckjnlc8pxkln2xgw84pq48s9si-print-manager-6.8.3-devtools \
  /nix/store/mjrw0vh7s3nn6l82xpd4lkpnb7a3zvgl-switchboard-plug-about-8.2.3 \
  /nix/store/f8jk43lh78x2f7bf2hi2di8z15xskfi1-xdg-desktop-portal-kde-6.8.3 \
  /nix/store/lasxw06nc2lp6qjyk50mkhbp2xwisq2r-kde-rounded-corners-0.11.0 \
  /nix/store/v0nhzzrpz1l6kgqkrlgjph7pl3a3dryp-klassy-6.7.3 \
  /nix/store/xxb1w9d2a7xqaxa2bgq4nk48kmmqp07p-breeze-6.8.3-dev \
  /nix/store/qcl3lii6b08qq331scp2qrb2pzwi1p45-plasma-integration-6.8.3-debug \
  /nix/store/b467y3cg0s7ibsb5f5p0n28lqa89a1jm-dolphin-26.08.3-dev \
  /nix/store/6j591vgciypd2fgzzk92rpwnfmg9hgrd-plasma-login-manager-6.8.3-dev \
  /nix/store/6ykrnb2mpslnr9v3mb5acqw513fynchz-plasma-setup-6.8.3-dev \
  /nix/store/cakd0237kf49bpyc18bisw8m2qvlwlja-plasma-workspace-6.8.3-dev \
  /nix/store/swvl9lc06ph6pqy1kp3f5nizd6f2a2gc-oxygen-6.8.3 \
  /nix/store/abv64gqcwmvg0pg804czdgy6c7pjswnc-nordic-2.2.0-unstable-2025-05-05 \
  /nix/store/9rmpi6gf9xhq91484nyrmx8n5cjbbxw2-sierra-breeze-enhanced-2.1.1 \
  /nix/store/r1rxn1svwvqan228kviq5n76h3wmybzc-plasma-pa-6.8.3 \
  /nix/store/laz7jp505gvv7lq70nl3cnjg6jg1cvzq-plasma-workspace-6.8.3-debug \
  /nix/store/n09cfvpqmcw1bp7adakb1hgvzy8gg67k-utterly-nord-plasma-3.3 \
  /nix/store/2j1vkry76vl60wb72cwm1vxgmks73ghc-plasma-login-manager-6.8.3 \
  /nix/store/wbrla37cl70carr0pqadh10lq558v375-dolphin-plugins-26.08.3 \
  /nix/store/kbwpx7frjm5vvvizacqgay05d375ik9g-oxygen-6.8.3-dev \
  /nix/store/db42xy3a3zfigqa5a30611k19m3smyav-gnome-shell-extension-easyeffects-preset-selector-31 \
  /nix/store/xlxsgbvg9n11p4lglyzrjh14yzkzdjqp-elementary-onboarding-8.1.0 \
  /nix/store/5cfci6m1wq5rljbw4rb1q93snjy6id60-plasma-panel-spacer-extended-1.16.1 \
  /nix/store/4xh867nphrnm55kk287rjh8bmjc70qpq-powerdevil-6.8.3 \
  /nix/store/zfgqd7rcq7nz3b2q4izv0cjl08bhxgsb-plasma-integration-6.8.3-qt5 \
  /nix/store/a0i49mva38hy46v8m7aklwwy7k57zdfb-breeze-6.8.3 \
  /nix/store/ncfac8lv06ax70krwwzn8yps8gk6ww85-dolphin-plugins-26.08.3-devtools \
  /nix/store/d98d1k9xfi6dr88wcqna8xzzjvp3msp1-plasma-setup-6.8.3-devtools \
  /nix/store/041zhpagmbvbw96xpsw2ava31a5iqmwh-plasma-desktop-6.8.3-debug \
  /nix/store/abik8xl0622sdlgnd20z5786rn4xq265-breeze-gtk-6.8.3-debug \
  /nix/store/i9wamcvxf2fsxdjh3m7y9df3bs6qhmxj-frameworkintegration-6.32.0-devtools \
  /nix/store/c3wjn8b6p6lnkdb134wads1r8z0893gc-plasma-pa-6.8.3-devtools \
  /nix/store/z6fakffhrypm2xw9lmb13s2zli6sq0hs-krohnkite-0.9.11.0 \
  /nix/store/w5sv8x17q0n86shjrn37m9xvxmlpikbx-switchboard-with-plugs-8.0.3 \
  /nix/store/hxry1mzv1sgypp71s2qzcv0yynfrm5z5-oxygen-6.8.3-debug \
  /nix/store/irxh456zydr9q5bdap1c972s8k3hgf5c-plasma-setup-6.8.3 \
  /nix/store/5qs2l151jxy96vy1iij6r9balgm69qcb-kwin-6.8.3 \
  /nix/store/gjsy1r46sd2121106yixqgwrvh6g4xs7-breeze-gtk-6.8.3-devtools \
  /nix/store/al910bcabzlg4jwgy7p4rgf1jsdn6m0a-simple-scan-50.0 \
  /nix/store/a5wrjwsxdhyny9m2knkwl260aafhv48m-xdg-desktop-portal-kde-6.8.3-dev \
  /nix/store/zns0pyck8q8lmkckx4j6n82kzqymr7zp-frameworkintegration-6.32.0-dev \
  /nix/store/vqlx0yn7s1bd3i10dyckkpjgqviin1jz-plasma-desktop-6.8.3 \
  /nix/store/38zlg8p85hiqbn0jxanycwb0l7bv3bv1-plasma-workspace-6.8.3-devtools \
  /nix/store/drnd0hwg8fv5xnk4pf4d1v28lw7ixg44-wingpanel-applications-menu-8.0.4 \
  /nix/store/0r3f0s6pl96jp6j223nh4vnnfi7qafjx-kdenetwork-filesharing-26.08.3-devtools \
  /nix/store/m0k0syamxag8ixjpzvbsdzbnisncgw7q-switchboard-plug-security-privacy-8.0.2 \
  /nix/store/azgbj6n26yja4cw8i0b2kxhz2di0mzqn-plasma-welcome-6.8.3 \
  /nix/store/ngg6qqb2qd466ywhllaqmhaxbkv0w7rs-breeze-6.8.3-qt5 \
  /nix/store/9hkccdx8z4a28f8521708rhbi1n116ka-kdeplasma-addons-6.8.3-dev \
  /nix/store/cnv3xyccgn0j95cnwjh11mw54xx1pg1j-plasma-browser-integration-6.8.3-debug \
  /nix/store/451hvwwhax9kwmyd84cn1bjcccs6wj40-packagekit-1.4.1 \
  /nix/store/iz6w4vr1m8yjz9gqjy44fm3j4adn6vy2-print-manager-6.8.3-dev \
  /nix/store/6rcvlb1dkmjyhk04b5r6sh6rcln71fkb-packagekit-1.4.1-dev \
  /nix/store/8b6qlpc3g39xvsgdzcqygp1w1cdc9jg8-haruna-1.9.0 \
  /nix/store/csa2w6fjb0l8pb8gvfksyq7g6svmw2zm-dolphin-plugins-26.08.3-debug \
  /nix/store/vdbk703lh15qd1b1mh9sl92q8gwshdal-plasma-mobile-6.8.3-debug \
  /nix/store/yzvcg8f33ajir659yq29f6pas6fl3z7k-plasma-welcome-6.8.3-dev \
  /nix/store/kjfwx1vj81hcdxs2a12z1qqr6c02n0gv-plasma-workspace-6.8.3 \
  /nix/store/z3l4zqbgmx7slvadcr1ajsf45v8pangk-xdg-desktop-portal-kde-6.8.3-devtools \
  /nix/store/wp5h2dw7zcb47ik6ymf25zrdrz9wzazk-wingpanel-indicator-power-8.0.2 \
  /nix/store/67141xjmls1843cgi83a9mp1alidg587-kwin-6.8.3-dev \
  /nix/store/h764isxm4vpzscsvy52in9p3wlripsid-plasma-integration-6.8.3-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vv5x81qdnsh4mx293k33q05ap7bpiyny-krohnkite-0.9.11.0 \
  /nix/store/i1qacypmskhqckjs6sidhkganchq4nql-plasma-setup-6.8.3-debug \
  /nix/store/nsilbhl2xx6jc40xjgfrviq6z3br0s10-plasma-login-manager-6.8.3-debug \
  /nix/store/7fzk1vklnlszcgxqd4897h0frd9jdnzl-plasma-bigscreen-6.8.3 \
  /nix/store/9q67hwhsk91zlllbxwnh6wm9fqj384n4-breeze-gtk-6.8.3 \
  /nix/store/84yr93mcmxgzql1jdcvhfsb41z9ss6mq-print-manager-6.8.3-dev \
  /nix/store/g6ykivgs8z6vrzjv2qa9f2sawm58qym6-kdenetwork-filesharing-26.08.3 \
  /nix/store/qn0jvvbv05yknx1ymkjnwmpc56kabsz3-plasma-setup-6.8.3-devtools \
  /nix/store/848xi62b8qsfdakbk939rq3j824vxk60-plasma-welcome-6.8.3-debug \
  /nix/store/bkf649jawrkslhszrp21c8kr1lvvada9-print-manager-6.8.3-debug \
  /nix/store/bc3img92xb9ylbfx0v3mw5hwqgn8flhq-frameworkintegration-6.32.0-devtools \
  /nix/store/1gmzgzfmza6540q01ip86hs9a4i8rgia-plasma-welcome-6.8.3-dev \
  /nix/store/47idnbr3hqz5v2hgzsnly8ax3k4gz29j-plasma-pa-6.8.3-devtools \
  /nix/store/q0hx1ihsgfvhzrhlqmd6a3l87h8vv2xb-haruna-1.9.0 \
  /nix/store/321rpn7iw1p70342m7lddgwml7yz50mz-plasma-integration-6.8.3-dev \
  /nix/store/qcbiz003rbv6ckkdgzqhfd1fl8369crw-kinfocenter-6.8.3-devtools \
  /nix/store/vbj229lg9imvpjyvj271w7x3mgimbwcw-dolphin-plugins-26.08.3-dev \
  /nix/store/kd27m9a9z0qj3chnnb9p35f8pn0cz8g0-plasma-login-manager-6.8.3 \
  /nix/store/7vyjq2aa61nks1ycdchaln49ss9114b9-plasma-workspace-6.8.3-dev \
  /nix/store/8sc4qmmywrahkjnyffxq4sgayghz1551-plasma-mobile-6.8.3-dev \
  /nix/store/zds808slsi9h865lrdic14iaqy5pb442-oxygen-6.8.3-qt5 \
  /nix/store/pz1i7z08k0ig9raqcf2vxkzrp69hpqfm-plasma-bigscreen-6.8.3-dev \
  /nix/store/d3n2ajxli03ri26ycb3c41wwpp0r9rav-packagekit-1.4.1-devdoc \
  /nix/store/51wcn24lw23ik68027r5m989mzw9c3r0-kdenetwork-filesharing-26.08.3-debug \
  /nix/store/i36kzxs0il6yz416ks4ijl44csbn7xfh-wingpanel-with-indicators-8.0.4 \
  /nix/store/izz5wfxqn524j3ixw85pkxd35zqv5rj0-wingpanel-quick-settings-1.4.0 \
  /nix/store/h3iq6qzz93r4czwg0l64h2hl74wfd2lz-bluedevil-6.8.3-dev \
  /nix/store/kr9xlk4ja0fp8arw66d1ksg48i8rav8x-kzones-0.9.2 \
  /nix/store/q2vr8glc3db82dg3g777r2pccqpfswpa-kinfocenter-6.8.3-dev \
  /nix/store/q4qdawcixbn8d8hf2jas8sa3z9sf59b8-karousel-0.17 \
  /nix/store/m6jgfykc9gi90qfbzi4amdi5dqn63h74-kwin-6.8.3 \
  /nix/store/wp97bjilh9zdmlajfa7m556cyjnds87p-plasma-browser-integration-6.8.3-devtools \
  /nix/store/wqxlxc44n6yfwdlvc5f0a0f6wabyjsgz-plasma-workspace-6.8.3-sessions \
  /nix/store/ggmhn678xb5zr6gzggy7dkf52q54y38h-oxygen-6.8.3 \
  /nix/store/rcnscfi1qh7bnw6x9b9mpqi9ylcc6isj-breeze-6.8.3-debug \
  /nix/store/wsqm5031gy7vm278jdbn3hvsw8brf13b-plasma-welcome-6.8.3 \
  /nix/store/558qxnvb8pqgx0jya8zddkal4anvwzqz-breeze-gtk-6.8.3-devtools \
  /nix/store/h7chyfq060xld78c0b7pbk6pxqiyslva-elementary-onboarding-8.1.0 \
  /nix/store/4bzz5h45imxk9g2zm9k7ls8lkr2wqfj2-elementary-settings-daemon-8.5.0 \
  /nix/store/liz21jkxqk8vaz1gs826i1nwf66vrgq2-plasma-browser-integration-6.8.3-dev \
  /nix/store/af2l6vfb5a45gxpc9f37yk0ri37n4sfp-plasma-pa-6.8.3-dev \
  /nix/store/fpzslhnhihv170m0i8f717lz4nia1z86-frameworkintegration-6.32.0-debug \
  /nix/store/gdxb34dzax6v8a6akkhas8959gj295ad-wingpanel-indicator-power-8.0.2 \
  /nix/store/rkrzbm7s2x4wm34xrpzj6anl6fi41n7l-bluedevil-6.8.3-devtools \
  /nix/store/dasf1i1y9am9rm12q93bv7mzqlrjxwca-switchboard-plug-power-8.1.0 \
  /nix/store/d4xl4xn136x4pf3219b1178j0swx7ms9-xdg-desktop-portal-kde-6.8.3-debug \
  /nix/store/c7a175wpbfj2ml75lvq1zgh7y51ndmwv-plasma-pa-6.8.3-debug \
  /nix/store/w6djvyziq7z1gkygfkxdc7pnwklw5jd0-plasma-browser-integration-6.8.3-debug \
  /nix/store/pz345z2qjsnjqgcp1d8r6jbjq1cl0hgx-easyeffects-8.3.2-debug \
  /nix/store/bix6pyd9dzawhmqpkfywyq5ibxzwhwx1-switchboard-with-plugs-8.0.3 \
  /nix/store/7bli5v43ay5qgv79bp92x0klb82ndzwd-plasma-bigscreen-6.8.3-devtools \
  /nix/store/chzzvzfrqxas060xpi8npyrz8imr4s2i-oxygen-6.8.3-debug \
  /nix/store/z1skrjy79kqp23kim0mqk1mw0gbmfdag-oxygen-6.8.3-dev \
  /nix/store/hvi3cxdv1i4ljmbbnwg6zxrngkms01vv-kwin-6.8.3-devtools \
  /nix/store/h2fgi0ykwiz522skzmm1qgw2xs6wg3xg-kdeplasma-addons-6.8.3-devtools \
  /nix/store/yann9nj8bflf887zaq2915qips1k9kf6-kinfocenter-6.8.3-debug \
  /nix/store/nansk055jffw9za00k0hygm3w9zw7sxi-powerdevil-6.8.3-devtools \
  /nix/store/92wl7c6j4c4wp8jkhwp0k40wg3r6nib6-plasma-desktop-6.8.3-dev \
  /nix/store/gfa3mwnxqhajpm3hnrggip91lgrgcs3a-kdeplasma-addons-6.8.3 \
  /nix/store/nr596p9whv7pb848zfa65m7afz5lsbpb-packagekit-1.4.1-dev \
  /nix/store/6glcmgp38ggsj8av7ggjwpd5sgwarx25-nordic-2.2.0-unstable-2025-05-05 \
  /nix/store/jinbvmsg4xd9b59h8j3wr5dznjfgg7cf-utterly-nord-plasma-3.3 \
  /nix/store/yyf3341kp5ssnf1zwa6yc77px69wfmmb-koi-0.6 \
  /nix/store/f56f816j9as3brvih57prlwnfh60dq7k-plasma-integration-6.8.3-qt5 \
  /nix/store/m5drkmjpc42zd0bzvjh95ql887hq5b97-plasma-welcome-6.8.3-devtools \
  /nix/store/06ssbs28ywnf19s1fpwcb6gl7lx3phbw-wingpanel-applications-menu-8.0.4 \
  /nix/store/np3147srf25dnyf3amababkwqd036mz4-kdenetwork-filesharing-26.08.3-devtools \
  /nix/store/087ka3pijbpzaj0n8px3lc5c1ykcn3x5-kwin-6.8.3-dev \
  /nix/store/kckqk6frkrlh8pl95p2rmbmvni4widgl-powerdevil-6.8.3-debug \
  /nix/store/pcvjl9rsggncas0lwvn8cknqykm3092r-dolphin-plugins-26.08.3 \
  /nix/store/mp2xkghkq7qbmj288a3d6630xiaiibyh-kwin-effect-geometry-change-1.5 \
  /nix/store/2yjj1ykghd7dnq962rvzqpakv52gmx83-plasma-desktop-6.8.3 \
  /nix/store/n9hpcnjyy1133v5gax26wnrlcb0xvp1m-dolphin-26.08.3-dev \
  /nix/store/l2fc8clf4s4a1bxy808x55cjk2bpcc77-plasma-bigscreen-6.8.3-debug \
  /nix/store/la4gyhpxcl6n2jibkxqna7bxw9w5iyir-plasma-workspace-6.8.3-devtools \
  /nix/store/fz40cz9gv6a4g9014m013l20i1wdp2ih-plasma-browser-integration-6.8.3 \
  /nix/store/rjydql6lb5fy922mmrq7sa3gyr0rxskg-kara-1.1.0 \
  /nix/store/5n91clnknmd2l6ql1lzg5i2w7m5d9h94-easyeffects-8.3.2 \
  /nix/store/56g2z123awg6azgldbs8lbic30x7j3a9-powerdevil-6.8.3 \
  /nix/store/j139nnls8965kxk1z4psqmpcf8b88dcq-bluedevil-6.8.3 \
  /nix/store/70dfprmp6wdrkn5cqli9hs8fxgqa8xzk-xdg-desktop-portal-kde-6.8.3-devtools \
  /nix/store/k17cyfd4m6d9fjd9c0mnnk4lmwndikhh-plasma-login-manager-6.8.3-devtools \
  /nix/store/rfhxw0d3hbdib1dsvvb13i71bilzh4da-xdg-desktop-portal-kde-6.8.3-dev \
  /nix/store/s8cx0cm641ny4dysc972vhsc4pmgvcn0-switchboard-plug-about-8.2.3 \
  /nix/store/1mn06wnd58vgw3rz4jhhgcaz1xlp6704-switchboard-plug-security-privacy-8.0.2 \
  /nix/store/ln6y7s6rkfmnailjnafnzj7bmir9h5m5-gnome-packagekit-43.0 \
  /nix/store/n5jh8swkgfcazp1waqsdmr2dfjvaqq3l-kinfocenter-6.8.3 \
  /nix/store/0015w2jzz9rp33117vgwrl0wsss2j075-plasma-workspace-6.8.3 \
  /nix/store/l4cdj9gwzjzkfvrrawy41wvxfsb129ly-plasma-desktop-6.8.3-debug \
  /nix/store/3qgbxai5rmmlsal8gk6rnm29r28yh8h8-dolphin-26.08.3 \
  /nix/store/q29xf9haa0f24z50h9p54hx1vjnkinrm-print-manager-6.8.3 \
  /nix/store/rx6dbfgvs5db8qr7l7jq9aqhi7qviqrz-kdeplasma-addons-6.8.3-dev \
  /nix/store/yyj7ik9lm27pli38iic0n0p71pb9nh4q-dolphin-26.08.3-devtools \
  /nix/store/kb0gqngrv2vgdrmapr475l7akmw7h4f7-system-config-printer-1.5.18 \
  /nix/store/5x8b736fpyf0y34c7bpi8h5g2v7bdvfq-switchboard-plug-keyboard-8.1.1 \
  /nix/store/50z44rlwbnq7c32lmf63p1x0fwvczrri-breeze-gtk-6.8.3-dev \
  /nix/store/x01d67zwazl20x810sp5xk12h167lj9x-plasma-pa-6.8.3 \
  /nix/store/skms8f7i3zv006kq740akq7pbq7h1dmh-simple-scan-50.0 \
  /nix/store/qp50zzsll411k62rcspqlkpbiczghxyd-xdg-desktop-portal-kde-6.8.3 \
  /nix/store/f18m93ppwjf6s1xzi6sa29aa6i17glj7-packagekit-1.4.1 \
  /nix/store/1fpzw4ysyzhbzizz9ddfcac2p22ibawg-plasma-login-manager-6.8.3-dev \
  /nix/store/fnyhkm306g9x9rd6l7gbkcnyd1jkic9k-plasma-setup-6.8.3-dev \
  /nix/store/58vvd1yr7myhnhn0g1hwswnnkmnpadph-breeze-gtk-6.8.3-debug \
  /nix/store/hyyq7d6mgyl0glcjhb8j8hylp5swdcha-dolphin-plugins-26.08.3-devtools \
  /nix/store/m6r47lzn41dvyh5m2rkda8yimvqpaggi-dolphin-plugins-26.08.3-debug \
  /nix/store/mqzp7rjn9z3nhknpyk2ibsyff3lbpy1z-nordic-2.2.0-unstable-2025-05-05-sddm \
  /nix/store/nkmyv4gjw09rwpfj4dqzaky0a697jvri-dolphin-26.08.3-debug \
  /nix/store/96yghip0fk7b6mfb4dwnln3f2r3d1klw-breeze-6.8.3-qt5 \
  /nix/store/rdsrzbnm560v2anw55wah3k2pnvcvp1l-bluedevil-6.8.3-debug \
  /nix/store/rdqiqc7a5qpddkm65dhbc7v5h55wswy5-kdenetwork-filesharing-26.08.3-dev \
  /nix/store/xfsikql9ka9nhmci0zr0hkcfhzprmjbf-plasma-setup-6.8.3 \
  /nix/store/wzjs125xz2qdip9d67j560x574m0jx6l-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/vf7jcapczrr2njx4b799jim3svblikf5-dynamic-workspaces-3.2 \
  /nix/store/4rlniy9l18pdmaqdissvd445fbdqba96-plasma-panel-colorizer-8.0.0 \
  /nix/store/prdkvbmd93fi401p4gh2jc332m9gk423-plasma-integration-6.8.3-debug \
  /nix/store/gz6w74ifwi5hf3yi1sg6ag1rwk3xfvfs-plasma-workspace-6.8.3-debug \
  /nix/store/20mg55k8kwbqfh6gpr1by475gzrvbrzr-frameworkintegration-6.32.0-dev \
  /nix/store/6n5sqprkgkji1jf1k2i438j5yaqmbxsx-print-manager-6.8.3-devtools \
  /nix/store/wi2dg17xnf9z9xgll7miyrsxiifmrd7g-sierra-breeze-enhanced-2.1.1 \
  /nix/store/3ih81km6pfdmcz7zf3w2vz8jf7nbzx96-plasma-mobile-6.8.3-devtools \
  /nix/store/7xiz7qjyikf31dbi9jsnmph3w9a2510z-kwin-6.8.3-debug \
  /nix/store/755in35y97nn5cs1nk5qg3m78pjjanmp-packagekit-qt-1.1.4 \
  /nix/store/ldsfr280qikdpz5bq7r7x6h5b4q9w2am-plasma-desktop-6.8.3-devtools \
  /nix/store/d1vlhb0rpwlqjw4lims6waxhyi877m0l-breeze-6.8.3-dev \
  /nix/store/dvkms4qkp6hdls8x7m34n9wbh79kc2jl-frameworkintegration-6.32.0 \
  /nix/store/j41px9qn4x6c0i5pfzybpjba8zn1yhdm-switchboard-plug-pantheon-shell-8.3.0 \
  /nix/store/wn34wndkzmdrkgramix82ffs135q2kh7-plasma-panel-spacer-extended-1.16.1 \
  /nix/store/jgll04brllicim8kq6dnz3dmgmg78cfp-powerdevil-6.8.3-dev \
  /nix/store/crp6q3gn7xzbw3lcgpw02g9zr8s4a4r0-plasma-integration-6.8.3 \
  /nix/store/3mbs7l5mcwkraciwkp8v2r23kclm4vrs-gnome-shell-extension-easyeffects-preset-selector-31 \
  /nix/store/zhdr68b5blqw52y1b0yjaghry7kh9gbc-kdeplasma-addons-6.8.3-debug \
  /nix/store/ih7l2jrgrz54kpzgxmbfmjbx0mjagphr-klassy-6.7.3 \
  /nix/store/7mvfdnvfjcmfixsx99cwz7ql1r3b2j54-plasma-mobile-6.8.3-debug \
  /nix/store/2r7q5mhfdy8b5cpb2gvxvy62gf3gb8c3-plasma-mobile-6.8.3 \
  /nix/store/z6w8mwhpqc6d35s014wlw6gyiag1bblf-kde-rounded-corners-0.11.0 \
  /nix/store/g3ksm1l7d4smf8mhaq5fyv6l1fxdx9dr-gnome-software-51.0 \
  /nix/store/vvvadrx6d3rcn367j8v33xvy4i4w64ly-breeze-6.8.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- kdePackages.itinerary

  :white_check_mark: 60 packages built:

- gnome-packagekit
- gnome-software
- easyeffects
- gnomeExtensions.easyeffects-preset-selector
- kde-rounded-corners
- haruna
- kdePackages.breeze
- kdePackages.breeze-gtk
- kdePackages.dolphin
- kdePackages.dolphin-plugins
- kdePackages.dynamic-workspaces
- kdePackages.frameworkintegration
- kdePackages.karousel
- kdePackages.kdenetwork-filesharing
- kdePackages.bluedevil
- kdePackages.kinfocenter
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kzones
- kdePackages.oxygen
- kdePackages.packagekit-qt (qt6Packages.packagekit-qt)
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kara
- kdePackages.plasma-integration
- kdePackages.plasma-login-manager
- kdePackages.plasma-desktop
- kdePackages.plasma-pa
- kdePackages.kdeplasma-addons
- kdePackages.plasma-welcome
- kdePackages.plasma-workspace
- kdePackages.powerdevil
- kdePackages.print-manager
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.xdg-desktop-portal-kde
- klassy
- kwin-script-geometry-change
- nordic
- packagekit
- kdePackages.plasma-setup
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- kdePackages.plasma-mobile
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- plasma-panel-spacer-extended
- simple-scan
- pantheon.wingpanel-applications-menu
- system-config-printer
- plasma-panel-colorizer
- utterly-nord-plasma

---
### `aarch64-linux`

  :x: 1 package failed to build:

- kdePackages.itinerary

  :white_check_mark: 60 packages built:

- gnome-packagekit
- gnome-software
- easyeffects
- gnomeExtensions.easyeffects-preset-selector
- kde-rounded-corners
- kara
- kdePackages.breeze
- kdePackages.breeze-gtk
- kdePackages.dolphin
- kdePackages.bluedevil
- kdePackages.dynamic-workspaces
- kdePackages.frameworkintegration
- kdePackages.dolphin-plugins
- kdePackages.karousel
- kdePackages.kdenetwork-filesharing
- kdePackages.kinfocenter
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kzones
- kdePackages.oxygen
- kdePackages.packagekit-qt (qt6Packages.packagekit-qt)
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kdePackages.plasma-desktop
- kdePackages.plasma-integration
- kdePackages.kdeplasma-addons
- kdePackages.plasma-login-manager
- kdePackages.plasma-pa
- kdePackages.plasma-mobile
- kdePackages.plasma-welcome
- kdePackages.plasma-workspace
- kdePackages.powerdevil
- kdePackages.print-manager
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.xdg-desktop-portal-kde
- klassy
- kwin-script-geometry-change
- nordic
- packagekit
- kdePackages.plasma-setup
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- haruna
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-power
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- simple-scan
- plasma-panel-spacer-extended
- utterly-nord-plasma
- plasma-panel-colorizer
- system-config-printer
