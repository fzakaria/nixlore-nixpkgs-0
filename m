From: "hunabku94" <hunabku94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sm64coopdx: failed to compile
Date: Thu, 10 Sep 2026 08:13:04 +0000
Message-ID: <561838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561838
X-GitHub-Login: hunabku94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Tried to install sm64coopdx but failed to compile with 5 Errors:

Cannot build '/nix/store/4b4b1aa5i9dfy40jd2dp0lv6r86jvrvz-nixos-system-hkpc-26.05.20260909.6aefcda.drv'.
Cannot build '/nix/store/6f4dr2m59k5ylw6vg1lvscr6p1r20k3r-system-path.drv'.
Cannot build '/nix/store/xw75w7dgkkl3bf51a31jv5wcgf9zqzy1-sm64coopdx-1.4.1.drv'.
Cannot build '/nix/store/gd8pq7vz6ixlp0ijw8n9584kzzj3f1kc-baserom-us-safety-dir.drv'.
Cannot build '/nix/store/xk1h8n0ci1zbhr3pd0dcxjsxb8lqsv6m-baserom.us.z64.drv'.

### Steps to reproduce

Try to install sm64coopdx

### Expected behaviour

compile

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
these 36 derivations will be built:
  /nix/store/1q2l9ibmkydxi40c0qs5z2gv5khzd6c2-boot.json.drv
  /nix/store/2p1gchhlxqfk2fy8mnj84847mfgpwsy2-unit-pipewire.socket-disabled.drv
  /nix/store/3d8dqwyr0x4hfv226h4786zl8f7ssbn6-unit-pipewire-pulse.socket-disabled.drv
  /nix/store/if9s1b53b7fb0wx5173shyp1pb0i7nwb-net.conf.drv
  /nix/store/pf2c4zhfbayczrsihwc3s7hk2zkzgn1b-builder.pl.drv
  /nix/store/86a3qhlh9x42xmxxy9xi2y8mh3hly8np-source.drv
  /nix/store/mvfjri1kag0779mri34jdnw70pvmvdzj-restrict-message.drv
  /nix/store/xk1h8n0ci1zbhr3pd0dcxjsxb8lqsv6m-baserom.us.z64.drv
  /nix/store/gd8pq7vz6ixlp0ijw8n9584kzzj3f1kc-baserom-us-safety-dir.drv
  /nix/store/lkargw1bf4kp51vpq0ibsbv996qjhkky-sm64coopdx.desktop.drv
  /nix/store/zw0kqjj6nxqadi0z78zhs9sf22ajwhq8-libc-hack.drv
  /nix/store/xw75w7dgkkl3bf51a31jv5wcgf9zqzy1-sm64coopdx-1.4.1.drv
  /nix/store/6f4dr2m59k5ylw6vg1lvscr6p1r20k3r-system-path.drv
  /nix/store/qnsgqgrh3wzciwyd0kpz3lbrcz14p9vy-dbus-1.drv
  /nix/store/3k962g3amzrkh6aicj6616vcc9313hjv-X-Restart-Triggers-dbus-broker.drv
  /nix/store/675pz61vf3fizvv8cqcllldf1176rkk3-stage-2-init.sh.drv
  /nix/store/ai4ymh02nli7rbk871lb5j275gsahgdm-ensure-all-wrappers-paths-exist.drv
  /nix/store/4kjg9ah1wvw1ab8srmg0z79j822ndgzp-unit-wireplumber.service-disabled.drv
  /nix/store/7kbf5jylm7qjv050r3jbb2ilqjw2mdii-unit-accounts-daemon.service.drv
  /nix/store/9hsxl44l36kkfwp1mkwks5v496cmd1cm-unit-suspend-then-hibernate.target-disabled.drv
  /nix/store/kwxrrffciw725b7n17k3a6432zgw1ykq-unit-console-getty.service-disabled.drv
  /nix/store/a8dyc6c4a8vkpjvanbaih2pmqm1nhv7k-X-Restart-Triggers-polkit.drv
  /nix/store/nlzfy1ad7g5rm1654qfrlvfy4bcmj3jp-unit-polkit.service.drv
  /nix/store/vrcdzwh461fxypxwspxwnjnhdz4nf4qx-unit-hybrid-sleep.target-disabled.drv
  /nix/store/wlavqm33xa86h6jrs3qxlp32yhpkb1pz-unit-pipewire-pulse.service-disabled.drv
  /nix/store/wqm5m7s4ivkzs9j39xq2mxcl95dh470i-unit-hibernate.target-disabled.drv
  /nix/store/x4f2cmdq60f6hdkirf6z6bdwx3n6x8ay-unit-pipewire.service-disabled.drv
  /nix/store/yfnpf0811y3g8c70l4ww5m8m8sa28388-unit-dbus-broker.service.drv
  /nix/store/mc3jagizflxbx1yxcsnhdkv81f65sqcw-system-units.drv
  /nix/store/bypm9613k3n9p2k2bznjx6gqc7g01l3q-unit-dbus-broker.service.drv
  /nix/store/syn4hl651l2ac6spzhkm2sv0nhrrjqmm-user-units.drv
  /nix/store/dpmm1y9ynk294k3p2np84hcw1y15wcdm-etc.drv
  /nix/store/ly0ps4x1qagr4af9gb9qggqdkxkzrzgi-perl-5.42.0-env.drv
  /nix/store/sndmvb1lv1p3djp65fqj1859hyk4qfdf-dry-activate.drv
  /nix/store/y0fbxb7cry391ylrfp4642mcjw18zhml-activate.drv
  /nix/store/4b4b1aa5i9dfy40jd2dp0lv6r86jvrvz-nixos-system-hkpc-26.05.20260909.6aefcda.drv
