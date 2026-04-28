From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davfs2
Date: Tue, 28 Apr 2026 21:25:40 +0000
Message-ID: <514559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514559
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

updated my flake with 'nix flake update' and rebuilt.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327686319

### Relevant log output

```console
> Building NixOS configuration
warning: Git tree '/home/mateo/Documents/nixos' is dirty
these 464 derivations will be built:
  /nix/store/017iz9fdp0lvqw6f9ylxvjz3jszb51hi-nameservers.drv
  /nix/store/0ba7acq670i9g4aalqxl9f79cdaymgxh-security-wrapper-gamemoded-x86_64-unknown-linux-musl.drv
  /nix/store/0cbbljqfv5dhqbk5zrv343m318zzv7fh-fc-52-nixos-default-fonts.conf.drv
  /nix/store/6nlj176603ay974njzpnagil585byxg8-etc-wpa_supplicant-nixos.conf.drv
  /nix/store/0dab93iw995annyhl05344jwqn2p4bkb-X-Restart-Triggers-wpa_supplicant.drv
  /nix/store/0hbgcmc4jq901p61amx9kkqcfxad7g9g-unit-systemd-hostnamed.service.drv
  /nix/store/17yb173jk5n1a3mf8wvv5crzx1f1mxxn-libvirtd.conf.drv
  /nix/store/0i5fnj1v40b2qy414wg8hmjhq5j45cn3-unit-libvirtd.service.drv
  /nix/store/0pi82v3b0a7vzvc7n2x749rzv6vgp9j1-issue.drv
  /nix/store/0xa66in0jickf4430fhasrmg6rilqri2-rarlinux-x64-720.tar.gz.drv
  /nix/store/v53ms7n09x1sj29c3xybxc7inlfa5ymf-nix-index-database.drv
  /nix/store/2bijp86vgd3awxvvc0zgy132aa7vw28x-nix-index-with-full-db-0.1.9-unstable-2026-04-20.drv
  /nix/store/qi5k8nj74djq7ah42wrdpp6zrhk4mc51-appimage-run-init.drv
  /nix/store/af6yzfixi08wn2f5z39gb4r9y8fy14hm-appimage-run-bwrap.drv
  /nix/store/klpyf3qag0nlx42vcs3s0rahl7iypmsf-appimage-run.desktop.drv
  /nix/store/2xy66qsqv74qzcs7hrjlc4bpfg0a0k6m-appimage-run.drv
  /nix/store/4gba1b8bbkcaw9grlnqq9z49m8dxnj28-nixos-enter.drv
  /nix/store/gbp88sbnyrxc0gr9gl887pw7j3w6drsb-custom-wallpaper.drv
  /nix/store/88x3a8z97m46fjh699mms1spgkmdrp1p-theme.conf.user.drv
  /nix/store/9mnhvhd4vrm7c8hq2fvwkqfzhv8riwl6-builder.pl.drv
  /nix/store/k92maa88ijc5r0p7n0a34hw3j7xbz8xy-perl-5.42.0-env.drv
  /nix/store/94kmv2smsj62z0mh2crh0xv2fa3ckgka-nixos-generate-config.drv
  /nix/store/4xf42sz8jdy31x1v9s43qm0vbgj9nh1l-0001-umount_davfs-substitute-ps-command.patch.drv
  /nix/store/cn59gg0zfwdsx149630rjnkdyhry3p95-0002-Make-sure-that-the-setuid-wrapped-umount-is-invoked.patch.drv
  /nix/store/94npxmkgvf5cibibxllq25waq80n4qwb-davfs2-1.7.2.drv
  /nix/store/vfhx6pjsq1hi0p0mxsdwdq44g4h96fs5-dri-pkgconfig-stub.drv
  /nix/store/9pg5k0qfynk7la4w01pii1869p1i1vzz-xwayland-24.1.10.drv
  /nix/store/9wq17j1prhx6zc4my0r0dl9g4x62xcj6-uutils-coreutils-0.8.0.drv
  /nix/store/apl083j9c5q8p2dq5sgr5wp1byn0hngz-jack-libs.drv
  /nix/store/w16aabgf53c45w1mxf9bhpf93288cys5-steam-run-1.0.0.85-bwrap.drv
  /nix/store/asqlclpsz292fnxqxiz65zwv8882s4m5-steam-run-1.0.0.85.drv
  /nix/store/bkk8q6zx1qdhgb42blvxnnq2k7jqmand-nixos-version.drv
  /nix/store/bqhj6lyif45kwqql9s97895qvl2dlddq-rar-7.20.drv
  /nix/store/dqy6l0gcz1hfyr6sk1vqvic21zx6c41k-nixos-build-vms.drv
  /nix/store/h4dyg63n7h5mk8az0h0jahbhp6f5qp4p-fallback-cursor-theme.drv
  /nix/store/ixfvghykz6ysccg840rx3b450jjrmq86-nh-4.3.2.drv
  /nix/store/jgwbfrdj2awapnmdickbyd2lx6840ji3-nixos-install.drv
  /nix/store/hh5ha7hsnjcdbs59blajq3r3iciqsx9j-nixos-help.drv
  /nix/store/pkzq8nvfdcrbbh9q2ri09qi7nw5z82lk-nixos-manual.desktop.drv
  /nix/store/l5mnb62x2xj8jjh2w5qkck5dvbkv4n5x-nixos-help.drv
  /nix/store/7sa4f22im171w6nshldyyajg7mhfrjb9-dcpt730dwpdrv-3.6.1-1.amd64.deb.drv
  /nix/store/lc3r78bmi24prrss8h2w9dhwgpv7kq44-cups-brother-dcpt730dw-3.6.1-1.drv
  /nix/store/wbaf22w2afcl8wb6673dvh7cpn3b6nb7-X11-fonts.drv
  /nix/store/x4sc7sc9c8yq1zx2irkb49zlwqn3ql46-system-path.drv
  /nix/store/0yh4jh6zbd2pc66l9iqp82479wk60ppc-X-Restart-Triggers-polkit.drv
  /nix/store/12m8gpp6fjp42zpcdl8irqbvnmqh18c9-systemd.drv
  /nix/store/14w4ilvir0gpk650fj4pz6x6s2159hvh-unit-drkonqi-coredump-processor-.service.drv
  /nix/store/15hw9jp2420gflzhj2isgy57wdii88gn-unit-script-post-boot-start.drv
  /nix/store/17gk60lf5cy6iv81spa2g9ywrxgd0azy-unit-wireplumber.service-disabled.drv
  /nix/store/iif5cknpiahx7y9v8wn09d0rk65vq2fg-dbus-1.drv
  /nix/store/bhfc7p78ja804n0wfwfp90yvjh28h347-X-Restart-Triggers-dbus-broker.drv
  /nix/store/17mas8kyza71wd9g1s7wrv0rzaxi29k2-unit-dbus-broker.service.drv
  /nix/store/1a7rnyqhm5lmrfcvrwnnsha50ab4444g-initrd-group.drv
  /nix/store/1b1xx0zmzdh5ggdsnzd5z6dd285kaz0f-etc-geoclue-geoclue.conf.drv
  /nix/store/4n2a647wdslfyxxx3pcll5ra1dwc20ly-udev-path.drv
  /nix/store/8smvjpsmcs16gsn94dfp5j5dxnlckxgj-extra-hwdb-file.drv
  /nix/store/bdxgf1fxyf1f53g30ipj8qxpllnwyljw-extra-udev-rules.drv
  /nix/store/fbgclhwxkw7rmxlnnxs715yf9n9x44jd-ipv6-privacy-extensions.rules.drv
  /nix/store/g5rzwwinka8f0lyjbbha57yiln6ywsc4-ipv6-privacy-extensions.rules.drv
  /nix/store/klc8agb59d03sz992zdxs90kzr727swc-udev-rules.drv
  /nix/store/bjj8sfh955qmlliimq4055hbv3hikjiw-X-Restart-Triggers-systemd-udevd.drv
  /nix/store/1c6nvxxiiz3fz9866v811pypvh48bqwc-unit-systemd-udevd.service.drv
  /nix/store/1cmrhvk7c4yanhq37d1xsidknfv5rwby-ensure-all-wrappers-paths-exist.drv
  /nix/store/1dc490w0b26kywjsfvlvr2sjn05x31r4-etc-polkit-1-rules.d-10-nixos.rules.drv
  /nix/store/1ic1g0rky8qam435z2nnjrkw6hvhscf8-etc-sysctl.d-60-nixos.conf.drv
  /nix/store/61hnilf4qsd82jbv28i6b4sh8m9vmsx1-snmp.conf.drv
  /nix/store/bjyrinnznghyr4i627fkp3mv6myxlir3-cups-browsed.conf.drv
  /nix/store/dwlkglwfnha5pka2x6igphgxlhyaziwk-client.conf.drv
  /nix/store/vb1nsgx9bxihk88l5pd3lwybb6acak4y-cups-progs.drv
  /nix/store/f3fwm25wr9577l7v2lxv49mrnp91bcjs-cups-files.conf.drv
  /nix/store/f8696n5h78k0y4b8qd64q78zbdjsiwxp-cupsd.conf.drv
  /nix/store/1j2na3lmh7vwqdj3dyklk2jjr2apb0fq-cups-progs.drv
  /nix/store/1k221la542ya3xaf89wk187rw7dqpkha-unit-spice-webdavd.service.drv
  /nix/store/39pl1biq79sj8spirb5dfh5ddkbhbmmf-unit-script-spice-vdagentd-pre-start.drv
  /nix/store/1lv34qpcvcn5v126bh2rir62x5yz3113-unit-spice-vdagentd.service.drv
  /nix/store/k463nsxaq5f4d2ac85bl0rmxc3d56s7p-limits.conf.drv
  /nix/store/1p0y9624x4hwf07vf5zy93qs3if6vz5q-su.pam.drv
  /nix/store/1q8lkl435mp9wjb2579wpgv4qixw7j1b-font-dirs.drv
  /nix/store/d6yik8rwq6rzb1q1d5nq89m1jwdxkabb-vconsole.conf.drv
  /nix/store/na8d8isghb0w1pwdyrpyrwmkhghx08q3-console-env.drv
  /nix/store/zi3m2w7b52ivq7bg115crd34libwlfj8-X-Restart-Triggers-reload-systemd-vconsole-setup.drv
  /nix/store/1qi5ikpy91smlm25595dc3k18pn0zf4n-unit-reload-systemd-vconsole-setup.service.drv
  /nix/store/1wcy0fprz16hvb3iv3423fk76c188scn-unit-nix-daemon.socket.drv
  /nix/store/1z3ll64a2lrxay0brszdla1iisixif0p-etc-shells.drv
  /nix/store/1zfpb45m1k47f39s86hbs3685gjb8b9g-groupadd.pam.drv
  /nix/store/266mn9riv3pys79i0bn8y9bmhw63lnyh-systemd-run0.pam.drv
  /nix/store/26rqryfawv33jdzrxycm2pvz78x43sjs-chsh.pam.drv
  /nix/store/26wvw1nq9s00rxsj1ignwxwhkqypfd2s-wireplumber-extra-scrips.drv
  /nix/store/283dqw05xs1xpxb2cyxpsr9i97yc5824-system-generators.drv
  /nix/store/2awnqni9fnxa2jxmc8njsvykybj5vhg7-getty.drv
  /nix/store/2azg03i7db0kqigxprnf669cqwfg1nl4-unit-virtlogd.service.drv
  /nix/store/2bbi1yp0ig0cizca6xkcl7qkdv4g4xwj-groupmems.pam.drv
  /nix/store/x8y9hv7gaxzb8xpiipzwfi2rjvya48mx-wireplumber-extra-config.drv
  /nix/store/2g6dy0y45n395nkclpf5ryah5y7m02yw-wireplumber-configs.drv
  /nix/store/2i8bly72fdpgpbjbq7ham2c7hlxkj22m-udisks2.conf.drv
  /nix/store/2ibwa6zh2acdw9pgy4q51z13fyfgjqkr-firewall-start.drv
  /nix/store/3nfj5c2s620d0ll6r3cpbzy7afimnz5c-initrd-shadow.drv
  /nix/store/4lbz0kkxzp5abzzwz8l7bd7zs41wanbz-initrd-shells.drv
  /nix/store/6kixwnl98nffvivdrcad549di33rr37y-unit-script-initrd-find-nixos-closure-start.drv
  /nix/store/6mc1zpf0s9n4shj8cp6zg9bzng9h73mj-initrd-nixos.conf.drv
  /nix/store/8i6gwp9j1g2g1k224xd6bnnph45km30r-initrd-crypttab.drv
  /nix/store/8v2wsvahm2lp1qlx0fkgfrd28gcygdag-initrd-passwd.drv
  /nix/store/wifjq51jcda16wrash17aj9vv552d5k0-initrd-fstab.drv
  /nix/store/9j2vv81vpfcl8qsq0jpgalkx5jlk9d4k-initrd-system.conf.drv
  /nix/store/bdnjk75kagnml4i6zdxas67limxr0b0y-initrd-hostname.drv
  /nix/store/9117ldsv7g28zdbgn9xq5yk9gg1fxl60-linux-7.0.1-modules.drv
  /nix/store/aqg6mln1xbmyijx3hhhk7zajpw605ig0-b43-firmware-6.30.163.46.drv
  /nix/store/5irgs8x4nv598wwq648gz9hjnj1sbrxz-b43-firmware-6.30.163.46-zstd.drv
  /nix/store/9myg95fggxw8kybk7v4x5jy5nc45zwri-facetimehd-calibration-5.1.5769.drv
  /nix/store/6g1mpyiv7g1w5xjfiajci2nq00b8zw61-facetimehd-calibration-5.1.5769-zstd.drv
  /nix/store/7awfk8mjvq2vdrvanrkh4gfp6kgsh7cg-broadcom-bt-firmware-12.0.1.1012-zstd.drv
  /nix/store/zx5g94qszf9lllx55cinziw09ix99zqx-unpack.drv
  /nix/store/4z8m8f79kpvhdzlpiwl6xrinydzyw35v-facetimehd-firmware-1.43_5.drv
  /nix/store/dlx8c944qjm93jk5gf4dgplyx33dzppq-facetimehd-firmware-1.43_5-zstd.drv
  /nix/store/iavh8dd9ylri2w1mm7vcdxwgydpvl5ll-b43-firmware-5.100.138.drv
  /nix/store/dnss4k08gkzjar3nc2bqa7jrbzaaad6a-b43-firmware-5.100.138-zstd.drv
  /nix/store/5vy9a4jpqs0f537dp4l7fd60fss2nr7z-2ea9591b-f751-442c-80ce-8f4692cdc67b_6b555a3a288153cf04aec6e03cba360afe2fce34.cab.drv
  /nix/store/jsi2kfhmy4p9k971bws3fxp5hxxqwx1s-1dbd7cb4-53bc-4857-a5b0-5955c8acaf71_9081931e7d664429a93ffda0db41b7545b7ac257.cab.drv
  /nix/store/n1d0hi9pvnm25pik6cmal7332xfqfjic-aeff215c-3bc4-4d36-a3ea-e14bfa8fa9d2_e58550c4f74a27e51e5cb6868b10ff633fa77164.cab.drv
  /nix/store/ay0ba0ql28862bc4hz7fbhy17kx0p1cx-xone-dongle-firmware-0-unstable-2025-12-18.drv
  /nix/store/wn93b03v1rk8lfwmlm78r7pd43zndr47-xone-dongle-firmware-0-unstable-2025-12-18-zstd.drv
  /nix/store/q11iqvcnxb2s0cq7bk1nz4vj9ai1vz2a-firmware.drv
  /nix/store/ry9w7pnx4da79gfiv8jp9df1s80hp9g5-nuke-refs.drv
  /nix/store/c0fqd1v0gbaiiwicpcfjx4v0pc2n5w84-linux-7.0.1-modules-shrunk.drv
  /nix/store/d47m61k938s1xg0gh4ccwbnjf5h4npk8-unit-script-initrd-nixos-activation-start.drv
  /nix/store/hnpdimqif0y6avapy9jlblgqsyjph9sr-initrd-release.drv
  /nix/store/jqd340l4khgdr4a3prdm1pjm46b2c2ly-dbus-1.drv
...
error: Cannot build '/nix/store/94npxmkgvf5cibibxllq25waq80n4qwb-davfs2-1.7.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/zsywfrb5r9nnn4gg52grifgmi5dz7alw-davfs2-1.7.2
       Last 25 log lines:
       > Copying file config/intmax.m4
       > Copying file config/inttypes-pri.m4
       > Copying file config/inttypes_h.m4
       > Copying file config/lcmessage.m4
       > Copying file config/lock.m4
       > Copying file config/longlong.m4
       > Copying file config/printf-posix.m4
       > Copying file config/size_max.m4
       > Copying file config/stdint_h.m4
       > Copying file config/threadlib.m4
       > Copying file config/uintmax_t.m4
       > Copying file config/visibility.m4
       > Copying file config/wchar_t.m4
       > Copying file config/wint_t.m4
       > Copying file config/xsize.m4
       > Copying file po/Makevars.template
       > autoreconf: running: aclocal --force -I config
       > autoreconf: configure.ac: tracing
       > autoreconf: configure.ac: not using Libtool
       > autoreconf: configure.ac: not using Intltool
       > autoreconf: configure.ac: not using Gtkdoc
       > autoreconf: configure.ac: not running autopoint a second time
       > autoreconf: running: aclocal --force -I config -I m4
       > aclocal: error: couldn't open directory 'm4': No such file or directory
       > autoreconf: error: aclocal failed with exit status: 1
       For full logs, run:
         nix log /nix/store/94npxmkgvf5cibibxllq25waq80n4qwb-davfs2-1.7.2.drv
X-Reload-Triggers-systemd-resolved> building '/nix/store/hmffdpjcniw2waxlg7zif6riwjxgcy20-X-Reload-Triggers-systemd-resolved.drv'
X-Restart-Triggers-systemd-journald> building '/nix/store/nz184qwc8jaqnm6m433b4szxif0skmdh-X-Restart-Triggers-systemd-journald-.drv'
X-Restart-Triggers-systemd-journald> building '/nix/store/z8xnxfk4iiwlwshhh1assi4pyhpj28lb-X-Restart-Triggers-systemd-journald.drv'
X-Restart-Triggers-systemd-sysctl> building '/nix/store/j5xxvgsf0yjzcm269z73rygsnszmjmg8-X-Restart-Triggers-systemd-sysctl.drv'
extra-jail.local> building '/nix/store/924r4n0910gynagazlsc51p4y250zk76-extra-jail.local.drv'
extra-udev-rules> building '/nix/store/bdxgf1fxyf1f53g30ipj8qxpllnwyljw-extra-udev-rules.drv'
facetimehd-calibration> building '/nix/store/9myg95fggxw8kybk7v4x5jy5nc45zwri-facetimehd-calibration-5.1.5769.drv'
fail2ban.local> building '/nix/store/hsb6grxkk8a71c69z6mqvin8jmi7kaz7-fail2ban.local.drv'
fallback-cursor-theme> building '/nix/store/h4dyg63n7h5mk8az0h0jahbhp6f5qp4p-fallback-cursor-theme.drv'
fapi-config.json> building '/nix/store/9jwqg9xwc51yqn70rrygyx7c5sp1rsby-fapi-config.json.drv'
fc-10-nixos-rendering.conf> building '/nix/store/ysmwf2hpgqjr1mpy6hqf1g9vsvwlyq5x-fc-10-nixos-rendering.conf.drv'
fc-52-nixos-default-fonts.conf> building '/nix/store/0cbbljqfv5dhqbk5zrv343m318zzv7fh-fc-52-nixos-default-fonts.conf.drv'
error: Cannot build '/nix/store/1cmrhvk7c4yanhq37d1xsidknfv5rwby-ensure-all-wrappers-paths-exist.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x0lpdcfi5b6h50m509dqnfdam9hijapn-ensure-all-wrappers-paths-exist
error: Cannot build '/nix/store/j32gqxb9azbmsv875i006f4pjq022dg1-security-wrapper-mount.davfs-x86_64-unknown-linux-musl.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s0khprqzfix2xa3lb2cjj26dg3s45hgq-security-wrapper-mount.davfs-x86_64-unknown-linux-musl
error: Cannot build '/nix/store/rnxviph2wvdl221bs0y072fy96w8ywy2-security-wrapper-umount.davfs-x86_64-unknown-linux-musl.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jg6y9ffj4bkzmx2lcldk1iy594qipxv2-security-wrapper-umount.davfs-x86_64-unknown-linux-musl
error: Cannot build '/nix/store/x4sc7sc9c8yq1zx2irkb49zlwqn3ql46-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dga7fd29j5ws0rmbaxjk0ia4xq2czmql-system-path
copying path '/nix/store/6k8ni0qm6qiiqk0wwa5igjcfq6bz28r4-v4l-utils-1.32.0' from 'https://cache.nixos.org'
copying path '/nix/store/wg3m37fzd8qrrp71j8nxrdipaxwl5n0l-vde2-2.3.3' from 'https://cache.nixos.org'
copying path '/nix/store/5l7yprap5gyyfirz2gqxjs0ywz7kdadb-virglrenderer-1.3.0' from 'https://cache.nixos.org'
copying path '/nix/store/649a5fd0vypg24gdxdcv54yl9y84611m-vid.stab-1.1.1-unstable-2025-08-21' from 'https://cache.nixos.org'
copying path '/nix/store/hpjwskq4zy0yr883q9mwdvpn36sgags2-virt-secret-init-encryption-sh' from 'https://cache.nixos.org'
copying path '/nix/store/pwkr3yxlskkbqr4360vq23n1hpc86jb2-virtiofsd-1.13.3' from 'https://cache.nixos.org'
error: Build failed due to failed dependency
fc-53-nixos-reject-type1.conf> building '/nix/store/6b1w9qi39b00rcnsvdyqvp0n0xzg0b89-fc-53-nixos-reject-type1.conf.drv'
error: Cannot build '/nix/store/0yh4jh6zbd2pc66l9iqp82479wk60ppc-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jfzsqy0wqsigaxivx4vvpdwp9f8qdv6s-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/iif5cknpiahx7y9v8wn09d0rk65vq2fg-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y6sn7rij0z1wa3r2cfi4j57by5yjj9ci-dbus-1
error: Cannot build '/nix/store/8fr7syg429m15binwfrdqb8qn3aai6hz-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1znbgcd6f6s0yg3isaaqama9apap4ba3-etc
error: Cannot build '/nix/store/c4dlzcvq5rkc3k4x5rsxdrlc9xlmfq0y-nixos-system-zephyrus-26.05.20260427.1c3fe55.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xfvnadbprsr9bgw60l2pz9ha3rnblkmr-nixos-system-zephyrus-26.05.20260427.1c3fe55
┏━ 12 Errors:
 ⋮
┃        > autoreconf: configure.ac: not running autopoint a second time
┃        > autoreconf: running: aclocal --force -I config -I m4
┃        > aclocal: error: couldn't open directory 'm4': No such file or directory
┃        > autoreconf: error: aclocal failed with exit status: 1
┃        For full logs, run:
┃          nix log /nix/store/94npxmkgvf5cibibxllq25waq80n4qwb-davfs2-1.7.2.drv
┣━ Dependency Graph:
┃ ┌─ ⏸ system-path waiting for 1 ⏵ 56 ↓ ⏸
┃ │  ┌─ ⏵ davfs2-1.7.2 (autoreconfPhase) ⏱ 17m54s
┃ ├─ ⏸ ensure-all-wrappers-paths-exist
┃ ⏸ nixos-system-zephyrus-26.05.20260427.1c3fe55
┣━━━ Builds             │ Downloads           │ Host
┃    ⏵ 1 │ ✔ 85 │       │     │       │       │ localhost
┃        │      │       │     │ ↓ 625 │       │ [1]: https://cache.nixos.org
┃        │      │       │     │ ↓   3 │       │ [2]: https://nix-community.cachix.org
┗━ ∑ ⏵ 1 │ ✔ 85 │ ⏸ 378 │ ↓ 0 │ ↓ 628 │ ⏸ 115 │ ⚠ Exited with 12 errors reported by nix at 14:39:56 after 50m8s
Error:
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:880
~/D/nixos main• 50m 8.4s | 1 ❱
```

