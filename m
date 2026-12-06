From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: 9.0.43 -> 9.0.45
Date: Sun, 06 Dec 2026 13:51:00 +0000
Message-ID: <598142.c7458497679@nixpkgs.nixlore.dev>
In-Reply-To: <598142@nixpkgs.nixlore.dev>
References: <598142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598142#issuecomment-7458497679
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 598142`
Commit: [`394e9d3636bc84a9d94ced1ed41cb3b77f57523e`](https://github.com/NixOS/nixpkgs/commit/394e9d3636bc84a9d94ced1ed41cb3b77f57523e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/394e9d3636bc84a9d94ced1ed41cb3b77f57523e..pull/598142/head))
Merge: [`ae4c66a97902262270af7b360a0fd63cd0cdfb09`](https://github.com/NixOS/nixpkgs/commit/ae4c66a97902262270af7b360a0fd63cd0cdfb09)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/47648702748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/qzxh1ba6hhfipmm7mhlzg611pf8llbvv-gnome-shell-extension-gsconnect-74 \
  /nix/store/5apqs4dx52gvvhhvsb56rx2m5r7p2rwm-elementary-gsettings-desktop-schemas \
  /nix/store/ykcr1s349f8gpw7kr48r9rs985990j9s-themechanger-0.12.1 \
  /nix/store/vncw0spryanji8zizi0pgqdivchy2dkl-mmsd-tng-2.6.4 \
  /nix/store/bchyd25zwd0vq4wi26pxqq8y4hzbhryq-gnome-session-51.0 \
  /nix/store/rq9112vvnv4f3lcs4bny6kdcl6ygh5db-plasma-dialer-6.8.4-dev \
  /nix/store/yrjn1dwq01vfamp5qhh869lyibray4d8-elementary-session-settings-8.1.0 \
  /nix/store/29k1h49xff6mp01dc6f4i46has9d7vd0-wingpanel-indicator-datetime-2.4.2 \
  /nix/store/zj6fv18wlpdhvslp5zwrrpy7dzjq6q64-plasma-dialer-6.8.4 \
  /nix/store/hig71rv1pjplmsdn2b1xacrdyx5w0sry-phosh-0.59.0 \
  /nix/store/5fzka3h35sw42pmm8jdabhqcrnypn8cg-marble-shell-theme-50.0.0 \
  /nix/store/4qjb3zsa43a5s7ay3zxnf0k8ykddrr69-bubblemail-1.9-dist \
  /nix/store/82z38ars80zj3zwk1s6wph7k0xv84x1h-lomiri-telephony-service-0.6.2 \
  /nix/store/casd5xsvfrpjax23jgh04gd06jv3z9ch-elementary-mail-8.0.1 \
  /nix/store/6fs0hv473zcpgax0pfx6mvg60hxirmsq-gnome-tweaks-49.0 \
  /nix/store/jzdi8r1splyk9ajkjfc5aars38qfga9p-wingpanel-applications-menu-8.0.4 \
  /nix/store/hd4v1v231c72v9awv0cqac7lrzwh1p66-almanah-0.12.4 \
  /nix/store/dc2xshpv7vda2nfpilm5l13b3yaqqivx-lomiri-session-0.4 \
  /nix/store/hns18xp5bb1x7s7ygx2b7c5bdn8xy2rp-convey-51.0 \
  /nix/store/plvbsly72kg6rzvrdg77h06x0ldfxy5x-geary-46.0 \
  /nix/store/45y9g2jz14dk7624a86sm0chc0ds48d2-folks-0.15.12-devdoc \
  /nix/store/lr39w5mahjhcxqbr5blsj2f1xrdzdxdr-ayatana-indicator-datetime-26.6.0 \
  /nix/store/71rdxahbbvywn367qrqsn2jfbqf1ggmc-elementary-calendar-8.0.2 \
  /nix/store/4y3cy1yv5vg0asx410a9sir5si72h9zf-planify-4.21.1 \
  /nix/store/qj8bam0n0535v18ha0dmdp754m4479r4-valent-1.0.0.alpha.49 \
  /nix/store/w27h9mlcbgk5am6d62sv8rdssb0lvwzl-kdepim-addons-26.08.3-dev \
  /nix/store/ldfkq5ff3x8k2zyii26dq8bb5hhccf7l-bubblemail-1.9 \
  /nix/store/i2zvd4n3idbp2bzmxkirx564wikwybd6-evolution-with-plugins \
  /nix/store/rzdv9g48vkc1f7r1xm7dmmcbm5sgix1r-switchboard-with-plugs-8.0.3 \
  /nix/store/g2jqvwwbxnjffpd8jvymgb4v9l9sd5j7-evolution-data-server-3.62.1 \
  /nix/store/2cyhihyjqv5vpn1xh1n5x163lzg6b9da-kitinerary-26.08.3-dev \
  /nix/store/wxjr360wlx2a9yg0y1x2vxcns7nvqwd9-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/h59k5gaf93ni5c3d4qxzbjihqrvp8scn-evolution-ews-3.62.0 \
  /nix/store/1p8km5rnd26vwn4j36f83982gfh2fwch-kdepim-addons-26.08.3-devtools \
  /nix/store/9vnfqliv8ma36j5p0cvics9basdkc1l0-gnome-shell-51.1 \
  /nix/store/c9ps4iv7r1j97hgimqmjx56fmxdkvixq-spacebar-6.8.4 \
  /nix/store/7xrixg9f1l113dsjjyv21d4yxfdal7di-gnome-panel-3.58.1-man \
  /nix/store/9myjm2s9lhphzgd2zd2xh89b7pfk66ir-adapta-gtk-theme-3.95.0.11 \
  /nix/store/i5cwglqpd6bsmaxv7q8dg2v6hkcyffd1-gnome-browser-connector-42.1 \
  /nix/store/7qjbxhds2i6i7l2fzmxgazigjb53yhs1-gnome-session-51.0-sessions \
  /nix/store/nqs7yp866kf1gydfxq7qdv14zk5zcp09-libphonenumber-9.0.45-dev \
  /nix/store/3ykvgrhzqhx04j265mixmr3k10zrgbw3-plasma-dialer-6.8.4-devtools \
  /nix/store/412dmn2vdz3m2cp7fy6b5kkb03i7b7l8-elementary-tasks-6.3.3 \
  /nix/store/8hfzw1gnh4k5lvfsi07ljx5h4pgfiaxy-endeavour-43.0 \
  /nix/store/nkfp08yqv5lh8d3y3pg93xa5k43y892i-spacebar-6.8.4-dev \
  /nix/store/76m51sgpspr6iqfgdl86lmffy7mcg2hz-kdepim-addons-26.08.3-debug \
  /nix/store/9af9isiak2xrcpi9v7dasrdx8lb1m3vy-evolution-3.62.0-man \
  /nix/store/pmlsxrd3db3c75djgc7882a0ki3q66vh-gnome-notes-40.2 \
  /nix/store/rhqiykxjg5pq91nk3wd81pj50gw0vqy4-evolution-data-server-3.62.1-dev \
  /nix/store/hlsyw8jg7lppg8my216y31kkyjflabyd-gnome-applets-3.58.0 \
  /nix/store/rndwmpv68750y819wvqg7slizidwg3rv-itinerary-26.08.3-debug \
  /nix/store/ycwaj73wjg9dk4pzmnp57sqwwa7vdf7l-cinnamon-screensaver-6.8.1 \
  /nix/store/jizgi67ibzh91467al75djhs66iqv4bs-lomiri-0.6.2 \
  /nix/store/wrdhjr8sjwa00kxaii0ddqgd4297i182-folks-0.15.12 \
  /nix/store/97fa65clg0m8v9dkd4qvmh5qx9mamh77-phrog-0.53.0 \
  /nix/store/svj8q0kbszm8ricp96p3l0fpdbgfpyxi-evolution-data-server-3.62.1 \
  /nix/store/kakg7xkz2qjzwa1sfslgz0q6sjzsqaxx-gnome-gsettings-overrides \
  /nix/store/knd0d107byi0zd8g7y4iq3b6qccgvrrw-stamp-0-unstable-2026-10-16 \
  /nix/store/l1b5f3hhgkp0hn13kz2a3yd21i2rs1p9-gnome-shell-extension-gsconnect-74-installedTests \
  /nix/store/3yj28n7bfdwrjmva2chb8n4n9l32db0y-evolution-3.62.0 \
  /nix/store/bx573m2b6xcgkiywgvn3jn395qc872fx-libphonenumber-9.0.45 \
  /nix/store/by872pck0a3k72xvn4amq2hjcf5bs7dz-cinnamon-gsettings-overrides \
  /nix/store/n81zkjl5bsanrq8jbphx8vvy13l6x2wh-itinerary-26.08.3 \
  /nix/store/chz9lq5xicw4xxlrzpdxyxwnvp276v1r-lomiri-history-service-0.7 \
  /nix/store/fj72ws8nj4wnz8jglfhn3wxhni09684h-evolution-data-server-3.62.1-dev \
  /nix/store/1b6w4arz18jpadqqvv9iaqc7wfcl5zwv-itinerary-26.08.3-devtools \
  /nix/store/42szhwhd7jdcqal7733k4m8xa20k3d58-tokyonight-gtk-theme-0-unstable-2025-10-23 \
  /nix/store/pa49gwbfiw5m52r919f2ykd6r6l7xzva-spacebar-6.8.4-devtools \
  /nix/store/clnncqfjjwq6nhc9sckmhnv77f6fb1aw-kitinerary-26.08.3-devtools \
  /nix/store/sjsxrkrvvv2b1cncssqh13dzzb70j1kg-kdepim-addons-26.08.3 \
  /nix/store/6r2pzszlb0d2aw50n3dwvzfsac11z6b3-gnome-calendar-51.0 \
  /nix/store/512p1rn0hrrxa7ljhk9cny0mwgs9z6yq-gnome-panel-with-modules-3.58.1 \
  /nix/store/y4cbw1h8w5j0q2draj2mk2mgcdjqia6q-gnome-panel-3.58.1-dev \
  /nix/store/l4j29wz3vfw6s75rvg0a3z7nnwcwf1mh-kitinerary-26.08.3 \
  /nix/store/qypqiyv6hwkl0fi1x4r5l5dwyjn89hqw-gnome-flashback-3.58.0 \
  /nix/store/fwlwjln0i4skl14xdlqiicvhc1h61377-folks-0.15.12-dev \
  /nix/store/ny5prfh883x6wp1n1v7v95kil8p3jfly-gnome-contacts-51.0 \
  /nix/store/avzysiq69pia2dcz24ksfgij5vr1qkcq-spacebar-6.8.4-debug \
  /nix/store/4jyl8hi7vd15bk5qd4ydd5cg3ypzlvaa-kitinerary-26.08.3-debug \
  /nix/store/7kl00bpyncs2s80r9jpap9rc95d8cch3-gnome-session-51.0-debug \
  /nix/store/jx1lcy9sjk2p9dkj2pg8drm4k87yvjr7-switchboard-plug-onlineaccounts-8.0.2 \
  /nix/store/liqxzqx6418dns8sk2bbp4lvm9jwvs6i-gnome-panel-3.58.1 \
  /nix/store/04bdwn5g88bbjnpblrzm1cnic01qqa19-gnome-shell-extension-EasyScreenCast-1.13.2 \
  /nix/store/wkix75i2zsyimcqdy7m2zjlgab22qb4l-lomiri-history-service-0.7-dev \
  /nix/store/70h7f014w88qz11n2jbgdassbsmn934q-gnome-shell-51.1-debug \
  /nix/store/dy6a4f3z5q6pmy94l5y38mqqan150viq-wingpanel-with-indicators-8.0.4 \
  /nix/store/3ads556035llc076w1w8q8mnp9ldhzxn-chatty-0.8.9 \
  /nix/store/kpgqwi7v1w512kmp7v1qv47fn6022ab4-gnome-shell-51.1-devdoc \
  /nix/store/wibzk69imylpnr79fixd2qd4lbblvd1i-cinnamon-6.8.4 \
  /nix/store/xxf46w11qilhdq6dm1s675x3hg0pi22n-plasma-dialer-6.8.4-debug \
  /nix/store/rzsj5ijqfqcb2i5w2ld0l0is3xgm7pdk-phosh-mobile-settings-0.59.0 \
  /nix/store/yiy99g145vl3bnkyir1wp3shwr3aj6qy-itinerary-26.08.3-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/2qi4w5ndipjlsn5k5si9rg4nf1mk2x6z-elementary-tasks-6.3.3 \
  /nix/store/0caa81whxy0ym4i99yv7shc2nvi13y2p-cinnamon-screensaver-6.8.1 \
  /nix/store/yxilm7l09pa8c1b0mcgqwiygmxrxwxqf-convey-51.0 \
  /nix/store/722lrs54wg3fa7jn58rryaf6wywg006s-chatty-0.8.9 \
  /nix/store/yiyhlkbmy8300rd2dds4zdl89gaa7s5l-bubblemail-1.9 \
  /nix/store/31l43bbsv34yzvgha8aq3jh7nkwgjyh5-evolution-with-plugins \
  /nix/store/q29yc5xizrk7gqs0sy97a37vzk956k2f-kdepim-addons-26.08.3-dev \
  /nix/store/8h9vbc74gzl7wj8xx353n2jh3w8bzwp1-gnome-shell-51.1 \
  /nix/store/l96mzm615xiq7kv4v1n2f4kwih5f5rpq-geary-46.0 \
  /nix/store/b22slh7vlqxf6prpz36p7r9l524az66f-endeavour-43.0 \
  /nix/store/0gg0rbi5q67p99m7alhypi30xprwm0hg-gnome-shell-extension-gsconnect-74-installedTests \
  /nix/store/nq3wxxwq10x92rfzm6gf2ks1h2xkv3r5-folks-0.15.12-dev \
  /nix/store/pjz0611mjgivmg8vlk0p8ikjk0xwm26d-evolution-data-server-3.62.1 \
  /nix/store/7f3mxrg1vhd0z0pywp3f6ycgvv5kkj88-cinnamon-6.8.4 \
  /nix/store/v0c08l05blv430jqd8kgi1xdigf325v1-kitinerary-26.08.3 \
  /nix/store/shv7zacijpq230k2npcg6wa4gvhcwc1s-folks-0.15.12-devdoc \
  /nix/store/z6pc8bgszf18zx143m35pjcn6l0gkfqs-cinnamon-gsettings-overrides \
  /nix/store/j7yacysphczhyvvxcw8b8d434pqiqbzs-elementary-session-settings-8.1.0 \
  /nix/store/agaxlj16bv25h5cld8nyrp0jp33k5p3k-gnome-applets-3.58.0 \
  /nix/store/qw3hxq69rjrdw18z5ppdldwv6bs1vb20-gnome-gsettings-overrides \
  /nix/store/w0vlk417vphjjkiqhvp9zxadiv7rbq2b-spacebar-6.8.4-devtools \
  /nix/store/i7d479fkpjf5yhrzmv0q2jgxhk6n1bii-wingpanel-applications-menu-8.0.4 \
  /nix/store/7bqgh5wyqbna44cvld89flzmi90dlz1q-switchboard-with-plugs-8.0.3 \
  /nix/store/d4k6wk4yl442wzdywip93wd5408ja1xg-gnome-calendar-51.0 \
  /nix/store/9am49dppaxfbazgf1wgqzd8k10yx5ybv-kdepim-addons-26.08.3 \
  /nix/store/9cbl0wvvisgq2z7ww5ya6ijzrlvjsi7j-kitinerary-26.08.3-dev \
  /nix/store/9nvs9f9pcyc9kdz8ql9r7an2bwhjdkxs-gnome-panel-3.58.1 \
  /nix/store/3fvgcmwb5a53hs6xlqs965cfiacgjky9-gnome-browser-connector-42.1 \
  /nix/store/nf4wy15d3f8x9z3bjdkf2aqdczshaqs9-gnome-panel-3.58.1-dev \
  /nix/store/pjnwy8lp6bh6zxk9amss2aajpsh90xhf-almanah-0.12.4 \
  /nix/store/qjrjq83l0aabp8znxc8vnyvgavp2jc8i-lomiri-history-service-0.7-dev \
  /nix/store/bj6qg5838k1ynah7v8awv99l3ymyjs9d-itinerary-26.08.3-devtools \
  /nix/store/x3lbpz86gsjq7lalln42bwfkd9ljjgwy-spacebar-6.8.4-dev \
  /nix/store/i3kh7kj8fd3b5gahwsy6g7cgbs68sr0v-gnome-session-51.0-sessions \
  /nix/store/x8k11v2v9xcdlgf969dj57al35bp27yj-gnome-shell-extension-gsconnect-74 \
  /nix/store/l4lzxy50d08jdxxzrbpk08bwyx9mkabz-gnome-tweaks-49.0 \
  /nix/store/kjjg9ww3vh24kkwkfwy0a38vpvyz825s-lomiri-session-0.4 \
  /nix/store/5xrf6s48j59lh9fbzb5xg3icvql3xzav-themechanger-0.12.1 \
  /nix/store/pd026xpr8hf70g00pvj5vlgpqnla324g-evolution-data-server-3.62.1-dev \
  /nix/store/j7gqza44n4ay6zi8rb14y3mkqm1mibbw-stamp-0-unstable-2026-10-16 \
  /nix/store/zvhr6k9gfq9l2lf6xx8p2vd1j6blg1kj-elementary-calendar-8.0.2 \
  /nix/store/kwizh55xkln3vzzbkk3l1nyr65gzcg8q-evolution-3.62.0-man \
  /nix/store/v037dxzzlq1c3kz80jb6b4iz5bysbs6d-gnome-notes-40.2 \
  /nix/store/c9z6zh02pihk22vn3fihcamji2s14pl8-bubblemail-1.9-dist \
  /nix/store/67rk69cdy6z9zvm9wkn2hw6q72lz5dgx-plasma-dialer-6.8.4-debug \
  /nix/store/9nl1w22fxvpdffs1xdvkh2f6wfwsq7qv-plasma-dialer-6.8.4 \
  /nix/store/mwd9fa89w8yn0v6lr0fd4pnyvjn24dr8-kdepim-addons-26.08.3-debug \
  /nix/store/6niar2925h45fkn6lqvdfyz9j7q0pgmk-spacebar-6.8.4 \
  /nix/store/rg00262rnjgbs6khh2w3pw32d0ydp9z8-evolution-ews-3.62.0 \
  /nix/store/b1h4acvy0q6vpngzk27g5d55zpxzrf8n-plasma-dialer-6.8.4-devtools \
  /nix/store/hap0p2kjylh3azdjh03x85xfi0nv9yn5-itinerary-26.08.3-dev \
  /nix/store/s9dsa7ps0wm5amxpw7vk7df3gzls6vgh-wingpanel-with-indicators-8.0.4 \
  /nix/store/lhwrs1qg4667k3m9mf1yi820s4qpnhvw-valent-1.0.0.alpha.49 \
  /nix/store/p84msiky0j6v5cvi4wwr6xzr252rxkhr-kitinerary-26.08.3-devtools \
  /nix/store/ssnqa0iy2kfjdjy323000idlwf7l2i5v-elementary-gsettings-desktop-schemas \
  /nix/store/6d57b19b8qd1i84qf3vnx2wn0m9xzhhz-tokyonight-gtk-theme-0-unstable-2025-10-23 \
  /nix/store/bgyh9l281l02pcmsgahjz3p9qz042s4f-itinerary-26.08.3 \
  /nix/store/n1nfcy6wykvpx7y716gir51kjv3f4573-evolution-data-server-3.62.1 \
  /nix/store/v4ia5mzs6ls54yr7599w3a67wg72jswb-itinerary-26.08.3-debug \
  /nix/store/zy0xaprcpvd2h6n623bdvj5yi5ddvwrk-gnome-contacts-51.0 \
  /nix/store/bkzrs6pnzvlx595ssaralwlwd8sxxj6a-elementary-mail-8.0.1 \
  /nix/store/7x6992xjkdyh8yzi47ff5gvpn0xmkpdf-kdepim-addons-26.08.3-devtools \
  /nix/store/dwfyhyvi8dsxcymianlhzgzrfs0vl8yn-switchboard-plug-onlineaccounts-8.0.2 \
  /nix/store/cad2vsvzll3ysfj4fqg0xmrw926bnbrx-gnome-shell-51.1-devdoc \
  /nix/store/p7z16w0jbshdfq231bnqfad59kn9r8nm-lomiri-history-service-0.7 \
  /nix/store/r8f7rv1666gwvvnhp21d42myl158874p-plasma-dialer-6.8.4-dev \
  /nix/store/hf383xq3canh13p8c8bpk5bvcq3qxz11-wingpanel-indicator-datetime-2.4.2 \
  /nix/store/cycg4mvcnra63170zfprm6kv1c1j24wb-gnome-session-51.0-debug \
  /nix/store/1j0fmn6ijj38ajvjz14kyvf7kfinkm76-libphonenumber-9.0.45-dev \
  /nix/store/parzlmksj9lplmg2rzfmlwmw9r536aiq-planify-4.21.1 \
  /nix/store/sj0hap8jmcyx6778zxajb4ggp8v6yw2z-phrog-0.53.0 \
  /nix/store/2ixl93pwhn3xznv6idwhkhsw2kxfsd28-adapta-gtk-theme-3.95.0.11 \
  /nix/store/rnmwaf02k3hwfyp8dmfk1ml6hibp613y-phosh-mobile-settings-0.59.0 \
  /nix/store/pp4gx61jyg74ly862aqax0wma8lkyvp2-marble-shell-theme-50.0.0 \
  /nix/store/9s1w7klv6ximqsqg32lrlrmv8izvq8zh-gnome-panel-with-modules-3.58.1 \
  /nix/store/3gzl19jqwhh5qjs7pp26jww21r9igsnn-gnome-shell-extension-EasyScreenCast-1.13.2 \
  /nix/store/vzpvknbyjkhxfabhx592crv9jbnz4lf9-gnome-panel-3.58.1-man \
  /nix/store/jhba069xpdi68q1sw0g2c9gnfjjrv5b7-evolution-data-server-3.62.1-dev \
  /nix/store/w748cp43khv0fhfhpspwqk9iq8k7kflr-phosh-0.59.0 \
  /nix/store/4p9wl42fkhxhxdijw943fmqkhcqigbjx-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/p7ag5a6x1s2rm4kpq1a0y5c5c5zfkkz2-gnome-session-51.0 \
  /nix/store/qdyzz635kwzgl6ky3fgkpjkjr9m60vni-mmsd-tng-2.6.4 \
  /nix/store/s2gxksmya3lhrwk9qv63l7p9rpzd61m1-folks-0.15.12 \
  /nix/store/fvqrcxbdnc0zg3r3qhby5ms7crxn0zbh-evolution-3.62.0 \
  /nix/store/axqsjm6yn3r8wg953n54jyvkvhbcagwn-libphonenumber-9.0.45 \
  /nix/store/fbpi5z68f6qmmqwl4zgr06mdvpgbi3bc-spacebar-6.8.4-debug \
  /nix/store/hrxwxlxk2l432gf6v6y825vldnnn4fyf-gnome-shell-51.1-debug \
  /nix/store/clmv4dm2p82d0dx4ayf49sl3z4jaiqnz-gnome-flashback-3.58.0 \
  /nix/store/vwi6bdnrivac68jnmqr1qrkqrc9il55q-lomiri-telephony-service-0.6.2 \
  /nix/store/92daj7b02cqr9r3mnji27b7f8hf137yp-kitinerary-26.08.3-debug \
  /nix/store/b1xhikm9ci6xhr60m7nhn81ji3pmlrw1-lomiri-0.6.2 \
  /nix/store/mlaj082a5ndrsbq33rsyjaaz992hn542-ayatana-indicator-datetime-26.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/1pxf5pn2l69b96kzgam520bp7f9r4x2a-libphonenumber-9.0.45 \
  /nix/store/349gchjc47ki7cb6n7sszjc536cbcpfi-libphonenumber-9.0.45-dev
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- calls
:white_check_mark: 62 packages built:

- ayatana-indicator-datetime
- bubblemail
- chatty
- adapta-gtk-theme
- cinnamon
- cinnamon-screensaver
- convey
- cinnamon-gsettings-overrides
- endeavour
- evolution-data-server
- evolution-data-server-gtk4
- evolution
- almanah
- folks
- geary
- gnome-applets
- evolution-ews
- evolutionWithPlugins
- gnome-browser-connector
- gnome-flashback
- gnome-notes
- gnome-panel
- gnome-panel-with-modules
- gnome-session
- gnome-shell
- gnome-calendar
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnome-tweaks
- gnome-contacts
- kdePackages.kitinerary
- kdePackages.plasma-dialer
- kdePackages.spacebar
- libphonenumber
- kdePackages.itinerary
- lomiri.lomiri-history-service
- kdePackages.kdepim-addons
- lomiri.lomiri-telephony-service
- marble-shell-theme
- mmsd-tng
- pantheon.elementary-calendar
- lomiri.lomiri
- lomiri.lomiri-session
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-onlineaccounts
- pantheon.elementary-gsettings-schemas
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- phosh
- phrog
- stamp
- planify
- tokyonight-gtk-theme
- valent
- phosh-mobile-settings
- themechanger

---
### `aarch64-linux`
:x: 1 package failed to build:

- calls
:white_check_mark: 62 packages built:

- ayatana-indicator-datetime
- bubblemail
- chatty
- adapta-gtk-theme
- cinnamon
- cinnamon-screensaver
- convey
- endeavour
- cinnamon-gsettings-overrides
- evolution-data-server
- evolution-data-server-gtk4
- evolution
- evolution-ews
- evolutionWithPlugins
- folks
- geary
- almanah
- gnome-calendar
- gnome-contacts
- gnome-browser-connector
- gnome-notes
- gnome-panel
- gnome-flashback
- gnome-panel-with-modules
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnome-applets
- gnome-session
- kdePackages.kitinerary
- kdePackages.plasma-dialer
- kdePackages.spacebar
- libphonenumber
- kdePackages.itinerary
- lomiri.lomiri-history-service
- kdePackages.kdepim-addons
- lomiri.lomiri-telephony-service
- marble-shell-theme
- mmsd-tng
- pantheon.elementary-calendar
- lomiri.lomiri
- lomiri.lomiri-session
- pantheon.elementary-mail
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-tasks
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- phosh
- phosh-mobile-settings
- stamp
- themechanger
- tokyonight-gtk-theme
- valent
- planify
- phrog

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- libphonenumber