these 71 paths will be fetched (95.6 MiB download, 261.1 MiB unpacked):
  /nix/store/la0zcwbbm1jazcjqf80m49xfyj14k4b3-binutils-wrapper-2.46
  /nix/store/yabkv1sbk5hg3gadvpksl4y1f3nd9q72-copy-desktop-items-hook
  /nix/store/4mvzgslba6ldflif6ygdpi9vpg51ah9j-curl-8.21.0
  /nix/store/i0plga5v0nllvc2k16wqjm7a8ph8s0wn-curl-8.21.0-bin
  /nix/store/jr39mjjrlr496b7kwqnccfxibk4r70hh-curl-8.21.0-dev
  /nix/store/waz7cfdqv08rigfmm0zka72f2zj18k91-curl-8.21.0-dev
  /nix/store/c9bx64valknzrh68dbymz27b6ly45r72-curl-8.21.0-man
  /nix/store/qqlrkblzhy8mkrrgz5d1vaxn14v98d0r-die-hook
  /nix/store/0hgwzs1i0rgms97bcr49sd7739kh38h3-djvulibre-3.5.29-bin
  /nix/store/zlcjw84vi7mifk7iyz2p6ny1d7dxf809-djvulibre-3.5.29-dev
  /nix/store/glshk5qfs1saf6b5mazaj2wdwsg3cwj2-dotnet-aspnetcore-runtime-10.0.11
  /nix/store/xfzpxy1a9rg0hd1ca9y3q80x44lv4rmw-dotnet-aspnetcore-runtime-10.0.11-man
  /nix/store/6wnp5g26ay36ggznd85kdmhmm9fwv2k0-dotnet-aspnetcore-runtime-wrapped-10.0.11
  /nix/store/aswl86qz7a1fs7p3zdbrhc57anv67gd1-dotnet-aspnetcore-runtime-wrapped-10.0.11-man
  /nix/store/7fckvqpra2db0xvbmgsw2kl1i2sjfk7g-dotnet-runtime-10.0.11
  /nix/store/vq3nadqdyz5v6n369ywalf7hjs8lkff1-dotnet-runtime-10.0.11-man
  /nix/store/irr5zqkfn56s9lar1f7lhrd68ah15aa7-dotnet-runtime-wrapped-10.0.11
  /nix/store/svrf0h4rv0fg9zs755g92ibplvb63l2j-dotnet-runtime-wrapped-10.0.11-man
  /nix/store/53s7nxi6k9ij09si7rr7qjcvr1jc257j-expand-response-params
  /nix/store/hfa48rgym5nsa54lalbvhv7im9ivhg7q-fftw-double-3.3.11-dev
  /nix/store/3wbppfzpwj9kwkfrx9bkg99fbmr49p9q-file-5.47
  /nix/store/3jryfdr5s49gklbf3xy3p85hvdqpcq4q-file-5.47-dev
  /nix/store/hbsz2ngi9ixbhd9na1xagh2yc8qnmj7y-gcc-wrapper-15.2.0
  /nix/store/81zpbkhcssq2nn0rfg50vkm81rmvsfam-getconf-glibc-2.42-84
  /nix/store/finpdyscmk3xzcvrp6yxhxkwa6xqnwdp-gnu-config-2024-01-01
  /nix/store/jrf0jzrrgiqxhk2kzc7qvc9qpivm86ns-gnumake-4.4.1
  /nix/store/plpn1m2r90invcrdw48kdrl65q379sq2-gnutar-1.35
  /nix/store/m96lns1w4nxbw1sxkkkwfb4qi9v4l70r-hexdump-util-linux-minimal-2.42.2
  /nix/store/0d08nbga2ln1j06wba2xymcl5mfrid9l-imagemagick-7.1.2-30-dev
  /nix/store/jxsfnafjn4q0qvba0ykjdyzlfgwa45p8-imagemagick-7.1.2-30-doc
  /nix/store/kf2nd9yiw59bsdfhwp39p6j3cwlljjah-krb5-1.22.2
  /nix/store/mng9dfhg9hbdij7vvv0bccm1ym2lcd38-krb5-1.22.2-dev
  /nix/store/rdnprif98igmcwq1140wx9hcc79ycif6-krb5-1.22.2-dev
  /nix/store/8r1gp0v1n006bv3q8275w8pz27yx0n43-krb5-1.22.2-lib
  /nix/store/zq897fxa4qwcp298d6pg5dfawfikddgf-lcms2-2.18-bin
  /nix/store/j2cw7m5q48amxm553p1wl95h2pxxjhqa-lcms2-2.18-dev
  /nix/store/riyqsz5xfwxw74k0zx7n5c86lhv7x8x1-libheif-1.23.2
  /nix/store/1vnjnafydn3l5d3cqwzhpmzf6pgwzvi4-libheif-1.23.2-bin
  /nix/store/q7cj77vbvf6c97cy5qphhmnwlf9crpf8-libheif-1.23.2-dev
  /nix/store/dpsqvx0pl51ss0hh27j782d0rsljcsj1-libhwy-1.3.0
  /nix/store/r4jcrrx7dsp7xzxbk3ra693d83zbkhik-libidn2-2.3.8-bin
  /nix/store/5yb147192nbsd29312i30fsjhfkprrqb-libidn2-2.3.8-dev
  /nix/store/r5fj4rx0rdwzklfxgfazcp3c2pg6kqgd-libjxl-0.11.2-dev
  /nix/store/cqhzva2ylwz9qkxsifm5q5vrb1afm3nc-liblqr-1-0.4.3-dev
  /nix/store/cnxymjgxypiyw12ia61rip2zhdbdw8h9-libpsl-0.21.5-dev
  /nix/store/jnqg2sh7vzhl25y5hfb0bdg7vh1vnpvk-libraw-0.22.1
  /nix/store/ja56ni6shbcw5nvi6ajkm6sbc8smygvb-libraw-0.22.1-dev
  /nix/store/kz8q9l70674axc88z7a0xbh17b6p4k8m-libssh2-1.11.1
  /nix/store/9wmzx08jswfnb8qggv9wvhkiyj2q75w1-libssh2-1.11.1-dev
  /nix/store/p6ggc0wvgclaf4gdi5m41spr761q6cik-libssh2-1.11.1-dev
  /nix/store/w6ax9yr27y91j3rmi949b613gz9x3yvm-libultrahdr-1.4.0-dev
  /nix/store/y7a5p73syry0mwmnl7k3fyh91v2k71jr-libxt-1.3.1-dev
  /nix/store/zgi7n65namq775ixng2m8q5ivnb91qfi-make-binary-wrapper-hook
  /nix/store/bpjwzx5qrfcpfnnl18nj6xxx6mpm5bqm-make-shell-wrapper-hook
  /nix/store/wbjphpgc65c6hhm2c0pk92ri9fl2mdr9-mirrors-list
  /nix/store/55fgrlxhk0wbb0mdzgvhjs0fbzrjyaa0-nghttp2-1.69.0
  /nix/store/5akijc9hrdm7hpj3y6nkywsyi49j3bgc-nghttp2-1.69.0-dev
  /nix/store/3piyr62m153md58fy9vdc149qyyf1qbg-nghttp2-1.69.0-lib
  /nix/store/zbsfl47w658lcf77fnhn47qkiy2pxw5w-openexr-3.4.11-bin
  /nix/store/nggswhrwb9v2yk3as2fbljjcgr8fzmnd-openexr-3.4.11-dev
  /nix/store/1274jppzz1hizshpyg8hiz7bq5q56bnd-openjpeg-2.5.4-dev
  /nix/store/4s57rpbdcg6b6l4wh8xfqv206gg6hd68-openssl-3.6.3
  /nix/store/m0x4rhkakbz0mprkmpbb7i6j2kqb5kd3-openssl-3.6.3-bin
  /nix/store/gbr7n3kgh90222lwknqr1b1087z62sw8-openssl-3.6.3-dev
  /nix/store/igij6pvja1yvldp3w5ydlpswqzwsr8s6-patchelf-0.15.2
  /nix/store/7v449s90iqqmxh0pac6iyhk94z7i18hc-sdl2-compat-2.32.68-dev
  /nix/store/99v98l4khhp1yib367g1bxgx8frmp9hs-stdenv-linux
  /nix/store/fbrmzbsak0m5kx8is8i71igsnwmhxs9q-stdenv-linux
  /nix/store/xdm9kkbv3nv4wr8cl7b3dh00ivbicg27-texinfo-7.2
  /nix/store/glpgfn5wqqvbq02jk18sdm3qxq41k2d5-update-autotools-gnu-config-scripts-hook
  /nix/store/sc0f82fmha2z1hixjbhxkd855mg3ckgk-xkb-validated
