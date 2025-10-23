From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.14.1 -> 0.14.2
Date: Thu, 23 Oct 2025 16:17:25 +0000
Message-ID: <454922.c3437913365@nixpkgs.nixlore.dev>
In-Reply-To: <454922@nixpkgs.nixlore.dev>
References: <454922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454922#issuecomment-3437913365
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454922`
Commit: [`64061357f6ffda9d3db46d5db2a8afff1ae92a4b`](https://github.com/NixOS/nixpkgs/commit/64061357f6ffda9d3db46d5db2a8afff1ae92a4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64061357f6ffda9d3db46d5db2a8afff1ae92a4b..pull/454922/head))
Merge: [`bad568adf839e46cd27981f2df9d887937c1d1dd`](https://github.com/NixOS/nixpkgs/commit/bad568adf839e46cd27981f2df9d887937c1d1dd)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18753577783

---
### `x86_64-linux`

  :x: 59 packages failed to build:

- authenticator
- cobang
- daikhan
- dorion
- footage
- fractal
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot
- strawberry

---

Error logs: `x86_64-linux`

gst_all_1.gst-plugins-rs
<pre>   |
10 + use crate::colordetect::imp::color_name::Color;
   |
10 + use color_name::Color;
   |
10 + use color_thief::Color;
   |
help: if you import `Color`, refer to it directly
   |
78 -             color_name::css::Color::similar([dominant_color.r, dominant_color.g, dominant_color.b])
78 +             Color::similar([dominant_color.r, dominant_color.g, dominant_color.b])
   |

For more information about this error, try `rustc --explain E0433`.
error: could not compile `gst-plugin-videofx` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
Error: CliError { error: Some(1 job failed), exit_code: 101 }
FAILED: [code=1] plugins/libgstrsaudiofx.so plugins/libgstclaxon.so plugins/libgstlewton.so plugins/libgstspotify.so plugins/libgstrsfile.so plugins/libgstthreadshare.so plugins/libgstmp4.so plugins/libgstfmp4.so plugins/libgstaws.so plugins/libgsthlssink3.so plugins/libgstndi.so plugins/libgstrsonvif.so plugins/libgstraptorq.so plugins/libgstreqwest.so plugins/libgstrsrtp.so plugins/libgstwebrtchttp.so plugins/libgstrswebrtc.so plugins/libgsttextahead.so plugins/libgstjson.so plugins/libgstregex.so plugins/libgsttextwrap.so plugins/libgstrstracers.so plugins/libgsturiplaylistbin.so plugins/libgstcdg.so plugins/libgstrsclosedcaption.so plugins/libgstdav1d.so plugins/libgstffv1.so plugins/libgstrsflv.so plugins/libgstgif.so plugins/libgsthsv.so plugins/libgstrspng.so plugins/libgstrav1e.so plugins/libgstrsvideofx.so plugins/libgstrswebp.so plugins/libgstsodium.so plugins/libgstgtk4.so plugins/libgstfallbackswitch.so plugins/libgsttogglerecord.so
env SODIUM_USE_PKG_CONFIG=1 NASM=/nix/store/5q1xvp71wzax965l1xdwpz8ijkvhymsb-nasm-2.16.03/bin/nasm PKG_CONFIG=/nix/store/0skggkamysbh0ksc3582lb69wzrpabcg-pkg-config-wrapper-0.29.2/bin/pkg-config PKG_CONFIG_PATH=/nix/store/774mgrhgf2vrz45ajrjqxqhzslz7d8sh-gstreamer-1.26.5-dev/lib/pkgconfig:/nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/lib/pkgconfig:/nix/store/hwqbid7b85dfdvyj0ckgi2c6a4ir653q-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/z0hijbjl01x3xwqwmabddhj7l9nm7zy5-libffi-3.5.2-dev/lib/pkgconfig:/nix/store/8xqn5aalma004wc37qn4q4hh3cmk9m5n-gst-plugins-base-1.26.5-dev/lib/pkgconfig:/nix/store/qy6wc8j2pnsi5hp7h8xrjy85a6fzs47d-libdrm-2.4.126-dev/lib/pkgconfig:/nix/store/4vm27ldxmphlgyj3vf1h7dlgvj5hvj0w-openssl-3.6.0-dev/lib/pkgconfig:/nix/store/8xd82yxllimranyhgx3372c16iydxgsa-pango-1.56.4-dev/lib/pkgconfig:/nix/store/qzl1rm9n79k7019r0mm5cxvgy5h28lfi-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/ip8lx91f7w540zinadr4zk32xi1hq5ky-fontconfig-2.17.1-dev/lib/pkgconfig:/nix/store/104x1y8lq59bnmh71vcvym57grcdzc9b-freetype-2.13.3-dev/lib/pkgconfig:/nix/store/i20l7xn2a2yxdalwc2c8yp29dia5v2j7-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/r5dnrkpnds4xi52cdwakbjvvx049cj3x-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/1hkdki45cpkpkmszjm3mafac1igj6qyf-libpng-apng-1.6.50-dev/lib/pkgconfig:/nix/store/zx88hmmi1an1gfyrfbzm4ga77qii30d5-pixman-0.46.4/lib/pkgconfig:/nix/store/c70mx04ih0h6lnyqji8hgh7q1hgwcg59-libxext-1.3.6-dev/lib/pkgconfig:/nix/store/nml7jra2yzxg133ssim80aj39f4668gc-xorgproto-2024.1/share/pkgconfig:/nix/store/psd6a1kxjs4xyrqxy623s2948k0y5ash-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/xgc6bxmjmsw5qd8yfr22cqc8x215j8cs-libxrender-0.9.12-dev/lib/pkgconfig:/nix/store/20q72vi8wdb7j6p9sdnpi32477j6nv2z-libx11-1.8.12-dev/lib/pkgconfig:/nix/store/27czksni7m3kji791lvfdl40n99f71q8-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/izaxd55idp7vqyxsw8kci0y4d12zbc7h-harfbuzz-12.1.0-dev/lib/pkgconfig:/nix/store/xpwg3r0dcmn431h2ms1j0zq66ag3qsb7-graphite2-1.3.14-dev/lib/pkgconfig:/nix/store/y2kz6kw58c3hdya6h7xx308v3vj2p023-libxft-2.3.9-dev/lib/pkgconfig:/nix/store/i4gvh20y3jqfibap1hv0q3aaa1idd37d-dav1d-1.5.1-dev/lib/pkgconfig:/nix/store/y4cf6q9h3qgdvn98a9k9dcwrr78wjysj-gtk4-4.18.6-dev/lib/pkgconfig:/nix/store/1czky7inzmyir9421d8aybahp51lf2ds-gdk-pixbuf-2.42.12-dev/lib/pkgconfig:/nix/store/ks8qbv15kvqsixbhs1vwy0nnh17y5fga-libtiff-4.7.1-dev/lib/pkgconfig:/nix/store/mfnqd0l258v2vdyxynbw2dq129z7sad3-libjpeg-turbo-3.1.2-dev/lib/pkgconfig:/nix/store/jbg4x930kfzpjfrw239y78bl6df4i8xw-graphene-1.10.8-dev/lib/pkgconfig:/nix/store/465lj8xn3vp4xfand16iqlwx1kqgc4id-wayland-1.24.0-dev/lib/pkgconfig:/nix/store/szq0xnk6r3wnq1j9xl77vbxsc4xi87wb-vulkan-loader-1.4.328.0-dev/lib/pkgconfig:/nix/store/03iq7iqv9avzxhxpf791n0asqg11rj3a-gsettings-desktop-schemas-48.0/share/pkgconfig:/nix/store/j7grhvsgxqgmr0bzf8grpn29a998qp4p-libsodium-1.0.20-dev/lib/pkgconfig:/nix/store/0vdhbsw15wcllh9q0jvhyzgn8asmavfi-libwebp-1.6.0/lib/pkgconfig:/nix/store/nk793jp7c4kjx6ahi6dkcbb8xqpivrjw-gst-plugins-bad-1.26.5-dev/lib/pkgconfig &#x27;RUSTC=rustc -C linker=gcc&#x27; /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 /build/source/cargo_wrapper.py build /build/source/build/plugins /build/source/plugins/.. /build/source/build release /nix/store/gsk9a8d81wxp6yqlzd972g4hh5xsikgw-gst-plugins-rs-0.14.2 lib --packages gst-plugin-audiofx gst-plugin-claxon gst-plugin-lewton gst-plugin-spotify gst-plugin-file gst-plugin-threadshare gst-plugin-mp4 gst-plugin-fmp4 gst-plugin-aws gst-plugin-hlssink3 gst-plugin-ndi gst-plugin-onvif gst-plugin-raptorq gst-plugin-reqwest gst-plugin-rtp gst-plugin-webrtchttp gst-plugin-webrtc gst-plugin-textahead gst-plugin-json gst-plugin-regex gst-plugin-textwrap gst-plugin-tracers gst-plugin-uriplaylistbin gst-plugin-cdg gst-plugin-closedcaption gst-plugin-dav1d gst-plugin-ffv1 gst-plugin-flavors gst-plugin-gif gst-plugin-hsv gst-plugin-png gst-plugin-rav1e gst-plugin-videofx gst-plugin-webp gst-plugin-sodium gst-plugin-gtk4 gst-plugin-fallbackswitch gst-plugin-togglerecord --depfile plugins/gst-plugins-rs.dep --lib-suffixes so --target-dir /build/source/build/plugins/../target --features gst-plugin-rav1e/asm v1_26 gst/v1_22 v1_22 gst/v1_26 clap gst-base/v1_26 v1_26 gst/v1_18 gst-base/v1_18 gst-video/v1_18 serde serde_json clap waylandegl x11egl x11glx dmabuf v1_20 gst/v1_20 gio/v2_74 glib/v2_74 gtk_v4_18
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 59 packages failed to build:

- authenticator
- cobang
- daikhan
- dorion
- footage
- fractal
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot
- strawberry

---

Error logs: `aarch64-linux`

gst_all_1.gst-plugins-rs
<pre>   |
10 + use crate::colordetect::imp::color_name::Color;
   |
10 + use color_name::Color;
   |
10 + use color_thief::Color;
   |
help: if you import `Color`, refer to it directly
   |
78 -             color_name::css::Color::similar([dominant_color.r, dominant_color.g, dominant_color.b])
78 +             Color::similar([dominant_color.r, dominant_color.g, dominant_color.b])
   |

For more information about this error, try `rustc --explain E0433`.
error: could not compile `gst-plugin-videofx` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
Error: CliError { error: Some(1 job failed), exit_code: 101 }
FAILED: [code=1] plugins/libgstrsaudiofx.so plugins/libgstclaxon.so plugins/libgstlewton.so plugins/libgstspotify.so plugins/libgstrsfile.so plugins/libgstthreadshare.so plugins/libgstmp4.so plugins/libgstfmp4.so plugins/libgstaws.so plugins/libgsthlssink3.so plugins/libgstndi.so plugins/libgstrsonvif.so plugins/libgstreqwest.so plugins/libgstrsrtp.so plugins/libgstwebrtchttp.so plugins/libgstrswebrtc.so plugins/libgsttextahead.so plugins/libgstjson.so plugins/libgstregex.so plugins/libgsttextwrap.so plugins/libgstrstracers.so plugins/libgsturiplaylistbin.so plugins/libgstcdg.so plugins/libgstrsclosedcaption.so plugins/libgstdav1d.so plugins/libgstffv1.so plugins/libgstrsflv.so plugins/libgstgif.so plugins/libgsthsv.so plugins/libgstrspng.so plugins/libgstrav1e.so plugins/libgstrsvideofx.so plugins/libgstrswebp.so plugins/libgstsodium.so plugins/libgstgtk4.so plugins/libgstfallbackswitch.so plugins/libgsttogglerecord.so
env SODIUM_USE_PKG_CONFIG=1 NASM=/nix/store/vr6fabhag6hd9x4qvam46sbdbw4myb0p-nasm-2.16.03/bin/nasm PKG_CONFIG=/nix/store/5a64chsiyriwrhdp88xag0spyryzaqv3-pkg-config-wrapper-0.29.2/bin/pkg-config PKG_CONFIG_PATH=/nix/store/arzypbpqg1855vn803banp86h351ivgy-gstreamer-1.26.5-dev/lib/pkgconfig:/nix/store/40aa0k987cnm1wnwd3yzddq0zw91vgri-glib-2.84.4-dev/lib/pkgconfig:/nix/store/gf9gccpv89cpq9jii4w9105byp9rhby9-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/b5g9cmbqlrqp7glr1zviwzh0khjbgh4v-libffi-3.5.2-dev/lib/pkgconfig:/nix/store/l5x3dbvkc86a14ywwny7zdhpl564yrlf-gst-plugins-base-1.26.5-dev/lib/pkgconfig:/nix/store/qj39gl7ayhraazdzfd5jqwpf1wz9kjlj-libdrm-2.4.126-dev/lib/pkgconfig:/nix/store/zqjp5aj4fdr4r0hh09h37v867dmfh8gg-openssl-3.6.0-dev/lib/pkgconfig:/nix/store/c6bl37933r0p9fby0cmcj9jgmb3zff0z-pango-1.56.4-dev/lib/pkgconfig:/nix/store/y11wfchm4plrs7wxjhw433686bn3qv65-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/r9p0d1b2yclcxqdkm99ci9xkzwkq14i2-fontconfig-2.17.1-dev/lib/pkgconfig:/nix/store/hl1kgfi4m11pa4an162q9jdyy771j3kb-freetype-2.13.3-dev/lib/pkgconfig:/nix/store/zxwdirzgpqafjl80dlhkp3kfziihb8z6-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/3bb36hk1alr3wcpsjn5ncw2cksx5pv97-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/i4wj4hjz70qx3awyx1kli6ifi0vha3ki-libpng-apng-1.6.50-dev/lib/pkgconfig:/nix/store/gqjlvq6ylfkd71q888fp3kxhqxh4dkgw-pixman-0.46.4/lib/pkgconfig:/nix/store/hfl0q3lkdx6n7xm6br9lrwq8mmm4553x-libxext-1.3.6-dev/lib/pkgconfig:/nix/store/bc6ikv7rq9nwdacf61g4plqv689kdaic-xorgproto-2024.1/share/pkgconfig:/nix/store/jilhraq4m90nhdaj4bp9shb7haipidpb-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/9jilcynjx8z55msrpa5csbk9k0d79nck-libxrender-0.9.12-dev/lib/pkgconfig:/nix/store/clmxrr73vj8vpz5i1lqvffdmz3b4vpnx-libx11-1.8.12-dev/lib/pkgconfig:/nix/store/vbikh53xidbdjjbi8xib3xf6cqkj1r9i-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/0qdig1lmsn7cv8f9mbjh7pha82v2hlsl-harfbuzz-12.1.0-dev/lib/pkgconfig:/nix/store/djy4fjfh893g3bms9pd4xyhn6jikbqyx-graphite2-1.3.14-dev/lib/pkgconfig:/nix/store/wd78r4lzy36nihlzl6zwqv0law9iy5n6-libxft-2.3.9-dev/lib/pkgconfig:/nix/store/dbgiyhy32ww0lczagdqngn61nrdrm4sn-dav1d-1.5.1-dev/lib/pkgconfig:/nix/store/mni5v8sjl5ldfqzkbi9cif6k8fm786w4-gtk4-4.18.6-dev/lib/pkgconfig:/nix/store/yygda2gmfrpd67n56prrv2pcbydamk26-gdk-pixbuf-2.42.12-dev/lib/pkgconfig:/nix/store/l57akhimcrd214sagy12ndv17vkcjn8c-libtiff-4.7.1-dev/lib/pkgconfig:/nix/store/9a7zz6lbvxvhhjfq0j1c8cxgz4da5zxn-libjpeg-turbo-3.1.2-dev/lib/pkgconfig:/nix/store/yn50ndi5015gvvd2yr9bgpyj96vy7nhn-graphene-1.10.8-dev/lib/pkgconfig:/nix/store/7gmhhcdckmcgf4pri1s2n2wlczcqsv58-wayland-1.24.0-dev/lib/pkgconfig:/nix/store/8sq6109n1zwdfziiy1rc08myzf3h2nhf-vulkan-loader-1.4.328.0-dev/lib/pkgconfig:/nix/store/sbyg8nchrk2sj5gblgidrldpd54n532r-gsettings-desktop-schemas-48.0/share/pkgconfig:/nix/store/syn22gzx2k6kznjpwgawfpazlii0w38s-libsodium-1.0.20-dev/lib/pkgconfig:/nix/store/qxbfidkf0mvmrn0j999pcsx0biryvsmn-libwebp-1.6.0/lib/pkgconfig:/nix/store/7fnnw6yg37j01izqpsc09val8z9pb1fm-gst-plugins-bad-1.26.5-dev/lib/pkgconfig &#x27;RUSTC=rustc -C linker=gcc&#x27; /nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13 /build/source/cargo_wrapper.py build /build/source/build/plugins /build/source/plugins/.. /build/source/build release /nix/store/fk006x34gq1kl4cfis5lzbgy8yzlp0dp-gst-plugins-rs-0.14.2 lib --packages gst-plugin-audiofx gst-plugin-claxon gst-plugin-lewton gst-plugin-spotify gst-plugin-file gst-plugin-threadshare gst-plugin-mp4 gst-plugin-fmp4 gst-plugin-aws gst-plugin-hlssink3 gst-plugin-ndi gst-plugin-onvif gst-plugin-reqwest gst-plugin-rtp gst-plugin-webrtchttp gst-plugin-webrtc gst-plugin-textahead gst-plugin-json gst-plugin-regex gst-plugin-textwrap gst-plugin-tracers gst-plugin-uriplaylistbin gst-plugin-cdg gst-plugin-closedcaption gst-plugin-dav1d gst-plugin-ffv1 gst-plugin-flavors gst-plugin-gif gst-plugin-hsv gst-plugin-png gst-plugin-rav1e gst-plugin-videofx gst-plugin-webp gst-plugin-sodium gst-plugin-gtk4 gst-plugin-fallbackswitch gst-plugin-togglerecord --depfile plugins/gst-plugins-rs.dep --lib-suffixes so --target-dir /build/source/build/plugins/../target --features gst-plugin-rav1e/asm v1_26 gst/v1_22 v1_22 gst/v1_26 clap gst-base/v1_26 v1_26 gst/v1_18 gst-base/v1_18 gst-video/v1_18 serde serde_json clap waylandegl x11egl x11glx dmabuf v1_20 gst/v1_20 gio/v2_74 glib/v2_74 gtk_v4_18
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 47 packages failed to build:

- footage
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- showtime

---

Error logs: `x86_64-darwin`

gst_all_1.gst-plugins-rs
<pre>   |
10 + use crate::colordetect::imp::color_name::Color;
   |
10 + use color_name::Color;
   |
10 + use color_thief::Color;
   |
help: if you import `Color`, refer to it directly
   |
78 -             color_name::css::Color::similar([dominant_color.r, dominant_color.g, dominant_color.b])
78 +             Color::similar([dominant_color.r, dominant_color.g, dominant_color.b])
   |

For more information about this error, try `rustc --explain E0433`.
error: could not compile `gst-plugin-videofx` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
Error: CliError { error: Some(1 job failed), exit_code: 101 }
FAILED: [code=1] plugins/libgstrsaudiofx.dylib plugins/libgstclaxon.dylib plugins/libgstlewton.dylib plugins/libgstspotify.dylib plugins/libgstrsfile.dylib plugins/libgstmp4.dylib plugins/libgstfmp4.dylib plugins/libgstaws.dylib plugins/libgsthlssink3.dylib plugins/libgstndi.dylib plugins/libgstrsonvif.dylib plugins/libgstraptorq.dylib plugins/libgstrsrtp.dylib plugins/libgstwebrtchttp.dylib plugins/libgstrswebrtc.dylib plugins/libgsttextahead.dylib plugins/libgstjson.dylib plugins/libgstregex.dylib plugins/libgsttextwrap.dylib plugins/libgstrstracers.dylib plugins/libgstcdg.dylib plugins/libgstrsclosedcaption.dylib plugins/libgstdav1d.dylib plugins/libgstffv1.dylib plugins/libgstrsflv.dylib plugins/libgstgif.dylib plugins/libgsthsv.dylib plugins/libgstrspng.dylib plugins/libgstrav1e.dylib plugins/libgstrsvideofx.dylib plugins/libgstsodium.dylib plugins/libgstgtk4.dylib plugins/libgstfallbackswitch.dylib plugins/libgsttogglerecord.dylib
env SODIUM_USE_PKG_CONFIG=1 NASM=/nix/store/cs8gq0j4mnn2vh084fc040cpl96ai8cm-nasm-2.16.03/bin/nasm PKG_CONFIG=/nix/store/d0bhmxx6l76j3j5p1dxdv3rvx5f5w9ys-pkg-config-wrapper-0.29.2/bin/pkg-config PKG_CONFIG_PATH=/nix/store/d2mnyp7sgrj7z3fxr9dfv5y19n276wxi-gstreamer-1.26.5-dev/lib/pkgconfig:/nix/store/pcc663i5kbgcgzw08kz4z8m5psc4w226-glib-2.84.4-dev/lib/pkgconfig:/nix/store/fb955bvjl2sklz4vkc1akzl41q4aamvi-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/xla7czbwc0ql2lkvy229lfmpx9k0przh-libffi-39-dev/lib/pkgconfig:/nix/store/blmpi3cbc0lv6d6himml2q5xvp3q1mfb-gst-plugins-base-1.26.5-dev/lib/pkgconfig:/nix/store/fq3jcnd91j4id2d0h85vm9nn1m1p8dm6-openssl-3.6.0-dev/lib/pkgconfig:/nix/store/x5sj75qnibarib0di0swa8v82p0z7k6v-pango-1.56.4-dev/lib/pkgconfig:/nix/store/xg2zxk99n11vmac5b2bfhamx5dxkffhc-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/dn59d3bslyc1diif8sz94x265wh9lg1a-fontconfig-2.17.1-dev/lib/pkgconfig:/nix/store/sqmyxy24njqpfc2cz4kkyw5jgzd8fgx2-freetype-2.13.3-dev/lib/pkgconfig:/nix/store/bwcjsjdypv21awgi1hdgal5jbr9pxqzj-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/w3gls5400h2r50lhhsnfkdqnzg3r86pl-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/b8swc9y6h0lk47m7mj28h8s3cwkmjd5c-libpng-apng-1.6.50-dev/lib/pkgconfig:/nix/store/9vw1crmvjvks0qxbn09z4hb2q6jrv0iw-pixman-0.46.4/lib/pkgconfig:/nix/store/hqp4zaq9wf0r80g0cmr4na5xfwjs7ims-libxext-1.3.6-dev/lib/pkgconfig:/nix/store/7f2cp9ywrd8vb9lqixgp7lkpjzll7snm-xorgproto-2024.1/share/pkgconfig:/nix/store/3r114fcwm1qa86p50bqhrbc2h2v1nw2d-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/h8ca9ypx8brfd6al6sgcks9wbvk9hdll-libxrender-0.9.12-dev/lib/pkgconfig:/nix/store/m33axbmz3af40jd601agk63mk70wqrya-libx11-1.8.12-dev/lib/pkgconfig:/nix/store/7sdkcfkcy2yzam0yg06gyqjwq4bcydr1-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/1vhnh76hbfyg47r8c6dldj4q14af2crx-harfbuzz-12.1.0-dev/lib/pkgconfig:/nix/store/assc3v90zwpp28h73id76pi56ismpq6v-graphite2-1.3.14-dev/lib/pkgconfig:/nix/store/rvc93v18zjnrvj2f2m3hf6mam3rq8h60-dav1d-1.5.1-dev/lib/pkgconfig:/nix/store/qvc1xxym2j3d47rkhlq37r4gglcb129h-gtk4-4.18.6-dev/lib/pkgconfig:/nix/store/zxnafink3crwd18d68n4rzhcq450wij5-gdk-pixbuf-2.42.12-dev/lib/pkgconfig:/nix/store/sfwmr1ypbsqf9rkx5hlwkk1z47c965yr-libtiff-4.7.1-dev/lib/pkgconfig:/nix/store/jrg71ar8iznh4ln3zrlj21c7nmhsr51j-libjpeg-turbo-3.1.2-dev/lib/pkgconfig:/nix/store/4naav8ij82z01v18rgds7bnbr1mwfvsa-graphene-1.10.8-dev/lib/pkgconfig:/nix/store/nv7awf5gy5c53923x1ihzpz2x9zv2yww-gsettings-desktop-schemas-48.0/share/pkgconfig:/nix/store/lrgjcdahyqr9yvxvslrjlifxvpgn9hv9-libsodium-1.0.20-dev/lib/pkgconfig:/nix/store/fmjsvmk63v5inmh2aa4bx5z0s1087gd4-gst-plugins-bad-1.26.5-dev/lib/pkgconfig &#x27;RUSTC=rustc -C linker=clang&#x27; /nix/store/ddvx7n1y63g4i9bg0bim3r4ick1cc8x9-python3-3.13.8/bin/python3.13 /nix/build/nix-7651-2894881974/source/cargo_wrapper.py build /nix/build/nix-7651-2894881974/source/build/plugins /nix/build/nix-7651-2894881974/source/plugins/.. /nix/build/nix-7651-2894881974/source/build release /nix/store/89qs63hyjjvjqqyij6nh7s0cz2bf36bz-gst-plugins-rs-0.14.2 lib --packages gst-plugin-audiofx gst-plugin-claxon gst-plugin-lewton gst-plugin-spotify gst-plugin-file gst-plugin-mp4 gst-plugin-fmp4 gst-plugin-aws gst-plugin-hlssink3 gst-plugin-ndi gst-plugin-onvif gst-plugin-raptorq gst-plugin-rtp gst-plugin-webrtchttp gst-plugin-webrtc gst-plugin-textahead gst-plugin-json gst-plugin-regex gst-plugin-textwrap gst-plugin-tracers gst-plugin-cdg gst-plugin-closedcaption gst-plugin-dav1d gst-plugin-ffv1 gst-plugin-flavors gst-plugin-gif gst-plugin-hsv gst-plugin-png gst-plugin-rav1e gst-plugin-videofx gst-plugin-sodium gst-plugin-gtk4 gst-plugin-fallbackswitch gst-plugin-togglerecord --depfile plugins/gst-plugins-rs.dep --lib-suffixes dylib --target-dir /nix/build/nix-7651-2894881974/source/build/plugins/../target --features gst-plugin-rav1e/asm v1_26 gst/v1_22 v1_22 gst/v1_26 gst-base/v1_26 v1_26 gst/v1_18 gst-base/v1_18 gst-video/v1_18 serde serde_json clap v1_20 gst/v1_20 gio/v2_74 glib/v2_74 gtk_v4_18
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 47 packages failed to build:

- footage
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- showtime

---

Error logs: `aarch64-darwin`

gst_all_1.gst-plugins-rs
<pre>   |
10 + use crate::colordetect::imp::color_name::Color;
   |
10 + use color_name::Color;
   |
10 + use color_thief::Color;
   |
help: if you import `Color`, refer to it directly
   |
78 -             color_name::css::Color::similar([dominant_color.r, dominant_color.g, dominant_color.b])
78 +             Color::similar([dominant_color.r, dominant_color.g, dominant_color.b])
   |

For more information about this error, try `rustc --explain E0433`.
error: could not compile `gst-plugin-videofx` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
Error: CliError { error: Some(1 job failed), exit_code: 101 }
FAILED: [code=1] plugins/libgstrsaudiofx.dylib plugins/libgstclaxon.dylib plugins/libgstlewton.dylib plugins/libgstspotify.dylib plugins/libgstrsfile.dylib plugins/libgstmp4.dylib plugins/libgstfmp4.dylib plugins/libgstaws.dylib plugins/libgsthlssink3.dylib plugins/libgstndi.dylib plugins/libgstrsonvif.dylib plugins/libgstrsrtp.dylib plugins/libgstwebrtchttp.dylib plugins/libgstrswebrtc.dylib plugins/libgsttextahead.dylib plugins/libgstjson.dylib plugins/libgstregex.dylib plugins/libgsttextwrap.dylib plugins/libgstrstracers.dylib plugins/libgstcdg.dylib plugins/libgstrsclosedcaption.dylib plugins/libgstdav1d.dylib plugins/libgstffv1.dylib plugins/libgstrsflv.dylib plugins/libgstgif.dylib plugins/libgsthsv.dylib plugins/libgstrspng.dylib plugins/libgstrav1e.dylib plugins/libgstrsvideofx.dylib plugins/libgstsodium.dylib plugins/libgstgtk4.dylib plugins/libgstfallbackswitch.dylib plugins/libgsttogglerecord.dylib
env SODIUM_USE_PKG_CONFIG=1 NASM=/nix/store/bp7ijkf1s30bsga90hr0kfhjrrvhk8gc-nasm-2.16.03/bin/nasm PKG_CONFIG=/nix/store/niz4jpjf9x38ja6i74mzx14vdnscf9va-pkg-config-wrapper-0.29.2/bin/pkg-config PKG_CONFIG_PATH=/nix/store/68aghfi02cajq5ba3asvkrxvmzycshg3-gstreamer-1.26.5-dev/lib/pkgconfig:/nix/store/s8lsssrlgwb3cx0mlai1sv5wbf64xfx6-glib-2.84.4-dev/lib/pkgconfig:/nix/store/3wwgwhqvc5anikb7i3vxnggpnsc8n31v-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/xra81c0a4vdzwxzg1yw0hafkfqxsjsh4-libffi-39-dev/lib/pkgconfig:/nix/store/80r9ach12cinipyi8dwdmgjz6sqqqqb3-gst-plugins-base-1.26.5-dev/lib/pkgconfig:/nix/store/izw5d5ncyk8rsapyq7z37sglcf624321-openssl-3.6.0-dev/lib/pkgconfig:/nix/store/mxrndm6nsy0gm6f2cv2km1j4qw9pcdnf-pango-1.56.4-dev/lib/pkgconfig:/nix/store/zfgcykna3lz78r5kg1y8jd5xy4wj8kaa-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/422psn1h4n11bs1z646dk7szambig23w-fontconfig-2.17.1-dev/lib/pkgconfig:/nix/store/x62g6y5mf3j2majdfbq7c89743128hf7-freetype-2.13.3-dev/lib/pkgconfig:/nix/store/m59jd2d3ibymbmpzrj2sw8qnsmpj1xsb-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/5rgjypn77mhlhx0f5n5f1m1q9x6ksb8m-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/mm3vcn8dg57xxagvz1z17p13mhflrpz0-libpng-apng-1.6.50-dev/lib/pkgconfig:/nix/store/7ramcci2nqy6ha278d0qfxjmyl3dhw8f-pixman-0.46.4/lib/pkgconfig:/nix/store/pzb1z6kvwal6w4w8031w5zvzv2y8ghlg-libxext-1.3.6-dev/lib/pkgconfig:/nix/store/kiw82kpxmj8n6spw44wmpvr6132sgss6-xorgproto-2024.1/share/pkgconfig:/nix/store/jsvn4sxbi3jyykiw7djzm5wfdj5haj05-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/wcz2sd1k2br82hfp73izki70wmpnd6hj-libxrender-0.9.12-dev/lib/pkgconfig:/nix/store/z0dsg2fk6c09ir7v9vgxp5wmvx30a6h1-libx11-1.8.12-dev/lib/pkgconfig:/nix/store/qwql4j4wk0fpi1qphfh9vs241ccmrd3f-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/i0k1dq48wik59g8kl31psylj5382za66-harfbuzz-12.1.0-dev/lib/pkgconfig:/nix/store/rc01v996qv897di24n1h874aaj3hlqzl-graphite2-1.3.14-dev/lib/pkgconfig:/nix/store/jh3pbd8gqx6scpnj1r4xrqsq0slzdbcw-dav1d-1.5.1-dev/lib/pkgconfig:/nix/store/f21wjh9ik5r46wvwi6jkq50j8cv261jz-gtk4-4.18.6-dev/lib/pkgconfig:/nix/store/pr5n469lkikvpiqs3mh0j1w7rnn1skqz-gdk-pixbuf-2.42.12-dev/lib/pkgconfig:/nix/store/25na8d2vzzwlisyc1lw27p4j4iwk76mv-libtiff-4.7.1-dev/lib/pkgconfig:/nix/store/qqxa6ywzjg3kwg1j6wgwb1d2hdmjb1ix-libjpeg-turbo-3.1.2-dev/lib/pkgconfig:/nix/store/wd5w1amd2syi6nwsb9fqds4pvwzbqavb-graphene-1.10.8-dev/lib/pkgconfig:/nix/store/agp9s4m8v5wfpz9kgn2prd4slf7nszk1-gsettings-desktop-schemas-48.0/share/pkgconfig:/nix/store/9igmb7g0jk0jqvf02ghw1692rm72hq5z-libsodium-1.0.20-dev/lib/pkgconfig:/nix/store/hbakaz199fgda6y6qfp7y2l5gcs3afp5-gst-plugins-bad-1.26.5-dev/lib/pkgconfig &#x27;RUSTC=rustc -C linker=clang&#x27; /nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/bin/python3.13 /nix/build/nix-6309-1553980852/source/cargo_wrapper.py build /nix/build/nix-6309-1553980852/source/build/plugins /nix/build/nix-6309-1553980852/source/plugins/.. /nix/build/nix-6309-1553980852/source/build release /nix/store/j9gvhbwff00q9p1s8mgiysvc8dq41k2q-gst-plugins-rs-0.14.2 lib --packages gst-plugin-audiofx gst-plugin-claxon gst-plugin-lewton gst-plugin-spotify gst-plugin-file gst-plugin-mp4 gst-plugin-fmp4 gst-plugin-aws gst-plugin-hlssink3 gst-plugin-ndi gst-plugin-onvif gst-plugin-rtp gst-plugin-webrtchttp gst-plugin-webrtc gst-plugin-textahead gst-plugin-json gst-plugin-regex gst-plugin-textwrap gst-plugin-tracers gst-plugin-cdg gst-plugin-closedcaption gst-plugin-dav1d gst-plugin-ffv1 gst-plugin-flavors gst-plugin-gif gst-plugin-hsv gst-plugin-png gst-plugin-rav1e gst-plugin-videofx gst-plugin-sodium gst-plugin-gtk4 gst-plugin-fallbackswitch gst-plugin-togglerecord --depfile plugins/gst-plugins-rs.dep --lib-suffixes dylib --target-dir /nix/build/nix-6309-1553980852/source/build/plugins/../target --features gst-plugin-rav1e/asm v1_26 gst/v1_22 v1_22 gst/v1_26 gst-base/v1_26 v1_26 gst/v1_18 gst-base/v1_18 gst-video/v1_18 serde serde_json clap v1_20 gst/v1_20 gio/v2_74 glib/v2_74 gtk_v4_18
ninja: build stopped: subcommand failed.</pre>
