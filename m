From: "filip2cz" <filip2cz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backintime: RuntimeError: Command crontab and fcrontab not found
Date: Wed, 11 Mar 2026 19:58:02 +0000
Message-ID: <499012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499012
X-GitHub-Login: filip2cz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Backintime fails to launch:

### Steps to reproduce

Just download it and run it

### Expected behaviour

QT gui should launch

### Screenshots

_No response_

### Relevant log output
```console
[filip@b450:~]$ backintime-qt
WARNING: 'import keyring' failed with: ModuleNotFoundError("No module named 'keyring'")
which: no crontab in (/nix/store/pyj6g5fj5v974pw4bxriz3x4d2xipgay-backintime-common-1.5.6/bin:/nix/store/b6ac1wl4z9vgc7qsawsz6zlf3d6p8xx4-gettext-0.25.1/bin:/nix/store/m91f82g6vmv48cfh8h01s2xnrsd3cszg-lndir-1.0.5/bin:/nix/store/qfwg32bxlj6sqmcslybj49xbd252svgs-wayland-scanner-1.24.0-bin/bin:/nix/store/w7j4a0ii09hjqxvri53f1h0h5cfbn04y-patchelf-0.15.2/bin:/nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin:/nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/bin:/nix/store/hayjsz88980xx001qk2bbmcma11jww0y-glibc-2.40-218-bin/bin:/nix/store/wkkwxc04gdw6b263l1h29pjarjnjdyb6-coreutils-9.8/bin:/nix/store/rinxh4y0akcin90l05j0zr1r3wahl34d-binutils-wrapper-2.44/bin:/nix/store/sfjv70z6qr9mlf94zkjm9nw6bsdbplq1-binutils-2.44/bin:/nix/store/9padrp8mxvxcil5j72jdazzp98wgxfp8-python3-3.13.12-env/bin:/nix/store/pyj6g5fj5v974pw4bxriz3x4d2xipgay-backintime-common-1.5.6/bin:/nix/store/1jhxfvsrrqa21bd26d16q9s5gaz38k2v-libxml2-2.15.1-dev/bin:/nix/store/dhp961glcbqjbaw1xxrnsnmwbq1hscng-libxml2-2.15.1-bin/bin:/nix/store/d19sjypqhnagrwjgyqypga1k8ll4ff67-libxslt-1.1.45-dev/bin:/nix/store/pm0nfj3jh6g16ap4ghzzifrsd84x1ziw-libxslt-1.1.45-bin/bin:/nix/store/wlnxvcy7my7kc3lf3czrmsm76mpbdciz-openssl-3.6.1-bin/bin:/nix/store/28vqy6w3pi18wy12gd4fr3k7if1ba4j6-sqlite-3.50.4-bin/bin:/nix/store/5dcc9qrgjgfy79v3zaa339abkpm42bkf-harfbuzz-12.1.0-dev/bin:/nix/store/d9rn1s5zi1sgdaqqf4xqvczrmg1s4cvb-graphite2-1.3.14/bin:/nix/store/wm2l9k84ixsyzh2hrpy686azyjm4yqb1-icu4c-76.1-dev/bin:/nix/store/6nlicrib8h76caiz453qwbh3g2y977ms-libjpeg-turbo-3.1.2-bin/bin:/nix/store/wg0p2qk4yqf9q86zi4zqygcwg7x491pg-libpng-apng-1.6.55-dev/bin:/nix/store/vz5gd0rv0m2kjca50gacz0zq9qh7i8xf-pcre2-10.46-dev/bin:/nix/store/35iqqw5niynfkf3iqpjmcxn8q65prpw8-pcre2-10.46-bin/bin:/nix/store/ghcssypml87m9bkj8wq6lw96n0kjvm0s-zstd-1.5.7-bin/bin:/nix/store/bnnzrqcdix96yliwz2l2a4vphhg30nzc-zstd-1.5.7/bin:/nix/store/mlrjrkvjijmcwg1bgkgdvr8src6q5pha-md4c-0.5.2/bin:/nix/store/y8kqz2j7syx5gkzzhjnjpv4axm5b0r88-libproxy-0.5.11/bin:/nix/store/wvy4w6azmz68v49f4vhg463h06kp8a52-expat-2.7.4-dev/bin:/nix/store/2ikmh7bqngbjkkrmhwdb5yld6akncnd5-dbus-1.14.10-lib/bin:/nix/store/rqvknlking3j6bwi2v0da9m8bza8wlyd-dbus-1.14.10/bin:/nix/store/yg38p4p4js1bddhl10d4a92cf7ksf3k1-glib-2.86.3-dev/bin:/nix/store/cjsr67wb763pwjmwimkqjcgkw2pw0cx1-glib-2.86.3-bin/bin:/nix/store/qjhxd78pmfibnm2ysaf16j09y20kp52i-unixODBC-2.3.12/bin:/nix/store/bigkpra9jw48fip69q4wndsf4kb3d2w9-systemd-258.3/bin:/nix/store/kj4km6rvi2g6wffa9mwz39zp35bgb9pg-util-linux-2.41.3-bin/bin:/nix/store/spaa9rd8byg9k0w62cjc0p981g1wj456-mtdev-1.1.7/bin:/nix/store/bimg427all6qs624qrs8mk5r3dxz0i6h-lksctp-tools-1.0.21/bin:/nix/store/a4hqclvpb696n2pb385d9sm9h70c647f-libselinux-3.8.1-bin/bin:/nix/store/ris3hw51nmwdb3ziyzh1p6dbznfml226-libsepol-3.8.1-bin/bin:/nix/store/d5j3g8avhv8acj0khk3n1yjii2zn8ax8-lttng-ust-2.14.0-bin/bin:/nix/store/zzsjh0brsvvvijff622kpviy4g2cb5ni-libdrm-2.4.129-bin/bin:/nix/store/6g8fc3vgpa61a131c59jvik2bhfhwynp-libdatrie-2019-12-20-bin/bin:/nix/store/59j1dqa03j94z2spyargpyb7qmnrh2jq-freetype-2.13.3-dev/bin:/nix/store/wlq4waybfv4gp3g1940cavkv7lhxr5hp-bzip2-1.0.8-bin/bin:/nix/store/y5xvzvnihxpwa1m5snzsc5s5iszcf06s-brotli-1.1.0/bin:/nix/store/42l107h6y52jg1j2jb8xbq5cv7r2qswy-fontconfig-2.17.1-bin/bin:/nix/store/yl2zgiqvwxf8ann2nfqvzwv4xj01cv8h-libxkbcommon-1.11.0/bin:/nix/store/gzkn1m8ik65579nsrgb2mkq63zyfjcyq-cups-2.4.16-dev/bin:/nix/store/n5fdd0yz3b5ccnwxap01clfrn8waawgg-cups-2.4.16/bin:/nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/bin:/nix/store/xffkmwjw5pnnffj92lh5mar5n9v4g5ba-qtshadertools-6.10.1/bin:/nix/store/a2gyv1xdsji6yjwgwb2gy7h43lyy453z-qtdeclarative-6.10.1/bin:/nix/store/wkkwxc04gdw6b263l1h29pjarjnjdyb6-coreutils-9.8/bin:/nix/store/bb1ipjfz8g6cir41rr0zc2x2ah43kzar-findutils-4.10.0/bin:/nix/store/41d166ibs46jdcfg9x50ah2bhnwl12q1-diffutils-3.12/bin:/nix/store/0zqnw11n1hk8mflzzvrz7sv1rm1cbnp8-gnused-4.9/bin:/nix/store/d4c56s8wa6rz2dnw6ridg7r1dvax1gky-gnugrep-3.12/bin:/nix/store/y39kdg7y0zcmbsz8knkwkavcw82y2hn6-gawk-5.3.2/bin:/nix/store/i8hncwf8234flnbgi2z19bzy4hjwhss1-gnutar-1.35/bin:/nix/store/aj83nj8s5if1qb8zbxp7383dnza3rq33-gzip-1.14/bin:/nix/store/wlq4waybfv4gp3g1940cavkv7lhxr5hp-bzip2-1.0.8-bin/bin:/nix/store/mjkgsjcnc067wagr8qy467h1kdz1iiqp-gnumake-4.4.1/bin:/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin:/nix/store/340ldxlqnipb3032grsgnpixflx5s97l-patch-2.8/bin:/nix/store/90wmya07rpvnp89hg01llq8jy4zps3d7-xz-5.8.1-bin/bin:/nix/store/jj0zadqjxjsffml5j9cmgm0xirh5l7jp-file-5.45/bin:/home/filip/.cargo/bin:/run/wrappers/bin:/home/filip/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/filip/.nix-profile/bin:/nix/profile/bin:/home/filip/.local/state/nix/profile/bin:/etc/profiles/per-user/filip/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
which: no fcrontab in (/nix/store/pyj6g5fj5v974pw4bxriz3x4d2xipgay-backintime-common-1.5.6/bin:/nix/store/b6ac1wl4z9vgc7qsawsz6zlf3d6p8xx4-gettext-0.25.1/bin:/nix/store/m91f82g6vmv48cfh8h01s2xnrsd3cszg-lndir-1.0.5/bin:/nix/store/qfwg32bxlj6sqmcslybj49xbd252svgs-wayland-scanner-1.24.0-bin/bin:/nix/store/w7j4a0ii09hjqxvri53f1h0h5cfbn04y-patchelf-0.15.2/bin:/nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin:/nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/bin:/nix/store/hayjsz88980xx001qk2bbmcma11jww0y-glibc-2.40-218-bin/bin:/nix/store/wkkwxc04gdw6b263l1h29pjarjnjdyb6-coreutils-9.8/bin:/nix/store/rinxh4y0akcin90l05j0zr1r3wahl34d-binutils-wrapper-2.44/bin:/nix/store/sfjv70z6qr9mlf94zkjm9nw6bsdbplq1-binutils-2.44/bin:/nix/store/9padrp8mxvxcil5j72jdazzp98wgxfp8-python3-3.13.12-env/bin:/nix/store/pyj6g5fj5v974pw4bxriz3x4d2xipgay-backintime-common-1.5.6/bin:/nix/store/1jhxfvsrrqa21bd26d16q9s5gaz38k2v-libxml2-2.15.1-dev/bin:/nix/store/dhp961glcbqjbaw1xxrnsnmwbq1hscng-libxml2-2.15.1-bin/bin:/nix/store/d19sjypqhnagrwjgyqypga1k8ll4ff67-libxslt-1.1.45-dev/bin:/nix/store/pm0nfj3jh6g16ap4ghzzifrsd84x1ziw-libxslt-1.1.45-bin/bin:/nix/store/wlnxvcy7my7kc3lf3czrmsm76mpbdciz-openssl-3.6.1-bin/bin:/nix/store/28vqy6w3pi18wy12gd4fr3k7if1ba4j6-sqlite-3.50.4-bin/bin:/nix/store/5dcc9qrgjgfy79v3zaa339abkpm42bkf-harfbuzz-12.1.0-dev/bin:/nix/store/d9rn1s5zi1sgdaqqf4xqvczrmg1s4cvb-graphite2-1.3.14/bin:/nix/store/wm2l9k84ixsyzh2hrpy686azyjm4yqb1-icu4c-76.1-dev/bin:/nix/store/6nlicrib8h76caiz453qwbh3g2y977ms-libjpeg-turbo-3.1.2-bin/bin:/nix/store/wg0p2qk4yqf9q86zi4zqygcwg7x491pg-libpng-apng-1.6.55-dev/bin:/nix/store/vz5gd0rv0m2kjca50gacz0zq9qh7i8xf-pcre2-10.46-dev/bin:/nix/store/35iqqw5niynfkf3iqpjmcxn8q65prpw8-pcre2-10.46-bin/bin:/nix/store/ghcssypml87m9bkj8wq6lw96n0kjvm0s-zstd-1.5.7-bin/bin:/nix/store/bnnzrqcdix96yliwz2l2a4vphhg30nzc-zstd-1.5.7/bin:/nix/store/mlrjrkvjijmcwg1bgkgdvr8src6q5pha-md4c-0.5.2/bin:/nix/store/y8kqz2j7syx5gkzzhjnjpv4axm5b0r88-libproxy-0.5.11/bin:/nix/store/wvy4w6azmz68v49f4vhg463h06kp8a52-expat-2.7.4-dev/bin:/nix/store/2ikmh7bqngbjkkrmhwdb5yld6akncnd5-dbus-1.14.10-lib/bin:/nix/store/rqvknlking3j6bwi2v0da9m8bza8wlyd-dbus-1.14.10/bin:/nix/store/yg38p4p4js1bddhl10d4a92cf7ksf3k1-glib-2.86.3-dev/bin:/nix/store/cjsr67wb763pwjmwimkqjcgkw2pw0cx1-glib-2.86.3-bin/bin:/nix/store/qjhxd78pmfibnm2ysaf16j09y20kp52i-unixODBC-2.3.12/bin:/nix/store/bigkpra9jw48fip69q4wndsf4kb3d2w9-systemd-258.3/bin:/nix/store/kj4km6rvi2g6wffa9mwz39zp35bgb9pg-util-linux-2.41.3-bin/bin:/nix/store/spaa9rd8byg9k0w62cjc0p981g1wj456-mtdev-1.1.7/bin:/nix/store/bimg427all6qs624qrs8mk5r3dxz0i6h-lksctp-tools-1.0.21/bin:/nix/store/a4hqclvpb696n2pb385d9sm9h70c647f-libselinux-3.8.1-bin/bin:/nix/store/ris3hw51nmwdb3ziyzh1p6dbznfml226-libsepol-3.8.1-bin/bin:/nix/store/d5j3g8avhv8acj0khk3n1yjii2zn8ax8-lttng-ust-2.14.0-bin/bin:/nix/store/zzsjh0brsvvvijff622kpviy4g2cb5ni-libdrm-2.4.129-bin/bin:/nix/store/6g8fc3vgpa61a131c59jvik2bhfhwynp-libdatrie-2019-12-20-bin/bin:/nix/store/59j1dqa03j94z2spyargpyb7qmnrh2jq-freetype-2.13.3-dev/bin:/nix/store/wlq4waybfv4gp3g1940cavkv7lhxr5hp-bzip2-1.0.8-bin/bin:/nix/store/y5xvzvnihxpwa1m5snzsc5s5iszcf06s-brotli-1.1.0/bin:/nix/store/42l107h6y52jg1j2jb8xbq5cv7r2qswy-fontconfig-2.17.1-bin/bin:/nix/store/yl2zgiqvwxf8ann2nfqvzwv4xj01cv8h-libxkbcommon-1.11.0/bin:/nix/store/gzkn1m8ik65579nsrgb2mkq63zyfjcyq-cups-2.4.16-dev/bin:/nix/store/n5fdd0yz3b5ccnwxap01clfrn8waawgg-cups-2.4.16/bin:/nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/bin:/nix/store/xffkmwjw5pnnffj92lh5mar5n9v4g5ba-qtshadertools-6.10.1/bin:/nix/store/a2gyv1xdsji6yjwgwb2gy7h43lyy453z-qtdeclarative-6.10.1/bin:/nix/store/wkkwxc04gdw6b263l1h29pjarjnjdyb6-coreutils-9.8/bin:/nix/store/bb1ipjfz8g6cir41rr0zc2x2ah43kzar-findutils-4.10.0/bin:/nix/store/41d166ibs46jdcfg9x50ah2bhnwl12q1-diffutils-3.12/bin:/nix/store/0zqnw11n1hk8mflzzvrz7sv1rm1cbnp8-gnused-4.9/bin:/nix/store/d4c56s8wa6rz2dnw6ridg7r1dvax1gky-gnugrep-3.12/bin:/nix/store/y39kdg7y0zcmbsz8knkwkavcw82y2hn6-gawk-5.3.2/bin:/nix/store/i8hncwf8234flnbgi2z19bzy4hjwhss1-gnutar-1.35/bin:/nix/store/aj83nj8s5if1qb8zbxp7383dnza3rq33-gzip-1.14/bin:/nix/store/wlq4waybfv4gp3g1940cavkv7lhxr5hp-bzip2-1.0.8-bin/bin:/nix/store/mjkgsjcnc067wagr8qy467h1kdz1iiqp-gnumake-4.4.1/bin:/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin:/nix/store/340ldxlqnipb3032grsgnpixflx5s97l-patch-2.8/bin:/nix/store/90wmya07rpvnp89hg01llq8jy4zps3d7-xz-5.8.1-bin/bin:/nix/store/jj0zadqjxjsffml5j9cmgm0xirh5l7jp-file-5.45/bin:/home/filip/.cargo/bin:/run/wrappers/bin:/home/filip/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/filip/.nix-profile/bin:/nix/profile/bin:/home/filip/.local/state/nix/profile/bin:/etc/profiles/per-user/filip/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
CRITICAL: Command crontab and fcrontab not found.
Traceback (most recent call last):
  File "/nix/store/fv0q36r32w8fwm97wxhav0p40lp84x2a-backintime-qt-1.5.6/share/backintime/qt/app.py", line 35, in <module>
    import qttools
  File "/nix/store/fv0q36r32w8fwm97wxhav0p40lp84x2a-backintime-qt-1.5.6/share/backintime/qt/qttools.py", line 66, in <module>
    import snapshots  # noqa: E402
    ^^^^^^^^^^^^^^^^
  File "/nix/store/pyj6g5fj5v974pw4bxriz3x4d2xipgay-backintime-common-1.5.6/lib/python3.13/site-packages/backintime/common/snapshots.py", line 29, in <module>
    import config
  File "/nix/store/pyj6g5fj5v974pw4bxriz3x4d2xipgay-backintime-common-1.5.6/lib/python3.13/site-packages/backintime/common/config.py", line 48, in <module>
    import schedule
  File "/nix/store/pyj6g5fj5v974pw4bxriz3x4d2xipgay-backintime-common-1.5.6/lib/python3.13/site-packages/backintime/common/schedule.py", line 54, in <module>
    CRONTAB_COMMAND = _determine_crontab_command()
  File "/nix/store/pyj6g5fj5v974pw4bxriz3x4d2xipgay-backintime-common-1.5.6/lib/python3.13/site-packages/backintime/common/schedule.py", line 51, in _determine_crontab_command
    raise RuntimeError(msg)
RuntimeError: Command crontab and fcrontab not found.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.7346.44bae273f9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/lvqz0l3snljd65r7xhq0j3xihvj7lqn3-nixos-25.11/nixos`

### Notify maintainers

@stephen-huan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499012
