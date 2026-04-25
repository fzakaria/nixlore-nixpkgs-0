From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: systemdUkify
Date: Sat, 25 Apr 2026 11:27:01 +0000
Message-ID: <513346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513346
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Upgrade b12141ef619e0a9c1c84dc8c684040326f27cdcc...0726a0ecb6d4e08f6adced58726b95db924cef57 and rebuild.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326908430

### Relevant log output

```console
[1mThe Meson build system[0m
Version: 1.10.2
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1msystemd[0m
Project version: [1m260.1[0m
C compiler for the host machine: [1mgcc[0m (gcc 15.2.0 "gcc (GCC) 15.2.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.46
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
meson.build:213: [1;31mDEPRECATION:[0m configuration_data.set10 with number. The `set10` method should only be used with booleans
meson.build:219: [1;31mDEPRECATION:[0m configuration_data.set10 with number. The `set10` method should only be used with booleans
C++ compiler for the host machine: [1mg++[0m (gcc 15.2.0 "g++ (GCC) 15.2.0")
C++ linker for the host machine: [1mg++[0m ld.bfd 2.46
Compiler for C supports arguments -Wno-missing-field-initializers: [1;32mYES[0m 
Compiler for C supports arguments -Wno-unknown-warning-option: [1;31mNO[0m 
Compiler for C supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C supports arguments -Wno-nonnull-compare: [1;32mYES[0m 
Compiler for C supports arguments -Warray-bounds: [1;32mYES[0m 
Compiler for C supports arguments -Warray-bounds=2: [1;32mYES[0m 
Compiler for C supports arguments -Wdate-time: [1;32mYES[0m 
Compiler for C supports arguments -Wendif-labels: [1;32mYES[0m 
Compiler for C supports arguments -Werror=bool-compare: [1;32mYES[0m 
Compiler for C supports arguments -Werror=discarded-qualifiers: [1;32mYES[0m 
Compiler for C supports arguments -Werror=flex-array-member-not-at-end: [1;32mYES[0m 
Compiler for C supports arguments -Werror=format=2: [1;32mYES[0m 
Compiler for C supports arguments -Werror=format-signedness: [1;32mYES[0m 
Compiler for C supports arguments -Werror=implicit-function-declaration: [1;32mYES[0m 
Compiler for C supports arguments -Werror=implicit-int: [1;32mYES[0m 
Compiler for C supports arguments -Werror=incompatible-pointer-types: [1;32mYES[0m 
Compiler for C supports arguments -Werror=int-conversion: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-declarations: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-parameter-name: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Werror=overflow: [1;32mYES[0m 
Compiler for C supports arguments -Werror=override-init: [1;32mYES[0m 
Compiler for C supports arguments -Werror=pointer-sign: [1;32mYES[0m 
Compiler for C supports arguments -Werror=return-type: [1;32mYES[0m 
Compiler for C supports arguments -Werror=sequence-point: [1;32mYES[0m 
Compiler for C supports arguments -Werror=shift-count-overflow: [1;32mYES[0m 
Compiler for C supports arguments -Werror=shift-overflow=2: [1;32mYES[0m 
Compiler for C supports arguments -Werror=strict-flex-arrays: [1;32mYES[0m 
Compiler for C supports arguments -Werror=undef: [1;32mYES[0m 
Compiler for C supports arguments -Wfloat-equal: [1;32mYES[0m 
Compiler for C supports arguments -Wimplicit-fallthrough=5: [1;32mYES[0m 
Compiler for C supports arguments -Winit-self: [1;32mYES[0m 
Compiler for C supports arguments -Wlogical-op: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-include-dirs: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-noreturn: [1;32mYES[0m 
Compiler for C supports arguments -Wnested-externs: [1;32mYES[0m 
Compiler for C supports arguments -Wold-style-definition: [1;32mYES[0m 
Compiler for C supports arguments -Wpointer-arith: [1;32mYES[0m 
Compiler for C supports arguments -Wredundant-decls: [1;32mYES[0m 
Compiler for C supports arguments -Wshadow: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-aliasing=2: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wsuggest-attribute=noreturn: [1;32mYES[0m 
Compiler for C supports arguments -Wunterminated-string-initialization: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-function: [1;32mYES[0m 
Compiler for C supports arguments -Wwrite-strings: [1;32mYES[0m 
Compiler for C supports arguments -Wzero-as-null-pointer-constant: [1;32mYES[0m 
Compiler for C supports arguments -Wzero-length-bounds: [1;32mYES[0m 
Compiler for C supports arguments -Wno-error=#warnings: [1;31mNO[0m 
Compiler for C supports arguments -Wno-string-plus-int: [1;31mNO[0m 
Compiler for C supports arguments -fdiagnostics-show-option: [1;32mYES[0m 
Compiler for C supports arguments -fno-common: [1;32mYES[0m 
Compiler for C supports arguments -fstack-protector: [1;32mYES[0m 
Compiler for C supports arguments -fstack-protector-strong: [1;32mYES[0m 
Compiler for C supports arguments -fstrict-flex-arrays=3: [1;32mYES[0m 
Compiler for C supports arguments --param=ssp-buffer-size=4: [1;32mYES[0m 
Compiler for C supports arguments -Wno-maybe-uninitialized: [1;32mYES[0m 
Compiler for C supports arguments -Wno-unused-result: [1;32mYES[0m 
Compiler for C supports arguments -ftrivial-auto-var-init=zero: [1;32mYES[0m 
Compiler for C supports link arguments -fstack-protector: [1;32mYES[0m 
Compiler for C supports arguments -fno-strict-aliasing: [1;32mYES[0m 
Compiler for C supports arguments -fstrict-flex-arrays=1: [1;32mYES[0m 
Compiler for C supports arguments -fvisibility=hidden: [1;32mYES[0m 
Compiler for C supports link arguments -Wl,--fatal-warnings: [1;32mYES[0m 
Compiler for C supports link arguments -Wl,-z,now: [1;32mYES[0m 
Compiler for C supports link arguments -Wl,-z,relro: [1;32mYES[0m 
Compiler for C supports link arguments -Wl,-z,gcs-report-dynamic=none: [1;31mNO[0m 
Compiler for C supports link arguments -Wl,--gc-sections: [1;32mYES[0m 
Compiler for C supports link arguments -Wl,--warn-common: [1;32mYES[0m 
Checking if "[1m-Werror=shadow with local shadowing[0m" compiles: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-missing-field-initializers: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-unknown-warning-option: [1;31mNO[0m 
Compiler for C++ supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C++ supports arguments -Wno-nonnull-compare: [1;32mYES[0m 
Compiler for C supports arguments -Wzero-length-bounds: [1;32mYES[0m [1;34m(cached)[0m
Compiler for C supports arguments -Wzero-as-null-pointer-constant: [1;32mYES[0m [1;34m(cached)[0m
Checking for size of "[1mdev_t[0m" : [1m8[0m 
Checking for size of "[1mino_t[0m" : [1m8[0m 
Checking for size of "[1mrlim_t[0m" : [1m8[0m 
Checking for size of "[1mtime_t[0m" : [1m8[0m 
Checking for size of "[1mtypeof(((struct timex *)0)->freq)[0m" : [1m8[0m 
Computing int of "[1mLONG_MAX[0m" : 9223372036854775807
Checking for function "[1mrenameat2[0m" : [1;32mYES[0m 
Checking for function "[1mset_mempolicy[0m" : [1;31mNO[0m 
Checking for function "[1mget_mempolicy[0m" : [1;31mNO[0m 
Checking for function "[1mepoll_pwait2[0m" : [1;32mYES[0m 
Checking for function "[1mfsconfig[0m" : [1;32mYES[0m 
Checking for function "[1mfsmount[0m" : [1;32mYES[0m 
Checking for function "[1mfsopen[0m" : [1;32mYES[0m 
Checking for function "[1mmount_setattr[0m" : [1;32mYES[0m 
Checking for function "[1mmove_mount[0m" : [1;32mYES[0m 
Checking for function "[1mopen_tree[0m" : [1;32mYES[0m 
Checking for function "[1mpidfd_open[0m" : [1;32mYES[0m 
Checking for function "[1mpidfd_send_signal[0m" : [1;32mYES[0m 
Checking for function "[1mpidfd_spawn[0m" : [1;32mYES[0m 
Checking for function "[1msched_setattr[0m" : [1;32mYES[0m 
Checking for function "[1mioprio_get[0m" : [1;31mNO[0m 
Checking for function "[1mioprio_set[0m" : [1;31mNO[0m 
Checking for function "[1mrt_tgsigqueueinfo[0m" : [1;31mNO[0m 
Checking for function "[1mopen_tree_attr[0m" : [1;31mNO[0m 
Checking for function "[1mquotactl_fd[0m" : [1;31mNO[0m 
Checking for function "[1mfchmodat2[0m" : [1;31mNO[0m 
Checking for function "[1mbpf[0m" : [1;31mNO[0m 
Checking for function "[1mkcmp[0m" : [1;31mNO[0m 
Checking for function "[1mkeyctl[0m" : [1;31mNO[0m 
Checking for function "[1madd_key[0m" : [1;31mNO[0m 
Checking for function "[1mrequest_key[0m" : [1;31mNO[0m 
Checking for function "[1msetxattrat[0m" : [1;31mNO[0m 
Checking for function "[1mremovexattrat[0m" : [1;31mNO[0m 
Checking for function "[1mpivot_root[0m" : [1;31mNO[0m 
Program [1mawk[0m found: [1;32mYES[0m (/nix/store/lakv43kv98sl6h0ba6wnyg513mcq61vl-gawk-5.4.0/bin/awk)
Program [1mdiff[0m found: [1;32mYES[0m (/nix/store/hx084k7pgz4n0vgkvil9gbcnl8y6p1xf-diffutils-3.12/bin/diff)
Program [1mecho[0m found: [1;32mYES[0m (/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/echo)
Program [1menv[0m found: [1;32mYES[0m (/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/env)
Program [1mfind[0m found: [1;32mYES[0m (/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/bin/find)
Program [1mgetent[0m found: [1;31mNO[0m
Program [1mgit[0m found: [1;31mNO[0m
Program [1mgperf[0m found: [1;32mYES[0m (/nix/store/ziyyvy9b9n8z0m50rz4ygglzwhkb19gs-gperf-3.3/bin/gperf)
Program [1mid[0m found: [1;32mYES[0m (/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/id)
Program [1mln[0m found: [1;32mYES[0m (/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/ln)
Program [1mrsync[0m found: [1;31mNO[0m
Program [1msed[0m found: [1;32mYES[0m (/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/bin/sed)
Program [1msh[0m found: [1;32mYES[0m (/nix/store/4bwbk4an4bx7cb8xwffghvjjyfyl7m2i-bash-interactive-5.3p9/bin/sh)
Program [1mstat[0m found: [1;32mYES[0m (/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/stat)
[1mMessage:[0m Using /usr/bin/quotaon for quotaon
[1mMessage:[0m Using /usr/bin/quotacheck for quotacheck
[1mMessage:[0m Using /nix/store/s3pzr5zmznny2fscz6qiqw42gaymmd4n-kmod-31/bin/kmod for kmod
[1mMessage:[0m Using /nix/store/5qkqvm1a83mmr33dfrdzsizjfd0fadxx-kexec-tools-2.0.32/bin/kexec for kexec
[1mMessage:[0m Using /nix/store/51i8gqxqi70c60mis05pyz85z87f6pkz-util-linux-minimal-2.42-login/bin/sulogin for sulogin
[1mMessage:[0m Using /nix/store/9ypyz0im7mgjbzqx9hjwy4vjdfhfqc7d-util-linux-minimal-2.42-swap/sbin/swapon for swapon
[1mMessage:[0m Using /nix/store/9ypyz0im7mgjbzqx9hjwy4vjdfhfqc7d-util-linux-minimal-2.42-swap/sbin/swapoff for swapoff
[1mMessage:[0m Using /usr/bin/agetty for agetty
[1mMessage:[0m Using /nix/store/bq88bkx76z609nxa7851j39n4b619y7q-util-linux-minimal-2.42-mount/bin/mount for mount
[1mMessage:[0m Using /nix/store/bq88bkx76z609nxa7851j39n4b619y7q-util-linux-minimal-2.42-mount/bin/umount for umount
[1mMessage:[0m Using /nix/store/6zvnkhqk669qn4srr8q6rgcx4pmy7iby-kbd-2.9.0/bin/loadkeys for loadkeys
[1mMessage:[0m Using /nix/store/6zvnkhqk669qn4srr8q6rgcx4pmy7iby-kbd-2.9.0/bin/setfont for setfont
[1mMessage:[0m Using /nix/store/51i8gqxqi70c60mis05pyz85z87f6pkz-util-linux-minimal-2.42-login/bin/nologin for nologin
[1mMessage:[0m gperf len type is size_t
Has header "[1msys/sdt.h[0m" : [1;31mNO[0m 
Has header "[1mthreads.h[0m" : [1;32mYES[0m 
Has header "[1mvalgrind/memcheck.h[0m" : [1;31mNO[0m 
Has header "[1mvalgrind/valgrind.h[0m" : [1;31mNO[0m 
Checking if define "[1mNI_IDN[0m" exists: [1;32mYES[0m 
Run-time dependency [1mthreads[0m found: [1;32mYES[0m
Library [1mrt[0m found: [1;32mYES[0m
Library [1mm[0m found: [1;32mYES[0m
Library [1mdl[0m found: [1;32mYES[0m
Checking for function "[1mdgettext[0m" : [1;32mYES[0m 
Checking if "[1mlibatomic[0m" links: [1;32mYES[0m 
Found pkg-config: [1;32mYES[0m [1m(/nix/store/v7mjkia7ki79s5i24ldbzq1khalhgzk0-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mlibcrypt[0m found: [1;32mYES[0m [36m4.5.2[0m
Run-time dependency [1mlibbpf[0m found: [1;32mYES[0m [36m1.6.3[0m
Program [1mclang[0m found: [1;32mYES[0m [36m21.1.8[0m [36m21.1.8[0m (/nix/store/mw4gasdvwgscgpxpzihjgchfhs3hhqhn-clang-wrapper-21.1.8/bin/clang)
Program [1mbpftool[0m found: [1;32mYES[0m [36m7.7.0[0m [36m7.7.0[0m (/nix/store/iz79d42ahv32qxy1k3lrfns0mkd49md5-bpftools-6.18.7/bin/bpftool)
Run-time dependency [1mmount[0m found: [1;32mYES[0m [36m2.42.0[0m
Run-time dependency [1mfdisk[0m found: [1;32mYES[0m [36m2.42.0[0m
Run-time dependency [1mpwquality[0m found: [1;32mYES[0m [36m1.4.5[0m
Run-time dependency [1mlibseccomp[0m found: [1;32mYES[0m [36m2.6.0[0m
Dependency [1mlibselinux[0m skipped: feature [1mselinux[0m disabled
Run-time dependency [1mlibapparmor[0m found: [1;32mYES[0m [36m4.1.7[0m
Did not find CMake 'cmake'
Found CMake: [1;31mNO[0m
Run-time dependency [1mpolkit-gobject-1[0m found: [1;31mNO[0m (tried pkgconfig and cmake)
Run-time dependency [1mlibacl[0m found: [1;32mYES[0m [36m2.3.2[0m
Run-time dependency [1maudit[0m found: [1;32mYES[0m [36m4.1.3[0m
Run-time dependency [1mblkid[0m found: [1;32mYES[0m [36m2.42.0[0m
Run-time dependency [1mlibkmod[0m found: [1;32mYES[0m [36m31[0m
Dependency [1mxencontrol[0m skipped: feature [1mxenctrl[0m disabled
Run-time dependency [1mpam[0m found: [1;32mYES[0m [36m1.7.1[0m
Run-time dependency [1mpam_misc[0m found: [1;32mYES[0m [36m1.7.1[0m
Run-time dependency [1mlibmicrohttpd[0m found: [1;32mYES[0m [36m1.0.2[0m
Run-time dependency [1mlibcryptsetup[0m found: [1;32mYES[0m [36m2.8.6[0m
Checking for function "[1mcrypt_set_keyring_to_link[0m" with dependency libcryptsetup: [1;32mYES[0m 
Checking for function "[1mcrypt_token_set_external_path[0m" with dependency libcryptsetup: [1;32mYES[0m 
Run-time dependency [1mlibcurl[0m found: [1;32mYES[0m [36m8.19.0[0m
Run-time dependency [1mlibidn2[0m found: [1;32mYES[0m [36m2.3.8[0m
Run-time dependency [1mlibqrencode[0m found: [1;32mYES[0m [36m4.1.1[0m
Run-time dependency [1mlibgcrypt[0m found: [1;32mYES[0m [36m1.11.2[0m
Run-time dependency [1mgpg-error[0m found: [1;32mYES[0m [36m1.59[0m
Dependency [1mgnutls[0m skipped: feature [1mgnutls[0m disabled
Run-time dependency [1mopenssl[0m found: [1;32mYES[0m [36m3.6.1[0m
Run-time dependency [1mp11-kit-1[0m found: [1;32mYES[0m [36m0.26.2[0m
Run-time dependency [1mlibfido2[0m found: [1;32mYES[0m [36m1.16.0[0m
Run-time dependency [1mtss2-esys tss2-rc tss2-mu tss2-tcti-device[0m found: [1;32mYES[0m [36m4.1.3
4.1.3
4.1.3
4.1.3[0m
Run-time dependency [1mlibdw[0m found: [1;32mYES[0m [36m0.194[0m
Run-time dependency [1mlibelf[0m found: [1;32mYES[0m [36m0.194[0m
Checking for function "[1mdwfl_set_sysroot[0m" with dependency libdw: [1;32mYES[0m 
Run-time dependency [1mzlib[0m found: [1;32mYES[0m [36m1.3.2[0m
Run-time dependency [1mbzip2[0m found: [1;32mYES[0m [36m1.0.8[0m
Run-time dependency [1mliblzma[0m found: [1;32mYES[0m [36m5.8.3[0m
Run-time dependency [1mliblz4[0m found: [1;32mYES[0m [36m1.10.0[0m
Run-time dependency [1mlibzstd[0m found: [1;32mYES[0m [36m1.5.7[0m
Run-time dependency [1mlibarchive[0m found: [1;32mYES[0m [36m3.8.6[0m
Checking for function "[1marchive_entry_gid_is_set[0m" with dependency libarchive: [1;32mYES[0m 
Checking for function "[1marchive_entry_uid_is_set[0m" with dependency libarchive: [1;32mYES[0m 
Checking for function "[1marchive_entry_hardlink_is_set[0m" with dependency libarchive: [1;32mYES[0m 
Dependency [1mxkbcommon[0m skipped: feature [1mxkbcommon[0m disabled
Run-time dependency [1mlibpcre2-8[0m found: [1;32mYES[0m [36m10.46[0m
Dependency [1mglib-2.0[0m skipped: feature [1mglib[0m disabled
Dependency [1mgobject-2.0[0m skipped: feature [1mglib[0m disabled
Dependency [1mgio-2.0[0m skipped: feature [1mglib[0m disabled
Dependency [1mdbus-1[0m skipped: feature [1mdbus[0m disabled
Program python3 (jinja2) found: [1;32mYES[0m (/nix/store/yf0v67316667q9ly2z3pn9iybxs8ipfh-python3-3.13.12-env/bin/python3) modules: jinja2
Program python3 (elftools) found: [1;32mYES[0m (/nix/store/yf0v67316667q9ly2z3pn9iybxs8ipfh-python3-3.13.12-env/bin/python3) modules: elftools
Checking if "[1m32bit build possible[0m" links: [1;31mNO[0m 
Program python3 (pefile) found: [1;31mNO[0m

meson.build:1899:19: [1;31mERROR:[0m python3 is missing modules: pefile

A full log can be found at [1m/build/source/build/meson-logs/meson-log.txt[0m
```

### Additional context

I'm not really sure why the rebuild tries to build systemd locally, since the hydra build was just fine.
Maybe the linked hydra job is not the newest one, but it was the only for 260.1 I could find via `nix run nixpkgs#hydra-check -- systemd --channel unstable`.

I wasn't able to submit the full logs in the field above, but can provide them as a file if needed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.82, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `not found`

### Notify maintainers

@NixOS/systemd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513346
