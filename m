From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libblockdev: 3.3.0 -> 3.4.0
Date: Mon, 10 Nov 2025 06:01:53 +0000
Message-ID: <460237.c3509554883@nixpkgs.nixlore.dev>
In-Reply-To: <460237@nixpkgs.nixlore.dev>
References: <460237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460237#issuecomment-3509554883
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460237`
Commit: [`31c696f596d46b422a00d08883c1aeabaae966ac`](https://github.com/NixOS/nixpkgs/commit/31c696f596d46b422a00d08883c1aeabaae966ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31c696f596d46b422a00d08883c1aeabaae966ac..pull/460237/head))
Merge: [`5172851417699d80a6543dd1d88e6891b30d45dd`](https://github.com/NixOS/nixpkgs/commit/5172851417699d80a6543dd1d88e6891b30d45dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19219481372

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460237-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gp4ffbb9p31ky8jxdbalh5rw07m32qpa-coreaction-5.0.0 \
  /nix/store/p7lmxzx75sp4ji71030q4vmwdrvn0nhg-corearchiver-5.0.0 \
  /nix/store/am36m0wns1pqdszx57dbazmjn67jxhbx-corefm-5.0.0 \
  /nix/store/zj1px82vpzqgd7ldalyhn582kb9xvi8d-coregarage-5.0.0 \
  /nix/store/yfrv9rgzmqaja5g495c6hggnb1nxgw7f-corehunt-5.0.0 \
  /nix/store/ij3g7m1k03zph28hcqcpn31rr9468k6x-coreimage-5.0.0 \
  /nix/store/xx4imfl68w5d5mmiy1d02kd61rgkalm8-coreinfo-5.0.0 \
  /nix/store/1r5rx6w32kqljyin7jga1m2m7463y1mx-corekeyboard-5.0.0 \
  /nix/store/7mqsy9mr7avvlxp496rlk86smd13y4dd-corepad-5.0.0 \
  /nix/store/7d7pgcw2w7ngqr84i8c7v77wf8vlsrvy-corepaint-5.0.0 \
  /nix/store/12s7s6j10asd36y31kjz79xj5vsgr4ah-corepdf-5.0.0 \
  /nix/store/z7wk9spk1hwl6g93lqr6b31vd84k0lbk-corepins-5.0.0 \
  /nix/store/kb9rzcfa3vd9yy3f7ijq24c73dwgypx2-corerenamer-5.0.0 \
  /nix/store/lcxr25dvpv14jsk4di64d1rk4va2l62i-coreshot-5.0.0 \
  /nix/store/pcrvfhp3sdcs4v2wxf8i14icknbznfma-corestats-5.0.0 \
  /nix/store/mdlapv88cnzgwciakf3k0w6pn6a725rn-coreterminal-5.0.0 \
  /nix/store/4m0xzx967w2bxxmr4mnks93073v07cxh-coretime-5.0.1 \
  /nix/store/hspvdpjbn39b4mv4gjnkhxn7m62np9kc-coretoppings-5.0.0 \
  /nix/store/vqvszx54gc7q83nh5cm6frsmqad315gk-coreuniverse-5.0.0 \
  /nix/store/qhkslrw3p6isi6gcrjqda2f85qpg5dq4-libcsys-5.0.0 \
  /nix/store/x24bg3x28xl10kvdjajh63p5hsfwjzcx-adapta-gtk-theme-3.95.0.11 \
  /nix/store/8j2kyhb5nj189jfz8kkzishc6hxs5vl4-almanah-0.12.4 \
  /nix/store/py0d1nqdmlqrkc34zikwg7akqbdjpdwq-astal-mpris-0-unstable-2025-11-03 \
  /nix/store/v9wfa4s1xrlvvb2hckr9kpnlday0cky5-ayatana-indicator-datetime-25.4.0 \
  /nix/store/50f731mynbpc38384m14xr3i3y5zjc6f-blivet-gui-2.6.0 \
  /nix/store/qx7ah8xf3c4nayhkar0hga27fifpz9ns-blivet-gui-2.6.0-dist \
  /nix/store/24crnng0h4fia3fhv22w5n12fl6zvq73-bubblemail-1.9 \
  /nix/store/dy49zrk835v9f67j22xq910mf32f4w4q-bubblemail-1.9-dist \
  /nix/store/fxsnhfq64lckw10ff8lwjymb45mjl4cr-budgie-control-center-1.4.0 \
  /nix/store/7c13b8kmjkikfawjcp9zhwm7kpamphdk-budgie-control-center-1.4.0-debug \
  /nix/store/qy6kr8c1qgxapz7ry6rrhf0ylnfa5hij-cantata-3.3.1 \
  /nix/store/ylr7awf08vpbrpxryfvp2gaz5b2966bv-cheese-44.1 \
  /nix/store/wq076wkakpc2yyqd04w5y8bglqc5d12c-cheese-44.1-devdoc \
  /nix/store/llpbwrq7ly5rvinh9z56f8hgs9g21721-cheese-44.1-man \
  /nix/store/rz9bq3b1q6jgl3b1kpbbhswk8s8sp4yk-cinnamon-gsettings-overrides \
  /nix/store/07h4i8nyyhylbbp2k7pjixjvm4z2c68l-cinnamon-screensaver-6.4.1 \
  /nix/store/g5gfsi7yvjxnzqzlh4n4qzh75w53ymjc-cinnamon-6.4.13 \
  /nix/store/h3xpyn606qqb7kii4475d715y9y2cm93-clementine-1.4.1-58-gbae968a2f \
  /nix/store/462xdf7jdd1ckw8l368d3a6sr8zlicl7-endeavour-43.0 \
  /nix/store/0qpbaqanc4kskri776cjnkndcbs9x3s3-enlightenment-0.27.1 \
  /nix/store/6azwqqj0ziqzdl6nhd10gm92zdl624ix-eos-installer-5.1.0 \
  /nix/store/7pmb1j0gb9qrfjyrmwsmsxlzwjcxk82k-evolution-data-server-3.56.2 \
  /nix/store/1nn0lkv12128q7k2wnmww724n5y1iw63-evolution-data-server-3.56.2-dev \
  /nix/store/b3s9aac2q424hphm83sk6kwdlav9nkyv-evolution-data-server-3.56.2 \
  /nix/store/9s1rw4sj4ny9ah28sx9pqchmp2wk636k-evolution-data-server-3.56.2-dev \
  /nix/store/9zqyl931ygzp6k2yn5iq7mrvp5sdixhy-evolution-ews-3.56.2 \
  /nix/store/hn1xl04bkd234fg06jvlmycpklr967s7-evolution-3.56.2 \
  /nix/store/rww9k9lnvhz3x37rh42vihmsll3cyr6q-evolution-with-plugins \
  /nix/store/qv2bmxvxwlqpf1cac0g4li4s2dll2av5-exaile-4.2.0 \
  /nix/store/4vl1bb1dpl56wm4vn2ww0hyqwja0hhaa-folks-0.15.9 \
  /nix/store/kdfmkw73f0q3460rk0al5nak8qw6pzzr-folks-0.15.9-dev \
  /nix/store/65ymw5ychy0fs2lhia7zhvx948y5sg48-folks-0.15.9-devdoc \
  /nix/store/jzmcfna0hn16k2gghknn13dl73zbbia5-geary-46.0 \
  /nix/store/8hlv0yb51ng2jy9bjj33nlr1fi0cxjyq-gitg-44 \
  /nix/store/1dkn7cbrmqki52gpzrxlx401ds6wi25d-gnome-applets-3.56.0 \
  /nix/store/nwjp4j599ml511n23r1vh7rm7k6yir61-gnome-browser-connector-42.1 \
  /nix/store/m92cahkdyq0q82z9agv42mxyp3hsxf03-gnome-calendar-48.1 \
  /nix/store/8bcd3jjxyqhwk2ykpagi8774npf1391n-gnome-contacts-48.0 \
  /nix/store/yl3xrcfl0hmj8qsybrb8dyj573pywv0n-gnome-control-center-48.4 \
  /nix/store/f75fsjx5yh6dskrk8z7mr13ahv0x2q0j-gnome-control-center-48.4-debug \
  /nix/store/yaf8k83a4gyxmrz53c4c2mnm8v22khfw-gnome-disk-utility-46.1 \
  /nix/store/k8a76418fd2kaa6p1ilni41fndyzc47v-gnome-flashback-3.56.0 \
  /nix/store/cp01v616zx4w26gg432yfslyznbd2kpy-gnome-multi-writer-3.35.90 \
  /nix/store/yfs5zpxvvd5xn4vl0i9rgrdx8vdz3jmx-gnome-music-48.1 \
  /nix/store/6q1sw34xqv8hk2j29vyz216mbpjdyrn1-gnome-notes-40.1 \
  /nix/store/wl6ibf198h5ym25c256j7klm2bwi74da-gnome-online-accounts-gtk-3.50.7 \
  /nix/store/1jlk6xmqgy4h0x5xw3wsdjfcg22y7q4j-gnome-online-accounts-3.54.5 \
  /nix/store/4pg6isz8r8win8gzc14720qv43dhj5lp-gnome-online-accounts-3.54.5-debug \
  /nix/store/ks2ifnavqjf4pdql5mjkzndi6mm7v479-gnome-online-accounts-3.54.5-dev \
  /nix/store/pxxz6vq6hpzisknccmbgn7b3lvyprd2z-gnome-online-accounts-3.54.5-devdoc \
  /nix/store/4c4hwn8hk9nmnrdxw7ck9jwl1r05a4dg-gnome-online-accounts-3.54.5-man \
  /nix/store/f663lsbl46a2hjs9w3cyi9qsawyq1xif-gnome-panel-with-modules-3.56.0 \
  /nix/store/jmvw8n6mgd9mn3xnq5y8r006951c38ji-gnome-panel-3.56.0 \
  /nix/store/nf6daa0gvkw4mvdqg5h679k9qcnsk99f-gnome-panel-3.56.0-dev \
  /nix/store/jrf2vwf2kc0vh1xrcb6nfxv3z1dlcffa-gnome-panel-3.56.0-man \
  /nix/store/vy2zqrj49miy0zgyhh3j7inp6vk3s7n1-gnome-photos-44.0 \
  /nix/store/gb2kfx1kyn3wmqiq70c3ay9vcjmwvgjw-gnome-photos-44.0-installedTests \
  /nix/store/9psbpzg3xpn1czd3ma2lf9fraf63jn5l-gnome-session-48.0 \
  /nix/store/w2sw3xdz1nsmlmia6l7j0bsngkcz15b0-gnome-session-48.0-debug \
  /nix/store/rshqgpi5147ljaxiadgywnk3xl80dszy-gnome-session-48.0-sessions \
  /nix/store/6jqcfi81bbrlpmxa27jjp6gdz4mkijvv-gnome-shell-48.4 \
  /nix/store/kb2fsix3x9b653px97bkiyl4lsc9y8pd-gnome-shell-48.4-debug \
  /nix/store/lx2m04d27kj2f41dv8f4ykpv6rjfc8ry-gnome-shell-48.4-devdoc \
  /nix/store/mprpfidk5b8x25wljhzkhj8jwx9yhawz-gnome-tweaks-46.1 \
  /nix/store/fchlhsdp3fdhz91y5f1zc03wq969s0gd-gvfs-1.57.2 \
  /nix/store/afcp92l2ps9vng8534c245g47mrhg3n0-gvfs-1.57.2-debug \
  /nix/store/gk3dkvhfksvy570j1i1ljacsn7g82kvn-gnome-gsettings-overrides \
  /nix/store/z4dkw3a0rgv9m50iaqb3l1y9gm3nxvsj-gnome-shell-extension-EasyScreenCast-1.11.1 \
  /nix/store/0vf4s34pqhh2dac02nk2f4jf3svv3zv3-gnome-shell-extension-gsconnect-66 \
  /nix/store/lfqwbpmmm381ym35cxr4fgv4ap65m762-gnome-shell-extension-gsconnect-66-installedTests \
  /nix/store/dd8bg0ngiwm960ighdjwdwfkm7zx9xhw-grilo-plugins-0.3.18 \
  /nix/store/7bn5bm8zk3z4nimb0j11anmxc0px1n28-gvfs-1.57.2 \
  /nix/store/1a3zd236wf6mhl940k8yz32jfp4spcln-gvfs-1.57.2-debug \
  /nix/store/cp846p71i3n71zrwj5qhzw5kphcpz2l7-hardinfo2-2.2.13 \
  /nix/store/zxdnpjgm9fdahjj8kys9vhix5959hvhw-hyprpanel-0-unstable-2025-09-11 \
  /nix/store/8732vv085kzb59g8x8460dkmgbc285ij-libblockdev-3.4.0 \
  /nix/store/5q37c1k5196llr9a9qm5jcdq37050q1k-libblockdev-3.4.0-dev \
  /nix/store/k2b76afsmvmq6zy2rhi2pdd13yk6ij9w-libblockdev-3.4.0-devdoc \
  /nix/store/y27nd7mcppsc7qjp7qc0y5cjp41x5l1k-libblockdev-3.4.0-python \
  /nix/store/23na6k9b2vgrywgzkvh04axy2ih115gw-libmsgraph-0.3.3 \
  /nix/store/rfhi8fb61lq2k2bv0iz48y9cb8wwd3a5-libmsgraph-0.3.3-dev \
  /nix/store/raz2amrcs3w5lz0n2vny621bpiv79rgn-libmsgraph-0.3.3-devdoc \
  /nix/store/ghszc43l6mjvyrsv3i5ak4nls3rkxngc-lomiri-music-app-3.3.0 \
  /nix/store/pcf0y6hz43kjil9yzy11bjhdz6wpmznx-mediascanner2-0.118 \
  /nix/store/a425w4l59a7m2b2ix4nzlx7b777dmihq-mediascanner2-0.118-dev \
  /nix/store/3848l107aqy9dryfxm3kxddnhk6x0n8p-marble-shell-theme-48.3.2 \
  /nix/store/3m7m3kfa4mjys6hj4xrmf8hhar7ydblz-mate-control-center-1.28.1 \
  /nix/store/l91fckwbka43xnl67hkqzg0jqznpj2mg-mate-panel-with-applets-1.28.7 \
  /nix/store/calann3ci8ghablsl0vgc8gv1ahax954-mate-settings-daemon-wrapped-1.28.0 \
  /nix/store/zv5b2m8zmm7ds3m2m4r3ki303wflgq7s-mate-utils-1.28.0 \
  /nix/store/1k27l7qr6c5kfbdwhws6nia741yvn906-matrix-gtk-theme-0-unstable-2025-10-15 \
  /nix/store/717670323f7whg0qb1lmksjkdghkwxvj-mediawriter-5.2.9 \
  /nix/store/zql1xqz7l2l1mh1jg9gjzrgwfshgyjiv-mojave-gtk-theme-2024-11-15 \
  /nix/store/nhvg822l88v1rqhnaff3vrpm961nf26j-nemo-fileroller-6.4.0 \
  /nix/store/8n18h1jwl915v2amlyw3z5hsfzpsb6ai-nemo-preview-6.4.0 \
  /nix/store/h44giab9a079l4d161gn21xvh82705hk-nemo-python-6.4.0 \
  /nix/store/3yrrxagdqlyfdcmf9i8a86wkd8hr20ji-nemo-seahorse-6.4.0 \
  /nix/store/bq6l2z4qq7n5j9gl5rqmyw87y8z5sraz-nemo-with-extensions-6.4.5 \
  /nix/store/zkvkwn5bysa4i0nnnm1qgls9d6ixa342-nemo-6.4.5 \
  /nix/store/whfmdnkxqg0gprpyfdxn9vf1wnwiiyyj-nemo-6.4.5-dev \
  /nix/store/6nvd085k5xhas3qjwj48gxzcka0lnzw8-ns-usbloader-7.2 \
  /nix/store/6360nwlzm7ifvh813wbb053qcqddn68l-elementary-calendar-8.0.0 \
  /nix/store/p0rffblybpbw6rjz35j8262awwrs7ag9-elementary-greeter-8.1.0 \
  /nix/store/h95j3x95hg8fp9d7rdxm73848n8w8539-elementary-mail-8.0.0 \
  /nix/store/cjpzppyw4ywjwrp0ns3y2mdfq8g7zx0z-elementary-monitor-8.0.0 \
  /nix/store/n0fr9lfnzmv0vrnjdi5py7c3jf9634vp-elementary-session-settings-8.1.0 \
  /nix/store/yjv8g7xmn79jba8b6vp3kcmpb64x92n5-elementary-tasks-6.3.3 \
  /nix/store/3xn3j81p8x6jhjq2hhpwijcnvl658p2l-switchboard-plug-about-8.2.1 \
  /nix/store/1x16dk9fmg4lgrhym9zkg7pwljgnmz69-switchboard-plug-onlineaccounts-8.0.2 \
  /nix/store/lmbwcr3qsy1x7b1bjw3rkv1s55wd2d4g-switchboard-with-plugs-8.0.3 \
  /nix/store/0frm0zpvyq0iijg5x7yhskmhih18zyq9-wingpanel-applications-menu-8.0.1 \
  /nix/store/rc7ylh5h0pvr3bdk4ca3bnqqlcnzabac-wingpanel-indicator-datetime-2.4.2 \
  /nix/store/y061jg8rpz4mzv6rxj5wx6295lx927wl-wingpanel-with-indicators-8.0.3 \
  /nix/store/jv5r7950gmyhpc4495214bfgca1sb65q-phosh-mobile-settings-0.50.0 \
  /nix/store/g6zgv22ync1kyy739rkzc84g6ls6r39r-phosh-0.50.0 \
  /nix/store/nmn2fmswn9fznlr41bd69q7xvrj24bqr-planify-4.15.2 \
  /nix/store/z4yii6a8rpp0vlszsbnwvphym9la1s64-plasticity-25.2.11 \
  /nix/store/fm7lrzq97gdrln6g97cjyj47abk6sjna-python3.12-blivet-3.12.1 \
  /nix/store/nfh8fd89q35jqdpygfkkzqmcgdjwlgms-python3.12-blivet-3.12.1-dist \
  /nix/store/isvlzwmjb6l3s1jzd7zi3ir654nacayf-python3.13-blivet-3.12.1 \
  /nix/store/z09nnmnh6gz4827fsdw66f002l6zshdv-python3.13-blivet-3.12.1-dist \
  /nix/store/crm6yq5p7m1ni6nsc1wrqh62rn2p12jg-rapid-photo-downloader-0.9.36 \
  /nix/store/hqdqinl5i1jbgygdna8jlfwnvy81wrfr-rapid-photo-downloader-0.9.36-dist \
  /nix/store/n90jpk8fl4mgzvc9133d385gz3a244yq-rapidraw-1.4.1 \
  /nix/store/sn25ji0v1zpdx6d3923b2z5ax80ly069-spacefm-1.0.6 \
  /nix/store/6801n973khqsdf55jli7cz37lq22vjka-SwayNotificationCenter-0.12.3 \
  /nix/store/qb5r1pprc7sqxz0glqb9jsx15kaq6jnk-swaysettings-0.5.0 \
  /nix/store/2giz6w5890q91wxsq6mznlwgjkz5v942-themechanger-0.12.1 \
  /nix/store/ab8jxh3rnbc3m46sr0k319w7vfbdz6lx-tokyonight-gtk-theme-0-unstable-2025-10-23 \
  /nix/store/92xd59bs0gqay6li97y1n5z7bx7g6qm5-totem-43.2 \
  /nix/store/j28wkaxs16zs86lsim1bpwpnk3j8c2bv-udiskie-2.5.8 \
  /nix/store/11h8kv1k5lipy98ax9631im04ra9r087-udiskie-2.5.8-dist \
  /nix/store/m0xbw4bxdzawskvdrlv63lxaajb2v198-udisks-2.10.2 \
  /nix/store/yjpqc73dz9jvvlqyv2m32dz8ia9xk4s2-udisks-2.10.2-dev \
  /nix/store/pc3l0gamd1nks7s904946ags8ak1ip2q-udisks-2.10.2-devdoc \
  /nix/store/zxv082vnygpz5f7k4jb7ksk5b17p80qd-udisks-2.10.2-man \
  /nix/store/ndzs99p6h4gw4yxbl5y42hn9f2jv39rq-usbimager-1.0.10 \
  /nix/store/bd9f1j763zsj2fh1h5y9a50bqvndj25n-usermount-0.1 \
  /nix/store/p5ni7waxwa3zs1xjvcbbsmc6ngv8pdp4-valent-1.0.0.alpha.46-unstable-2024-10-26 \
  /nix/store/zxqil435085ffwk7r5qbwakinn9bbagp-vifm-full-0.14.3 \
  /nix/store/b60dyhv71dnlbil07iis5g9fbm0r73fk-vimix-gtk-themes-2025-06-20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460237-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/943g4ybxhs3cc9biw38wgx1jwb507rhj-coreaction-5.0.0 \
  /nix/store/d9p1ahp9ypr2vcslldfra6k14vsmabm2-corearchiver-5.0.0 \
  /nix/store/m44bxd999zyp7bp19g2wp96i7851nlih-corefm-5.0.0 \
  /nix/store/41jr4w313ljfyr31xr75drs4gc3my838-coregarage-5.0.0 \
  /nix/store/xmjp870h2b6hpjbrnk3i2fz9pi1c96rf-corehunt-5.0.0 \
  /nix/store/xq1z7abfdwys7m4ndqn8ak43hn31dhgp-coreimage-5.0.0 \
  /nix/store/9fyjxfr4zyrfblshjd8fijff7nid0nd8-coreinfo-5.0.0 \
  /nix/store/rl1fc8qxahykpy2a2rc8jja6l5f2ff03-corekeyboard-5.0.0 \
  /nix/store/cbk1m1nh60yw5ldrkhry90g8w1swam1g-corepad-5.0.0 \
  /nix/store/s1vv3gbx7crhrmz12c73ac1mf9d4ffsx-corepaint-5.0.0 \
  /nix/store/qd468iqpmv3yzq0qj5nqxp5zsd3y31kh-corepdf-5.0.0 \
  /nix/store/nxc10qxifypfa1v589hflml6bnf0zcmx-corepins-5.0.0 \
  /nix/store/8cvyrpbw213agnxiv1c5qkl2vgy8s9gx-corerenamer-5.0.0 \
  /nix/store/jkjwjsxdi6iz27jh0h77vdpfym7n8969-coreshot-5.0.0 \
  /nix/store/qbg4928g7gv88b00a03xl72g6b3728i1-corestats-5.0.0 \
  /nix/store/pyl711ya2p2dzs4y55n8pvnkvcb9py6k-coreterminal-5.0.0 \
  /nix/store/bppvmqdpbrm4yrw3rpd09xqwpzniv2wq-coretime-5.0.1 \
  /nix/store/r7i7522yqkr95fpav92kwax4i9nr6jp3-coretoppings-5.0.0 \
  /nix/store/lchdlxvs94yhlyrw1rdhx6pbd2k8qghv-coreuniverse-5.0.0 \
  /nix/store/hg4b9xdrvyd6h7db2xzl4z6py1jb3sk4-libcsys-5.0.0 \
  /nix/store/wsy6i04b060qp2xacalgkbvgn67qqylj-adapta-gtk-theme-3.95.0.11 \
  /nix/store/ivwkf0fwr87inp33ywwn712bir1krpx9-almanah-0.12.4 \
  /nix/store/3n0vij89phxmgcra0vds41b8fk0dci28-astal-mpris-0-unstable-2025-11-03 \
  /nix/store/fwz41v29gznd469yl2nslhb3my7xb1d2-ayatana-indicator-datetime-25.4.0 \
  /nix/store/z9hn5di8ws238vajk1d359xsg66zcsms-bubblemail-1.9 \
  /nix/store/r0jg2zrcvas5cavxmvc36nsv9skapiqx-bubblemail-1.9-dist \
  /nix/store/6p1n4y50yihmhnlj15s9a15f4zjcc1h0-budgie-control-center-1.4.0 \
  /nix/store/na7lcw35gw4r794sdv2aiw4fapxid6lg-budgie-control-center-1.4.0-debug \
  /nix/store/06rr0h5lcqc2c1xqr5a7hfv0yp1a22rp-cantata-3.3.1 \
  /nix/store/dpmk2qva9pfgk4522wl0nlr3bdk06r65-cheese-44.1 \
  /nix/store/rwk6c6jjj7i22lg2cn4w8gqsr7czsngf-cheese-44.1-devdoc \
  /nix/store/kvgsrpx244hf6qz4fkjazf07h3r2dk72-cheese-44.1-man \
  /nix/store/0g8bxykgavjh0an2k883fa0zvbzxr4cn-cinnamon-6.4.13 \
  /nix/store/2a0haqvs11a4whywmr5a873wym9mzp2r-cinnamon-gsettings-overrides \
  /nix/store/r1vhmbr67pk4lmpa4apv3glwc1yddb1i-cinnamon-screensaver-6.4.1 \
  /nix/store/ha098gg2rxxz8s6jhkjmzd8rzs78v627-clementine-1.4.1-58-gbae968a2f \
  /nix/store/8p5bz0sg1xlf6b5k950rhafxqiy3nl6k-endeavour-43.0 \
  /nix/store/ddkadij34mlljv2d8f9gg2h5iclsns6n-enlightenment-0.27.1 \
  /nix/store/kw4y6017l736l7najia47ivrq34ha40a-eos-installer-5.1.0 \
  /nix/store/f4yj55sfq3lmwxp3s9mh83l0pjnp08i3-evolution-3.56.2 \
  /nix/store/0djpyziqdvd6rbrdak7ay0w38xdr988a-evolution-data-server-3.56.2 \
  /nix/store/sx3facgvx7g13vx470l3z0mpc95fclsx-evolution-data-server-3.56.2 \
  /nix/store/wn13fmighqad7dspyq9yb5gagn430c11-evolution-data-server-3.56.2-dev \
  /nix/store/bxmxrdviwx687lvzz6lxj89xdny14bv6-evolution-data-server-3.56.2-dev \
  /nix/store/f6r6zzjm04iq81vrfkp3z9yy1r9b3ggc-evolution-ews-3.56.2 \
  /nix/store/mrv0s165y31zmqyiwzpkvrgivhzn7m60-evolution-with-plugins \
  /nix/store/jqliqd09xzpg4wbimb8g0x6d5d4vf91x-exaile-4.2.0 \
  /nix/store/ckr6vxsmidfqd4wmis4ap1nmfxc8hl57-folks-0.15.9 \
  /nix/store/8kjsd0jpi0gn631lhiyvfy7c32k9k3wl-folks-0.15.9-dev \
  /nix/store/315dd6891vpsdv6bnzmnsjf44z8l1ybc-folks-0.15.9-devdoc \
  /nix/store/cz4hz91kwc8a4833v1kk6rakz0nlrp9j-geary-46.0 \
  /nix/store/62n05bplak5riv6sp5n5f128s2vqk8cy-gitg-44 \
  /nix/store/nbiqfhy3sfj1jp0n81p0q9znfjbn603v-gnome-applets-3.56.0 \
  /nix/store/2qz9bcfvq5m2qhsyylhql46ibmd3c7rs-gnome-browser-connector-42.1 \
  /nix/store/b6xk9l6jl4kdnaik9mcxm760nx6jwarx-gnome-calendar-48.1 \
  /nix/store/pm623ly1l1yzgb26pwl706brj8slkd40-gnome-contacts-48.0 \
  /nix/store/i9s8c1awyh5qyfr7fisislzraanj09bc-gnome-control-center-48.4 \
  /nix/store/8xknvbf4yy3nx4xr1k8vikikr62k793w-gnome-control-center-48.4-debug \
  /nix/store/hpl70mffj76wq5l43za6sbfqdpyx3p2f-gnome-disk-utility-46.1 \
  /nix/store/4z2z48hf8505x2qwmsb07pyl1sjmsmbf-gnome-flashback-3.56.0 \
  /nix/store/q1pjc4yiwlmvb4yhyv1zk99lskbvhn33-gnome-multi-writer-3.35.90 \
  /nix/store/qxsfqdxrlpsc0qrh8yrcdi50xgbc35k8-gnome-music-48.1 \
  /nix/store/9h2rjqw0qy0vnabmzc8ijvaaqqlq8za0-gnome-notes-40.1 \
  /nix/store/j1jh7hvkyl2b1svlr048ffkxi34cqkkk-gnome-online-accounts-3.54.5 \
  /nix/store/scj5gs0g4jn3bwnqxgb1cjv3hqgv4kjr-gnome-online-accounts-gtk-3.50.7 \
  /nix/store/lbri0r9njlqxah54xy7qc3w87apk5xh1-gnome-online-accounts-3.54.5-debug \
  /nix/store/9vq34p1aw5wc704p255pdpaq0s1h2s6j-gnome-online-accounts-3.54.5-dev \
  /nix/store/5198rs52l2fnjmmqjdkiy1zjc647n865-gnome-online-accounts-3.54.5-devdoc \
  /nix/store/858rjyxhmiwwsp3hpy8xx0z35hzln74f-gnome-online-accounts-3.54.5-man \
  /nix/store/haqfk7wvxsmd94nyxns1mgylvvi0sff3-gnome-panel-3.56.0 \
  /nix/store/lpw0nv0c6wba7rvx3dj8qrzdk5snbn97-gnome-panel-with-modules-3.56.0 \
  /nix/store/04bq7zkmziac3z7m8x4bqcfs5q50gjly-gnome-panel-3.56.0-dev \
  /nix/store/qrfmn0vq0sj3dmc7hil4403pkbnyakji-gnome-panel-3.56.0-man \
  /nix/store/33zyqdbl3xc39q6958ys6iyjhil4qpkj-gnome-photos-44.0 \
  /nix/store/z3c56am75bhsly97hjsaixqljcb8nxiv-gnome-photos-44.0-installedTests \
  /nix/store/vcr68jih0wjwh7dzxdlxb8h4fxdcp1zh-gnome-session-48.0 \
  /nix/store/iwg8lph25x1wb9sx5dw1fawd8js51vix-gnome-session-48.0-debug \
  /nix/store/3k7mv1q9f51xm666gaamqvd5v3vzxlra-gnome-session-48.0-sessions \
  /nix/store/4sp40bpjwh9sgy0ixrxbjj4s04408fqx-gnome-shell-48.4 \
  /nix/store/0z6lgxnadp0b8vc28hibkzqhs6raa8gq-gnome-shell-48.4-debug \
  /nix/store/gzh6774lc3dw8rjcsdl1rikd8ghibjb0-gnome-shell-48.4-devdoc \
  /nix/store/4kk43slsjh5ry5045371wqrsccv1h0nw-gnome-tweaks-46.1 \
  /nix/store/j6r07wppcq42sj33digh59xxkfrsbw4h-gvfs-1.57.2 \
  /nix/store/ppl8sdqwr5qvvzj1rmg5f9bpzmwm0lz3-gvfs-1.57.2-debug \
  /nix/store/72zb13b7jxbqiwidg16scaaqimf83ks5-gnome-gsettings-overrides \
  /nix/store/8k550hwzpk8smq551nrk45v9myfkmczs-gnome-shell-extension-EasyScreenCast-1.11.1 \
  /nix/store/l9xv0bfcy26gn7z16fl1s4pnxa4aiz2n-gnome-shell-extension-gsconnect-66 \
  /nix/store/h5w6j9c66gzmpn0cllxbyz51qr8zgjvj-gnome-shell-extension-gsconnect-66-installedTests \
  /nix/store/nmxjdr5j8ix6mqwvr001w8yl3jfcrv6z-grilo-plugins-0.3.18 \
  /nix/store/a3n8ygdpn5nlsj4yw31zyb58r6fkrkki-gvfs-1.57.2 \
  /nix/store/dmd3d1v7azr8ljnybymlhbf8xdpi53i9-gvfs-1.57.2-debug \
  /nix/store/n2gnkxyn69bicziamhdlar8p3i8wkrix-hardinfo2-2.2.13 \
  /nix/store/93xfh2ybzm13d1av6j36aaqhicmjwyn4-hyprpanel-0-unstable-2025-09-11 \
  /nix/store/9ahwv8wlywsqy09725r0y4vlz4qnjvw3-libblockdev-3.4.0 \
  /nix/store/9wpbp6fbp409lvk3j42yl15asp5rilw6-libblockdev-3.4.0-dev \
  /nix/store/9vn277hxsgyyy3dhiqdsz3xpfcnk8rpy-libblockdev-3.4.0-devdoc \
  /nix/store/3f801a9r6yl8zzan5jyz0r56blh0ibhb-libblockdev-3.4.0-python \
  /nix/store/3a5jjzhp3rwri64prc1p5cyggf2f74qy-libmsgraph-0.3.3 \
  /nix/store/7a5g311ih5clbpmq0kpk354z2rvh09jn-libmsgraph-0.3.3-dev \
  /nix/store/wyxvlhc89lgflig8psiddlhnbxjj6nnz-libmsgraph-0.3.3-devdoc \
  /nix/store/hd2v363lq7spbj3h0jbw4nsqpk2vnmwm-lomiri-music-app-3.3.0 \
  /nix/store/fblbm84jvf1dplq0k3y702nk1viy976h-mediascanner2-0.118 \
  /nix/store/j5dqrydmlag0sszmc5ipv8hh02182cp0-mediascanner2-0.118-dev \
  /nix/store/20ik20lqqa46lqnmjlxnsnll4lhwzbwv-marble-shell-theme-48.3.2 \
  /nix/store/647hn32fn7w61r3pgyz0n3zj6qv1nl86-mate-control-center-1.28.1 \
  /nix/store/w9b5brzgszax1zm72qvz2qx149920rm9-mate-panel-with-applets-1.28.7 \
  /nix/store/s8kwin1sfn5kfggf1zg7hijvi60h372w-mate-settings-daemon-wrapped-1.28.0 \
  /nix/store/9mbdvqdxh3w53brmw27rk7x3nv881qkr-mate-utils-1.28.0 \
  /nix/store/lm1j4ixdidqjla79d3zz75vxwdq371d3-matrix-gtk-theme-0-unstable-2025-10-15 \
  /nix/store/kgzrimw96hzbp72xz079bxx5nyjdyk0d-mediawriter-5.2.9 \
  /nix/store/zmczxpdx2pv140sb5fvbxai6dz7jjb3m-mojave-gtk-theme-2024-11-15 \
  /nix/store/jd9m8krsac68ihqn89m1fzb26vg3ca6v-nemo-6.4.5 \
  /nix/store/0x3frfs8v4m2ypkzdbbzff4ypy51ya2j-nemo-fileroller-6.4.0 \
  /nix/store/nggf0np46r9yqv87zpv9wh536v2cfa7f-nemo-preview-6.4.0 \
  /nix/store/gnllah1gnakjr68cibm4f3hp964cnmds-nemo-python-6.4.0 \
  /nix/store/8vgdx9v1sa0b658bmj0znpbd6x6gwir8-nemo-seahorse-6.4.0 \
  /nix/store/1lgidbbcxl9vz2rizsgwnpi4gycwcyph-nemo-with-extensions-6.4.5 \
  /nix/store/zp0zv4idkrxk8faxvzzcx9ynk29mk61r-nemo-6.4.5-dev \
  /nix/store/h1fxy7r635c257zbgwfrf7cs43nggkzf-ns-usbloader-7.2 \
  /nix/store/0nq22ll6wv2znfkiakwihkjfb40qfws8-elementary-calendar-8.0.0 \
  /nix/store/3624wn6qgf6qrhsgslpx2s0kck6p0qj0-elementary-greeter-8.1.0 \
  /nix/store/1hyaa3yrwy486yc85hrmh636iz2gx4sg-elementary-mail-8.0.0 \
  /nix/store/dmqlsln3ni0ykgnlkn0ppyly0ilqmy6p-elementary-monitor-8.0.0 \
  /nix/store/ishw9f095n86rkj6yz825xxwmvh8bbm6-elementary-session-settings-8.1.0 \
  /nix/store/pjza6csf0f15gnhylnngvfwyrjq1n2p5-elementary-tasks-6.3.3 \
  /nix/store/1dqls8a6d0hg2xir2bc0mfhxm93r47ga-switchboard-plug-about-8.2.1 \
  /nix/store/r7x580acrpblr0igkmgrzr2ccp1c2ix5-switchboard-plug-onlineaccounts-8.0.2 \
  /nix/store/fkrjc2jq1azvkb2kxswfrcxzlvx3rj5j-switchboard-with-plugs-8.0.3 \
  /nix/store/2d64h4gfpaajz8sq2mmlnpsaqcq1gvsn-wingpanel-applications-menu-8.0.1 \
  /nix/store/2q2nakcm9fyj09lqb9s883arr5pzx6jz-wingpanel-indicator-datetime-2.4.2 \
  /nix/store/1l562jgp2zjqc08qvmnh28nwpm8jy9h8-wingpanel-with-indicators-8.0.3 \
  /nix/store/jfjph7qjl1bdi6h4vif4ldin7qd55vy5-phosh-0.50.0 \
  /nix/store/1x9xa3m19bd303dlhks4zvz90ll9jw6c-phosh-mobile-settings-0.50.0 \
  /nix/store/mgqq0adzm0y89mc1iyf23k6mfdjhs9mz-planify-4.15.2 \
  /nix/store/xvnq09wx17l3rlgdci6d56gcn4wy2xcn-rapid-photo-downloader-0.9.36 \
  /nix/store/4gj98kzxjnjkyrjx76fs5rlqzlxlcid5-rapid-photo-downloader-0.9.36-dist \
  /nix/store/abidczx36a6wlhfg3y4xqq3svynr6sb4-rapidraw-1.4.1 \
  /nix/store/9grw5d5sw7spsji3ixzz4l7ax8w5rdql-spacefm-1.0.6 \
  /nix/store/vfaixxhjh7zvrqhxdbgn2p9av2jhb4jh-SwayNotificationCenter-0.12.3 \
  /nix/store/82fkimxj650dsjz5dh2bl7bxmaxal149-swaysettings-0.5.0 \
  /nix/store/3n5ic3gl8c32mhpcgny4k8r08jz07izb-themechanger-0.12.1 \
  /nix/store/5m9p8n224lcqa928n10kd73w4sj0llhm-tokyonight-gtk-theme-0-unstable-2025-10-23 \
  /nix/store/fn09fxmwq8fyi382mb14hipnpzqk0jck-totem-43.2 \
  /nix/store/5ms0v7qy13sbypgqdvcamj8qgbv39bsi-udiskie-2.5.8 \
  /nix/store/nlnabi6vbd0my9x620dh3f211h3nj46v-udiskie-2.5.8-dist \
  /nix/store/1i6nhvmblqzv8bpxcycpwnljd5z867p9-udisks-2.10.2 \
  /nix/store/5zag6iyxlhpi8nk3db9is29nmvgqy27d-udisks-2.10.2-dev \
  /nix/store/26adcs07hwrf3vz39w0895n05n1g7ymr-udisks-2.10.2-devdoc \
  /nix/store/znpgmlpdhxgpb2crhg9c702ihnvp297h-udisks-2.10.2-man \
  /nix/store/xr2xbfg06560j9s02n5fv756pvvjm50m-usermount-0.1 \
  /nix/store/pjrnw0bfjvdfhvs68q7yr3106am06ph5-valent-1.0.0.alpha.46-unstable-2024-10-26 \
  /nix/store/glh988sxid1a3vikb0l2gby8wpq1yc9k-vifm-full-0.14.3 \
  /nix/store/ks8g3wy2kp0l140ch58hfbibjy3zinfy-vimix-gtk-themes-2025-06-20
```
---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- chatty
- gnome-recipes
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 161 packages built:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- astal.mpris
- ayatana-indicator-datetime
- blivet-gui
- blivet-gui.dist
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cantata
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolutionWithPlugins
- exaile
- folks
- folks.dev
- folks.devdoc
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hyprpanel
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-settings-daemon-wrapped
- mate.mate-utils
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- plasticity
- python312Packages.blivet
- python312Packages.blivet.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- spaceFM
- swaynotificationcenter
- swaysettings
- themechanger
- tokyonight-gtk-theme
- totem
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- usbimager
- usermount
- valent
- vifm-full
- vimix-gtk-themes