copying path '/nix/store/sc0f82fmha2z1hixjbhxkd855mg3ckgk-xkb-validated' from 'https://cache.nixos.org'
copying path '/nix/store/qqlrkblzhy8mkrrgz5d1vaxn14v98d0r-die-hook' from 'https://cache.nixos.org'
copying path '/nix/store/finpdyscmk3xzcvrp6yxhxkwa6xqnwdp-gnu-config-2024-01-01' from 'https://cache.nixos.org'
copying path '/nix/store/3wbppfzpwj9kwkfrx9bkg99fbmr49p9q-file-5.47' from 'https://cache.nixos.org'
copying path '/nix/store/jrf0jzrrgiqxhk2kzc7qvc9qpivm86ns-gnumake-4.4.1' from 'https://cache.nixos.org'
copying path '/nix/store/plpn1m2r90invcrdw48kdrl65q379sq2-gnutar-1.35' from 'https://cache.nixos.org'
copying path '/nix/store/igij6pvja1yvldp3w5ydlpswqzwsr8s6-patchelf-0.15.2' from 'https://cache.nixos.org'
copying path '/nix/store/53s7nxi6k9ij09si7rr7qjcvr1jc257j-expand-response-params' from 'https://cache.nixos.org'
copying path '/nix/store/81zpbkhcssq2nn0rfg50vkm81rmvsfam-getconf-glibc-2.42-84' from 'https://cache.nixos.org'
copying path '/nix/store/xdm9kkbv3nv4wr8cl7b3dh00ivbicg27-texinfo-7.2' from 'https://cache.nixos.org'
copying path '/nix/store/glshk5qfs1saf6b5mazaj2wdwsg3cwj2-dotnet-aspnetcore-runtime-10.0.11' from 'https://cache.nixos.org'
copying path '/nix/store/xfzpxy1a9rg0hd1ca9y3q80x44lv4rmw-dotnet-aspnetcore-runtime-10.0.11-man' from 'https://cache.nixos.org'
copying path '/nix/store/7fckvqpra2db0xvbmgsw2kl1i2sjfk7g-dotnet-runtime-10.0.11' from 'https://cache.nixos.org'
copying path '/nix/store/vq3nadqdyz5v6n369ywalf7hjs8lkff1-dotnet-runtime-10.0.11-man' from 'https://cache.nixos.org'
copying path '/nix/store/yabkv1sbk5hg3gadvpksl4y1f3nd9q72-copy-desktop-items-hook' from 'https://cache.nixos.org'
copying path '/nix/store/jxsfnafjn4q0qvba0ykjdyzlfgwa45p8-imagemagick-7.1.2-30-doc' from 'https://cache.nixos.org'
copying path '/nix/store/c9bx64valknzrh68dbymz27b6ly45r72-curl-8.21.0-man' from 'https://cache.nixos.org'
copying path '/nix/store/0hgwzs1i0rgms97bcr49sd7739kh38h3-djvulibre-3.5.29-bin' from 'https://cache.nixos.org'
copying path '/nix/store/hfa48rgym5nsa54lalbvhv7im9ivhg7q-fftw-double-3.3.11-dev' from 'https://cache.nixos.org'
copying path '/nix/store/3jryfdr5s49gklbf3xy3p85hvdqpcq4q-file-5.47-dev' from 'https://cache.nixos.org'
copying path '/nix/store/m96lns1w4nxbw1sxkkkwfb4qi9v4l70r-hexdump-util-linux-minimal-2.42.2' from 'https://cache.nixos.org'
copying path '/nix/store/rdnprif98igmcwq1140wx9hcc79ycif6-krb5-1.22.2-dev' from 'https://cache.nixos.org'
copying path '/nix/store/zq897fxa4qwcp298d6pg5dfawfikddgf-lcms2-2.18-bin' from 'https://cache.nixos.org'
copying path '/nix/store/1vnjnafydn3l5d3cqwzhpmzf6pgwzvi4-libheif-1.23.2-bin' from 'https://cache.nixos.org'
copying path '/nix/store/dpsqvx0pl51ss0hh27j782d0rsljcsj1-libhwy-1.3.0' from 'https://cache.nixos.org'
copying path '/nix/store/r4jcrrx7dsp7xzxbk3ra693d83zbkhik-libidn2-2.3.8-bin' from 'https://cache.nixos.org'
copying path '/nix/store/la0zcwbbm1jazcjqf80m49xfyj14k4b3-binutils-wrapper-2.46' from 'https://cache.nixos.org'
copying path '/nix/store/aswl86qz7a1fs7p3zdbrhc57anv67gd1-dotnet-aspnetcore-runtime-wrapped-10.0.11-man' from 'https://cache.nixos.org'
copying path '/nix/store/svrf0h4rv0fg9zs755g92ibplvb63l2j-dotnet-runtime-wrapped-10.0.11-man' from 'https://cache.nixos.org'
copying path '/nix/store/cqhzva2ylwz9qkxsifm5q5vrb1afm3nc-liblqr-1-0.4.3-dev' from 'https://cache.nixos.org'
copying path '/nix/store/cnxymjgxypiyw12ia61rip2zhdbdw8h9-libpsl-0.21.5-dev' from 'https://cache.nixos.org'
copying path '/nix/store/jnqg2sh7vzhl25y5hfb0bdg7vh1vnpvk-libraw-0.22.1' from 'https://cache.nixos.org'
copying path '/nix/store/5yb147192nbsd29312i30fsjhfkprrqb-libidn2-2.3.8-dev' from 'https://cache.nixos.org'
copying path '/nix/store/j2cw7m5q48amxm553p1wl95h2pxxjhqa-lcms2-2.18-dev' from 'https://cache.nixos.org'
copying path '/nix/store/p6ggc0wvgclaf4gdi5m41spr761q6cik-libssh2-1.11.1-dev' from 'https://cache.nixos.org'
copying path '/nix/store/riyqsz5xfwxw74k0zx7n5c86lhv7x8x1-libheif-1.23.2' from 'https://cache.nixos.org'
copying path '/nix/store/w6ax9yr27y91j3rmi949b613gz9x3yvm-libultrahdr-1.4.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/y7a5p73syry0mwmnl7k3fyh91v2k71jr-libxt-1.3.1-dev' from 'https://cache.nixos.org'
copying path '/nix/store/zlcjw84vi7mifk7iyz2p6ny1d7dxf809-djvulibre-3.5.29-dev' from 'https://cache.nixos.org'
copying path '/nix/store/hbsz2ngi9ixbhd9na1xagh2yc8qnmj7y-gcc-wrapper-15.2.0' from 'https://cache.nixos.org'
copying path '/nix/store/bpjwzx5qrfcpfnnl18nj6xxx6mpm5bqm-make-shell-wrapper-hook' from 'https://cache.nixos.org'
copying path '/nix/store/wbjphpgc65c6hhm2c0pk92ri9fl2mdr9-mirrors-list' from 'https://cache.nixos.org'
copying path '/nix/store/55fgrlxhk0wbb0mdzgvhjs0fbzrjyaa0-nghttp2-1.69.0' from 'https://cache.nixos.org'
copying path '/nix/store/3piyr62m153md58fy9vdc149qyyf1qbg-nghttp2-1.69.0-lib' from 'https://cache.nixos.org'
copying path '/nix/store/zbsfl47w658lcf77fnhn47qkiy2pxw5w-openexr-3.4.11-bin' from 'https://cache.nixos.org'
copying path '/nix/store/1274jppzz1hizshpyg8hiz7bq5q56bnd-openjpeg-2.5.4-dev' from 'https://cache.nixos.org'
copying path '/nix/store/q7cj77vbvf6c97cy5qphhmnwlf9crpf8-libheif-1.23.2-dev' from 'https://cache.nixos.org'
copying path '/nix/store/ja56ni6shbcw5nvi6ajkm6sbc8smygvb-libraw-0.22.1-dev' from 'https://cache.nixos.org'
copying path '/nix/store/4s57rpbdcg6b6l4wh8xfqv206gg6hd68-openssl-3.6.3' from 'https://cache.nixos.org'
copying path '/nix/store/7v449s90iqqmxh0pac6iyhk94z7i18hc-sdl2-compat-2.32.68-dev' from 'https://cache.nixos.org'
copying path '/nix/store/jr39mjjrlr496b7kwqnccfxibk4r70hh-curl-8.21.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/glpgfn5wqqvbq02jk18sdm3qxq41k2d5-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'
copying path '/nix/store/zgi7n65namq775ixng2m8q5ivnb91qfi-make-binary-wrapper-hook' from 'https://cache.nixos.org'
copying path '/nix/store/5akijc9hrdm7hpj3y6nkywsyi49j3bgc-nghttp2-1.69.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/nggswhrwb9v2yk3as2fbljjcgr8fzmnd-openexr-3.4.11-dev' from 'https://cache.nixos.org'
copying path '/nix/store/r5fj4rx0rdwzklfxgfazcp3c2pg6kqgd-libjxl-0.11.2-dev' from 'https://cache.nixos.org'
copying path '/nix/store/99v98l4khhp1yib367g1bxgx8frmp9hs-stdenv-linux' from 'https://cache.nixos.org'
copying path '/nix/store/fbrmzbsak0m5kx8is8i71igsnwmhxs9q-stdenv-linux' from 'https://cache.nixos.org'
boot.json> building '/nix/store/1q2l9ibmkydxi40c0qs5z2gv5khzd6c2-boot.json.drv'
builder.pl> building '/nix/store/pf2c4zhfbayczrsihwc3s7hk2zkzgn1b-builder.pl.drv'
dry-activate> building '/nix/store/sndmvb1lv1p3djp65fqj1859hyk4qfdf-dry-activate.drv'
ensure-all-wrappers-paths-exist> building '/nix/store/ai4ymh02nli7rbk871lb5j275gsahgdm-ensure-all-wrappers-paths-exist.drv'
libc-hack> building '/nix/store/zw0kqjj6nxqadi0z78zhs9sf22ajwhq8-libc-hack.drv'
net.conf> building '/nix/store/if9s1b53b7fb0wx5173shyp1pb0i7nwb-net.conf.drv'
restrict-message> building '/nix/store/mvfjri1kag0779mri34jdnw70pvmvdzj-restrict-message.drv'
sm64coopdx.desktop> building '/nix/store/lkargw1bf4kp51vpq0ibsbv996qjhkky-sm64coopdx.desktop.drv'
stage-2-init.sh> building '/nix/store/675pz61vf3fizvv8cqcllldf1176rkk3-stage-2-init.sh.drv'
unit-console-getty.service-disabled> building '/nix/store/kwxrrffciw725b7n17k3a6432zgw1ykq-unit-console-getty.service-disabled.drv'
unit-hibernate.target-disabled> building '/nix/store/wqm5m7s4ivkzs9j39xq2mxcl95dh470i-unit-hibernate.target-disabled.drv'
unit-hybrid-sleep.target-disabled> building '/nix/store/vrcdzwh461fxypxwspxwnjnhdz4nf4qx-unit-hybrid-sleep.target-disabled.drv'
builder.pl> Running phase: patchPhase
builder.pl> Running phase: updateAutotoolsGnuConfigScriptsPhase
builder.pl> Running phase: configurePhase
builder.pl> no configure script, doing nothing
builder.pl> Running phase: buildPhase
builder.pl> Running phase: checkPhase
builder.pl> Running phase: installPhase
builder.pl> no Makefile or custom installPhase, doing nothing
builder.pl> Running phase: fixupPhase
builder.pl> shrinking RPATHs of ELF executables and libraries in /nix/store/xswaqikx6zmlyjvd0dbah1ir0f4ja3rv-builder.pl
builder.pl> checking for references to /build/ in /nix/store/xswaqikx6zmlyjvd0dbah1ir0f4ja3rv-builder.pl...
builder.pl> patching script interpreter paths in /nix/store/xswaqikx6zmlyjvd0dbah1ir0f4ja3rv-builder.pl
ensure-all-wrappers-paths-exist> Checking that Nix store paths of all wrapped programs exist... OK
stage-2-init.sh> Running phase: patchPhase
stage-2-init.sh> Running phase: updateAutotoolsGnuConfigScriptsPhase
stage-2-init.sh> Running phase: configurePhase
stage-2-init.sh> no configure script, doing nothing
stage-2-init.sh> Running phase: buildPhase
stage-2-init.sh> Running phase: checkPhase
stage-2-init.sh> Running phase: installPhase
stage-2-init.sh> no Makefile or custom installPhase, doing nothing
stage-2-init.sh> Running phase: fixupPhase
stage-2-init.sh> shrinking RPATHs of ELF executables and libraries in /nix/store/a2vq15pim7hd1d2a7wbahb10q8k5ma9p-stage-2-init.sh
stage-2-init.sh> checking for references to /build/ in /nix/store/a2vq15pim7hd1d2a7wbahb10q8k5ma9p-stage-2-init.sh...
stage-2-init.sh> patching script interpreter paths in /nix/store/a2vq15pim7hd1d2a7wbahb10q8k5ma9p-stage-2-init.sh
copying path '/nix/store/6wnp5g26ay36ggznd85kdmhmm9fwv2k0-dotnet-aspnetcore-runtime-wrapped-10.0.11' from 'https://cache.nixos.org'
copying path '/nix/store/irr5zqkfn56s9lar1f7lhrd68ah15aa7-dotnet-runtime-wrapped-10.0.11' from 'https://cache.nixos.org'
┏━ 5 Errors:
┃ error: Cannot build '/nix/store/4b4b1aa5i9dfy40jd2dp0lv6r86jvrvz-nixos-system-hkpc-26.05.20260909.6aefcda.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/pwld5pxpvcn0bkqmj9wwyqj6j47h6j4c-nixos-system-hkpc-26.05.20260909.6aefcda
┃ error: Cannot build '/nix/store/6f4dr2m59k5ylw6vg1lvscr6p1r20k3r-system-path.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/cw4rlwh6iciz5j1p9rh5vrqxxqmqqvi9-system-path
┃ error: Cannot build '/nix/store/xw75w7dgkkl3bf51a31jv5wcgf9zqzy1-sm64coopdx-1.4.1.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/gb4pxlml6wxgkvhkfddmhgbaszgbvim4-sm64coopdx-1.4.1
┃ error: Cannot build '/nix/store/gd8pq7vz6ixlp0ijw8n9584kzzj3f1kc-baserom-us-safety-dir.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/bymvpm8891zyw33f1drw9q35vh6888gh-baserom-us-safety-dir
┃ error: Cannot build '/nix/store/xk1h8n0ci1zbhr3pd0dcxjsxb8lqsv6m-baserom.us.z64.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/h7jbvsvas5h7gxfr90f8rxkc8455zp0z-baserom.us.z64
┣━ Dependency Graph:
┃ ┌─ ✔ ensure-all-wrappers-paths-exist ⏱ 1s
┃ ├─ ✔ stage-2-init.sh ⏱ 1s
┃ ├─ ✔ perl-5.42.0-env
┃ ├─ ⏸ activate waiting for 1 ⚠ 2 ↓ ⏸
┃ │     ┌─ ⏸ unit-dbus-broker.service waiting for 1 ⚠ 2 ↓ ⏸
┃ │  ┌─ ⏸ user-units
┃ │  │  ┌─ ✔ unit-hybrid-sleep.target-disabled ⏱ 1s
┃ │  │  ├─ ✔ unit-pipewire-pulse.service-disabled
┃ │  │  ├─ ✔ unit-pipewire-pulse.socket-disabled
┃ │  │  ├─ ✔ unit-pipewire.service-disabled
┃ │  │  ├─ ✔ unit-pipewire.socket-disabled
┃ │  │  ├─ ✔ unit-suspend-then-hibernate.target-disabled
┃ │  │  ├─ ✔ unit-wireplumber.service-disabled
┃ │  │  │     ┌─ ⏸ dbus-1 waiting for 1 ⚠ 2 ↓ ⏸
┃ │  │  │  ┌─ ⏸ X-Restart-Triggers-dbus-broker
┃ │  │  ├─ ⏸ unit-dbus-broker.service
┃ │  │  │  ┌─ ⏸ X-Restart-Triggers-polkit waiting for 1 ⚠ 2 ↓ ⏸
┃ │  │  ├─ ⏸ unit-polkit.service
┃ │  │  │     ┌─ ✔ builder.pl ⏱ 1s
┃ │  │  │     │        ┌─ ↓ ⏸ libssh2-1.11.1 waiting for 1 ↓ ⏸
┃ │  │  │     │     ┌─ ↓ ⏸ curl-8.21.0
┃ │  │  │     │  ┌─ ⏸ source
┃ │  │  │     │  │  ┌─ ⚠ baserom.us.z64 failed with exit code 1 after ⏱ 0s
┃ │  │  │     │  ├─ ⏸ baserom-us-safety-dir
┃ │  │  │     ├─ ⏸ sm64coopdx-1.4.1
┃ │  │  │  ┌─ ⏸ system-path
┃ │  │  ├─ ⏸ unit-accounts-daemon.service
┃ │  ├─ ⏸ system-units
┃ ├─ ⏸ etc
┃ ⏸ nixos-system-hkpc-26.05.20260909.6aefcda
┣━━━ Builds            │ Downloads        │ Host
┃        │ ✔ 19 │      │     │      │     │       localhost
┃        │      │      │     │ ↓ 69 │     │ cache.nixos.org (https)
┗━ ∑ ⏵ 0 │ ✔ 19 │ ⏸ 16 │ ↓ 0 │ ↓ 69 │ ⏸ 2 │ ⚠ Exited after 1 build failures at 10:05:49 after 14s
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, GLF-OS, 26.05 (Yarara), 26.05.20260909.6aefcda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/bx7ivhrfvs5263ryip99zkc1v0x853i2-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561838