### Additional context

```$ nix log /nix/store/94npxmkgvf5cibibxllq25waq80n4qwb-davfs2-1.7.2.drv

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6yrs8fvy755x06xbz31534pwdj2zy7g9-davfs2-1.7.2.tar.gz
source root is davfs2-1.7.2
setting SOURCE_DATE_EPOCH to timestamp 1756223158 of file "davfs2-1.7.2/po/stamp-po"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/984w7vg6w1v3b2lnyhjw2wd8hs82b3vf-fix-sysconfdir.patch
patching file etc/Makefile.am
applying patch /nix/store/vfqa0mckmj3g5z7cbbzvprgs9ymvm9vg-disable-suid.patch
patching file src/Makefile.am
applying patch /nix/store/bbkq0f8kwv9dydfwjqy5w8x0v07fh9gw-0001-umount_davfs-substitute-ps-command.patch
patching file src/umount_davfs.c
Hunk #1 succeeded at 161 with fuzz 1 (offset 4 lines).
applying patch /nix/store/ckbg1a8gshz3nj93mah9zl0x9j87h532-0002-Make-sure-that-the-setuid-wrapped-umount-is-invoked.patch
patching file src/dav_fuse.c
patching file src/umount_davfs.c
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
Copying file config/codeset.m4
Copying file config/extern-inline.m4
Copying file config/fcntl-o.m4
Copying file config/glibc2.m4
Copying file config/glibc21.m4
Copying file config/intdiv0.m4
Copying file config/intl.m4
Copying file config/intldir.m4
Copying file config/intmax.m4
Copying file config/inttypes-pri.m4
Copying file config/inttypes_h.m4
Copying file config/lcmessage.m4
Copying file config/lock.m4
Copying file config/longlong.m4
Copying file config/printf-posix.m4
Copying file config/size_max.m4
Copying file config/stdint_h.m4
Copying file config/threadlib.m4
Copying file config/uintmax_t.m4
Copying file config/visibility.m4
Copying file config/wchar_t.m4
Copying file config/wint_t.m4
Copying file config/xsize.m4
Copying file po/Makevars.template
autoreconf: running: aclocal --force -I config
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: configure.ac: not running autopoint a second time
autoreconf: running: aclocal --force -I config -I m4
aclocal: error: couldn't open directory 'm4': No such file or directory
autoreconf: error: aclocal failed with exit status: 1
```


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05.20260418.b12141e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/qmqfjcv57sha8g976zqycdkvairb461j-source`

### Notify maintainers

@fgaz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514559
