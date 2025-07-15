From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hopper
Date: Tue, 15 Jul 2025 09:05:50 +0000
Message-ID: <425348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425348
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix-shell -p hopper
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/gih6q5pq261lkfmfv5ywz8l5zzdr9s5y-hopper-5.18.0.drv
building '/nix/store/gih6q5pq261lkfmfv5ywz8l5zzdr9s5y-hopper-5.18.0.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/yg56kxivdsq1vszndpicb7dn1188bxwc-Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1742924750 of file "./opt/hopper-v4/lib/libtinfo.so.6"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
Running phase: installPhase
Running phase: qtOwnPathsHook
Running phase: fixupPhase
wrapping Qt applications in /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/sbin /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/libexec /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/Applications
wrapping /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin/hopper
shrinking RPATHs of ELF executables and libraries in /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0
shrinking /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin/.hopper-wrapped
shrinking /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin/hopper
shrinking /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libBlocksRuntime.so.0
shrinking /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libdispatch.so.0.1.3.1
shrinking /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libgnustep-base.so.1.27.0
shrinking /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libHopperCore.so
shrinking /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libkqueue.so.0
shrinking /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libpthread_workqueue.so.0
checking for references to /build/ in /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0...
patching script interpreter paths in /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0
stripping (with command strip and flags -S -p) in  /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/lk53flkdqxjc8j81aihzvssaqi7x8myc-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/fk5i9pjkxzqlwa2dfnbysl17qpniqidz-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/glqxq6b8k39lsskswyc56g1a0s6hdlwy-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/gbp1h3mb6sb6hpwa0k7d9q6vv2darjsa-wrap-qt5-apps-hook/lib'),
          PosixPath('/nix/store/xscwr7nmmvlbhdf86fcjcwixghy95nbq-qtbase-5.15.17-dev/lib'),
          PosixPath('/nix/store/j2gi38k4h3hr2mrqaqisv774p2kypyqm-libxml2-2.14.4-unstable-2025-06-20-dev/lib'),
          PosixPath('/nix/store/l9clnj6mfz3q6768mpp0526na1c9mn6s-find-xml-catalogs-hook/lib'),
          PosixPath('/nix/store/6nkpkcyklsx37vvanr73dnw0qbs97xry-libxml2-2.14.4-unstable-2025-06-20-bin/lib'),
          PosixPath('/nix/store/ii6cjlj3fjbz4zvygf0f3c4yvi37h56x-libxml2-2.14.4-unstable-2025-06-20/lib'),
          PosixPath('/nix/store/hkw5nnqb72c5ycjjdyqa8wq9m363jqq6-libxslt-1.1.43-dev/lib'),
          PosixPath('/nix/store/y1ka8kgvmlsjiijbmq0kilmgh6p6j2s4-libxslt-1.1.43-bin/lib'),
          PosixPath('/nix/store/asv3l0ddkpw57ldrlnkvc4ylwgmib2is-libxslt-1.1.43/lib'),
          PosixPath('/nix/store/jyi9ix8mpg6zb22d14ibsxblyz7qm9lw-openssl-3.5.1-dev/lib'),
          PosixPath('/nix/store/x9h21yvdf2sz1wfa5g3ppd0g8c7jcga9-openssl-3.5.1-bin/lib'),
          PosixPath('/nix/store/wadq4gzybbvg5243d90l9x4mw3459r3a-openssl-3.5.1/lib'),
          PosixPath('/nix/store/v3j55hawjfrv8ffmf43dhkjfykl0pwc3-sqlite-3.50.1-dev/lib'),
          PosixPath('/nix/store/9r3s1a6c152f527lfhc9w2n5r21l2h2f-sqlite-3.50.1-bin/lib'),
          PosixPath('/nix/store/5x3inxk2l78ygb75kbhim3g2w67fra2r-sqlite-3.50.1/lib'),
          PosixPath('/nix/store/1hwa9m4q8nawlgmrj4mnjk355jjr9m12-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib'),
          PosixPath('/nix/store/sn4ric994isvp1ndp7cpv9zbzwacf2hi-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/6kjdpwra4wjcp61ig7l023kbappwsj5k-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/l27d5inaj8rjdpc1y5s7rmaciak2gpb7-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/5zz0lpl9pfb72vcal9hzr8d6lnv0n2ny-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/bibgd7mmkv4lf8fkmiwiaa1rysk9p9gs-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/pazhpyf2g67czh2g7za2vbx20jg6fgpd-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/5h90pcipxzwpw270ixpr5770m5pjb7bz-brotli-1.1.0/lib'),
          PosixPath('/nix/store/1iyqlkkf53jzm3nd0xcd8pia6im7q8p6-libpng-apng-1.6.47-dev/lib'),
          PosixPath('/nix/store/4h3bvqsxa229qdqrw7z9spdzsqahs2hn-libpng-apng-1.6.47/lib'),
          PosixPath('/nix/store/ba8c3gyj3np25v6azfmfivh6bdi60zr0-freetype-2.13.3/lib'),
          PosixPath('/nix/store/czcbagnihf1f0fgh1jknw1kawjyswa3w-harfbuzz-11.2.1-dev/lib'),
          PosixPath('/nix/store/y5gvsd89sh65iv6p4ar0qshaa7b92axy-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/yhrz0aid2gc7543cydwf9p7kqsx2c639-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/4grh04r663f9dsa8pahh6r7d40dnkff1-harfbuzz-11.2.1/lib'),
          PosixPath('/nix/store/63kddd5sjii3qlp7ajagvhg72ch2pd51-icu4c-76.1-dev/lib'),
          PosixPath('/nix/store/5zvlhgwm3477jvil43pdqw9jbarcywyj-icu4c-76.1/lib'),
          PosixPath('/nix/store/l7pdg2zddf5vksy99hw08cix9vn3j5dp-libjpeg-turbo-3.1.1-dev/lib'),
          PosixPath('/nix/store/dw72m68j43iciap56swx07zzai1cb002-libjpeg-turbo-3.1.1-bin/lib'),
          PosixPath('/nix/store/15rkcy8rnhnv4cbai5q7dgsmhpj7nznj-libjpeg-turbo-3.1.1/lib'),
          PosixPath('/nix/store/yirmlil4yq8pfga5n7nj57x5cblr31b1-pcre2-10.44-dev/lib'),
          PosixPath('/nix/store/b2vm0rdq6ivqwgb8qmi4czwdpzzzb6a4-pcre2-10.44-bin/lib'),
          PosixPath('/nix/store/39hdlpl2586k2m75wgmydnrj5rzyhsnh-pcre2-10.44/lib'),
          PosixPath('/nix/store/565arj5rvv6jq52y17pzff17pzgkg77h-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/asklcdsi18a1kdf8f6nsmv4jl2izxn6m-expat-2.7.1-dev/lib'),
          PosixPath('/nix/store/4ciq67pdwyc43a5y1h63wcipl54f938w-expat-2.7.1/lib'),
          PosixPath('/nix/store/7b2abh5dbx4yr23fqs0xjkws6br9kz94-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/ib89gwl5gzhqrzmgnpmq4fn1w73nndd7-dbus-1.14.10/lib'),
          PosixPath('/nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/lib'),
          PosixPath('/nix/store/vza8yi0m7chs2xysji30jqf7hqsylr19-libffi-3.4.8-dev/lib'),
          PosixPath('/nix/store/v4vqyvb5gq799b1v3qf5lyyij7pnjfiz-libffi-3.4.8/lib'),
          PosixPath('/nix/store/idymwwnvsx6si5ihybrl1zkpgp38y617-gettext-0.25/lib'),
          PosixPath('/nix/store/bjva4ax8fjkl2m9ccbbdfysr9qa3phb4-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/0vdlvmi7zib7p19g7yc8dq42wkrr6738-glib-2.84.3-bin/lib'),
          PosixPath('/nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib'),
          PosixPath('/nix/store/w76sajzfby010nvyxl1mrs05h8r0yx11-systemd-minimal-libs-257.6-dev/lib'),
          PosixPath('/nix/store/pb6fwczgq5d08yppb0mxsbvvzi2wl71g-systemd-minimal-libs-257.6/lib'),
          PosixPath('/nix/store/r1h4ma6cljkf8hxbrih6cfmbqv0rimbm-fontconfig-2.16.2-dev/lib'),
          PosixPath('/nix/store/qni1as4wxh0wbpff0hh7lkjzq6r764ik-fontconfig-2.16.2-bin/lib'),
          PosixPath('/nix/store/543757pg6b05fhmqk6xcfahah86i9srp-fontconfig-2.16.2-lib/lib'),
          PosixPath('/nix/store/54vm0ic6q968535p80mcyylfsfil77n6-libdrm-2.4.124-dev/lib'),
          PosixPath('/nix/store/8wgiyxz048dz2790hl0ks9d8yzjh2i23-libdrm-2.4.124-bin/lib'),
          PosixPath('/nix/store/r99pbih59a8yp73f1cgcb63iwg55m3zb-libdrm-2.4.124/lib'),
          PosixPath('/nix/store/b5i8r0l5bnaj8khjz4lsmsdph8dkha3s-libX11-1.8.12-dev/lib'),
          PosixPath('/nix/store/l1qkka1svxk8s0myynmb6kgl0ni19mjk-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/y91x77rjip3i5zdza2ikf2lj80qc0286-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/rcm8ry0f10l80h5l26s74p4ik5wsbzas-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/pahwl2rq51dmwrn8czks27yy3sa3byg9-libX11-1.8.12/lib'),
          PosixPath('/nix/store/za2qjbp6hs31jl72dysl0xdbrd3cxv5y-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/47hg17byzghi0cy8wcldskpa0fg6a43s-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/ksi1cmprh96psxs72y786w3m30l6x7wm-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/0j0g1zi101flk6xbixmnws1jyagyhqdr-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/4mv872ij8d5m4zwyc93b552nsiavh23s-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/kccsaaa86dads64yfyd6f6lhp6p5righ-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/zv8s9b9vq8b2shavwq7s8j5inw34d9sy-libXau-1.0.12/lib'),
          PosixPath('/nix/store/844cgxkyzi1nrilvamxr08gs9l278gx9-libXext-1.3.6/lib'),
          PosixPath('/nix/store/dq8drsfycnld3h65d3csazznfrmq6mjk-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/474ia8w6cpw6vmhbsvbf5zx7bx5md4bv-libXi-1.8.2/lib'),
          PosixPath('/nix/store/qm8w11nch1vj2zrkfijmdsmcnxw0ma92-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/sczkw2z74zm3niylbfgxh211b3cs9k9f-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/9bbiy9b9j5gr4aih6glx2zsdavl75w33-libxkbcommon-1.10.0-dev/lib'),
          PosixPath('/nix/store/dc49la2pfdzf93inii1icqj7rfiar2cr-libxkbcommon-1.10.0/lib'),
          PosixPath('/nix/store/im3krz1gns8n9yxvydmlyw3mdlvlgd50-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/677y9jhjcjynnrgw8f95zkj3dhbjl7lg-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/rgsp9px60pya1js5qfspmvlhvh45mw7r-xcb-util-image-0.4.1-dev/lib'),
          PosixPath('/nix/store/s98kkiklmy3mb3yddqyd1hlkxigdz8jx-xcb-util-image-0.4.1/lib'),
          PosixPath('/nix/store/12449bjf1f8fvvc0cblql5784phs1g07-xcb-util-keysyms-0.4.1-dev/lib'),
          PosixPath('/nix/store/mlmsm7c3frx44i3igy8k5q7wd5l3r6nz-xcb-util-keysyms-0.4.1/lib'),
          PosixPath('/nix/store/1qi00w3pnn9biypcw9gjll6sb8vz2rwk-xcb-util-renderutil-0.3.10-dev/lib'),
          PosixPath('/nix/store/xgf0sc609ljnm49ybkkqbyjg28l8hymi-xcb-util-renderutil-0.3.10/lib'),
          PosixPath('/nix/store/46r9xhmhaqq03vf06wzh2nqj9sbmlf3c-xcb-util-wm-0.4.2-dev/lib'),
          PosixPath('/nix/store/f3p93y4x0why2zvw514g68r2b38rskd5-xcb-util-wm-0.4.2/lib'),
          PosixPath('/nix/store/8xbbdx4ckcdj76ldb0cbym965whipq72-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/iyy1g70fhkz3hsrckbmbqgxik1j9779c-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/vzdm874v8p3j4b11fsq8fx82w6c6ylna-qtbase-5.15.17-bin/lib'),
          PosixPath('/nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib'),
          PosixPath('/nix/store/zi9p9aipv9q0gc268lacjxgxv9bi4jm6-make-binary-wrapper-hook/lib'),
          PosixPath('/nix/store/6ljwwrx98zcjdq9br2n7aag3rnsz5pin-die-hook/lib'),
          PosixPath('/nix/store/rk1h2ji9clj9b8c31x7cpdhki0i1ld6p-qtwayland-5.15.17-dev/lib'),
          PosixPath('/nix/store/y2i9r2m4wz1m33mlm1bjl3w9d6558775-qtquickcontrols-5.15.17-dev/lib'),
          PosixPath('/nix/store/2d3hhhab0h77cx9r85f8b283zc4r2rbh-qtdeclarative-5.15.17-dev/lib'),
          PosixPath('/nix/store/4q5dk9my9h4wikjhhcv21kyr3k9bl33c-qtsvg-5.15.17-dev/lib'),
          PosixPath('/nix/store/iaw4qlydv0mk6fpv8lln9y9qcivg65yp-qtsvg-5.15.17-bin/lib'),
          PosixPath('/nix/store/gn4cnifhcgpkhpdcspqzs3w1gdqbayrw-qtsvg-5.15.17/lib'),
          PosixPath('/nix/store/86p05yzxb7xm9dhciygycsxl5pfswhzw-qtdeclarative-5.15.17-bin/lib'),
          PosixPath('/nix/store/v5l660s1xmwv5dyidx5agbrqq1ma98h0-qtdeclarative-5.15.17/lib'),
          PosixPath('/nix/store/apvc59894iqv9r81g4iwyxxrdr1r7ipc-qtquickcontrols-5.15.17/lib'),
          PosixPath('/nix/store/m771rkb07aldrw7xz9010fzb75zh0s3m-qtwayland-5.15.17-bin/lib'),
          PosixPath('/nix/store/gg5p7bpl7lc23m7csngis5vl4wrdhcwx-qtwayland-5.15.17/lib'),
          PosixPath('/nix/store/3971v240cnz6z2ijm77jprx9nc92baxj-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/776kzljyiiscarkhfqpn0wn293pkrc1p-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/4bawv6x85435v6s624sfk5cdpg9gr6yq-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/j1swvs35pkzpw7vag5s4hndll1q31g40-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/lib'),
          PosixPath('/nix/store/svk6gmy4wbf0y2v8j3g8fw0jx6zhixqf-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib'),
          PosixPath('/nix/store/1g6m43nhqma2c76h8fc9d2mlwi2j3x9y-libbsd-0.12.2-dev/lib'),
          PosixPath('/nix/store/j39lirgq4hp931fwn4n298d93z4vvm5n-libmd-1.1.0/lib'),
          PosixPath('/nix/store/713p52w7ch02mp501rfyk8rpj92ndww3-libbsd-0.12.2/lib'),
          PosixPath('/nix/store/lq65arsqsbflkd6ir02wd3pqv356b5ld-libffi-3.3-dev/lib'),
          PosixPath('/nix/store/zpyqizfpkygk3pw53722xh0kp9dnnvld-libffi-3.3/lib'),
          PosixPath('/nix/store/8s5j2zi7wvxc4k9d8dmldn4plrbhzqax-ncurses-6.5-dev/lib'),
          PosixPath('/nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib'),
          PosixPath('/nix/store/lk53flkdqxjc8j81aihzvssaqi7x8myc-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/fk5i9pjkxzqlwa2dfnbysl17qpniqidz-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/glqxq6b8k39lsskswyc56g1a0s6hdlwy-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/gbp1h3mb6sb6hpwa0k7d9q6vv2darjsa-wrap-qt5-apps-hook/lib'),
          PosixPath('/nix/store/xscwr7nmmvlbhdf86fcjcwixghy95nbq-qtbase-5.15.17-dev/lib'),
          PosixPath('/nix/store/j2gi38k4h3hr2mrqaqisv774p2kypyqm-libxml2-2.14.4-unstable-2025-06-20-dev/lib'),
          PosixPath('/nix/store/l9clnj6mfz3q6768mpp0526na1c9mn6s-find-xml-catalogs-hook/lib'),
          PosixPath('/nix/store/6nkpkcyklsx37vvanr73dnw0qbs97xry-libxml2-2.14.4-unstable-2025-06-20-bin/lib'),
          PosixPath('/nix/store/ii6cjlj3fjbz4zvygf0f3c4yvi37h56x-libxml2-2.14.4-unstable-2025-06-20/lib'),
          PosixPath('/nix/store/hkw5nnqb72c5ycjjdyqa8wq9m363jqq6-libxslt-1.1.43-dev/lib'),
          PosixPath('/nix/store/y1ka8kgvmlsjiijbmq0kilmgh6p6j2s4-libxslt-1.1.43-bin/lib'),
          PosixPath('/nix/store/asv3l0ddkpw57ldrlnkvc4ylwgmib2is-libxslt-1.1.43/lib'),
          PosixPath('/nix/store/jyi9ix8mpg6zb22d14ibsxblyz7qm9lw-openssl-3.5.1-dev/lib'),
          PosixPath('/nix/store/x9h21yvdf2sz1wfa5g3ppd0g8c7jcga9-openssl-3.5.1-bin/lib'),
          PosixPath('/nix/store/wadq4gzybbvg5243d90l9x4mw3459r3a-openssl-3.5.1/lib'),
          PosixPath('/nix/store/v3j55hawjfrv8ffmf43dhkjfykl0pwc3-sqlite-3.50.1-dev/lib'),
          PosixPath('/nix/store/9r3s1a6c152f527lfhc9w2n5r21l2h2f-sqlite-3.50.1-bin/lib'),
          PosixPath('/nix/store/5x3inxk2l78ygb75kbhim3g2w67fra2r-sqlite-3.50.1/lib'),
          PosixPath('/nix/store/1hwa9m4q8nawlgmrj4mnjk355jjr9m12-zlib-1.3.1-dev/lib'),
          PosixPath('/nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib'),
          PosixPath('/nix/store/sn4ric994isvp1ndp7cpv9zbzwacf2hi-freetype-2.13.3-dev/lib'),
          PosixPath('/nix/store/6kjdpwra4wjcp61ig7l023kbappwsj5k-bzip2-1.0.8-dev/lib'),
          PosixPath('/nix/store/l27d5inaj8rjdpc1y5s7rmaciak2gpb7-bzip2-1.0.8-bin/lib'),
          PosixPath('/nix/store/5zz0lpl9pfb72vcal9hzr8d6lnv0n2ny-bzip2-1.0.8/lib'),
          PosixPath('/nix/store/bibgd7mmkv4lf8fkmiwiaa1rysk9p9gs-brotli-1.1.0-dev/lib'),
          PosixPath('/nix/store/pazhpyf2g67czh2g7za2vbx20jg6fgpd-brotli-1.1.0-lib/lib'),
          PosixPath('/nix/store/5h90pcipxzwpw270ixpr5770m5pjb7bz-brotli-1.1.0/lib'),
          PosixPath('/nix/store/1iyqlkkf53jzm3nd0xcd8pia6im7q8p6-libpng-apng-1.6.47-dev/lib'),
          PosixPath('/nix/store/4h3bvqsxa229qdqrw7z9spdzsqahs2hn-libpng-apng-1.6.47/lib'),
          PosixPath('/nix/store/ba8c3gyj3np25v6azfmfivh6bdi60zr0-freetype-2.13.3/lib'),
          PosixPath('/nix/store/czcbagnihf1f0fgh1jknw1kawjyswa3w-harfbuzz-11.2.1-dev/lib'),
          PosixPath('/nix/store/y5gvsd89sh65iv6p4ar0qshaa7b92axy-graphite2-1.3.14-dev/lib'),
          PosixPath('/nix/store/yhrz0aid2gc7543cydwf9p7kqsx2c639-graphite2-1.3.14/lib'),
          PosixPath('/nix/store/4grh04r663f9dsa8pahh6r7d40dnkff1-harfbuzz-11.2.1/lib'),
          PosixPath('/nix/store/63kddd5sjii3qlp7ajagvhg72ch2pd51-icu4c-76.1-dev/lib'),
          PosixPath('/nix/store/5zvlhgwm3477jvil43pdqw9jbarcywyj-icu4c-76.1/lib'),
          PosixPath('/nix/store/l7pdg2zddf5vksy99hw08cix9vn3j5dp-libjpeg-turbo-3.1.1-dev/lib'),
          PosixPath('/nix/store/dw72m68j43iciap56swx07zzai1cb002-libjpeg-turbo-3.1.1-bin/lib'),
          PosixPath('/nix/store/15rkcy8rnhnv4cbai5q7dgsmhpj7nznj-libjpeg-turbo-3.1.1/lib'),
          PosixPath('/nix/store/yirmlil4yq8pfga5n7nj57x5cblr31b1-pcre2-10.44-dev/lib'),
          PosixPath('/nix/store/b2vm0rdq6ivqwgb8qmi4czwdpzzzb6a4-pcre2-10.44-bin/lib'),
          PosixPath('/nix/store/39hdlpl2586k2m75wgmydnrj5rzyhsnh-pcre2-10.44/lib'),
          PosixPath('/nix/store/565arj5rvv6jq52y17pzff17pzgkg77h-dbus-1.14.10-dev/lib'),
          PosixPath('/nix/store/asklcdsi18a1kdf8f6nsmv4jl2izxn6m-expat-2.7.1-dev/lib'),
          PosixPath('/nix/store/4ciq67pdwyc43a5y1h63wcipl54f938w-expat-2.7.1/lib'),
          PosixPath('/nix/store/7b2abh5dbx4yr23fqs0xjkws6br9kz94-dbus-1.14.10-lib/lib'),
          PosixPath('/nix/store/ib89gwl5gzhqrzmgnpmq4fn1w73nndd7-dbus-1.14.10/lib'),
          PosixPath('/nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/lib'),
          PosixPath('/nix/store/vza8yi0m7chs2xysji30jqf7hqsylr19-libffi-3.4.8-dev/lib'),
          PosixPath('/nix/store/v4vqyvb5gq799b1v3qf5lyyij7pnjfiz-libffi-3.4.8/lib'),
          PosixPath('/nix/store/idymwwnvsx6si5ihybrl1zkpgp38y617-gettext-0.25/lib'),
          PosixPath('/nix/store/bjva4ax8fjkl2m9ccbbdfysr9qa3phb4-glibc-iconv-2.40/lib'),
          PosixPath('/nix/store/0vdlvmi7zib7p19g7yc8dq42wkrr6738-glib-2.84.3-bin/lib'),
          PosixPath('/nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib'),
          PosixPath('/nix/store/w76sajzfby010nvyxl1mrs05h8r0yx11-systemd-minimal-libs-257.6-dev/lib'),
          PosixPath('/nix/store/pb6fwczgq5d08yppb0mxsbvvzi2wl71g-systemd-minimal-libs-257.6/lib'),
          PosixPath('/nix/store/r1h4ma6cljkf8hxbrih6cfmbqv0rimbm-fontconfig-2.16.2-dev/lib'),
          PosixPath('/nix/store/qni1as4wxh0wbpff0hh7lkjzq6r764ik-fontconfig-2.16.2-bin/lib'),
          PosixPath('/nix/store/543757pg6b05fhmqk6xcfahah86i9srp-fontconfig-2.16.2-lib/lib'),
          PosixPath('/nix/store/54vm0ic6q968535p80mcyylfsfil77n6-libdrm-2.4.124-dev/lib'),
          PosixPath('/nix/store/8wgiyxz048dz2790hl0ks9d8yzjh2i23-libdrm-2.4.124-bin/lib'),
          PosixPath('/nix/store/r99pbih59a8yp73f1cgcb63iwg55m3zb-libdrm-2.4.124/lib'),
          PosixPath('/nix/store/b5i8r0l5bnaj8khjz4lsmsdph8dkha3s-libX11-1.8.12-dev/lib'),
          PosixPath('/nix/store/l1qkka1svxk8s0myynmb6kgl0ni19mjk-xorgproto-2024.1/lib'),
          PosixPath('/nix/store/y91x77rjip3i5zdza2ikf2lj80qc0286-libxcb-1.17.0-dev/lib'),
          PosixPath('/nix/store/rcm8ry0f10l80h5l26s74p4ik5wsbzas-libxcb-1.17.0/lib'),
          PosixPath('/nix/store/pahwl2rq51dmwrn8czks27yy3sa3byg9-libX11-1.8.12/lib'),
          PosixPath('/nix/store/za2qjbp6hs31jl72dysl0xdbrd3cxv5y-libXcomposite-0.4.6-dev/lib'),
          PosixPath('/nix/store/47hg17byzghi0cy8wcldskpa0fg6a43s-libXfixes-6.0.1-dev/lib'),
          PosixPath('/nix/store/ksi1cmprh96psxs72y786w3m30l6x7wm-libXfixes-6.0.1/lib'),
          PosixPath('/nix/store/0j0g1zi101flk6xbixmnws1jyagyhqdr-libXcomposite-0.4.6/lib'),
          PosixPath('/nix/store/4mv872ij8d5m4zwyc93b552nsiavh23s-libXext-1.3.6-dev/lib'),
          PosixPath('/nix/store/kccsaaa86dads64yfyd6f6lhp6p5righ-libXau-1.0.12-dev/lib'),
          PosixPath('/nix/store/zv8s9b9vq8b2shavwq7s8j5inw34d9sy-libXau-1.0.12/lib'),
          PosixPath('/nix/store/844cgxkyzi1nrilvamxr08gs9l278gx9-libXext-1.3.6/lib'),
          PosixPath('/nix/store/dq8drsfycnld3h65d3csazznfrmq6mjk-libXi-1.8.2-dev/lib'),
          PosixPath('/nix/store/474ia8w6cpw6vmhbsvbf5zx7bx5md4bv-libXi-1.8.2/lib'),
          PosixPath('/nix/store/qm8w11nch1vj2zrkfijmdsmcnxw0ma92-libXrender-0.9.12-dev/lib'),
          PosixPath('/nix/store/sczkw2z74zm3niylbfgxh211b3cs9k9f-libXrender-0.9.12/lib'),
          PosixPath('/nix/store/9bbiy9b9j5gr4aih6glx2zsdavl75w33-libxkbcommon-1.10.0-dev/lib'),
          PosixPath('/nix/store/dc49la2pfdzf93inii1icqj7rfiar2cr-libxkbcommon-1.10.0/lib'),
          PosixPath('/nix/store/im3krz1gns8n9yxvydmlyw3mdlvlgd50-xcb-util-0.4.1-dev/lib'),
          PosixPath('/nix/store/677y9jhjcjynnrgw8f95zkj3dhbjl7lg-xcb-util-0.4.1/lib'),
          PosixPath('/nix/store/rgsp9px60pya1js5qfspmvlhvh45mw7r-xcb-util-image-0.4.1-dev/lib'),
          PosixPath('/nix/store/s98kkiklmy3mb3yddqyd1hlkxigdz8jx-xcb-util-image-0.4.1/lib'),
          PosixPath('/nix/store/12449bjf1f8fvvc0cblql5784phs1g07-xcb-util-keysyms-0.4.1-dev/lib'),
          PosixPath('/nix/store/mlmsm7c3frx44i3igy8k5q7wd5l3r6nz-xcb-util-keysyms-0.4.1/lib'),
          PosixPath('/nix/store/1qi00w3pnn9biypcw9gjll6sb8vz2rwk-xcb-util-renderutil-0.3.10-dev/lib'),
          PosixPath('/nix/store/xgf0sc609ljnm49ybkkqbyjg28l8hymi-xcb-util-renderutil-0.3.10/lib'),
          PosixPath('/nix/store/46r9xhmhaqq03vf06wzh2nqj9sbmlf3c-xcb-util-wm-0.4.2-dev/lib'),
          PosixPath('/nix/store/f3p93y4x0why2zvw514g68r2b38rskd5-xcb-util-wm-0.4.2/lib'),
          PosixPath('/nix/store/8xbbdx4ckcdj76ldb0cbym965whipq72-libglvnd-1.7.0-dev/lib'),
          PosixPath('/nix/store/iyy1g70fhkz3hsrckbmbqgxik1j9779c-libglvnd-1.7.0/lib'),
          PosixPath('/nix/store/vzdm874v8p3j4b11fsq8fx82w6c6ylna-qtbase-5.15.17-bin/lib'),
          PosixPath('/nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib'),
          PosixPath('/nix/store/zi9p9aipv9q0gc268lacjxgxv9bi4jm6-make-binary-wrapper-hook/lib'),
          PosixPath('/nix/store/6ljwwrx98zcjdq9br2n7aag3rnsz5pin-die-hook/lib'),
          PosixPath('/nix/store/rk1h2ji9clj9b8c31x7cpdhki0i1ld6p-qtwayland-5.15.17-dev/lib'),
          PosixPath('/nix/store/y2i9r2m4wz1m33mlm1bjl3w9d6558775-qtquickcontrols-5.15.17-dev/lib'),
          PosixPath('/nix/store/2d3hhhab0h77cx9r85f8b283zc4r2rbh-qtdeclarative-5.15.17-dev/lib'),
          PosixPath('/nix/store/4q5dk9my9h4wikjhhcv21kyr3k9bl33c-qtsvg-5.15.17-dev/lib'),
          PosixPath('/nix/store/iaw4qlydv0mk6fpv8lln9y9qcivg65yp-qtsvg-5.15.17-bin/lib'),
          PosixPath('/nix/store/gn4cnifhcgpkhpdcspqzs3w1gdqbayrw-qtsvg-5.15.17/lib'),
          PosixPath('/nix/store/86p05yzxb7xm9dhciygycsxl5pfswhzw-qtdeclarative-5.15.17-bin/lib'),
          PosixPath('/nix/store/v5l660s1xmwv5dyidx5agbrqq1ma98h0-qtdeclarative-5.15.17/lib'),
          PosixPath('/nix/store/apvc59894iqv9r81g4iwyxxrdr1r7ipc-qtquickcontrols-5.15.17/lib'),
          PosixPath('/nix/store/m771rkb07aldrw7xz9010fzb75zh0s3m-qtwayland-5.15.17-bin/lib'),
          PosixPath('/nix/store/gg5p7bpl7lc23m7csngis5vl4wrdhcwx-qtwayland-5.15.17/lib'),
          PosixPath('/nix/store/3971v240cnz6z2ijm77jprx9nc92baxj-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/776kzljyiiscarkhfqpn0wn293pkrc1p-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/4bawv6x85435v6s624sfk5cdpg9gr6yq-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/j1swvs35pkzpw7vag5s4hndll1q31g40-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/lib'),
          PosixPath('/nix/store/svk6gmy4wbf0y2v8j3g8fw0jx6zhixqf-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib'),
          PosixPath('/nix/store/1g6m43nhqma2c76h8fc9d2mlwi2j3x9y-libbsd-0.12.2-dev/lib'),
          PosixPath('/nix/store/j39lirgq4hp931fwn4n298d93z4vvm5n-libmd-1.1.0/lib'),
          PosixPath('/nix/store/713p52w7ch02mp501rfyk8rpj92ndww3-libbsd-0.12.2/lib'),
          PosixPath('/nix/store/lq65arsqsbflkd6ir02wd3pqv356b5ld-libffi-3.3-dev/lib'),
          PosixPath('/nix/store/zpyqizfpkygk3pw53722xh0kp9dnnvld-libffi-3.3/lib'),
          PosixPath('/nix/store/8s5j2zi7wvxc4k9d8dmldn4plrbhzqax-ncurses-6.5-dev/lib'),
          PosixPath('/nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib')],
 'paths': [PosixPath('/nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin/.hopper-wrapped
searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin/.hopper-wrapped
    libHopperCore.so -> found: /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib
    libQt5Network.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libQt5PrintSupport.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libQt5Xml.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libX11.so.6 -> found: /nix/store/pahwl2rq51dmwrn8czks27yy3sa3byg9-libX11-1.8.12/lib
    libXext.so.6 -> found: /nix/store/844cgxkyzi1nrilvamxr08gs9l278gx9-libXext-1.3.6/lib
    libXrender.so.1 -> found: /nix/store/sczkw2z74zm3niylbfgxh211b3cs9k9f-libXrender-0.9.12/lib
    libdispatch.so -> found: /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib
    libbsd.so.0 -> found: /nix/store/713p52w7ch02mp501rfyk8rpj92ndww3-libbsd-0.12.2/lib
    libgnustep-base.so.1.27 -> found: /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib
    libobjc.so.4.6 -> found: /nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib
    libQt5Widgets.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libQt5Gui.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libQt5Core.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libstdc++.so.6 -> found: /nix/store/6vzcxjxa2wlh3p9f5nhbk62bl3q313ri-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib:/nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib:/nix/store/pahwl2rq51dmwrn8czks27yy3sa3byg9-libX11-1.8.12/lib:/nix/store/844cgxkyzi1nrilvamxr08gs9l278gx9-libXext-1.3.6/lib:/nix/store/sczkw2z74zm3niylbfgxh211b3cs9k9f-libXrender-0.9.12/lib:/nix/store/713p52w7ch02mp501rfyk8rpj92ndww3-libbsd-0.12.2/lib:/nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib:/nix/store/6vzcxjxa2wlh3p9f5nhbk62bl3q313ri-gcc-14.3.0-lib/lib:/nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin/hopper
searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/bin/hopper
searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libBlocksRuntime.so.0
searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libdispatch.so.0.1.3.1
    libbsd.so.0 -> found: /nix/store/713p52w7ch02mp501rfyk8rpj92ndww3-libbsd-0.12.2/lib
    libgcc_s.so.1 -> found: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/713p52w7ch02mp501rfyk8rpj92ndww3-libbsd-0.12.2/lib:/nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libgnustep-base.so.1.27.0
    libobjc.so.4.6 -> found: /nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib
    libxml2.so.2 -> not found!
    libffi.so.7 -> found: /nix/store/zpyqizfpkygk3pw53722xh0kp9dnnvld-libffi-3.3/lib
    libz.so.1 -> found: /nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib
    libgcc_s.so.1 -> found: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib:/nix/store/zpyqizfpkygk3pw53722xh0kp9dnnvld-libffi-3.3/lib:/nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib:/nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libHopperCore.so
    libz.so.1 -> found: /nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib
    libncurses.so.6 -> found: /nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib
    libtinfo.so.6 -> found: /nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib
    libform.so.6 -> found: /nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib
    libgnustep-base.so.1.27 -> found: /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib
    libobjc.so.4.6 -> found: /nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib
    libQt5Widgets.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libQt5Gui.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libQt5Core.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
    libstdc++.so.6 -> found: /nix/store/6vzcxjxa2wlh3p9f5nhbk62bl3q313ri-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib:/nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib:/nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib:/nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib:/nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib:/nix/store/6vzcxjxa2wlh3p9f5nhbk62bl3q313ri-gcc-14.3.0-lib/lib:/nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libkqueue.so.0
searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libpthread_workqueue.so.0
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libgnustep-base.so.1.27.0
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
error: builder for '/nix/store/gih6q5pq261lkfmfv5ywz8l5zzdr9s5y-hopper-5.18.0.drv' failed with exit code 1;
       last 25 log lines:
       >     libobjc.so.4.6 -> found: /nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib
       >     libxml2.so.2 -> not found!
       >     libffi.so.7 -> found: /nix/store/zpyqizfpkygk3pw53722xh0kp9dnnvld-libffi-3.3/lib
       >     libz.so.1 -> found: /nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib
       >     libgcc_s.so.1 -> found: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib:/nix/store/zpyqizfpkygk3pw53722xh0kp9dnnvld-libffi-3.3/lib:/nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib:/nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
       > searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libHopperCore.so
       >     libz.so.1 -> found: /nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib
       >     libncurses.so.6 -> found: /nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib
       >     libtinfo.so.6 -> found: /nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib
       >     libform.so.6 -> found: /nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib
       >     libgnustep-base.so.1.27 -> found: /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib
       >     libobjc.so.4.6 -> found: /nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib
       >     libQt5Widgets.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
       >     libQt5Gui.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
       >     libQt5Core.so.5 -> found: /nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib
       >     libstdc++.so.6 -> found: /nix/store/6vzcxjxa2wlh3p9f5nhbk62bl3q313ri-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/abch1r0gnbpikbp9n4x6mm8dwqwfrib6-zlib-1.3.1/lib:/nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib:/nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib:/nix/store/5rf6n0brcml8b6v9923cdx1czq2087j4-gnustep-libobjc-2.2.1/lib:/nix/store/199vdyrq8q60qgmvd1m9xb6wjr4by17m-qtbase-5.15.17/lib:/nix/store/6vzcxjxa2wlh3p9f5nhbk62bl3q313ri-gcc-14.3.0-lib/lib:/nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
       > searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libkqueue.so.0
       > searching for dependencies of /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libpthread_workqueue.so.0
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/6lam78xi18l9dck74q67qcicfzvim91z-hopper-5.18.0/lib/libgnustep-base.so.1.27.0
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/gih6q5pq261lkfmfv5ywz8l5zzdr9s5y-hopper-5.18.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers


@Enteee 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425348
