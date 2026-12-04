From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaacs: enable strictDeps
Date: Fri, 04 Dec 2026 10:45:25 +0000
Message-ID: <597417.c7409151369@nixpkgs.nixlore.dev>
In-Reply-To: <597417@nixpkgs.nixlore.dev>
References: <597417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597417#issuecomment-7409151369
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 597417`
Commit: [`5f80b74351721f60090861b7a2db9fef61a48372`](https://github.com/NixOS/nixpkgs/commit/5f80b74351721f60090861b7a2db9fef61a48372) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f80b74351721f60090861b7a2db9fef61a48372..pull/597417/head))
Merge: [`8b7270c31ec6a518de9950df90e4e89a58cbda96`](https://github.com/NixOS/nixpkgs/commit/8b7270c31ec6a518de9950df90e4e89a58cbda96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47300558140/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/imnps7ndwk4pvqgnlbqyh1agwwk4x5vi-obs-browser-transition-0.1.3 \
  /nix/store/ya0krak1ss3f5ip6jxxam9sn54xlsnab-libvlc-3.0.24-dev \
  /nix/store/7yn0bijc14dq36szgv4m0ca4mqazfw8p-obs-composite-blur-1.6.1 \
  /nix/store/w25xlj1dljcyvmfqr9bfk23qy9kkw1vc-megaglest-3.13.0 \
  /nix/store/98w166lynwqhy37v0s1ihf4i4lfabprs-obs-vkcapture-1.5.6 \
  /nix/store/l7hfrdrzfynv8zf7j7f6ksrnaihs0086-libvlcpp-0.1.0-unstable-2026-04-16 \
  /nix/store/c994yrz8x1dwi6pa3ndwyc0vk2n83bjd-obs-media-controls-0.5.0 \
  /nix/store/x3h0w0w0zdffyrr265hnz8p5jb1ynd5s-kasts-26.08.3-debug \
  /nix/store/415h8v78jg89zl9jjgrxich192jn7pnk-arcan-wrapped-0.7.1 \
  /nix/store/hac957kimsmv3lba40jd10k46kwyrcba-libvlc-3.0.24-man \
  /nix/store/6livv1jdvs25j5c6nj2fqvpxmw22gk79-kasts-26.08.3 \
  /nix/store/k8n9f2f01smrfp8mx7bd9zhbmy34wbhc-phonon-vlc-0.12.0-dev \
  /nix/store/0xrcwcqp6k5ba1kzq1rhglhwdpzzvdla-xarcan-0.7.1 \
  /nix/store/li1c6x4d670690453cfxzn7bbwv94aq1-pympress-1.8.6 \
  /nix/store/7djvsayhy49ph1xqdp4l59gfxzj9r620-phonon-vlc-0.12.0-debug \
  /nix/store/94l6lx2mha1cikv04b9d3fbxyqyv050c-elisa-26.08.3-devtools \
  /nix/store/fx497yag478hpdwlv323lq9vx90n6ak8-advanced-scene-switcher-1.37.2 \
  /nix/store/rr57cgplpl4amgalrml5dalkl8xvdaak-obs-livesplit-one-0.4.1 \
  /nix/store/3zhkk49p5hf7kqff5rw370p2z97ab6x9-elisa-26.08.3-dev \
  /nix/store/7smp7943mk9zlcmadw51acd4bdcb45mm-elisa-26.08.3 \
  /nix/store/ayfpbg62mrfhq6any59bjc58jzzq7rxg-obs-source-record-0.4.8 \
  /nix/store/6knsgffn925klzbdhmp7j60dmj7ffmhy-obs-advanced-masks-1.6.1 \
  /nix/store/1fsdyj4h2jx0rgmvjr3kiknxcbpajd7z-looking-glass-obs-B7 \
  /nix/store/5m2nm196a7j9isrkzib5zwrq08mdh7rh-python3.13-python-vlc-3.0.21203-dist \
  /nix/store/899llchipzaxd29w43md5cq379znz4aa-obs-3d-effect-0.1.5 \
  /nix/store/4lw40vbjknvipwivqbd4q4w31sj27hfn-libaacs-0.11.1 \
  /nix/store/3mfw3kjv0lgm616724il552kwz4wk09a-distroav-6.1.1 \
  /nix/store/aqqvvvrq635c9g01xvkpp46091dn9si2-gopro-tool-1.18 \
  /nix/store/5fkr0p05fzksgw0wxc0imhwy6v275qqp-arcan-all-wrapped-0.7.1 \
  /nix/store/hyjz23sddjhi66cfwlmpf67cq5kp3d28-obs-scale-to-sound-1.2.5 \
  /nix/store/x2cv21zjnmp1lyyknzr6pmrhx4p5f8wx-vlc-3.0.24-doc \
  /nix/store/8y1nlq408gghm1rq6bxh4hga74ixj681-obs-multi-rtmp-0.6.0.1 \
  /nix/store/s3nk3mcyhqw5rc3420y7c2iyk71in3zl-obs-gradient-source-0.3.3 \
  /nix/store/xyaxhjsvcjk2mhpbfr5a44r5vrx0fb9g-obs-studio-33.0.3 \
  /nix/store/nkvz3rbybard8nk4x229jlb7liij6zi4-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/svbm45d7g8pahvyrb6ikxl9dvdaq67xj-vlc-3.0.24 \
  /nix/store/l7386kb3c86g56a8ybgzx2y2sh30hpky-vlc-bittorrent-2.17 \
  /nix/store/zwx4sfs9zkwx94xjxwfw2w0amn7am9jh-obs-hyperion-1.0.2 \
  /nix/store/cl9r0l2f7wbr16ajqxzwkn4ixw1z2vbn-libvlc-3.0.24 \
  /nix/store/vf0ciax2l23i6m35ncmwn8jjsx7n627a-phonon-vlc-0.12.0-devtools \
  /nix/store/m2f74w7c4ikqflk9ps0pqsd3pmhnswnb-obs-wayland-hotkeys-1.1.1 \
  /nix/store/b0vb658cbjfbys753rkxfl6g1l6d4n83-obs-noise-1.1.1 \
  /nix/store/ryl9s1cw6jh2bm164f8wabh0xhpz9xvr-vlc-3.0.24-dev \
  /nix/store/ss76gasygg9qidp6kzagijhq8dk5s4ga-obs-mute-filter-0.4.0 \
  /nix/store/sbkbkar43c11xw6z3dfxb69hmzivbvl0-python3.14-python-vlc-3.0.21203 \
  /nix/store/nsnniigsvv23k9g6z2vd2yzh7f7mc11s-obs-websocket-4.9.1-compat \
  /nix/store/56cdymx8llb2gnr91yqax2v6xi79y01q-obs-source-switcher-0.4.4 \
  /nix/store/sqmljam9jg5sxxm4xixp25n0j3h49lhc-python3.13-python-vlc-3.0.21203 \
  /nix/store/sjwhwddasm06cabcf8d4f3f2bsa2hcx8-reaper-7.86 \
  /nix/store/9hlbxn9pqq95ss794lh8gyif773pkcsd-obs-scene-as-transition-1.1.1 \
  /nix/store/zj1cmmdz4jfzbdjdqdjkvsnvma65f7z9-kasts-26.08.3-dev \
  /nix/store/gm90qf1gyy14vjaqgdc9r0mrqdlc42p5-obs-backgroundremoval-1.4.1 \
  /nix/store/y5j5cvnivw6pllny0r851211h6v36g00-pipeworld-wrapped-0.7.1 \
  /nix/store/v21h2m6yf5562bcjyc1khghdqfxqkyfa-wlrobs-unstable-2024-12-24 \
  /nix/store/mlgbc0zx0ww1wpf2dj9jkx7cd8ci16jb-prio-wrapped-0.7.1 \
  /nix/store/wb0ayk6w46dkpgsq4yhz7cg13mi6kwyz-durden-wrapped-0.7.1 \
  /nix/store/vw6k9kgbl2z6d4kdn7ghsz9jk7hwkj1l-obs-shaderfilter-2.6.1 \
  /nix/store/qmvy6fjc3pa8pzwd1fshgh8ny7wnqjr7-obs-command-source-0.5.1 \
  /nix/store/hndrd346sbp94z28w5dlxq30mzj6bsxs-ctune-1.3.10 \
  /nix/store/nplpizhja4gf2k1fw5f6dz2n9xnqhgn2-obs-vertical-canvas-1.6.8 \
  /nix/store/ghf4jmj4n3da4yd5ff1argx6w1ibzgaj-gemrb-0.9.5 \
  /nix/store/2r31nlhbkhh56ps6r86x96pv78dplmj4-obs-studio-33.0.3-debug \
  /nix/store/p4z5vcv64nk1yf9fdjyv3by6dpsh3d9x-obs-vintage-filter-1.0.0 \
  /nix/store/rcd2m2z13yw23p8cpy791wv41fz66w1r-obs-markdown-0.3.1 \
  /nix/store/6j9ca5qmixvff79gr5d8m1rix7gbzybq-obs-retro-effects-1.1.1 \
  /nix/store/nm7xlbpyvly3p5d1xxvc6fxbadiyjmsl-obs-pipewire-audio-capture-1.2.2 \
  /nix/store/90azljcd1p5s7ck7vxv72przkqx0rvb9-arcan-0.7.1-lib \
  /nix/store/rw13jw8byq9xfq8vwdv8wwdnhzvasfr3-elisa-26.08.3-debug \
  /nix/store/8nkss7v6g11gs9dy7prlyny9wvs6r0rj-obs-tuna-1.9.12 \
  /nix/store/gjirmn5gxhasw7n8y0ingrgfwnbmgx0s-cat9-wrapped-0.7.1 \
  /nix/store/vmkg7npl9dj3axhsqj0l2fcpbhdsglz1-libvlc-3.0.24-doc \
  /nix/store/xsj02vbbv3zv80zxhf43xci5j6p8x80z-python3.14-python-vlc-3.0.21203-dist \
  /nix/store/qqilmdjc5sp59zgd7dbdhvxg988a6rjm-waveform-1.8.1 \
  /nix/store/3gwz5xija5wfr4s5ap644ch8z7kingv2-obs-dvd-screensaver-0.1.0 \
  /nix/store/hvrx6lh0xp61lak159qjflzbqcnkfy5k-obs-teleport-0.8.0 \
  /nix/store/dbzh7mqarin1wq98ffv3gnajvdj42qjq-obs-rgb-levels-1.0.3 \
  /nix/store/rs86l1p1mpfn780cfx09ikf5yz471448-pixel-art-0.0.4 \
  /nix/store/bswzj6bvx421b9jh07j53c3xfnyilhfd-obs-gstreamer-0.4.1 \
  /nix/store/pd2ia7lg8q5gfkyjqg4msw45i62d17f2-cantata-3.5.0 \
  /nix/store/g9dba1lfs9kl0fdarib1srpz1ym26rz3-obs-bilibili-stream-2.1.6 \
  /nix/store/w8ll8k7j1awd17rd8n9mgk1bisakp73a-obs-color-monitor-0.10.0 \
  /nix/store/b4vvsc6swl5f8qkavlcalfzx1a09agcd-obs-freeze-filter-0.3.5 \
  /nix/store/jfwksc0ya9h2kl0cpsvd699fayi62pkm-phonon-vlc-0.12.0 \
  /nix/store/gsh4iqxrwhkcs33sdjff425a4094sfs9-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/ygs7bh0zcg2l2hdxsl97rhx7yczaijd8-droidcam-obs-2.5.1 \
  /nix/store/h5xn9gaf9a0w9cgkkslfiqnry3r5kamp-mfaomp-0.4.3 \
  /nix/store/189xxsx6c6a46ash0imlawq04m3maklh-obs-vaapi-0.4.2 \
  /nix/store/ry4l50i97d0rih7r8gs8i38wk3bdw5b8-obs-text-pthread-2.1.0 \
  /nix/store/1im2abjb8d71fp3rfgbybl91g5z3z7ja-kasts-26.08.3-devtools \
  /nix/store/gaszyv5w8izsp8y9hwdv8jr07k8sixhz-obs-input-overlay-5.1.3 \
  /nix/store/h7iyiqqfrik6k0gcws8vfnjgd454zl7z-obs-stroke-glow-shadow-1.6.1 \
  /nix/store/s97vc8ra0dnyh149shsrlbxc26vwlb97-obs-plugin-countdown-2.2.1 \
  /nix/store/rgq85796426gncmqxjrkfmvkcma0z7xy-arcan-0.7.1 \
  /nix/store/ajafdgi9am37cbq45r5vh4fz86qgmqcq-obs-aitum-multistream-1.0.10 \
  /nix/store/6cm2khdk7jdff3y29xnrzai0ak480l48-arcan-0.7.1-dev \
  /nix/store/hif15239zia0p5sqxxj95955vc2q1rgq-eaglemode-0.96.3 \
  /nix/store/k4sj6p4p4ydmx1asi4zy02q5y4gxpfgb-arcan-0.7.1-man \
  /nix/store/g8ql3k0z7d2i1dm86ni41dksqbi4xnb1-vlc-3.0.24-man \
  /nix/store/lmnfgm23jgb1hqvq6dx9r1z8fbcw8qy6-obs-vnc-0.6.2 \
  /nix/store/3x3m3mjs2apm1fm4w57xdzyd7s6ga32g-obs-recursion-effect-0.1.0 \
  /nix/store/mxvmc2nki5bxn2m2b5knbxsv68v72iif-obs-source-clone-0.2.3 \
  /nix/store/z8gl5w9w6p86mwikfxgmb04d04q487ws-libbluray-1.4.1 \
  /nix/store/kana6vpnhs655i9saqlglrp8q3gzm990-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/11jb4shanvq3rahgk1iqh4fssz1qbblq-obs-dir-watch-media-0.7.0 \
  /nix/store/9vb214avcpm5p1657j502xgkd3vsjw6v-pympress-1.8.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7dgw793ncxjvczv0idqjhkbf4xfp7bky-reaper-7.86 \
  /nix/store/jp7r6nax8dbl8xfqwd4nyjb61dphgx6i-obs-source-switcher-0.4.4 \
  /nix/store/jwm6qmd6lfa14w20d3rm2kqq2bx5d9ly-pixel-art-0.0.4 \
  /nix/store/6pppaqsjwn5v53rjx60nik0mpifm4rp2-vlc-3.0.24 \
  /nix/store/4k1swc6x961s7xp4ri532m1vqwj4vf3c-libbluray-1.4.1 \
  /nix/store/valwygslkpbp6xnac38cyi8zmmh2jwsx-elisa-26.08.3-devtools \
  /nix/store/imvmax57lki0jpby4mifm99mx9cpm68i-obs-tuna-1.9.12 \
  /nix/store/pskb7yd92x7pg50yxi4gj0vnla7lgvvj-libvlc-3.0.24-dev \
  /nix/store/6a4x214wcv5s2rd0q45fbfc5vc7jpw6d-python3.13-python-vlc-3.0.21203 \
  /nix/store/94dydvmpr7xx1jgripzyv58jamqp73rn-obs-stroke-glow-shadow-1.6.1 \
  /nix/store/qgrjvl8rxd7gz6f0nqr02mfz8b84nf9w-obs-hyperion-1.0.2 \
  /nix/store/afmskawz7rz7minvfhk4j7s9qi3a5gsc-obs-freeze-filter-0.3.5 \
  /nix/store/k5bxy1x66wxg285icjqzbj3b8kfpck6d-prio-wrapped-0.7.1 \
  /nix/store/a78bssil46rrx55pr1ysiyhd9wrg0xf7-obs-teleport-0.8.0 \
  /nix/store/g78ffv2ffssnsqpnc8gkszvxa58dr6yd-droidcam-obs-2.5.1 \
  /nix/store/0gd4hswkjc8c0widbyfndvqlhw6d4plv-pipeworld-wrapped-0.7.1 \
  /nix/store/wrhm0ga6xr8flgyjmpl971zqa0d1qjl8-vlc-bittorrent-2.17 \
  /nix/store/21i23iak569qr5aiccabm3ncshxv44gh-cat9-wrapped-0.7.1 \
  /nix/store/i08f4xapf728jrnbpkzx1xm3hsliy9hb-obs-websocket-4.9.1-compat \
  /nix/store/x28rdbq9bp463ii5gpka6xbwmy391lcw-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/f3bbrscyr4j5fl3751mb89l1fj3sws5h-python3.14-python-vlc-3.0.21203 \
  /nix/store/7j7gn7yiynqhd49v4nxj5q4s5grkvbm9-obs-source-record-0.4.8 \
  /nix/store/q2knknzrz0ypx3n4ggw175ckc6xqfqr3-obs-command-source-0.5.1 \
  /nix/store/j9p5zbrsx57n67fak785bhg6kdv47k9k-obs-vnc-0.6.2 \
  /nix/store/0f8g6bh6fm9d5vrxg9gaf85jfpi5wj1p-obs-3d-effect-0.1.5 \
  /nix/store/10bq8mg8gfisaq4j9lmdm34rkjil3p65-obs-dir-watch-media-0.7.0 \
  /nix/store/p1iznfmfy0ihv8x3y91fp43w6ar8jsih-kasts-26.08.3 \
  /nix/store/7hgbqxxmnvbr6j0lp6ji1li2db2av6g0-ctune-1.3.10 \
  /nix/store/39zawc3j33kzr0pfcrpxkk5lgs2pisg0-obs-media-controls-0.5.0 \
  /nix/store/763mm4lpsz0akh53n7amy622xb87cnqj-obs-source-clone-0.2.3 \
  /nix/store/2gvp9y6495v5fl1x1kilwx7q9ig3afaf-eaglemode-0.96.3 \
  /nix/store/wbpzqz8zl2ij4g1bcsxp74rdxgy724gq-vlc-3.0.24-man \
  /nix/store/zcpm37rkf05s2w2h8y16nq0wzm7j5l9l-obs-wayland-hotkeys-1.1.1 \
  /nix/store/lbwi3cqip2gai1s7wni3xfzi42yqrgln-arcan-0.7.1-lib \
  /nix/store/bc53jn6sq8qxhq1j0hafk0rwkd5lwl5p-obs-multi-rtmp-0.6.0.1 \
  /nix/store/ns0rngk1yyfc72h86nhvwf09snc8fz34-arcan-0.7.1-man \
  /nix/store/hl2di4v2ljv34ykw4cpqmg2g85nczmwm-vlc-3.0.24-dev \
  /nix/store/gak9j0g6da7q4spc54q6sx6kwp55p4k0-phonon-vlc-0.12.0 \
  /nix/store/dk68rxw7bxrl919lf9xq8fpximm4vr45-obs-dvd-screensaver-0.1.0 \
  /nix/store/z1ymdy5lmkj3yc88z9fmiz03nh0h8c4c-arcan-0.7.1 \
  /nix/store/lmxxcmyv1ihmwq1xkmxhad8cfzvv9m47-obs-livesplit-one-0.4.1 \
  /nix/store/7mq9sv05cz0p4i7ifmxpnxw7lxfbs9di-obs-scale-to-sound-1.2.5 \
  /nix/store/8nph903ahyqr04lmv5cq44g5yvvdwg60-libvlc-3.0.24-man \
  /nix/store/n6wm4vw3ij8visr982ivgzydvi7pz1b3-obs-vaapi-0.4.2 \
  /nix/store/ndm0vs71c15n2pyxbpn0zf6rycn42d74-megaglest-3.13.0 \
  /nix/store/f3b7hrfl5gz4l5sqqjh6p5jn6z8fg3ri-obs-vintage-filter-1.0.0 \
  /nix/store/ky028bxrnf1di0d7wp9b7qflbln5hnkf-elisa-26.08.3-debug \
  /nix/store/igjmssipfrvhdymg2bk023w8caicjlnr-libvlcpp-0.1.0-unstable-2026-04-16 \
  /nix/store/pqmkqsbg747qdwdhzifz4p9srn31icfr-obs-shaderfilter-2.6.1 \
  /nix/store/xw7v55i7kazg6lg2vzm80h4cwlc4g7xp-python3.13-python-vlc-3.0.21203-dist \
  /nix/store/i2495nz1jp6ihavqxb607jdkw4iw7zwh-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/j0a60db9vxzf0c8dhgdris11gvq2xkym-obs-markdown-0.3.1 \
  /nix/store/062cx1ia2ap8bz1h3ijcppf7jki8fqph-obs-gradient-source-0.3.3 \
  /nix/store/pbl9wx5m5vmz4sbbql8aa9bkpcl04hf9-obs-rgb-levels-1.0.3 \
  /nix/store/45l7jywn8srnvp1qpbd9dxmjg9l2kakn-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/j57xa64fn4gwlc635ffarp94zqffais4-elisa-26.08.3-dev \
  /nix/store/pcvs8nm61bvi9nikr08zdk0a0djy9xqc-obs-input-overlay-5.1.3 \
  /nix/store/5nywjdjrpjqbk0yyf43wary51vz2shca-gemrb-0.9.5 \
  /nix/store/w69wnqxs8plqg0wqzwa761w1l4qiwgmg-obs-recursion-effect-0.1.0 \
  /nix/store/vrp7n5gwxf7vpy28rdjg43shpa3mis0c-obs-color-monitor-0.10.0 \
  /nix/store/bc1vcj0f8ikq76gvqk6412w25n3vfvs2-wlrobs-unstable-2024-12-24 \
  /nix/store/4j74jrpzmrahs5fdj79glxyqy0aj8dpg-obs-browser-transition-0.1.3 \
  /nix/store/1yp0qh23xps3r91gg9x6jm8fdmpmsm7a-pympress-1.8.6 \
  /nix/store/mg8f20kvsp43m982m59kfxydm1as0193-kasts-26.08.3-debug \
  /nix/store/hsgv1667m3qxck1kfvd71bj69iyfg2wk-obs-scene-as-transition-1.1.1 \
  /nix/store/xx1f9p2ih4g2j2p48msi62lh4rjm215d-libvlc-3.0.24 \
  /nix/store/vass7rx69vj84aq1h8lqm1cfd57dvlgm-pympress-1.8.6-dist \
  /nix/store/zxavbq74jxbihkynncz1rnh39j263qmm-arcan-all-wrapped-0.7.1 \
  /nix/store/ds1d4pp6d41yif2igfh89cdgsl9cj181-phonon-vlc-0.12.0-dev \
  /nix/store/y6lg3lpfn6k1lbli5w38d261i66g4i86-python3.14-python-vlc-3.0.21203-dist \
  /nix/store/dc1vilssa4b3gilg4i9698vhaq39kf7w-obs-plugin-countdown-2.2.1 \
  /nix/store/q30f82sdn549jacgs47lg5d17y9jnk83-obs-text-pthread-2.1.0 \
  /nix/store/k2vai0j4yqiz8k5m7aqslc1nlqc05y8x-gopro-tool-1.18 \
  /nix/store/vx14xwdxp3mgi4562bxxmr1mvv9k55jx-castero-0.9.5-dist \
  /nix/store/n8363j3r12bix9g9h0q7zgx0xz5rk90f-obs-gstreamer-0.4.1 \
  /nix/store/722k5pyhmidkq7kyvp0wd1aq1242iaxb-cantata-3.5.0 \
  /nix/store/8rbghg59i4fqy6ad72imr5x2yzx4wjy9-obs-mute-filter-0.4.0 \
  /nix/store/y6mar91q1zljkqd6j5grc9mnwayays7m-distroav-6.1.1 \
  /nix/store/hhzkd7zjdmwsllkiv6r66bqaxzhkwmb5-arcan-0.7.1-dev \
  /nix/store/6hla02gra5k6dxv9yifcyriv8r9fz984-xarcan-0.7.1 \
  /nix/store/8wyxaicmjxkkmv13a05yyi515wg7lwkn-elisa-26.08.3 \
  /nix/store/iaji84rgz7vgjgfd0lzxvymala0hid46-obs-aitum-multistream-1.0.10 \
  /nix/store/i37ywr8fmwvi8ianj5s785paz3kw4z4j-obs-studio-33.0.3-debug \
  /nix/store/gz1ym39xzhibsmrxsk7lmvmlb5mfjg3v-arcan-wrapped-0.7.1 \
  /nix/store/a492p33dy8cd68p02qjixypnk5ddlwhd-obs-backgroundremoval-1.4.1 \
  /nix/store/0dxb0qyf1f6hjh8qa40n2hibszijyq88-kasts-26.08.3-devtools \
  /nix/store/5cs8dj3x1sl0ikyz9hpw80q1si7icf30-phonon-vlc-0.12.0-devtools \
  /nix/store/lhp9iq0cwy3klxyw0q0l11hvks8yl3kj-libvlc-3.0.24-doc \
  /nix/store/5qmfr4s5k6a32rzwdv0gdkgmdkbrkbpc-obs-advanced-masks-1.6.1 \
  /nix/store/ax4px68ymk6n98f14skgkc5grf2qlkz3-castero-0.9.5 \
  /nix/store/19vd8s1h4q86fy414ziyz2ij5aad65y9-vlc-3.0.24-doc \
  /nix/store/i8lib1fm0bfhbhzy9nil8czchr3r3l5q-obs-composite-blur-1.6.1 \
  /nix/store/93kkg2j2dxzi66q1kcmcpnc6c18clyzm-obs-bilibili-stream-2.1.6 \
  /nix/store/q07ij9slzsz1nx75vprsf3nhw0jv21xr-phonon-vlc-0.12.0-debug \
  /nix/store/6w83jrh47hxmr3psp5xnszajwrl771qy-obs-vkcapture-1.5.6 \
  /nix/store/v9rc4h955mbqhknvncczw64ak167dlqp-advanced-scene-switcher-1.37.2 \
  /nix/store/h0m5p7iirhw1zr19cfm2k2wydykm86gd-obs-vertical-canvas-1.6.8 \
  /nix/store/yx5ics0mpl86w0n93lw9lwki9913nidq-obs-studio-33.0.3 \
  /nix/store/biwgi1nyf36l00l39clkgj9icj0lc8l5-libaacs-0.11.1 \
  /nix/store/d7mqgxa390ig2acbiv2zn1khgi6s8n7z-obs-pipewire-audio-capture-1.2.2 \
  /nix/store/5gifqcrxmh74svzblz4ngshh1z2hrgmp-obs-noise-1.1.1 \
  /nix/store/nssp6gy6rdz48fzy8v8jipxsb0lvz5b8-mfaomp-0.4.3 \
  /nix/store/7pvhaxwcmpr3xvhsmxg0fam6pm1q0ddb-obs-retro-effects-1.1.1 \
  /nix/store/mdn9w5xqhw3pg963s2s1hs4s2xd3clxm-durden-wrapped-0.7.1 \
  /nix/store/f9kmk35knkircfisf066lhl1s1kz496s-kasts-26.08.3-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rn5lwrz7pnv3jqvnx6waavanx9bk0nr6-libaacs-0.11.1 \
  /nix/store/xkph97pkrfcyvh7prsfq626wnssaf9mj-libbluray-1.4.1
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ideamaker
- kphotoalbum
- castero

  :white_check_mark: 83 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- cantata
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- libaacs
- libbluray-full
- libvlc
- libvlcpp
- ctune
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- megaglest
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- reaper
- vlc
- vlc-bittorrent
- xarcan
- obs-studio-plugins.obs-vkcapture

---
### `aarch64-linux`

  :x: 1 package failed to build:

- kphotoalbum

  :white_check_mark: 82 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- cantata
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- libaacs
- libbluray-full
- libvlc
- libvlcpp
- ctune
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- megaglest
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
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
- obs-studio-plugins.obs-stroke-glow-shadow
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
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- reaper
- vlc
- vlc-bittorrent
- xarcan
- obs-studio-plugins.obs-backgroundremoval
- castero

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- libaacs
- libbluray-full
