From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaacs: 0.11.1 -> 0.12.0
Date: Sun, 25 Oct 2026 07:52:53 +0000
Message-ID: <543100.c6395090017@nixpkgs.nixlore.dev>
In-Reply-To: <543100@nixpkgs.nixlore.dev>
References: <543100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543100#issuecomment-6395090017
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 543100 --eval local`
Commit: [`6c629af382a9910b7ba5ef75feb1b594d701d9e2`](https://github.com/NixOS/nixpkgs/commit/6c629af382a9910b7ba5ef75feb1b594d701d9e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c629af382a9910b7ba5ef75feb1b594d701d9e2..pull/543100/head))
Merge: [`7be3a7d0de4824423fa7606261eb2f637d242a7a`](https://github.com/NixOS/nixpkgs/commit/7be3a7d0de4824423fa7606261eb2f637d242a7a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40162265466/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sgxhxnhzgaan60j2g2sb6c14liq1mdnc-obs-recursion-effect-0.1.0 \
  /nix/store/gbfins84g0kaj2yggnaa6za0lac8zxsa-phonon-vlc-0.12.0-devtools \
  /nix/store/8m9lablvik5185rik5rf9994xxmd42zw-obs-rgb-levels-1.0.3 \
  /nix/store/06hm9nvqva50cjp2ypm1wr5szm0f8smn-durden-wrapped-0.7.1 \
  /nix/store/x4mnxrjwgpdip8d99dq6mzbkswmq36qd-looking-glass-obs-B7 \
  /nix/store/gbydbh3v34xxwp0jz5h0zz3k49icpg13-arcan-all-wrapped-0.7.1 \
  /nix/store/fqfvs3g1nh11rwkalw29qcd5hj2d7yaz-obs-scene-as-transition-1.1.1 \
  /nix/store/ryq9zgv0dg51c6vz7fkq4f64rklgmj4v-phonon-vlc-0.12.0-debug \
  /nix/store/9d2326lfpk8gpfiz2qjns3c0sayysplf-kasts-26.08.2-dev \
  /nix/store/r34yaasg1x3wvslr4bm0vvi39i7d3wgw-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/3y9d4zbx9irnq4sccxb3paicfc9s7y2s-obs-vaapi-0.4.2 \
  /nix/store/5wk81rx6fxx76s4vss8h3fvyfzf06fqc-obs-composite-blur-1.5.2 \
  /nix/store/8b2fxw7r1xagyx31s6k6ihh4lhng2ssm-libbluray-1.4.1 \
  /nix/store/vyfiinp6pfa03hh046y4lv6cqimy240g-libvlcpp-0.1.0-unstable-2026-04-16 \
  /nix/store/f8dz6bdsad2fv21524z185rrxblahihd-waveform-1.8.1 \
  /nix/store/f123plzabxx410i88nz7hyn0a7mijh6j-obs-vnc-0.6.2 \
  /nix/store/bc5km11pi4bjkg0q2ym2f9f26mywfgzv-ctune-1.3.10 \
  /nix/store/c788nwpxy4j3qd62zkglasp0dfah887d-mfaomp-0.4.3 \
  /nix/store/fpq4av3n4l15ark828kas45cj66cvgvk-vlc-3.0.24-dev \
  /nix/store/lw23fpdzzzyxk345f6d7769lzci8ai0p-libvlc-3.0.24-dev \
  /nix/store/wpi6dc4phyhqk3z614rn97wjf6qpk4dv-obs-vkcapture-1.5.6 \
  /nix/store/6ssmdpg4dwwh4a29vsr5np41b1np0pmh-obs-freeze-filter-0.3.5 \
  /nix/store/q06qqb6iid033256brcawm3bbizkvysv-libvlc-3.0.24-man \
  /nix/store/9ksinh202gk79xr4x7zshyy5jyr7ni7j-megaglest-3.13.0 \
  /nix/store/4zii3ymxbi89k8lzik38pbb3qlh7y6r5-phonon-vlc-0.12.0 \
  /nix/store/m48q4hgyi0pln3jbbbgm59wmi8apq50i-gopro-tool-1.18 \
  /nix/store/6jh363pbmka9ljjpbnc96rjzr8v2kq5a-obs-vertical-canvas-1.6.6 \
  /nix/store/qf2yw3w4ybysghs642d5wmf18aidb8wp-vlc-3.0.24-man \
  /nix/store/fi3a8iknfjc04524rmia1649x5zvkzjm-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/8ngb1bd35zp7d1vp4x5w03pjlvwqhdb1-libaacs-0.12.0 \
  /nix/store/ph0zfksvb2vqzi3wimakhc03finvxa8r-eaglemode-0.96.3 \
  /nix/store/gcsvvmghk4g1aqjrnsd7vfzr509ki61l-obs-text-pthread-2.1.0 \
  /nix/store/73f56pjcyj2kw3aw1p11gb6nq5yg57kr-obs-studio-32.2.2-debug \
  /nix/store/clmrh6djv67fn9kixrxgr6s5j2xn4a08-obs-input-overlay-5.1.0-unstable-2025-09-23 \
  /nix/store/lh3q5mch73xzv1vlkigpldb5yk1ir7yz-vlc-3.0.24-doc \
  /nix/store/kwsqj6nfn1fq66xfzcp09g7wwqq7m1cc-obs-aitum-multistream-1.0.7 \
  /nix/store/shmh88y37bvzp004wss21bjki287b2pf-libvlc-3.0.24 \
  /nix/store/pcgny751ykzcbc9s2d2a0i2spb0xl4vv-python3.14-python-vlc-3.0.21203-dist \
  /nix/store/8naih1vb6m4wa7m5qdscxb46ga3gy6h3-obs-gstreamer-0.4.1 \
  /nix/store/q87vkybxsjgz9cxh20z4fqyjnzd15b55-kasts-26.08.2 \
  /nix/store/qkwqvxl62jj6fsy7xmianyp7yifdzkv2-obs-livesplit-one-0.4.1 \
  /nix/store/8lrccha9pc48p521wgfgwqihws0x289m-obs-shaderfilter-2.6.0 \
  /nix/store/1c83zwzn9z8jgy83vf17mj9gj6hgs6hv-elisa-26.08.2-dev \
  /nix/store/0l1rhy68n3w80b8ars2j7x2znb5z1n37-python3.14-python-vlc-3.0.21203 \
  /nix/store/jh13kzp1fnbg18s5nvdvvky1zwqx8cxp-obs-vintage-filter-1.0.0 \
  /nix/store/acmza43nlkzjcmv5aj52b2h64si4kwwj-elisa-26.08.2-devtools \
  /nix/store/a1zlps6wfyshskhivikirpfryf65nv5c-arcan-0.7.1-lib \
  /nix/store/mdnpwhkam3dpgx4c4lmgps4gnrdg9b9l-gemrb-0.9.5 \
  /nix/store/s238cm479palprjc9c4qy6vp1ibkn51r-kasts-26.08.2-devtools \
  /nix/store/00b3d8chg4slbkvdkpbk5vscw18hln3c-python3.13-python-vlc-3.0.21203-dist \
  /nix/store/iqbwqss7lmiw3zabbjgr929kkmv68ilp-python3.13-python-vlc-3.0.21203 \
  /nix/store/wb6w4vnzsbwxbpmr8i2mxy4r8x4923ql-obs-mute-filter-0.3.0 \
  /nix/store/f28vbzj8vlfwdq8r7cj3pn5mz2pa0wp1-distroav-6.1.1 \
  /nix/store/s0jb5n7hsc5hpaxvl0mdpj0rpfs53g9p-obs-browser-transition-0.1.3 \
  /nix/store/y4d4lcfw844vnnihsfa5pf1hay26y23k-elisa-26.08.2 \
  /nix/store/ds7n9xs0ln3bbgzp4wjhp591hlbis141-obs-command-source-0.5.1 \
  /nix/store/xgdh0qk3210qs4rg0kygzqim91m4nxnv-obs-tuna-1.9.11 \
  /nix/store/j0viz1wzqq5q43hxpx1qqcql5x3fdjyf-obs-wayland-hotkeys-1.1.1 \
  /nix/store/s4xyr8dbr1gd5jvar64sqni808jq1irl-arcan-0.7.1 \
  /nix/store/92y5igc0fbkrkmsyixrqgn75xkla37x3-libvlc-3.0.24-doc \
  /nix/store/bgzb05dx5v57679x60ndllxnlk9b7plf-obs-gradient-source-0.3.3 \
  /nix/store/ilbc97j2sanwmb0mb4lbm56ylx33j22x-prio-wrapped-0.7.1 \
  /nix/store/ldzx9bimqxq82mp137yi0nyf2jk93h9b-vlc-3.0.24 \
  /nix/store/k79a9dlvi2pp76adaby6i14dcv7yknga-arcan-wrapped-0.7.1 \
  /nix/store/d6pwf2wnj8gs6ylrzpmb6296hnavi1yv-obs-media-controls-0.5.0 \
  /nix/store/c7khilldi9y980wy8lbf7mc2nvf2dbs6-obs-plugin-countdown-2.2.0 \
  /nix/store/ll8ca61rg2pm7jnjaldhzd6rf21jhnc5-obs-source-clone-0.2.3 \
  /nix/store/lrvpi742451vh8ckqhfzcjin1zlv9pb9-obs-studio-32.2.2 \
  /nix/store/g6443hxd0j7klz9c6j3nk33hp7dr40lb-cantata-3.5.0 \
  /nix/store/n41rz9lyj2rvlc2ymn356sc44cra49gv-obs-color-monitor-0.9.6 \
  /nix/store/nqnapc6biy6rflcwc5s8skgmk9h1hsf3-arcan-0.7.1-man \
  /nix/store/jmrl1zhs0f163bkdfckmp362nlcildlh-obs-scale-to-sound-1.2.5 \
  /nix/store/yb5bb9chr6zn9l5jz99lip6gp3gmr68s-phonon-vlc-0.12.0-dev \
  /nix/store/8bmxan033jcn7m44apcqiprbqnddpijl-kasts-26.08.2-debug \
  /nix/store/nkv8g4iswrihgj56v2bd8radm3vwlyrm-obs-bilibili-stream-2.1.6 \
  /nix/store/ls3rqi4lvr8p7z01fqn33gb4r88qcw2g-reaper-7.82 \
  /nix/store/v020ha5hcs2y8a1j0abh7d1ja3cyp4l1-xarcan-0.7.1 \
  /nix/store/ghwya8g24c3h8ijylminwh1arnhjpcf2-obs-dir-watch-media-0.7.0 \
  /nix/store/zczdzmys5h7v3grs34pigfi0js6zz41h-vlc-bittorrent-2.17 \
  /nix/store/95m5b2ybn8nxr5dg0q65wm67shasapsj-obs-source-record-0.4.8 \
  /nix/store/6wf1sjrsv95yi5i1122ydhqfap66fxpm-droidcam-obs-2.5.1 \
  /nix/store/yvfk7vcws975fy1k002g9hrwa1zf10mf-obs-hyperion-1.0.2 \
  /nix/store/znchifin0x2a4qcxkf7c6avvg9ly4l49-pipeworld-wrapped-0.7.1 \
  /nix/store/zib7795dmk40rfcvfmy6srr98x3ljmvg-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/flxlyv555i42jdz97r1zpk0gnhq0xpiq-obs-pipewire-audio-capture-1.2.1 \
  /nix/store/2slk04pyy9xlpyy8f0xxi2kbn8ai129x-wlrobs-unstable-2024-12-24 \
  /nix/store/9fwkh62nfdhy7wrvshg07c6n7i08661b-cat9-wrapped-0.7.1 \
  /nix/store/pksg9hf6bzcn80r0j3b0qv2wh7hh93y6-obs-backgroundremoval-1.4.1 \
  /nix/store/jwxhkidjvz6pdjp98q5i46b4pz4byaim-obs-3d-effect-0.1.4 \
  /nix/store/4nfdaf6pq8amnfqfw09v8a331qk9pklz-pixel-art-0.0.4 \
  /nix/store/i828kwi2nhz1dqkr61dz8pr9p2ci4h8l-obs-markdown-0.2.7 \
  /nix/store/5rz6b2bpq8gl0gg5h9ajh9y02fr1zf25-obs-multi-rtmp-0.6.0.1 \
  /nix/store/f2saw0jw84hn1zdk52z9gmbpjm3wsd9g-arcan-0.7.1-dev \
  /nix/store/mdvpn2cv49f9lci6vccv7bk0j9qqk5bh-obs-teleport-0.8.0 \
  /nix/store/5h32xjnzp3cmzd3d1lzw0sa075baa7mw-advanced-scene-switcher-1.36.1 \
  /nix/store/vzp9jxwabfr88jy4qfl4v3y2z4ajrq6r-pympress-1.8.6-dist \
  /nix/store/h5sv6m0nh32brcmdk87wjzy43xs0vwz1-obs-websocket-4.9.1-compat \
  /nix/store/406mwm43ax3lycqsif46i71pz7qmgck8-pympress-1.8.6 \
  /nix/store/i9fzadxpqyz4l2p1g4llv3k4xyj3mcql-elisa-26.08.2-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lf1p1hv1zcgnfghcla2lzy02ap5iq6lg-obs-composite-blur-1.5.2 \
  /nix/store/4y0vccdr2y5rxv30lcj9lldm4nylnyad-obs-websocket-4.9.1-compat \
  /nix/store/0k6vbzxkkm18kqwlpzxl3fcqjps5cryl-durden-wrapped-0.7.1 \
  /nix/store/x7ffmv1bdn5qsq83caqv8yz76dl8p22c-obs-vertical-canvas-1.6.6 \
  /nix/store/5ygwcblqxpx61w9x4ga4dxh16bxwrlh1-arcan-0.7.1-man \
  /nix/store/9p02cn90fynvkm0bzyj7s87z1dghd5d4-obs-input-overlay-5.1.0-unstable-2025-09-23 \
  /nix/store/g6ywfd47cvy8kdfkyinr00mc5ghsqn2w-arcan-0.7.1-dev \
  /nix/store/9qj4f8rhi1qn2payakdnmdm0kca4b44h-droidcam-obs-2.5.1 \
  /nix/store/q0j7advnbh3ipi1vmkfigrlxfzabv3lb-obs-bilibili-stream-2.1.6 \
  /nix/store/qg75s3vlyjgfadi11xmdbw77d5z6al16-elisa-26.08.2 \
  /nix/store/1mrpcbvbk24lwfqgqcm5sybz2y68yapg-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/p9jp27d1ggkghsayaknj6gwp86m9x5k9-pympress-1.8.6 \
  /nix/store/fmj01bp6ccv75pgpkl4wbnxhzg5wmsii-python3.14-python-vlc-3.0.21203-dist \
  /nix/store/96ydwbwi34qrkyd8i14yw24lcdj2m9ll-arcan-0.7.1 \
  /nix/store/v4nzp7c9c02gn7lby3izxg4h2cdsppgx-obs-backgroundremoval-1.4.1 \
  /nix/store/7fzw2k0dklgvgndwh3r4w8ak2i3l4hf4-castero-0.9.5 \
  /nix/store/j9v986wlsy65nbgm6k4bb5wzlhrk23yw-libvlc-3.0.24-doc \
  /nix/store/gzfz5ichvp6djh2ld0wnsaa5svxyvdhw-obs-mute-filter-0.3.0 \
  /nix/store/c00dzl97gv8kjwfvdlswzybzcp34dvic-obs-hyperion-1.0.2 \
  /nix/store/wd8fw53gx6wg9c3nddk9nxr1ci47g43m-libbluray-1.4.1 \
  /nix/store/p9dy7870fy0a8hjwwfxh7bwv5v4y2dcl-obs-3d-effect-0.1.4 \
  /nix/store/x66hw8aapcrdnm71bjpfkbb2z95vrwhm-xarcan-0.7.1 \
  /nix/store/fkwndjwgfh44ddvj4g709qay9ik7g6q4-pipeworld-wrapped-0.7.1 \
  /nix/store/ky6grd7kbv1f015d3r1c462cgvssvakg-vlc-bittorrent-2.17 \
  /nix/store/rc1yqw404pkhczb9xnjzfpfxrzmsh97a-gemrb-0.9.5 \
  /nix/store/l88198w6dv67xj36knryf6vcxa6jr95h-obs-scene-as-transition-1.1.1 \
  /nix/store/r3822sj2bj2mky11f9sjgfg1kp5nri1r-python3.13-python-vlc-3.0.21203-dist \
  /nix/store/3l4qgfab5dyyihhnirq82kdrnayz1ib7-kasts-26.08.2-devtools \
  /nix/store/csqjqqq508a8qbj56fgbx0phdw3nfxc4-phonon-vlc-0.12.0-dev \
  /nix/store/605nl1gzp6ay9sl5f4ln43axnbmq7pxx-kasts-26.08.2-dev \
  /nix/store/sg7p7frjkkmvn8fhbjql5pdcnvjd5x79-libaacs-0.12.0 \
  /nix/store/kgp2dbd98g523yh17wbqv5j3r05zhs8j-obs-gstreamer-0.4.1 \
  /nix/store/52w5bf3j71qbfd0r9jb11p2p4488wb1f-obs-vaapi-0.4.2 \
  /nix/store/m0sw1zmixsa7wb65ff394v79axygi1an-obs-plugin-countdown-2.2.0 \
  /nix/store/d3ap24gdksag563d55h8kby0jzk2g5zp-obs-vintage-filter-1.0.0 \
  /nix/store/wfaz1hqyc78v1zi1ysfnkz33q2mv0mwa-obs-multi-rtmp-0.6.0.1 \
  /nix/store/8574kgg4awy8ha6crl6gfsp25ymh78di-obs-source-record-0.4.8 \
  /nix/store/s708ddcb756vwg0ppk7f0c3b9lgrvpi9-libvlc-3.0.24-dev \
  /nix/store/b5wkqclkkin53020dfxl632f8q9bsi47-obs-media-controls-0.5.0 \
  /nix/store/yl53acb4qjgan84xxzfrxi59hsg9wd5f-castero-0.9.5-dist \
  /nix/store/mkf90g2c60l0syv1lzam5xwdzisx8w5i-obs-color-monitor-0.9.6 \
  /nix/store/5gx2byv8s4wi0p7qll6js7ij10w3a96s-obs-studio-32.2.2-debug \
  /nix/store/q07ll033ph3f4pjbvhycns6x0dag1vkm-vlc-3.0.24-doc \
  /nix/store/wp3qbvrfwi5kvz3a5gh447drfx11yadc-wlrobs-unstable-2024-12-24 \
  /nix/store/19yf81vpxa8fvi5bgf1z175m3qip368l-eaglemode-0.96.3 \
  /nix/store/3a6n8jqfn9ggcwnf15151iw8cfy88c16-obs-gradient-source-0.3.3 \
  /nix/store/r9zpgpcj7rw218m7yn02ngrhzciyjmfy-obs-text-pthread-2.1.0 \
  /nix/store/h9br6q68fzl55x66wr6indq01ndwmhsy-libvlc-3.0.24 \
  /nix/store/2mr7knad9hq5a108jnslfxf9mc4g21zi-python3.13-python-vlc-3.0.21203 \
  /nix/store/4xplkb290rr4aiz0qyckhws4brgvvar0-obs-scale-to-sound-1.2.5 \
  /nix/store/pr8xfgh6s641fanc59w6wssf0m9lg76p-obs-aitum-multistream-1.0.7 \
  /nix/store/95y63056akbvhkagvbx5c12g75si5w0y-obs-pipewire-audio-capture-1.2.1 \
  /nix/store/4hl5c76xnrv9r5pfxan7cbjn6dcx1ykq-vlc-3.0.24-man \
  /nix/store/jjq5v0qh6qvkfhhgbwiv7dkjcm46swz9-arcan-0.7.1-lib \
  /nix/store/qh578g0a9rfi3y5hvzxd0qdkr8mr20kj-obs-studio-32.2.2 \
  /nix/store/rqba3kfpz3gvd34mgfwa0gw817cmqa7g-obs-vkcapture-1.5.6 \
  /nix/store/dma1b28fm1ll6yihcffhri5qrlxnnsl7-cantata-3.5.0 \
  /nix/store/kf7cajrz58m0p1lfvb8wflaw00b7fdjb-obs-teleport-0.8.0 \
  /nix/store/dd0531qnm9gf9hg5kq212l831z55f65n-obs-browser-transition-0.1.3 \
  /nix/store/mhvxj9s2q6crac4k62l26ikvyl9b8vqs-libvlcpp-0.1.0-unstable-2026-04-16 \
  /nix/store/db8dwfj6vyax2awrjkzjva06dgyac3kc-advanced-scene-switcher-1.36.1 \
  /nix/store/nl59iy3kzv9f3g67k3nyc7cgi4c9famd-obs-shaderfilter-2.6.0 \
  /nix/store/bnrdkq6ah6sz0xcd113vd370bfhaqbqk-distroav-6.1.1 \
  /nix/store/lwlgfdhinfr7qfv0da466gx7hllh6c6a-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/3c3bzrbjc434f8b4dagm7xr0adfm7k8i-phonon-vlc-0.12.0 \
  /nix/store/hl9d1j83915gl2p9sbynb1sky2yhbv3d-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/bgb8ahwfxw8yx5hagy9i5f4lg5a0p7w7-libvlc-3.0.24-man \
  /nix/store/b9kfllib0wibbvhgzpq1z40scm4sxhjh-elisa-26.08.2-devtools \
  /nix/store/zsdbndnhj2v5y4i5rwx4hnfyxhns8rqa-obs-vnc-0.6.2 \
  /nix/store/zc4d7pn9484k9kisg42n3r1yn82yyi16-obs-livesplit-one-0.4.1 \
  /nix/store/s6wsprk8d5hwfhh2wy66ah40c17l12fi-elisa-26.08.2-dev \
  /nix/store/3n4ihvf7j8zkmmv0zjxcvw67d85qiw3f-ctune-1.3.10 \
  /nix/store/bj2mgz9kmk956fd4q85l2zagvxfmfgk2-phonon-vlc-0.12.0-debug \
  /nix/store/nnqpsx7h3xfbjq8wykq89jan9zsfhn63-obs-freeze-filter-0.3.5 \
  /nix/store/vgjpsnxd9ykrazzh7b27pkc7rx4ysmn0-obs-dir-watch-media-0.7.0 \
  /nix/store/aa7bl8k4f9bdbdmgcs4cpr1nzfj17d2v-obs-rgb-levels-1.0.3 \
  /nix/store/ls6rhc08wzjijvkslkdrhpjwvsf7b1j1-arcan-wrapped-0.7.1 \
  /nix/store/sa3dknz3y5gzqw3i3cznkr87p9hv568j-gopro-tool-1.18 \
  /nix/store/q9dwrk5am2b1hibz4w2fqf87w6sm35nj-obs-command-source-0.5.1 \
  /nix/store/wzbsga08w11jzcamzscd07dcpcjin530-vlc-3.0.24-dev \
  /nix/store/jqf6dsnwwbnw8plys2xlmdp18snz9k9d-arcan-all-wrapped-0.7.1 \
  /nix/store/f7lilkqx2snccfawy8xs9gcxgn290riv-obs-wayland-hotkeys-1.1.1 \
  /nix/store/z3qswpcrsy3r59gjzbh18lbfjl9kjqss-pympress-1.8.6-dist \
  /nix/store/gdcs1c05vbkssfydy93qfp98q0l8xsk2-vlc-3.0.24 \
  /nix/store/w2kp1di86nzgwa669rg5xssrpf4vp8jb-mfaomp-0.4.3 \
  /nix/store/9ivj8a4nkb1xz1qhxk5900szg4j4384j-obs-markdown-0.2.7 \
  /nix/store/99d2fdc8mrrh9a1f2c870qin96hm3j95-phonon-vlc-0.12.0-devtools \
  /nix/store/mp31cfxhy7idbcv9jbdgaj7yhd3ikzm6-reaper-7.82 \
  /nix/store/vikvc7v2k4yvi1x85758l1vzidq3n3fz-python3.14-python-vlc-3.0.21203 \
  /nix/store/kkml0zgj2knazrb2dqsk1222crrbl7hf-obs-source-clone-0.2.3 \
  /nix/store/6jfr7agd7cp4prnv3li0wphscrdx472z-pixel-art-0.0.4 \
  /nix/store/zxvm5a11qbj2a2l4c1046ilf373p5zk0-kasts-26.08.2 \
  /nix/store/qil2n183bi39kml00wnaknvjjg4397sr-kasts-26.08.2-debug \
  /nix/store/z0gkdxj8qdy6lx2cw3zxvfwr14z0pjz5-obs-recursion-effect-0.1.0 \
  /nix/store/ci41r0c3gcg81ymb3l556qgyjs1yippj-megaglest-3.13.0 \
  /nix/store/cc6zha4xrx33b6gbq163g9cw7fv6nx33-cat9-wrapped-0.7.1 \
  /nix/store/5x9zpjvjm5krgbmcp86y3kr58z5ikahg-elisa-26.08.2-debug \
  /nix/store/7gi61z8nvhxhmcmqdbf57fd00nxh235h-prio-wrapped-0.7.1 \
  /nix/store/qq1wqgb4gr1ms2i8q47rnnn3jhf4kpb9-obs-tuna-1.9.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0z86chmnaqkj6g0wjp1870zwkf9kkar1-libaacs-0.12.0 \
  /nix/store/gvk9jl9ca98f0mmzynz3kwff4g23sh59-libbluray-1.4.1
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- animeko

  :x: 9 packages failed to build:

- ideamaker
- castero
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- kphotoalbum
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow

  :white_check_mark: 77 packages built:

- arcan
- arcan-wrapped
- arcan-all-wrapped
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- cantata
- kdePackages.phonon-vlc
- kdePackages.kasts
- libaacs
- libbluray-full
- libvlc
- libvlcpp
- megaglest
- mfaomp
- kdePackages.elisa
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.distroav
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-hyperion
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
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- reaper
- vlc
- prio-wrapped
- vlc-bittorrent
- xarcan
- obs-studio-plugins.obs-vkcapture

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- kphotoalbum
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow

  :white_check_mark: 76 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- cantata
- kdePackages.kasts
- kdePackages.phonon-vlc
- kdePackages.elisa
- libaacs
- libbluray-full
- libvlc
- libvlcpp
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- megaglest
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- castero
- obs-studio-plugins.obs-hyperion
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
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- obs-studio-plugins.obs-pipewire-audio-capture
- python314Packages.python-vlc
- obs-studio-plugins.obs-vkcapture
- vlc
- vlc-bittorrent
- xarcan
- python313Packages.python-vlc
- reaper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- libaacs
- libbluray-full