---

Error logs: `x86_64-linux`

calls
<pre>[460/475] Linking target plugins/provider/tests/srtp
[461/475] Linking target plugins/provider/tests/sip
[462/475] Linking target plugins/provider/tests/sdp-crypto
[463/475] Linking target tests/emergency-call-types
[464/475] Linking target tests/util
[465/475] Linking target tests/manager
[466/475] Linking target tests/services/calls-dbus-server
[467/475] Linking target tests/plugins
[468/475] Linking target tests/settings
[469/475] Linking target tests/ui-call
[470/475] Linking target tests/ringer
[471/475] Linking target tests/contacts
[472/475] Linking target tests/dbus
[473/475] Linking target doc/libcalls-doc.so
[474/475] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[475/475] Linking target tests/application
buildPhase completed in 4 minutes 23 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- chatty
- gnome-recipes
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 153 packages built:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cantata
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolutionWithPlugins
- exaile
- folks
- folks.dev
- folks.devdoc
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hyprpanel
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-settings-daemon-wrapped
- mate.mate-utils
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- spaceFM
- swaynotificationcenter
- swaysettings
- themechanger
- tokyonight-gtk-theme
- totem
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- usermount
- valent
- vifm-full
- vimix-gtk-themes

---

Error logs: `aarch64-linux`

calls
<pre>[460/475] Linking target plugins/provider/tests/media
[461/475] Linking target plugins/provider/tests/srtp
[462/475] Linking target tests/emergency-call-types
[463/475] Linking target plugins/provider/tests/sdp-crypto
[464/475] Linking target tests/util
[465/475] Linking target tests/services/calls-dbus-server
[466/475] Linking target tests/manager
[467/475] Linking target tests/plugins
[468/475] Linking target tests/ui-call
[469/475] Linking target tests/dbus
[470/475] Linking target tests/settings
[471/475] Linking target tests/ringer
[472/475] Linking target tests/contacts
[473/475] Linking target doc/libcalls-doc.so
[474/475] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[475/475] Linking target tests/application
buildPhase completed in 3 minutes 28 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>
