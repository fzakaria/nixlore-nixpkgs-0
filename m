From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tsukimi
Date: Sun, 08 Nov 2026 20:12:42 +0000
Message-ID: <585083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585083
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

attempt to build Tsukimi

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352710903

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/niqb0kyxi434nhhf7m74q99ghnmsycws-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
executing libglycinPatchVendorHook
patching glycin crate at '/build/tsukimi-26.10.1-vendor/source-registry-0/glycin-3.1.0'
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/tsukimi-26.10.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1 --libdir=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/lib --libexecdir=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/libexec --bindir=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/bin --sbindir=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/sbin --includedir=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/include --mandir=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/share/man --infodir=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/share/info --localedir=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Drust-target=release
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: tsukimi
Project version: 26.10.1
Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.99.1 "1.99.1")
Rust linker for the host machine:  ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program python3 found: YES (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
Found pkg-config: YES (/nix/store/mhq8zg6nwlv2fjhqac0ikvl9f541irp3-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency openssl found: YES 3.5.9
Run-time dependency dbus-1 found: YES 1.16.2
Run-time dependency glib-2.0 found: YES 2.90.0
Run-time dependency gio-2.0 found: YES 2.90.0
Run-time dependency gtk4 found: YES 4.24.0
Run-time dependency libadwaita-1 found: YES 1.10.0
Program xmllint found: YES (/nix/store/vpqqi3c8hbd0rvzg71nsdw9031gs5f3p-libxml2-2.15.4-bin/bin/xmllint)
Run-time dependency epoxy found: YES 1.5.10
Run-time dependency mpv found: YES 2.6.0
Run-time dependency glycin-2 found: YES 2.2.1
Run-time dependency gstreamer-1.0 found: YES 1.28.8
Run-time dependency gstreamer-base-1.0 found: YES 1.28.8
Run-time dependency gstreamer-audio-1.0 found: YES 1.28.8
Run-time dependency gstreamer-play-1.0 found: YES 1.28.8
Run-time dependency gstreamer-plugins-base-1.0 found: YES 1.28.8
Run-time dependency gstreamer-plugins-bad-1.0 found: YES 1.28.8
Run-time dependency gstreamer-bad-audio-1.0 found: YES 1.28.8
Program cargo found: YES (/nix/store/c2ii5nkzv440xj9igxsd49i8f5y2vr6f-cargo-1.99.1/bin/cargo)
Message: cargo 1.99.0 (5f94df478 2026-08-27)
Message: rustc 1.99.1 (58cf8f9c3 2026-10-13) (built from a source tarball)
Found pkg-config: YES (/nix/store/mhq8zg6nwlv2fjhqac0ikvl9f541irp3-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Dependency gio-2.0 for host machine found: YES 2.90.0 (cached)
Program /nix/store/5a6j8bvsg7w24ai8b8q6c7zn554s2h6p-glib-2.90.0-dev/bin/glib-compile-resources found: YES (/nix/store/5a6j8bvsg7w24ai8b8q6c7zn554s2h6p-glib-2.90.0-dev/bin/glib-compile-resources)
Program msgfmt found: YES (/nix/store/5fqzqh8jg38w6m3xn76gymn44n0n5bwm-gettext-1.0/bin/msgfmt)
Program desktop-file-validate found: YES (/nix/store/p1hnmz5vhjlfj3jxwzf33ahz9qv20q52-desktop-file-utils-0.28/bin/desktop-file-validate)
Program appstreamcli found: YES (/nix/store/p2rm86kcslvdpjr45jawkp5gmil8irsw-appstream-1.1.3/bin/appstreamcli)
Program glib-compile-schemas found: YES (/nix/store/5a6j8bvsg7w24ai8b8q6c7zn554s2h6p-glib-2.90.0-dev/bin/glib-compile-schemas)
Message: Building in release mode
Program git found: NO
Program msginit found: YES (/nix/store/5fqzqh8jg38w6m3xn76gymn44n0n5bwm-gettext-1.0/bin/msginit)
Program msgmerge found: YES (/nix/store/5fqzqh8jg38w6m3xn76gymn44n0n5bwm-gettext-1.0/bin/msgmerge)
Program xgettext found: YES (/nix/store/5fqzqh8jg38w6m3xn76gymn44n0n5bwm-gettext-1.0/bin/xgettext)
Dependency gio-2.0 for host machine found: YES 2.90.0 (cached)
Program /nix/store/5a6j8bvsg7w24ai8b8q6c7zn554s2h6p-glib-2.90.0-dev/bin/glib-compile-schemas found: YES (/nix/store/5a6j8bvsg7w24ai8b8q6c7zn554s2h6p-glib-2.90.0-dev/bin/glib-compile-schemas)
Program gtk4-update-icon-cache found: YES (/nix/store/6pjjrqlhqii4j4cpnz67zpgf74dkd1jn-gtk4-4.24.0/bin/gtk4-update-icon-cache)
Program update-desktop-database found: YES (/nix/store/p1hnmz5vhjlfj3jxwzf33ahz9qv20q52-desktop-file-utils-0.28/bin/update-desktop-database)
Build targets in project: 22

tsukimi 26.10.1

  User defined options
    auto_features: enabled
    bindir       : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/bin
    buildtype    : plain
    includedir   : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/include
    infodir      : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/share/info
    libdir       : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/lib
    libexecdir   : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/libexec
    localedir    : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/share/locale
    mandir       : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/share/man
    prefix       : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1
    rust-target  : release
    sbindir      : /nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/qkf85h13rwxf7yyjgqnlz4fipphwv0jy-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2
[1/19] Merging translations for crates/tsukimi/resources/moe.tsuna.tsukimi.desktop
[2/19] Merging translations for crates/tsukimi/resources/moe.tsuna.tsukimi.metainfo.xml
[2/19] Generating crates/tsukimi/src/cargo-build with a custom command (wrapped by meson to set env)
   Compiling quote v1.0.47
   Compiling proc-macro2 v1.0.107
   Compiling unicode-ident v1.0.27
   Compiling pkg-config v0.3.34
   Compiling winnow v1.0.4
   Compiling syn v3.0.9
   Compiling toml_parser v1.1.5+spec-1.1.0
   Compiling toml_datetime v1.1.2+spec-1.1.0
   Compiling libc v0.2.191
   Compiling target-lexicon v0.13.5
   Compiling heck v0.5.0
   Compiling smallvec v1.16.3
   Compiling serde_spanned v1.1.2
   Compiling toml v1.1.8+spec-1.1.0
   Compiling cfg-expr v0.20.10
   Compiling version-compare v0.2.1
   Compiling system-deps v9.0.1
   Compiling cfg-if v1.0.5
   Compiling pin-project-lite v0.2.17
   Compiling futures-core v0.3.34
   Compiling memchr v2.8.3
   Compiling syn v2.0.119
   Compiling futures-io v0.3.34
   Compiling serde_core v1.0.229
   Compiling slab v0.4.12
   Compiling jobserver v0.1.35
   Compiling shlex v2.0.1
   Compiling bitflags v2.13.2
   Compiling find-msvc-tools v0.1.15
   Compiling cc v1.9.0
   Compiling futures-sink v0.3.34
   Compiling serde v1.0.229
   Compiling glib-sys v0.22.9
   Compiling futures-channel v0.3.34
   Compiling serde_derive v1.0.229
   Compiling autocfg v1.5.1
   Compiling futures-macro v0.3.34
   Compiling futures-task v0.3.34
   Compiling futures-util v0.3.34
   Compiling gobject-sys v0.22.9
   Compiling scopeguard v1.2.0
   Compiling lock_api v0.4.14
   Compiling gio-sys v0.22.9
   Compiling parking_lot_core v0.9.12
   Compiling errno v0.3.14
   Compiling bytes v1.12.1
   Compiling once_cell v1.21.4
   Compiling signal-hook-registry v1.4.8
   Compiling parking_lot v0.12.5
   Compiling equivalent v1.0.3
   Compiling hashbrown v0.17.1
   Compiling futures-executor v0.3.34
   Compiling tokio-macros v2.7.2
   Compiling indexmap v2.14.2
   Compiling mio v1.2.4
   Compiling socket2 v0.6.5
   Compiling synstructure v0.14.0
   Compiling tokio v1.54.1
   Compiling toml_edit v0.25.17+spec-1.1.0
   Compiling dunce v1.0.5
   Compiling crossbeam-utils v0.8.23
   Compiling proc-macro-crate v3.5.0
   Compiling zerofrom-derive v0.1.8
   Compiling zerofrom v0.1.8
   Compiling yoke-derive v0.8.4
   Compiling gdk-pixbuf-sys v0.22.9
   Compiling cairo-sys-rs v0.22.9
   Compiling pango-sys v0.22.9
   Compiling glib-macros v0.22.9
   Compiling log v0.4.34
   Compiling stable_deref_trait v1.2.1
   Compiling yoke v0.8.4
   Compiling tracing-core v0.1.36
   Compiling parking v2.2.1
   Compiling rustix v1.1.5
   Compiling num-traits v0.2.19
   Compiling tracing-attributes v0.1.31
   Compiling glib v0.22.10
   Compiling gdk4-sys v0.11.5
   Compiling zerovec-derive v0.11.7
   Compiling linux-raw-sys v0.12.1
   Compiling zerovec v0.11.9
   Compiling tracing v0.1.44
   Compiling enumflags2_derive v0.7.12
   Compiling cmake v0.1.58
   Compiling displaydoc v0.2.7
   Compiling itoa v1.0.18
   Compiling fs_extra v1.3.0
   Compiling aws-lc-sys v0.46.0
   Compiling zvariant_utils v4.2.0
   Compiling thiserror v2.0.21
   Compiling atomic-waker v1.1.2
   Compiling fastrand v2.5.0
   Compiling zvariant_derive v5.15.1
warning: aws-lc-sys@0.46.0: Environment Variable found 'AWS_LC_SYS_USE_SYSTEM': '1'
warning: aws-lc-sys@0.46.0: Value: 1 is true.
warning: aws-lc-sys@0.46.0: Emitting configuration: cargo:rustc-cfg=universal
warning: aws-lc-sys@0.46.0: Only dynamic crypto library found in system install; using dynamic linking.
warning: aws-lc-sys@0.46.0: Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
warning: aws-lc-sys@0.46.0: Only dynamic crypto library found in system install; using dynamic linking.
warning: aws-lc-sys@0.46.0: Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
error: failed to run custom build command for `aws-lc-sys v0.46.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/aws-lc-sys-f1e1b3f9a732bad0/build-script-main` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREFIX_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREFIX
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREGENERATING_BINDINGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREGENERATING_BINDINGS
  cargo:rerun-if-env-changed=AWS_LC_SYS_EXTERNAL_BINDGEN_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_EXTERNAL_BINDGEN
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_ASM_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_ASM
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREBUILT_NASM_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREBUILT_NASM
  cargo:rerun-if-env-changed=AWS_LC_SYS_C_STD_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_C_STD
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC
  cargo:rerun-if-env-changed=AWS_LC_SYS_SMALL_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SMALL
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_JITTER_ENTROPY_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_JITTER_ENTROPY
  cargo:rerun-if-env-changed=AWS_LC_SYS_INCLUDES_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_INCLUDES
  cargo:rerun-if-env-changed=AWS_LC_SYS_SANITIZER_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SANITIZER
  cargo:rerun-if-env-changed=AWS_LC_SYS_LINK_WHOLE_ARCHIVE_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_LINK_WHOLE_ARCHIVE
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_DIR
  cargo:rerun-if-env-changed=AWS_LC_SYS_USE_SYSTEM_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_USE_SYSTEM
  cargo:warning=Environment Variable found 'AWS_LC_SYS_USE_SYSTEM': '1'
  cargo:warning=Value: 1 is true.
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_BINDINGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_BINDINGS
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_SKIP_VERSION_CHECK_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SYSTEM_SKIP_VERSION_CHECK
  cargo:warning=Emitting configuration: cargo:rustc-cfg=universal
  cargo:rustc-cfg=universal
  cargo:rerun-if-env-changed=OPENSSL_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_DIR
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR
  cargo:rerun-if-env-changed=OPENSSL_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=OPENSSL_STATIC
  cargo:rerun-if-env-changed=OPENSSL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=SYSROOT
  cargo:rerun-if-env-changed=OPENSSL_STATIC
  cargo:rerun-if-env-changed=OPENSSL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=OPENSSL_STATIC
  cargo:rerun-if-env-changed=OPENSSL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=AWS_LC_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=AWS_LC_STATIC
  cargo:rerun-if-env-changed=AWS_LC_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=LIBCRYPTO_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=LIBCRYPTO_STATIC
  cargo:rerun-if-env-changed=LIBCRYPTO_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=SYSROOT
  cargo:rerun-if-env-changed=LIBCRYPTO_STATIC
  cargo:rerun-if-env-changed=LIBCRYPTO_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=LIBCRYPTO_STATIC
  cargo:rerun-if-env-changed=LIBCRYPTO_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=LIBCRYPTO_AWSLC_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=LIBCRYPTO_AWSLC_STATIC
  cargo:rerun-if-env-changed=LIBCRYPTO_AWSLC_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread 'main' (1921) panicked at /build/tsukimi-26.10.1-vendor/source-registry-0/aws-lc-sys-0.46.0/builder/main.rs:746:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
[18/19] Building translation crates/tsukimi/po/nl/LC_MESSAGES/tsukimi-nl.mo
FAILED: [code=101] crates/tsukimi/src/tsukimi 
env CARGO_HOME=/build/source/build/cargo-home TSUKIMI_VERSION=26.10.1 TSUKIMI_LOCALEDIR=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/share/locale TSUKIMI_PKGDATADIR=/nix/store/yp654ck17qa8vzhfr0mfymxvhkyvqxxg-tsukimi-26.10.1/share/tsukimi TSUKIMI_GIT_VERSION=26.10.1 /nix/store/c2ii5nkzv440xj9igxsd49i8f5y2vr6f-cargo-1.99.1/bin/cargo build --manifest-path /build/source/crates/tsukimi/Cargo.toml --target-dir /build/source/target --locked --release && cp /build/source/target/release/tsukimi crates/tsukimi/src/tsukimi
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.15-zen1, NixOS, 26.11 (Zokor), 26.11.20261103.1d06008`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/p7yx739q7ips4f9a1a26k509id1kd85i-source`

### Notify maintainers

@merrkry @Aleksanaa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585083
