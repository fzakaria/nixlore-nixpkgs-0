From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libebml: enable strictDeps
Date: Fri, 04 Dec 2026 11:06:03 +0000
Message-ID: <597415.c7409632537@nixpkgs.nixlore.dev>
In-Reply-To: <597415@nixpkgs.nixlore.dev>
References: <597415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597415#issuecomment-7409632537
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 597415`
Commit: [`db9f3675aecb81adcc627dd2bfde389f08115e4b`](https://github.com/NixOS/nixpkgs/commit/db9f3675aecb81adcc627dd2bfde389f08115e4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db9f3675aecb81adcc627dd2bfde389f08115e4b..pull/597415/head))
Merge: [`5f775cff5570e2084c3c25be9a3f3f763940b8dc`](https://github.com/NixOS/nixpkgs/commit/5f775cff5570e2084c3c25be9a3f3f763940b8dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47301044966/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjnpqsp5665xafdrgb6y79d49hhr5c9n-obs-browser-transition-0.1.3 \
  /nix/store/paddcmj6fmn2z4wkgj1v9jrm2rrpw7md-libvlc-3.0.24-dev \
  /nix/store/b3n62z3l7jd5d4383b4idh47bn0apwwl-python3.14-knowit-0.8.0 \
  /nix/store/z2vv3fa0dz7vh8y42azg3w169pizsyyh-obs-composite-blur-1.6.1 \
  /nix/store/s4jz4hgm45h36cy7yj0lcvdmyajm6vv4-megaglest-3.13.0 \
  /nix/store/j38m1k4xpz48g0fxzpwq0cj97v01rmm5-obs-vkcapture-1.5.6 \
  /nix/store/sxd53csx2d3ypjh77y3gjj36sxfaiv8j-libvlcpp-0.1.0-unstable-2026-04-16 \
  /nix/store/2vrwrhga2164nmg12jyz3a5addd3yn3w-obs-media-controls-0.5.0 \
  /nix/store/hw3nll4y23gps2gc9df7b57kq6fp9474-kasts-26.08.3-debug \
  /nix/store/pgylx9a2n4jv9l2r209j9ljgikzwpa05-arcan-wrapped-0.7.1 \
  /nix/store/xrr497czfaw8azgl4xdj4dz64x9bwcny-libvlc-3.0.24-man \
  /nix/store/iwjji5pyi753dlyj7azvwqm84x4fvxcl-kasts-26.08.3 \
  /nix/store/21762lp3ninmkbldn9mxbcykafh5f29x-phonon-vlc-0.12.0-dev \
  /nix/store/624pmd1ml1cfldbbb2161gchxcjj9lxm-xarcan-0.7.1 \
  /nix/store/ghssz5blbplahq31h38rf895k0rs9kgj-pympress-1.8.6 \
  /nix/store/k6lvaxzlg83777yzlxap2cvk7qf59xg5-python3.14-subliminal-2.8.0 \
  /nix/store/bnw6jgyq092zwg1flw5ywk7n8vcdccdm-phonon-vlc-0.12.0-debug \
  /nix/store/v4vrxhdyjirjwk8pbyklsd2l4jb55k2a-elisa-26.08.3-devtools \
  /nix/store/90wx9b06xsfv9z3i5pwmilisrxh9js0a-av1an-0.5.2 \
  /nix/store/b3bzbhzblgz44caj2f1ql8gblxqsq2wl-python3.13-knowit-0.8.0 \
  /nix/store/b82l4fj67zlyssixkpr9s49j3d8l6wq4-advanced-scene-switcher-1.37.2 \
  /nix/store/5hdx5mjddr55i6dqb2hyk6l5sljn82xh-obs-livesplit-one-0.4.1 \
  /nix/store/1glhz6cc2p0v93c8apspiyd63ld3jzg3-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/k54094qyh5y9r5qbksmzi9mwb8i6ny2z-python3.13-subliminal-2.8.0-dist \
  /nix/store/4yijk2rpwqnzvg6344nwgclmz21jrrw5-elisa-26.08.3-dev \
  /nix/store/v2hpc9jz8dsk4zw2wlb2a2mn16njzykb-elisa-26.08.3 \
  /nix/store/6j87m283r7y0d7qlisr7rvdi948rfim6-obs-source-record-0.4.8 \
  /nix/store/pfcgmw0iwnpbg8bp14l2jnv23pfpkkhf-obs-advanced-masks-1.6.1 \
  /nix/store/x418wlyciw2y0dfw8iic6160bmm42w1n-looking-glass-obs-B7 \
  /nix/store/wahs07qqj38f5si0h90mwpds33zabd0r-python3.13-python-vlc-3.0.21203-dist \
  /nix/store/33asf7dcq5v13yx2iqbgrw0p1yhsi79y-obs-3d-effect-0.1.5 \
  /nix/store/v0v1l33lxhv62as6jd6md93pwk3hiqmk-mpv-convert-script-0-unstable-2015-07-02 \
  /nix/store/aw462gljydyzrnlb7gwdxm3f0bp3apgp-distroav-6.1.1 \
  /nix/store/9swyjagdvch2mh39109631ska6yx8207-gopro-tool-1.18 \
  /nix/store/jzlc5k8q6jr3ynr5y0rl555i339k7w7v-gerbera-3.3.0 \
  /nix/store/x4m24v04y4ymqyq6hqg174mb63kgz922-arcan-all-wrapped-0.7.1 \
  /nix/store/gbsdknza0zi97b89n8j5cgmq145z3h8g-python3.14-knowit-0.8.0-dist \
  /nix/store/lhkdf2mykz5mwsalvwx66wc024q1mzyi-obs-scale-to-sound-1.2.5 \
  /nix/store/cwnjwhx1jj18cwavv6yfrlyrazyi01gf-vlc-3.0.24-doc \
  /nix/store/x78x845axvd0sdalvbw0axkhy8lbcldp-obs-multi-rtmp-0.6.0.1 \
  /nix/store/lvj690800zxaw2dlspbp3s5zq3dgrv5d-obs-gradient-source-0.3.3 \
  /nix/store/9g2avhmd8x508a26wkzignna623416yz-obs-studio-33.0.3 \
  /nix/store/5gxiv6ja8ap84z3nijxnndfpby3idmf1-python3.13-subliminal-2.8.0 \
  /nix/store/6m0sfwd1366jr7n6alq0j1myg8kxd54h-python3.14-subliminal-2.8.0-dist \
  /nix/store/syy2pmn1g1wq5mwvsffz6ihiiwdnmalq-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/mklb33zpc52ja7vy27l4h128bfi5rphi-vlc-3.0.24 \
  /nix/store/wvsm24dxdcwyzdyny04nw0sls50wfay4-libebml-1.4.7 \
  /nix/store/r3x9z1p0d42fw44z4i5vkjzjnvpp14vp-vlc-bittorrent-2.17 \
  /nix/store/kmdr3hqjqdhxdqbb3xsxvs2py7lb09rz-obs-hyperion-1.0.2 \
  /nix/store/cwqw6yy1vfxr6qnr8w4xqiny1x20z0b1-libvlc-3.0.24 \
  /nix/store/z2161q2wm0m755dkpcnm596826k2kcxy-phonon-vlc-0.12.0-devtools \
  /nix/store/c103z9nmnamlkjb7idv51v3gkgg2nhgp-obs-wayland-hotkeys-1.1.1 \
  /nix/store/5j7bdyc1m19fisdsqbk80mvfrcdlgwgk-obs-noise-1.1.1 \
  /nix/store/fafkhyhm504fly7rar5004iwnxwqlhsj-vlc-3.0.24-dev \
  /nix/store/h41mrhz8p3cld383rjayfyj9jpmghp13-obs-mute-filter-0.4.0 \
  /nix/store/wzi2a20a7m2zy1vbf5mfv9kaqw0qm9vf-python3.14-python-vlc-3.0.21203 \
  /nix/store/3f121il6ap1736f2291wka0imj8n86xw-obs-websocket-4.9.1-compat \
  /nix/store/arldqz4s3gdakgn5gr6xa396vq6hwhml-obs-source-switcher-0.4.4 \
  /nix/store/rwl0km7whavxkcav5l5zm97ppph60x0q-python3.13-python-vlc-3.0.21203 \
  /nix/store/50alvyn3cl67zps6vy3j099aianxllsc-reaper-7.86 \
  /nix/store/pag87an9hrag138c1mf3bd2q4d125bda-obs-scene-as-transition-1.1.1 \
  /nix/store/v7qvsdq1n88rzjs0rpr9lx75bsswsask-kasts-26.08.3-dev \
  /nix/store/rpa304nxm1qacwid5q508jpxrrsk152n-obs-backgroundremoval-1.4.1 \
  /nix/store/w9k07hi5jyy0q2q6vqg0dldqywdv3w9x-pipeworld-wrapped-0.7.1 \
  /nix/store/zhlm7z0ijdacy5apfx4jabpwd76mwy50-wlrobs-unstable-2024-12-24 \
  /nix/store/sfwbj9qd9a083952rvciy0m0mbrr8r88-prio-wrapped-0.7.1 \
  /nix/store/sk5w5xv443xnvyjqzwv6q6p8r56sifm6-durden-wrapped-0.7.1 \
  /nix/store/rwslxa97gh74nf7xzyl1v02mwj3slif5-obs-shaderfilter-2.6.1 \
  /nix/store/sca2c0cjkjb5sk6vmpcicxk49q3ppr3h-obs-command-source-0.5.1 \
  /nix/store/bim0k1bggm9505im7gh0xw18imkqpnj1-mkvtoolnix-104.0 \
  /nix/store/zjxzd5bmwv0jnn1lq0hhkp3iax8rd2vd-ctune-1.3.10 \
  /nix/store/6d2yrfqw92kk7ivff1lw4baljx6nvvc3-obs-vertical-canvas-1.6.8 \
  /nix/store/3yqsdfwsn2frb2vacc7yzzrcd4z6qp77-castero-0.9.5-dist \
  /nix/store/q7q4ydy28z2xhk6cjaqbvjkkpngp0ngs-gemrb-0.9.5 \
  /nix/store/6rarbkwag8g8pfzha8p036zhl6ji90yn-castero-0.9.5 \
  /nix/store/4izxxb8iv36kalq3442jg8cp322307gr-obs-studio-33.0.3-debug \
  /nix/store/n6npm11kafjcl8a32jzfwpkqy82nhsff-obs-vintage-filter-1.0.0 \
  /nix/store/w2qg3p997hnsc79dww6q2pig396s32k9-obs-markdown-0.3.1 \
  /nix/store/gpsf0lj561lxs06dfrscvz316jqsm9wb-flexget-3.22.14-dist \
  /nix/store/1rqzsjgarvp5d2dkbx9ajcpnp1n9wrgw-obs-retro-effects-1.1.1 \
  /nix/store/by0lfg1irmv5zzkp4wd0761j56ig14ri-libmatroska-1.7.2 \
  /nix/store/v7d1ngfvjhc9zznaj4ddhx2rzpqg8kh6-obs-pipewire-audio-capture-1.2.2 \
  /nix/store/3v4iq0r4drf5nmgykj7xd9jn89p7fbl7-arcan-0.7.1-lib \
  /nix/store/wynh8bi817gpvabc5xj90hcfwkcj8zp4-elisa-26.08.3-debug \
  /nix/store/12vklnv795flz1qqiw5bj8qqlm2ajxsb-obs-tuna-1.9.12 \
  /nix/store/aah50fbnfvcc2x7yb0h5057gx1aff842-cat9-wrapped-0.7.1 \
  /nix/store/737anr8z6j2smyy7p6jlyxwg24d3rva3-libmatroska-1.7.2-dev \
  /nix/store/j732i227c6qp8gcrvyyi0y7z9hr61mb8-libvlc-3.0.24-doc \
  /nix/store/m9diqaj1q51w4853q5q61p5ajwx87igk-python3.14-python-vlc-3.0.21203-dist \
  /nix/store/nzbrl68plsq5rmf96zc2c3k6l60grggz-waveform-1.8.1 \
  /nix/store/7f7qfzgms2ymm0gxcc272dl3gvhw371v-obs-dvd-screensaver-0.1.0 \
  /nix/store/d9kvdhqlzfvrgz58a1dp94rqa209d5zy-obs-teleport-0.8.0 \
  /nix/store/95amzzn4swk89qla1y63cpcvr4xdvs0y-tdarr-3.10.00 \
  /nix/store/wrna5h8i0cc9pq2gs593b7b4qq434mcd-fastflix-6.3.2 \
  /nix/store/537x11appy9f3is29br4cn3j19qzxvyg-flexget-3.22.14 \
  /nix/store/wvg4yphj8pz64ag3nxk6b644ikqw34kb-obs-rgb-levels-1.0.3 \
  /nix/store/vpgvqnwx39qm11vz9cwhp36rgz59gnrd-pixel-art-0.0.4 \
  /nix/store/546s0c7i0ilx484221izb8za18l73x65-obs-gstreamer-0.4.1 \
  /nix/store/7hmshnl73dl1bwvas80xmacy4l74ximc-fastflix-6.3.2-dist \
  /nix/store/87l5zhwzicsh6lf4xkpdhkv8jcym89xj-cantata-3.5.0 \
  /nix/store/89cmfq420lijnbm8v3m81qmg4dg7wfxp-python3.13-knowit-0.8.0-dist \
  /nix/store/hm3xdrs85ybcl50zz8b6jylw8nndd89b-obs-bilibili-stream-2.1.6 \
  /nix/store/dfa7l3jfd5x5rp6b238aa4wmfjzvw1nq-obs-color-monitor-0.10.0 \
  /nix/store/xlsxsgh87k7qm1cx602mvmgxv5zyzybl-obs-freeze-filter-0.3.5 \
  /nix/store/xpjilcvpaj0aybh7nifbwdgwzrh8ym1k-phonon-vlc-0.12.0 \
  /nix/store/scm6gsdfz1cj17qcawaycms2hv0zsszg-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/lkv686x3iz7zr6s88wxkdz8k89rd8391-droidcam-obs-2.5.1 \
  /nix/store/q9hl77v64pnxpy3380bckf4gs2v0c0lh-mfaomp-0.4.3 \
  /nix/store/l8l0awlfbpn9d97y8v68zfg265iwl8h1-obs-vaapi-0.4.2 \
  /nix/store/mllixpcjh8ykjj4bdv6hqlxfpm67y52i-obs-text-pthread-2.1.0 \
  /nix/store/5pg8c18ar7xhbdyyva8yml5iv6saq9rg-kasts-26.08.3-devtools \
  /nix/store/jb4y8m31k40114mr8p19r0gbxyi4z7h8-obs-input-overlay-5.1.3 \
  /nix/store/q7jcks8bwnf5w6l0h3xsva8d7zacwlik-obs-stroke-glow-shadow-1.6.1 \
  /nix/store/7rmwpryfnvm29vjiascmpgsf52pg3aca-obs-plugin-countdown-2.2.1 \
  /nix/store/95j8v7d2pjb40p3qgw9hna8k4qg554pf-arcan-0.7.1 \
  /nix/store/dnccwmxfaq0h8dd61avvfffm3nq9lgmp-obs-aitum-multistream-1.0.10 \
  /nix/store/apxqynr9v546yny910si7ybvcqqn9lpc-arcan-0.7.1-dev \
  /nix/store/ml2xclc77v3nr2f0y54jwmi6f04xh8np-eaglemode-0.96.3 \
  /nix/store/aji9s1njrlhbkxwj7vgw0b24m51cczqj-arcan-0.7.1-man \
  /nix/store/xdqrxdhf11gmwp93igxfir7xc2li6gam-vlc-3.0.24-man \
  /nix/store/zwlwxh1hahry9zd649bhq8cs59pnjf7w-obs-vnc-0.6.2 \
  /nix/store/62c8800pmmqw82iyn5rhkhwvxy9pmwv6-obs-recursion-effect-0.1.0 \
  /nix/store/0g6my37azvnnjql6s0fhj8qbv0521140-obs-source-clone-0.2.3 \
  /nix/store/0plx3hjp5sq9xqldq5wmv1gpf6514d4n-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/fh7bqfxf661wa6rry0147ny778y5k1m8-obs-dir-watch-media-0.7.0 \
  /nix/store/j58vrw6yglvn19kqbgrzi273qc635znx-pympress-1.8.6-dist \
  /nix/store/1gcqd9fcki4pvqdirq0i90sapd5ha3mx-mkvtoolnix-104.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vdx3j5wmigbbnjwfy426l8vbi6w0bn6d-reaper-7.86 \
  /nix/store/83cc8xqhvm4yi36vspp6szrpsk2wi5sn-obs-source-switcher-0.4.4 \
  /nix/store/0m3zlfwa55gcdccb8b1lj2qfa6vnq575-pixel-art-0.0.4 \
  /nix/store/0n3jym4qhn7nd7wkkjl0gx3j0nj2iybc-vlc-3.0.24 \
  /nix/store/1gjks90d3msgxpb46x12hiv83rcl00h0-mkvtoolnix-104.0 \
  /nix/store/sg9amhas40pwsf5jmxicb60vb8a3i2zz-elisa-26.08.3-devtools \
  /nix/store/piw42rk3b7al2gsliy4hhyq5m84fxbi6-obs-tuna-1.9.12 \
  /nix/store/v07cjy50dsybab5zrw8i7s0hg0j0g18k-libvlc-3.0.24-dev \
  /nix/store/mcvgmnllzlpgakbxxjzgh18zcv060l9c-python3.13-python-vlc-3.0.21203 \
  /nix/store/w3ygp3819dkr3wy5rzpcgsjy582jygac-obs-stroke-glow-shadow-1.6.1 \
  /nix/store/i21qnvavr4y4cl775d3rj7adgx8x61y4-obs-hyperion-1.0.2 \
  /nix/store/jpn3rrivaddg6ifq04j95axsr5ibaiya-obs-freeze-filter-0.3.5 \
  /nix/store/lbmgfxrbp2bmipwv37zhl0dymwwfw3kp-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/ihz5bvqd0ild22hsakxyij3m3d6b9dw0-prio-wrapped-0.7.1 \
  /nix/store/am443xsqpnghzinx2hr19zp038q72wjm-obs-teleport-0.8.0 \
  /nix/store/4xavd6lv231la28y5m8arx92kl2m28n6-droidcam-obs-2.5.1 \
  /nix/store/qp4ssmpy4zb9w0pylx7n2lq6d9js6jhq-pipeworld-wrapped-0.7.1 \
  /nix/store/jifi1jnyy2wdy4m0vj1c29jsnglvg18g-vlc-bittorrent-2.17 \
  /nix/store/p93hh1ifb2gvb0528m9svcqwr5zh6rwq-flexget-3.22.14-dist \
  /nix/store/yyyzghgy36vpk5c27f1b7lw49v0js71c-cat9-wrapped-0.7.1 \
  /nix/store/2x5cvrc8al92qbwc2kqdrp1kw94v9ql6-obs-websocket-4.9.1-compat \
  /nix/store/4yr8mzqn31i64nssh6w6s602kkc4g2b9-obs-replay-source-1.8.1-unstable-2026-09-23 \
  /nix/store/zrrb95baljnrj2dj26ll93b57vn65v89-av1an-0.5.2 \
  /nix/store/cfjf5cy5qpmr4xbjzbxxcjmd7ig5lxqv-python3.14-python-vlc-3.0.21203 \
  /nix/store/y0p0xzcpax1b0vhb9hlp860q3q6n87hi-python3.14-knowit-0.8.0 \
  /nix/store/fhi9whh3m3s515g9zkpcpgsmkcah0k2h-obs-source-record-0.4.8 \
  /nix/store/3q90m8h91dmabclhb48xxiimy07br3d0-obs-command-source-0.5.1 \
  /nix/store/8qvb852wj15hn7rn4lyb3nv7gqx2fkdv-obs-vnc-0.6.2 \
  /nix/store/qdr1cyi1i4i9vjhm2xv9aqvrikr4550r-obs-3d-effect-0.1.5 \
  /nix/store/0l4kwgwmaf60m44q2yqp21aivsqwg1wn-tdarr-3.10.00 \
  /nix/store/s0rl6f0kh42a0nlmypl8rhfcc9chp8vi-obs-dir-watch-media-0.7.0 \
  /nix/store/11kim7029pg89z41bbrq9dp0mvipsjx2-kasts-26.08.3 \
  /nix/store/2xdvvbg8gda0q1v5a8y95sdrqgmj8slz-ctune-1.3.10 \
  /nix/store/5h5z8wnzninxa7fsrchq122rbn8a7pi0-obs-media-controls-0.5.0 \
  /nix/store/k4gak8h8p5cqnbv8wp9wyhsk6s380b45-mpv-convert-script-0-unstable-2015-07-02 \
  /nix/store/f5lbsl23p0b8qyb2j3yw552rpg8n3n4i-fastflix-6.3.2-dist \
  /nix/store/nbfgkrlv20zpc0g041wnipf4j5syiv6q-obs-source-clone-0.2.3 \
  /nix/store/bzd6211xg819c3ava8p7w79p1qnz94xp-eaglemode-0.96.3 \
  /nix/store/mccmglimvl2xxsn2m887iqgkdq49wqsy-vlc-3.0.24-man \
  /nix/store/2yx77bd5zz52y45a5swmnwk1xna6vvyz-obs-wayland-hotkeys-1.1.1 \
  /nix/store/lf7sg08b35a0v8x3y5k2l5w28y88c22c-arcan-0.7.1-lib \
  /nix/store/dfycpv56qjgyksnxbv2xc9yaallp70wp-obs-multi-rtmp-0.6.0.1 \
  /nix/store/irqgkjdwd9l8zvp34mxm5dxzll9d1jlh-arcan-0.7.1-man \
  /nix/store/9nwhlkysabcibz1yj3gc1ik8ir6pqswx-vlc-3.0.24-dev \
  /nix/store/ql9g0qa2q9hnh5n9jcgad042lxfkgpm9-python3.13-knowit-0.8.0-dist \
  /nix/store/slqw42cxica2bi9y5q14cril8dmqdnfk-libebml-1.4.7 \
  /nix/store/5p2dqqg15v52rlaiw9zh1lzrl31fd7jl-phonon-vlc-0.12.0 \
  /nix/store/mr4xxw2v2j942wfrn122jih3v7wb8iah-obs-dvd-screensaver-0.1.0 \
  /nix/store/rqsf5cqkw85p7fdbb9xrkh3cf6jfhfpq-arcan-0.7.1 \
  /nix/store/cp772m3c6dkmdi0v9i3fmmim1lpban35-obs-livesplit-one-0.4.1 \
  /nix/store/csfvawhm4qn6pyblh4d712painwgvrsw-obs-scale-to-sound-1.2.5 \
  /nix/store/92m3i6pjajlwyfz2pi443918p6pb5s32-fastflix-6.3.2 \
  /nix/store/r8dxsgibpv0pp9vjfkq5ji5nvw06rxaf-libmatroska-1.7.2-dev \
  /nix/store/dp5vqij1w37dgjjfxlxw222rdag0l2gp-libvlc-3.0.24-man \
  /nix/store/0gwrr33najyjjdad709hyvbpypl8yf3c-obs-vaapi-0.4.2 \
  /nix/store/qrnfjcgvk4hyj4kp08d9jdz8qxwap2hg-megaglest-3.13.0 \
  /nix/store/jp1i10rn3d16wr280rgdrd652v9r8k23-obs-vintage-filter-1.0.0 \
  /nix/store/w5wvd5drnjv8khkxfh1sxhr2v5snxnr3-elisa-26.08.3-debug \
  /nix/store/ampwv42mqhannc1sxl5y1h4k4l7wnr3c-libvlcpp-0.1.0-unstable-2026-04-16 \
  /nix/store/5wx4lqbc923a3p3wg07kq92p47zi1bkd-obs-shaderfilter-2.6.1 \
  /nix/store/rp6w6a79y7fgy8w60l29bm9gywhiskx8-python3.13-python-vlc-3.0.21203-dist \
  /nix/store/gzbb1mk3pyw6gxagkphxq93h08bldhyf-obs-transition-table-0.2.7-unstable-2024-11-27 \
  /nix/store/ps2ww7i4b18ysbd1p1jjc0m270ywd5ia-obs-markdown-0.3.1 \
  /nix/store/xy8hhfn0yjz2qz7bdk1zbnjs4rmkb78q-mkvtoolnix-104.0 \
  /nix/store/f4psnb2hg1ybkyxrfj57j4yvhl29ahm1-obs-gradient-source-0.3.3 \
  /nix/store/fvqavcgs551blqav8r912kwwk6k0r2m2-obs-rgb-levels-1.0.3 \
  /nix/store/d2ps0db4cclpddv35mx55pgx1b6xf2rd-obs-move-transition-3.2.1-unstable-2026-10-04 \
  /nix/store/0p4pg977l464rf5k8ic62f57vigdcc2w-elisa-26.08.3-dev \
  /nix/store/8392ggszclkcjdf5fy364xkr99z3n976-obs-input-overlay-5.1.3 \
  /nix/store/amysb953kjk3f42flwhk115q68vpcivc-python3.14-subliminal-2.8.0-dist \
  /nix/store/kda0f9kwllr7j661ibjkwjbqygiq7z35-gemrb-0.9.5 \
  /nix/store/kgympdykh3mnx02cfjq700g27gb70wl4-obs-recursion-effect-0.1.0 \
  /nix/store/4hvn43rbign4x4anffrbar59j41q4qdj-obs-color-monitor-0.10.0 \
  /nix/store/h2cxc7ip07wx4k286xs2ss4ryqkqfpkc-wlrobs-unstable-2024-12-24 \
  /nix/store/ncrjpsvjcslzv46apl205xyzpl29c6y2-obs-browser-transition-0.1.3 \
  /nix/store/rfhq846z57b1yz6s3xvzn7qi50a740qk-pympress-1.8.6 \
  /nix/store/nppn5w6x705zilxl6l00z3c40dcxdbxr-kasts-26.08.3-debug \
  /nix/store/v96kw2j7g8wfykwhvb3xhgfaa1d75n8d-python3.14-subliminal-2.8.0 \
  /nix/store/s418bv9x6kp5vcrn0msf7rh2xnxkr2q0-obs-scene-as-transition-1.1.1 \
  /nix/store/rvyazfpps3ijqmw66rn14s816g7y27p6-libvlc-3.0.24 \
  /nix/store/q30xbaz89f72m8wh1mx6wss9ghmy1shb-pympress-1.8.6-dist \
  /nix/store/k6iblhgy0cyhkrxv4w7pnd7xfkiik9r0-arcan-all-wrapped-0.7.1 \
  /nix/store/mx810fmdpwrlw8qvkin501qnzwpaf9dm-phonon-vlc-0.12.0-dev \
  /nix/store/v9v6jycpjr0zsjis6sn434lw2wzl7in6-python3.14-python-vlc-3.0.21203-dist \
  /nix/store/77zgl26nf10q15i5gnc5dgx657qva4bh-obs-plugin-countdown-2.2.1 \
  /nix/store/mky67dm3cbkc1r7fvsimlb8176g6n0nd-obs-text-pthread-2.1.0 \
  /nix/store/dzg7hrwiwl56jkz1kyac42nd2b3lmqbg-gopro-tool-1.18 \
  /nix/store/wcj0hr04j0l9qi324iilmf6r4xdcfipr-castero-0.9.5-dist \
  /nix/store/xfz9ylpbps5pavf7n8n9w6s5khp39p78-obs-gstreamer-0.4.1 \
  /nix/store/393rrm5znaaw4p4d0jx50zd8yq1xp928-cantata-3.5.0 \
  /nix/store/i7rvrshs5w7zz5f8hjg1n2k0f2wib8hy-obs-mute-filter-0.4.0 \
  /nix/store/flm1hfy9rayql4jhhqj1jml71n2l8a76-python3.13-subliminal-2.8.0 \
  /nix/store/k4ipkrav7np0rq19g291wx3pykhmsdak-python3.13-knowit-0.8.0 \
  /nix/store/13bk275kfvbbvnnwja9757r7ky502a2b-distroav-6.1.1 \
  /nix/store/b0riwrd6jhzv79810xvyh1jbfp3y2z3r-arcan-0.7.1-dev \
  /nix/store/b6mj1psm8pwvxn24ciz324b12fds4izn-python3.13-subliminal-2.8.0-dist \
  /nix/store/nikblh2paplkpa4fafiqj5zr0536i9ml-xarcan-0.7.1 \
  /nix/store/64p0gpcvipjdy2mf7pkf22043xrv7mc0-elisa-26.08.3 \
  /nix/store/14w9y9zgicff0krfcrpm3al2jnhixvbk-obs-aitum-multistream-1.0.10 \
  /nix/store/4zixqcn81ccvmvcjkawl32rf2jazqbb4-obs-studio-33.0.3-debug \
  /nix/store/v4f99kl8s6yldzcw0n2yi1rwy79zwh0a-arcan-wrapped-0.7.1 \
  /nix/store/ah3ycd197n9pl1msn2nv5kqy3wlfnlh9-obs-backgroundremoval-1.4.1 \
  /nix/store/f21bsgabfzcxlhs82ffgsmq1ar8x96wi-kasts-26.08.3-devtools \
  /nix/store/vk4k3iz4ppndg36kwlzc08jw2il1266m-phonon-vlc-0.12.0-devtools \
  /nix/store/403ackcqzf2qfrjj2d75y4c6zmsjbh9h-libvlc-3.0.24-doc \
  /nix/store/zbcs2ldxjil23anjhdy38pvfhg91qhfw-obs-advanced-masks-1.6.1 \
  /nix/store/4df0vp3kig3nqf0qilcvbp8zq8va4yvv-castero-0.9.5 \
  /nix/store/7a12vww30b2aiksy8js5yajai61c7082-vlc-3.0.24-doc \
  /nix/store/vhq98vxq478dg1ss4acxz8fs5d07jd1x-obs-composite-blur-1.6.1 \
  /nix/store/8cq9vx1lzx8ralg85inh5drk06n5pj04-obs-bilibili-stream-2.1.6 \
  /nix/store/i65svvxybxnwp3003yvpygqnrig8hl1a-phonon-vlc-0.12.0-debug \
  /nix/store/y8vzpiwzigqvdmgr6gchnykkdcbhldm2-obs-vkcapture-1.5.6 \
  /nix/store/3bx74cx3ilxzx7rqxgssnrajr67w8d8c-advanced-scene-switcher-1.37.2 \
  /nix/store/758vjm9agnwcxf0ac12bp419pqz2vsi7-obs-vertical-canvas-1.6.8 \
  /nix/store/md9rxqkkvz1wghv2xq37n3s3xkr0p2jk-obs-studio-33.0.3 \
  /nix/store/ld80kf1v8qn00af9w8gd3s79blchbr7k-flexget-3.22.14 \
  /nix/store/vn6yp4v2n6jph1i14hh4cqf1r1745xy2-obs-pipewire-audio-capture-1.2.2 \
  /nix/store/4f9nqzczlqvkmas9ixw8hlfhl05cmsxr-obs-noise-1.1.1 \
  /nix/store/a90ss76qsrg0cww7z4fbhlhq5ly646zd-mfaomp-0.4.3 \
  /nix/store/ynz3mzvxlg7lh4adjmxwj2sgq8lyz4ij-obs-retro-effects-1.1.1 \
  /nix/store/bzzzpymv7vm942p8qjif7g84g82i3jl3-python3.14-knowit-0.8.0-dist \
  /nix/store/vwd1rjy7lr0sljrzw21igmlv955na38i-durden-wrapped-0.7.1 \
  /nix/store/kp31kcy0s5ii6yw47x5ll2l2lwih97dz-libmatroska-1.7.2 \
  /nix/store/82jpcla4ls0cfpjfsqvybm4669h77z3k-gerbera-3.3.0 \
  /nix/store/rd4550dj5x9vbhcaxdnancg260v7cwpc-kasts-26.08.3-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3krd5lymmqxwrhcmkm9f15k9k7w2idv-libmatroska-1.7.2 \
  /nix/store/9kniyy8d3wvchl36injdzf79hfqm59h3-libebml-1.4.7 \
  /nix/store/gis0a9hpv0jbf38ia0r099mndx99j2h8-libmatroska-1.7.2-dev
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ideamaker
- kphotoalbum

  :white_check_mark: 97 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- av1an
- cat9-wrapped
- cantata
- durden-wrapped
- eaglemode
- ctune
- fastflix
- gemrb
- gerbera
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- libebml
- libmatroska
- libvlc
- libvlcpp
- castero
- mfaomp
- mkvtoolnix
- mkvtoolnix-cli
- megaglest
- mpvScripts.convert
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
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
- flexget
- mpvScripts.autosub
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- obs-studio-plugins.obs-vnc
- pympress
- python313Packages.python-vlc
- python313Packages.knowit
- python314Packages.knowit
- python314Packages.python-vlc
- python314Packages.subliminal
- reaper
- tdarr
- vlc
- vlc-bittorrent
- xarcan
- python313Packages.subliminal
- obs-studio-plugins.obs-vkcapture

---
### `aarch64-linux`

  :x: 1 package failed to build:

- kphotoalbum

  :white_check_mark: 95 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- av1an
- cat9-wrapped
- cantata
- durden-wrapped
- eaglemode
- ctune
- fastflix
- gemrb
- gerbera
- gopro-tool
- castero
- kdePackages.kasts
- kdePackages.phonon-vlc
- libebml
- libmatroska
- libvlc
- libvlcpp
- megaglest
- mfaomp
- kdePackages.elisa
- mkvtoolnix
- mkvtoolnix-cli
- mpvScripts.convert
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- flexget
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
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
- obs-studio-plugins.obs-3d-effect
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
- mpvScripts.autosub
- obs-studio-plugins.obs-stroke-glow-shadow
- pympress
- python313Packages.python-vlc
- python314Packages.knowit
- python314Packages.python-vlc
- python314Packages.subliminal
- python313Packages.knowit
- reaper
- vlc
- vlc-bittorrent
- xarcan
- tdarr
- python313Packages.subliminal

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- av1an
- flexget
- mkvtoolnix
- mkvtoolnix-cli
- mpvScripts.autosub
- python313Packages.knowit
- python313Packages.subliminal
- python314Packages.knowit
- python314Packages.subliminal
- tdarr

  :white_check_mark: 2 packages built:

- libebml
- libmatroska
