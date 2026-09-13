From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fotema
Date: Sun, 13 Sep 2026 23:42:10 +0000
Message-ID: <563039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563039
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A fotema

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345089638

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/dfgl8l9pd05zy7a593sb9jvvskm83r9l-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
executing libglycinPatchVendorHook
patching glycin crate at '/build/fotema-2.4.2-vendor/source-registry-0/glycin-3.0.7'
applying patch /nix/store/bmir4h9bjc9p1s9gx2xpjpxmbimqksd2-cargo-lock-bump-ffmpeg-next.patch
patching file Cargo.lock
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/fotema-2.4.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2 --libdir=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/lib --libexecdir=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/libexec --bindir=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/bin --sbindir=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/sbin --includedir=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/include --mandir=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/share/man --infodir=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/share/info --localedir=/nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
[1mThe Meson build system[0m
Version: 1.10.2
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mfotema[0m
Project version: [1m2.4.2[0m
Rust compiler for the host machine: [1mrustc -C linker=clang[0m (rustc 1.98.1 "1.98.1")
Rust linker for the host machine: [1m[0m ld.bfd 2.46
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/29d1c5xk6w3rwl7yvdfwl90whslv5h54-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.88.3[0m
Run-time dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.88.3[0m
Run-time dependency [1mgtk4[0m found: [1;32mYES[0m [36m4.22.4[0m
Program [1mglib-compile-resources[0m found: [1;32mYES[0m (/nix/store/dm7fg33sqnjxkwdpirnnbnx7wyi89m82-glib-2.88.3-dev/bin/glib-compile-resources)
Program [1mglib-compile-schemas[0m found: [1;32mYES[0m (/nix/store/dm7fg33sqnjxkwdpirnnbnx7wyi89m82-glib-2.88.3-dev/bin/glib-compile-schemas)
Program [1mdesktop-file-validate[0m found: [1;32mYES[0m (/nix/store/w419kv7bb0xhw6ahrlwjqrnw51swfv4s-desktop-file-utils-0.28/bin/desktop-file-validate)
Program [1mappstreamcli[0m found: [1;32mYES[0m (/nix/store/5z4w52ydxxlpzfd37i0alwa8dz754yib-appstream-1.1.3/bin/appstreamcli)
Program [1mcargo[0m found: [1;32mYES[0m (/nix/store/w20n3pmhhd1av9llykxa3gd21c9jsm8l-cargo-1.98.1/bin/cargo)
Dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.88.3[0m [1;34m(cached)[0m
Program [1m/nix/store/dm7fg33sqnjxkwdpirnnbnx7wyi89m82-glib-2.88.3-dev/bin/glib-compile-resources[0m found: [1;32mYES[0m (/nix/store/dm7fg33sqnjxkwdpirnnbnx7wyi89m82-glib-2.88.3-dev/bin/glib-compile-resources)
Configuring [1mapp.fotema.Fotema.desktop.in[0m using configuration
Program [1mmsgfmt[0m found: [1;32mYES[0m (/nix/store/sal5l525psrrii8w1c9dhznb8sdajl30-gettext-1.0/bin/msgfmt)
Configuring [1mapp.fotema.Fotema.metainfo.xml.in[0m using configuration
Configuring [1mapp.fotema.Fotema.gschema.xml[0m using configuration
Configuring [1mconfig.rs[0m using configuration
[1mMessage:[0m Building in release mode
Dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.88.3[0m [1;34m(cached)[0m
Program [1m/nix/store/dm7fg33sqnjxkwdpirnnbnx7wyi89m82-glib-2.88.3-dev/bin/glib-compile-schemas[0m found: [1;32mYES[0m (/nix/store/dm7fg33sqnjxkwdpirnnbnx7wyi89m82-glib-2.88.3-dev/bin/glib-compile-schemas)
Program [1mgtk4-update-icon-cache[0m found: [1;32mYES[0m (/nix/store/6d3v90p73c3qx6axdlqnm5xfd4w93w20-gtk4-4.22.4/bin/gtk4-update-icon-cache)
Program [1mupdate-desktop-database[0m found: [1;32mYES[0m (/nix/store/w419kv7bb0xhw6ahrlwjqrnw51swfv4s-desktop-file-utils-0.28/bin/update-desktop-database)
Build targets in project: [1m4[0m

fotema [36m2.4.2[0m

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/bin
    buildtype    : plain
    includedir   : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/include
    infodir      : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/share/info
    libdir       : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/lib
    libexecdir   : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/libexec
    localedir    : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/share/locale
    mandir       : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/share/man
    prefix       : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2
    sbindir      : /nix/store/1yxhdas10ynblg9d00sbby13vmhwncxd-fotema-2.4.2/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/r8a159fqvj0mpczq0dq8d3dwdd2rsz8c-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j2
[1/4] Generating data/resources/resources_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[2/4] Merging translations for data/app.fotema.Fotema.desktop
[2/4] Generating src/cargo-build with a custom command
   Compiling proc-macro2 v1.0.106
   Compiling quote v1.0.44
   Compiling unicode-ident v1.0.22
   Compiling pkg-config v0.3.32
   Compiling libc v0.2.180
   Compiling winnow v0.7.14
   Compiling toml_datetime v0.7.5+spec-1.1.0
   Compiling smallvec v1.15.1
   Compiling cfg-if v1.0.4
   Compiling autocfg v1.5.0
   Compiling heck v0.5.0
   Compiling target-lexicon v0.13.3
   Compiling shlex v1.3.0
   Compiling serde_spanned v1.0.4
   Compiling find-msvc-tools v0.1.9
   Compiling version-compare v0.2.1
   Compiling pin-project-lite v0.2.16
   Compiling memchr v2.7.6
   Compiling futures-core v0.3.32
   Compiling serde v1.0.228
   Compiling bitflags v2.11.1
   Compiling libm v0.2.16
   Compiling stable_deref_trait v1.2.1
   Compiling futures-io v0.3.32
   Compiling slab v0.4.12
   Compiling futures-sink v0.3.32
   Compiling crossbeam-utils v0.8.21
   Compiling serde_core v1.0.228
   Compiling once_cell v1.21.3
   Compiling equivalent v1.0.2
   Compiling hashbrown v0.16.1
   Compiling vcpkg v0.2.15
   Compiling futures-task v0.3.32
   Compiling thiserror v2.0.18
   Compiling icu_properties_data v2.1.2
   Compiling icu_normalizer_data v2.1.1
   Compiling typenum v1.19.0
   Compiling version_check v0.9.5
   Compiling log v0.4.29
   Compiling bytes v1.11.1
   Compiling zerocopy v0.8.38
   Compiling litemap v0.8.1
   Compiling dunce v1.0.5
   Compiling writeable v0.6.2
   Compiling itoa v1.0.17
   Compiling percent-encoding v2.3.2
   Compiling parking v2.2.1
   Compiling paste v1.0.15
   Compiling fastrand v2.3.0
   Compiling either v1.15.0
   Compiling utf8_iter v1.0.4
   Compiling regex-syntax v0.8.9
   Compiling openssl v0.10.75
   Compiling glob v0.3.3
   Compiling rayon-core v1.13.0
   Compiling atomic-waker v1.1.2
   Compiling rustix v1.1.3
   Compiling linux-raw-sys v0.11.0
   Compiling native-tls v0.2.14
   Compiling fnv v1.0.7
   Compiling rustc-hash v2.1.1
   Compiling simd-adler32 v0.3.8
   Compiling bytemuck v1.25.0
   Compiling fs_extra v1.3.0
   Compiling semver v1.0.27
   Compiling getrandom v0.3.4
   Compiling same-file v1.0.6
   Compiling anyhow v1.0.102
   Compiling crc32fast v1.5.0
   Compiling httparse v1.10.1
   Compiling thiserror v1.0.69
   Compiling arrayvec v0.7.6
   Compiling adler2 v2.0.1
   Compiling async-task v4.7.1
   Compiling zeroize v1.8.2
   Compiling try-lock v0.2.5
   Compiling endi v1.1.1
   Compiling built v0.8.0
   Compiling libloading v0.8.9
   Compiling aws-lc-rs v1.15.4
   Compiling av-scenechange v0.14.1
   Compiling futures-channel v0.3.32
   Compiling as-slice v0.2.1
   Compiling foreign-types-shared v0.1.1
   Compiling tower-service v0.3.3
   Compiling parking_lot_core v0.9.12
   Compiling y4m v0.8.0
   Compiling rawpointer v0.2.1
   Compiling pastey v0.1.1
   Compiling quick-error v2.0.1
   Compiling base64ct v1.8.3
   Compiling minimal-lexical v0.2.1
   Compiling base64 v0.22.1
   Compiling bindgen v0.72.1
   Compiling openssl-probe v0.1.6
   Compiling zune-core v0.5.1
   Compiling imgref v1.12.0
   Compiling cpufeatures v0.2.17
   Compiling num-traits v0.2.19
   Compiling async-io v2.6.0
   Compiling matrixmultiply v0.3.10
   Compiling rustls-pki-types v1.14.0
   Compiling piper v0.2.4
   Compiling futures-lite v2.6.1
   Compiling walkdir v2.5.0
   Compiling memoffset v0.9.1
   Compiling byteorder v1.5.0
   Compiling weezl v0.1.12
   Compiling crunchy v0.2.4
   Compiling noop_proc_macro v0.3.0
   Compiling new_debug_unreachable v1.0.6
   Compiling itertools v0.14.0
   Compiling avif-serialize v0.8.6
   Compiling zune-inflate v0.2.54
   Compiling fdeflate v0.3.7
   Compiling foreign-types v0.3.2
   Compiling aligned v0.4.3
   Compiling rgb v0.8.52
   Compiling color_quant v1.1.0
   Compiling aho-corasick v1.1.4
   Compiling miniz_oxide v0.8.9
   Compiling tracing-core v0.1.36
   Compiling nom v7.1.3
   Compiling form_urlencoded v1.2.2
   Compiling rustls v0.23.36
   Compiling bit_field v0.10.3
   Compiling tiny-keccak v2.0.2
   Compiling byteorder-lite v0.1.0
   Compiling rustversion v1.0.22
   Compiling utf-8 v0.7.6
   Compiling generic-array v0.14.7
   Compiling untrusted v0.9.0
   Compiling cfg_aliases v0.2.1
   Compiling lebe v0.5.3
   Compiling want v0.3.1
   Compiling safe_arch v0.7.4
   Compiling qoi v0.4.1
   Compiling ipnet v2.11.0
   Compiling scopeguard v1.2.0
   Compiling loop9 v0.1.5
   Compiling core2 v0.4.0
   Compiling nom v8.0.0
   Compiling itertools v0.13.0
   Compiling gif v0.14.1
   Compiling lzma-rust2 v0.15.7
   Compiling pem-rfc7468 v0.7.0
   Compiling indexmap v2.13.0
   Compiling clang-sys v1.8.1
   Compiling rustc_version v0.4.1
   Compiling bitstream-io v4.9.0
   Compiling zune-jpeg v0.5.12
   Compiling image-webp v0.2.4
   Compiling powerfmt v0.2.0
   Compiling rav1e v0.8.1
   Compiling webpki-root-certs v1.0.6
   Compiling hmac-sha256 v1.1.13
   Compiling libseccomp-sys v0.3.0
   Compiling iana-time-zone v0.1.65
   Compiling nix v0.30.1
   Compiling foldhash v0.1.5
   Compiling subtle v2.6.1
   Compiling type-map v0.5.1
   Compiling libseccomp v0.4.0
   Compiling ordered-stream v0.2.0
   Compiling num-conv v0.2.0
   Compiling lock_api v0.4.14
   Compiling toml_write v0.1.2
   Compiling http v1.4.0
   Compiling http v0.2.12
   Compiling portable-atomic v1.13.1
   Compiling hex v0.4.3
   Compiling lazy_static v1.5.0
   Compiling pin-utils v0.1.0
   Compiling time-core v0.1.8
   Compiling ttf-parser v0.25.1
   Compiling httpdate v1.0.3
   Compiling flate2 v1.1.9
   Compiling ahash v0.8.12
   Compiling yeslogic-fontconfig-sys v6.0.0
   Compiling der v0.7.10
   Compiling x11 v2.21.0
   Compiling env_filter v0.1.4
   Compiling wide v0.7.33
   Compiling sync_wrapper v1.0.2
   Compiling encoding_rs v0.8.35
   Compiling hashbrown v0.15.5
   Compiling fallible-streaming-iterator v0.1.9
   Compiling foreign-types-shared v0.3.1
   Compiling openssl-probe v0.2.1
   Compiling toml_parser v1.0.6+spec-1.1.0
   Compiling tower-layer v0.3.3
   Compiling fallible-iterator v0.3.0
   Compiling self_cell v1.2.2
   Compiling jiff v0.2.18
   Compiling ab_glyph_rasterizer v0.1.10
   Compiling ryu v1.0.22
   Compiling unicode-width v0.2.2
   Compiling mime v0.3.17
   Compiling option-ext v0.2.0
   Compiling cfg-expr v0.20.6
   Compiling png v0.18.1
   Compiling siphasher v1.0.2
   Compiling base64 v0.21.7
   Compiling temp-dir v0.1.16
   Compiling rustls-native-certs v0.8.3
   Compiling deranged v0.5.5
   Compiling syn v2.0.114
   Compiling itertools v0.12.1
   Compiling libloading v0.9.0
   Compiling bitreader v0.3.11
   Compiling debug-helper v0.3.13
   Compiling number_prefix v0.4.0
   Compiling concurrent-queue v2.5.0
   Compiling crossbeam-epoch v0.9.18
   Compiling regex-automata v0.4.14
   Compiling simd_helpers v0.1.0
   Compiling field-offset v0.3.6
   Compiling dlib v0.5.2
   Compiling sync_wrapper v0.1.2
   Compiling iri-string v0.7.10
   Compiling litrs v1.0.0
   Compiling ffmpeg-next v8.1.0
   Compiling jobserver v0.1.34
   Compiling socks v0.3.4
   Compiling num_cpus v1.17.0
   Compiling getrandom v0.2.17
   Compiling relm4-css v0.10.1
   Compiling boyer-moore-magiclen v0.2.22
   Compiling proc-macro-error-attr2 v2.0.0
   Compiling spin v0.9.8
   Compiling itertools v0.11.0
   Compiling static_assertions v1.1.0
   Compiling mutate_once v0.1.2
   Compiling event-listener v5.4.1
   Compiling async-executor v1.13.3
   Compiling h3o-bit v0.1.2
   Compiling float_eq v1.0.1
   Compiling futures-timer v3.0.3
   Compiling kamadak-exif v0.6.1
   Compiling tracing-log v0.2.0
   Compiling sharded-slab v0.1.7
   Compiling thread_local v1.1.9
   Compiling nu-ansi-term v0.50.3
   Compiling sys-locale v0.3.2
   Compiling toml v0.9.11+spec-1.1.0
   Compiling rustls-pemfile v1.0.4
   Compiling deadpool-runtime v0.1.4
   Compiling strsim v0.11.1
   Compiling fragile v2.0.1
   Compiling http-body v0.4.6
   Compiling mio v1.1.1
   Compiling socket2 v0.6.2
   Compiling errno v0.3.14
   Compiling ureq-proto v0.5.3
   Compiling cexpr v0.6.0
   Compiling socket2 v0.5.10
   Compiling hashlink v0.10.0
   Compiling memmap2 v0.9.9
   Compiling toml_edit v0.23.10+spec-1.0.0
   Compiling crossbeam-deque v0.8.6
   Compiling crypto-common v0.1.7
   Compiling block-buffer v0.10.4
   Compiling cc v1.2.55
   Compiling http-body v1.0.1
   Compiling rand_core v0.6.4
   Compiling dirs-sys v0.4.1
   Compiling console v0.15.11
   Compiling memmap v0.7.0
   Compiling humansize v2.1.3
   Compiling flume v0.12.0
   Compiling document-features v0.2.12
   Compiling directories v5.0.1
   Compiling parking_lot v0.12.5
   Compiling const-random-macro v0.1.16
   Compiling rand_core v0.9.5
   Compiling tokio v1.49.0
   Compiling http-body-util v0.1.3
   Compiling system-deps v7.0.7
   Compiling digest v0.10.7
   Compiling num-integer v0.1.46
   Compiling num-complex v0.4.6
   Compiling approx v0.5.1
   Compiling pxfm v0.1.27
   Compiling chrono v0.4.44
   Compiling rmp v0.8.15
   Compiling mp4parse v0.11.2
   Compiling proc-macro-crate v3.4.0
   Compiling event-listener-strategy v0.5.4
   Compiling num-bigint v0.4.6
   Compiling signal-hook-registry v1.4.8
   Compiling sha2 v0.10.9
   Compiling time v0.3.46
   Compiling owned_ttf_parser v0.25.1
   Compiling num-iter v0.1.45
   Compiling arc-swap v1.8.1
   Compiling async-channel v2.5.0
   Compiling async-lock v3.4.2
   Compiling async-broadcast v0.7.2
   Compiling simba v0.8.1
   Compiling simba v0.9.1
   Compiling ndarray v0.17.2
   Compiling ndarray v0.16.1
   Compiling rayon v1.11.0
   Compiling sm_motion_photo v0.1.6
   Compiling ab_glyph v0.2.32
   Compiling rust-embed-utils v8.11.0
   Compiling glib-sys v0.21.5
   Compiling gobject-sys v0.21.5
   Compiling gio-sys v0.21.5
   Compiling gdk-pixbuf-sys v0.21.5
   Compiling pango-sys v0.21.5
   Compiling cairo-sys-rs v0.21.5
   Compiling gdk4-sys v0.10.3
   Compiling graphene-sys v0.21.5
   Compiling gsk4-sys v0.10.3
   Compiling gtk4-sys v0.10.3
   Compiling blocking v1.6.2
   Compiling libadwaita-sys v0.8.1
   Compiling gdk4-wayland-sys v0.10.3
   Compiling gdk4-x11-sys v0.10.3
   Compiling libshumate-sys v0.7.0
   Compiling indicatif v0.17.11
   Compiling md-5 v0.10.6
   Compiling const-random v0.1.18
   Compiling cmake v0.1.57
   Compiling regex v1.12.3
   Compiling async-fs v2.2.0
   Compiling openssl-sys v0.9.111
   Compiling aws-lc-sys v0.37.0
   Compiling libsqlite3-sys v0.35.0
   Compiling lcms2-sys v4.0.6
   Compiling gettext-sys v0.26.0
   Compiling clang v2.0.0
   Compiling num-rational v0.4.2
   Compiling uuid v1.20.0
   Compiling opencv-binding-generator v0.100.0
   Compiling env_logger v0.11.8
   Compiling num v0.4.3
   Compiling matchers v0.2.0
   Compiling moxcms v0.8.1
   Compiling maybe-rayon v0.1.1
   Compiling locale_config v0.3.0
   Compiling polling v3.11.0
   Compiling memfd v0.6.5
   Compiling tempfile v3.25.0
   Compiling gettext-rs v0.7.7
   Compiling synstructure v0.13.2
   Compiling proc-macro-error2 v2.0.1
   Compiling async-signal v0.2.13
   Compiling async-global-executor v3.1.0
   Compiling async-net v2.0.0
   Compiling zerofrom-derive v0.1.6
   Compiling yoke-derive v0.8.1
   Compiling zerovec-derive v0.11.2
   Compiling displaydoc v0.2.5
   Compiling serde_derive v1.0.228
   Compiling futures-macro v0.3.32
   Compiling thiserror-impl v2.0.18
   Compiling zerocopy-derive v0.8.38
   Compiling tracing-attributes v0.1.31
   Compiling glib-macros v0.21.5
   Compiling enumflags2_derive v0.7.12
   Compiling openssl-macros v0.1.1
   Compiling equator-macro v0.4.2
   Compiling thiserror-impl v1.0.69
   Compiling arg_enum_proc_macro v0.3.4
   Compiling async-trait v0.1.89
   Compiling profiling-procmacros v1.0.17
   Compiling num-derive v0.4.2
   Compiling fax_derive v0.2.0
   Compiling gtk4-macros v0.10.3
   Compiling serde_repr v0.1.20
   Compiling rust-embed-impl v8.11.0
   Compiling foreign-types-macros v0.2.3
   Compiling strum_macros v0.27.2
   Compiling relm4-macros v0.10.1
   Compiling async-process v2.5.0
   Compiling nalgebra v0.33.2
   Compiling tokio-util v0.7.18
   Compiling deadpool v0.12.3
   Compiling fax v0.2.6
   Compiling profiling v1.0.17
   Compiling foreign-types v0.5.0
   Compiling rust-embed v8.11.0
   Compiling lcms2 v6.1.1
   Compiling futures-util v0.3.32
   Compiling nalgebra v0.32.6
   Compiling equator v0.4.2
   Compiling zerofrom v0.1.6
   Compiling aligned-vec v0.6.4
   Compiling fluent-syntax v0.12.0
   Compiling yoke v0.8.1
   Compiling opencv v0.98.1
   Compiling zerovec v0.11.5
   Compiling zerotrie v0.2.3
   Compiling v_frame v0.3.9
   Compiling tracing v0.1.44
   Compiling av1-grain v0.2.5
   Compiling h2 v0.4.13
   Compiling tracing-subscriber v0.3.22
   Compiling strum v0.27.2
   Compiling tinystr v0.8.2
   Compiling potential_utf v0.1.4
   Compiling icu_collections v2.1.1
   Compiling icu_locale_core v2.1.1
   Compiling unic-langid-impl v0.9.6
   Compiling unic-langid v0.9.6
   Compiling intl_pluralrules v7.0.2
   Compiling fluent-langneg v0.13.1
   Compiling intl-memoizer v0.5.3
   Compiling ureq v3.1.4
   Compiling fluent-bundle v0.16.0
   Compiling zvariant_utils v3.3.0
   Compiling enumflags2 v0.7.12
   Compiling toml v0.5.11
   Compiling basic-toml v0.1.10
   Compiling tokio-native-tls v0.3.1
   Compiling ffmpeg-sys-next v8.1.0
   Compiling toml_datetime v0.6.11
   Compiling serde_spanned v0.6.9
   Compiling rmp-serde v1.3.1
   Compiling serde_urlencoded v0.7.1
   Compiling futures-executor v0.3.32
   Compiling h2 v0.3.27
   Compiling tower v0.5.3
   Compiling toml_edit v0.22.27
   Compiling icu_provider v2.1.1
   Compiling zvariant_derive v5.9.2
   Compiling glib v0.21.5
   Compiling futures v0.3.32
   Compiling fluent v0.17.0
   Compiling icu_normalizer v2.1.1
   Compiling icu_properties v2.1.2
   Compiling i18n-config v0.4.8
   Compiling tower-http v0.6.8
   Compiling find-crate v0.6.3
   Compiling i18n-embed-impl v0.8.4
   Compiling ort-sys v2.0.0-rc.11
   Compiling hyper v1.8.1
   Compiling idna_adapter v1.2.1
   Compiling idna v1.1.0
   Compiling zvariant v5.9.2
   Compiling i18n-embed v0.16.0
   Compiling url v2.5.8
   Compiling half v2.7.1
   Compiling ppv-lite86 v0.2.21
   Compiling ort v2.0.0-rc.11
   Compiling toml v0.8.23
   Compiling h3o v0.9.4
   Compiling exr v1.74.0
   Compiling tiff v0.11.3
   Compiling i18n-embed-fl v0.10.0
   Compiling rand_chacha v0.3.1
   Compiling rand_chacha v0.9.0
   Compiling refinery-core v0.9.0
   Compiling rand v0.9.2
   Compiling rand v0.8.5
   Compiling hyper-util v0.1.20
   Compiling hyper v0.14.32
   Compiling refinery-macros v0.9.0
   Compiling rand_distr v0.4.3
   Compiling zbus_names v4.3.1
   Compiling ravif v0.13.0
   Compiling zbus_macros v5.13.2
   Compiling gufo-common v1.0.1
   Compiling hyper-tls v0.5.0
   Compiling glycin-common v1.0.3
   Compiling gufo-exif v0.3.1
   Compiling reqwest v0.11.27
   Compiling image v0.25.10
   Compiling zbus v5.13.2
error[E0425]: cannot find value `AV_CODEC_ID_V410` in this scope
    --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/id.rs:1602:25
     |
1602 |             Id::V410 => AV_CODEC_ID_V410,
     |                         ^^^^^^^^^^^^^^^^
     |
    ::: /build/source/build/src/release/build/ffmpeg-sys-next-467ab54a9d1f48f3/out/bindings.rs:3:215494
     |
   3 | ... AV_CODEC_ID_TMV = 126 , AV_CODEC_ID_V210 = 127 , AV_CODEC_ID_DPX = 128 , AV_CODEC_ID_MAD = 129 , AV_CODEC_ID_FRWU = 130 , AV_C...
     |                             ---------------- similarly named unit variant `AV_CODEC_ID_V210` defined here
     |
help: a unit variant with a similar name exists
     |
1602 -             Id::V410 => AV_CODEC_ID_V410,
1602 +             Id::V410 => AV_CODEC_ID_V210,
     |

error[E0425]: cannot find value `AV_CODEC_ID_V308` in this scope
    --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/id.rs:1647:25
     |
1647 |             Id::V308 => AV_CODEC_ID_V308,
     |                         ^^^^^^^^^^^^^^^^
     |
    ::: /build/source/build/src/release/build/ffmpeg-sys-next-467ab54a9d1f48f3/out/bindings.rs:3:218521
     |
   3 | ...CODEC_ID_CDTOONS = 242 , AV_CODEC_ID_MV30 = 243 , AV_CODEC_ID_NOTCHLC = 244 , AV_CODEC_ID_PFM = 245 , AV_CODEC_ID_MOBICLIP = 24...
     |                             ---------------- similarly named unit variant `AV_CODEC_ID_MV30` defined here
     |
help: a unit variant with a similar name exists
     |
1647 -             Id::V308 => AV_CODEC_ID_V308,
1647 +             Id::V308 => AV_CODEC_ID_MV30,
     |

error[E0425]: cannot find value `AV_CODEC_ID_V408` in this scope
    --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/id.rs:1648:25
     |
1648 |             Id::V408 => AV_CODEC_ID_V408,
     |                         ^^^^^^^^^^^^^^^^
     |
    ::: /build/source/build/src/release/build/ffmpeg-sys-next-467ab54a9d1f48f3/out/bindings.rs:3:214022
     |
   3 | ... AV_CODEC_ID_RV30 = 68 , AV_CODEC_ID_RV40 = 69 , AV_CODEC_ID_VC1 = 70 , AV_CODEC_ID_WMV3 = 71 , AV_CODEC_ID_LOCO = 72 , AV_CODE...
     |                             ---------------- similarly named unit variant `AV_CODEC_ID_RV40` defined here
     |
help: a unit variant with a similar name exists
     |
1648 -             Id::V408 => AV_CODEC_ID_V408,
1648 +             Id::V408 => AV_CODEC_ID_RV40,
     |

error[E0609]: no field `supported_framerates` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/video.rs:21:39
   |
21 |             if (*self.codec.as_ptr()).supported_framerates.is_null() {
   |                                       ^^^^^^^^^^^^^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0609]: no field `supported_framerates` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/video.rs:24:59
   |
24 |                 Some(RateIter::new((*self.codec.as_ptr()).supported_framerates))
   |                                                           ^^^^^^^^^^^^^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0609]: no field `pix_fmts` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/video.rs:31:39
   |
31 |             if (*self.codec.as_ptr()).pix_fmts.is_null() {
   |                                       ^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0609]: no field `pix_fmts` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/video.rs:34:61
   |
34 |                 Some(FormatIter::new((*self.codec.as_ptr()).pix_fmts))
   |                                                             ^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0609]: no field `supported_samplerates` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/audio.rs:21:33
   |
21 |             if (*self.as_ptr()).supported_samplerates.is_null() {
   |                                 ^^^^^^^^^^^^^^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0609]: no field `supported_samplerates` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/audio.rs:24:59
   |
24 |                 Some(RateIter::new((*self.codec.as_ptr()).supported_samplerates))
   |                                                           ^^^^^^^^^^^^^^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0609]: no field `sample_fmts` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/audio.rs:31:39
   |
31 |             if (*self.codec.as_ptr()).sample_fmts.is_null() {
   |                                       ^^^^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0609]: no field `sample_fmts` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/audio.rs:34:61
   |
34 |                 Some(FormatIter::new((*self.codec.as_ptr()).sample_fmts))
   |                                                             ^^^^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0609]: no field `ch_layouts` on type `sys::AVCodec`
  --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/audio.rs:45:46
   |
45 |             let ptr = (*self.codec.as_ptr()).ch_layouts;
   |                                              ^^^^^^^^^^ unknown field
   |
   = note: available fields are: `name`, `long_name`, `type_`, `id`, `capabilities` ... and 4 others

error[E0004]: non-exhaustive patterns: `sys::AVFrameSideDataType::AV_FRAME_DATA_DYNAMIC_HDR_SMPTE_2094_APP5`, `sys::AVFrameSideDataType::AV_FRAME_DATA_IAMF_MIX_GAIN_PARAM`, `sys::AVFrameSideDataType::AV_FRAME_DATA_IAMF_DEMIXING_INFO_PARAM` and 2 more not covered
   --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/util/frame/side_data.rs:92:15
    |
 92 |         match value {
    |               ^^^^^ patterns `sys::AVFrameSideDataType::AV_FRAME_DATA_DYNAMIC_HDR_SMPTE_2094_APP5`, `sys::AVFrameSideDataType::AV_FRAME_DATA_IAMF_MIX_GAIN_PARAM`, `sys::AVFrameSideDataType::AV_FRAME_DATA_IAMF_DEMIXING_INFO_PARAM` and 2 more not covered
    |
note: `sys::AVFrameSideDataType` defined here
   --> /build/source/build/src/release/build/ffmpeg-sys-next-467ab54a9d1f48f3/out/bindings.rs:3:188309
    |
  3 | ...)] pub enum AVFrameSideDataType { AV_FRAME_DATA_PANSCAN = 0 , AV_FRAME_DATA_A53_CC = 1 , AV_FRAME_DATA_STEREO3D = 2 , AV_FRAME_DATA_MATRIXENCODING = 3 , AV_FRAME_DATA_DOWNMIX_INFO = 4 , AV_FRAME_DATA_REPLAYGAIN = 5 , AV_FRAME_DATA_DISPLAYMATRIX = 6 , AV_FRAME_DATA_AFD = 7 , AV_FRAME_DATA_MOTION_VECTORS = 8 , AV_FRAME_DATA_SKIP_SAMPLES = 9 , AV_FRAME_DATA_AUDIO_SERVICE_TYPE = 10 , AV_FRAME_DATA_MASTERING_DISPLAY_METADATA = 11 , AV_FRAME_DATA_GOP_TIMECODE = 12 , AV_FRAME_DATA_SPHERICAL = 13 , AV_FRAME_DATA_CONTENT_LIGHT_LEVEL = 14 , AV_FRAME_DATA_ICC_PROFILE = 15 , AV_FRAME_DATA_S12M_TIMECODE = 16 , AV_FRAME_DATA_DYNAMIC_HDR_PLUS = 17 , AV_FRAME_DATA_REGIONS_OF_INTEREST = 18 , AV_FRAME_DATA_VIDEO_ENC_PARAMS = 19 , AV_FRAME_DATA_SEI_UNREGISTERED = 20 , AV_FRAME_DATA_FILM_GRAIN_PARAMS = 21 , AV_FRAME_DATA_DETECTION_BBOXES = 22 , AV_FRAME_DATA_DOVI_RPU_BUFFER = 23 , AV_FRAME_DATA_DOVI_METADATA = 24 , AV_FRAME_DATA_DYNAMIC_HDR_VIVID = 25 , AV_FRAME_DATA_AMBIENT_VIEWING_ENVIRONMENT = 26 , AV_FRAME_DATA_VIDEO_HINT = 27 , AV_FRAME_DATA_LCEVC = 28 , AV_FRAME_DATA_VIEW_ID = 29 , AV_FRAME_DATA_3D_REFERENCE_DISPLAYS = 30 , AV_FRAME_DATA_EXIF = 31 , AV_FRAME_DATA_DYNAMIC_HDR_SMPTE_2094_APP5 = 32 , AV_FRAME_DATA_IAMF_MIX_GAIN_PARAM = 33 , AV_FRAME_DATA_IAMF_DEMIXING_INFO_PARAM = 34 , AV_FRAME_DATA_IAMF_RECON_GAIN_INFO_PARAM = 35 , AV_FRAME_DATA_RAW_COLOR_PARAMS = ...
    |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   -----------------------------------------        ---------------------------------        --------------------------------------        ----------------------------------------        ------------------------------ not covered
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |                                                |                                        |                                             |
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |                                                |                                        |                                             not covered
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |                                                |                                        not covered
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |                                                not covered
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      not covered
    = note: the matched value is of type `sys::AVFrameSideDataType`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern as shown, or multiple match arms
    |
156 ~             AV_FRAME_DATA_EXIF => Type::EXIF,
157 ~             _ => todo!(),
    |

error[E0004]: non-exhaustive patterns: `sys::AVPacketSideDataType::AV_PKT_DATA_DYNAMIC_HDR_SMPTE_2094_APP5` and `sys::AVPacketSideDataType::AV_PKT_DATA_HEVC_CONF` not covered
   --> /build/fotema-2.4.2-vendor/source-registry-0/ffmpeg-next-8.1.0/src/codec/packet/side_data.rs:83:15
    |
 83 |         match value {
    |               ^^^^^ patterns `sys::AVPacketSideDataType::AV_PKT_DATA_DYNAMIC_HDR_SMPTE_2094_APP5` and `sys::AVPacketSideDataType::AV_PKT_DATA_HEVC_CONF` not covered
    |
note: `sys::AVPacketSideDataType` defined here
   --> /build/source/build/src/release/build/ffmpeg-sys-next-467ab54a9d1f48f3/out/bindings.rs:3:246170
    |
  3 | ...)] pub enum AVPacketSideDataType { # [doc = " An AV_PKT_DATA_PALETTE side data packet contains exactly AVPALETTE_SIZE\n bytes worth of palette. This side data signals that a new palette is\n present."] AV_PKT_DATA_PALETTE = 0 , # [doc = " The AV_PKT_DATA_NEW_EXTRADATA is used to notify the codec or the format\n that the extradata buffer was changed and the receiving side should\n act upon it appropriately. The new extradata is embedded in the side\n data buffer and should be immediately used for processing the current\n frame or packet."] AV_PKT_DATA_NEW_EXTRADATA = 1 , # [doc = " An AV_PKT_DATA_PARAM_CHANGE side data packet is laid out as follows:\n @code\n u32le param_flags\n if (param_flags & AV_SIDE_DATA_PARAM_CHANGE_SAMPLE_RATE)\n     s32le sample_rate\n if (param_flags & AV_SIDE_DATA_PARAM_CHANGE_DIMENSIONS)\n     s32le width\n     s32le height\n @endcode"] AV_PKT_DATA_PARAM_CHANGE = 2 , # [doc = " An AV_PKT_DATA_H263_MB_INFO side data packet contains a number of\n structures with info about macroblocks relevant to splitting the\n packet into smaller packets on macroblock edges (e.g. as for RFC 2190).\n That is, it does not necessarily contain info about all macroblocks,\n as long as the distance between macroblocks in the info is smaller\n than the target payload size.\n Each MB info structure is 12 bytes, and is laid out as follows:\n @code\n u32le bit offset from the start of the packet\n u8    current quantizer at the start of the macroblock\n u8    GOB number\n u16le macroblock address within the GOB\n u8    horizontal MV predictor\n u8    vertical MV predictor\n u8    horizontal MV predictor for block number 3\n u8    vertical MV predictor for block number 3\n @endcode"] AV_PKT_DATA_H263_MB_INFO = 3 , # [doc = " This side data should be associated with an audio stream and contains\n ReplayGain information in form of the AVReplayGain struct."] AV_PKT_DATA_REPLAYGAIN = 4 , # [doc = " This side data contains a 3x3 transformation matrix describing an affine\n transformation that needs to be applied to the decoded video frames for\n correct presentation.\n\n See libavutil/display.h for a detailed description of the data."] AV_PKT_DATA_DISPLAYMATRIX = 5 , # [doc = " This side data should be associated with a video stream and contains\n Stereoscopic 3D information in form of the AVStereo3D struct."] AV_PKT_DATA_STEREO3D = 6 , # [doc = " This side data should be associated with an audio stream and corresponds\n to enum AVAudioServiceType."] AV_PKT_DATA_AUDIO_SERVICE_TYPE = 7 , # [doc = " This side data contains quality related information from the encoder.\n @code\n u32le quality factor of the compressed frame. Allowed range is between 1 (good) and FF_LAMBDA_MAX (bad).\n u8    picture type\n u8    error count\n u16   reserved\n u64le[error count] sum of squared differences between encoder in and output\n @endcode"] AV_PKT_DATA_QUALITY_STATS = 8 , # [doc = " This side data contains an integer value representing the stream index\n of a \"fallback\" track.  A fallback track indicates an alternate\n track to use when the current track can not be decoded for some reason.\n e.g. no decoder available for codec."] AV_PKT_DATA_FALLBACK_TRACK = 9 , # [doc = " This side data corresponds to the AVCPBProperties struct."] AV_PKT_DATA_CPB_PROPERTIES = 10 , # [doc = " Recommends skipping the specified number of samples\n @code\n u32le number of samples to skip from start of this packet\n u32le number of samples to skip from end of this packet\n u8    reason for start skip\n u8    reason for end   skip (0=padding silence, 1=convergence)\n @endcode"] AV_PKT_DATA_SKIP_SAMPLES = 11 , # [doc = " An AV_PKT_DATA_JP_DUALMONO side data packet indicates that\n the packet may contain \"dual mono\" audio specific to Japanese DTV\n and if it is true, recommends only the selected channel to be used.\n @code\n u8    selected channels (0=main/left, 1=sub/right, 2=both)\n @endcode"] AV_PKT_DATA_JP_DUALMONO = 12 , # [doc = " A list of zero terminated key/value strings. There is no end marker for\n the list, so it is required to rely on the side data size to stop."] AV_PKT_DATA_STRINGS_METADATA = 13 , # [doc = " Subtitle event position\n @code\n u32le x1\n u32le y1\n u32le x2\n u32le y2\n @endcode"] AV_PKT_DATA_SUBTITLE_POSITION = 14 , # [doc = " Data found in BlockAdditional element of matroska container. There is\n no end marker for the data, so it is required to rely on the side data\n size to recognize the end. 8 byte id (as found in BlockAddId) followed\n by data."] AV_PKT_DATA_MATROSKA_BLOCKADDITIONAL = 15 , # [doc = " The optional first identifier line of a WebVTT cue."] AV_PKT_DATA_WEBVTT_IDENTIFIER = 16 , # [doc = " The optional settings (rendering instructions) that immediately\n follow the timestamp specifier of a WebVTT cue."] AV_PKT_DATA_WEBVTT_SETTINGS = 17 , # [doc = " A list of zero terminated key/value strings. There is no end marker for\n the list, so it is required to rely on the side data size to stop. This\n side data includes updated metadata which appeared in the stream."] AV_PKT_DATA_METADATA_UPDATE = 18 , # [doc = " MPEGTS stream ID as uint8_t, this is required to pass the stream ID\n information from the demuxer to the corresponding muxer."] AV_PKT_DATA_MPEGTS_STREAM_ID = 19 , # [doc = " Mastering display metadata (based on SMPTE-2086:2014). This metadata\n should be associated with a video stream and contains data in the form\n of the AVMasteringDisplayMetadata struct."] AV_PKT_DATA_MASTERING_DISPLAY_METADATA = 20 , # [doc = " This side data should be associated with a video stream and corresponds\n to the AVSphericalMapping structure."] AV_PKT_DATA_SPHERICAL = 21 , # [doc = " Content light level (based on CTA-861.3). This metadata should be\n associated with a video stream and contains data in the form of the\n AVContentLightMetadata struct."] AV_PKT_DATA_CONTENT_LIGHT_LEVEL = 22 , # [doc = " ATSC A53 Part 4 Closed Captions. This metadata should be associated with\n a video stream. A53 CC bitstream is stored as uint8_t in AVPacketSideData.data.\n The number of bytes of CC data is AVPacketSideData.size."] AV_PKT_DATA_A53_CC = 23 , # [doc = " This side data is encryption initialization data.\n The format is not part of ABI, use av_encryption_init_info_* methods to\n access."] AV_PKT_DATA_ENCRYPTION_INIT_INFO = 24 , # [doc = " This side data contains encryption info for how to decrypt the packet.\n The format is not part of ABI, use av_encryption_info_* methods to access."] AV_PKT_DATA_ENCRYPTION_INFO = 25 , # [doc = " Active Format Description data consisting of a single byte as specified\n in ETSI TS 101 154 using AVActiveFormatDescription enum."] AV_PKT_DATA_AFD = 26 , # [doc = " Producer Reference Time data corresponding to the AVProducerReferenceTime struct,\n usually exported by some encoders (on demand through the prft flag set in the\n AVCodecContext export_side_data field)."] AV_PKT_DATA_PRFT = 27 , # [doc = " ICC profile data consisting of an opaque octet buffer following the\n format described by ISO 15076-1."] AV_PKT_DATA_ICC_PROFILE = 28 , # [doc = " DOVI configuration\n ref:\n dolby-vision-bitstreams-within-the-iso-base-media-file-format-v2.1.2, section 2.2\n dolby-vision-bitstreams-in-mpeg-2-transport-stream-multiplex-v1.2, section 3.3\n Tags are stored in struct AVDOVIDecoderConfigurationRecord."] AV_PKT_DATA_DOVI_CONF = 29 , # [doc = " Timecode which conforms to SMPTE ST 12-1:2014. The data is an array of 4 uint32_t\n where the first uint32_t describes how many (1-3) of the other timecodes are used.\n The timecode format is described in the documentation of av_timecode_get_smpte_from_framenum()\n function in libavutil/timecode.h."] AV_PKT_DATA_S12M_TIMECODE = 30 , # [doc = " HDR10+ dynamic metadata associated with a video frame. The metadata is in\n the form of the AVDynamicHDRPlus struct and contains\n information for color volume transform - application 4 of\n SMPTE 2094-40:2016 standard."] AV_PKT_DATA_DYNAMIC_HDR10_PLUS = 31 , # [doc = " IAMF Mix Gain Parameter Data associated with the audio frame. This metadata\n is in the form of the AVIAMFParamDefinition struct and contains information\n defined in sections 3.6.1 and 3.8.1 of the Immersive Audio Model and\n Formats standard."] AV_PKT_DATA_IAMF_MIX_GAIN_PARAM = 32 , # [doc = " IAMF Demixing Info Parameter Data associated with the audio frame. This\n metadata is in the form of the AVIAMFParamDefinition struct and contains\n information defined in sections 3.6.1 and 3.8.2 of the Immersive Audio Model\n and Formats standard."] AV_PKT_DATA_IAMF_DEMIXING_INFO_PARAM = 33 , # [doc = " IAMF Recon Gain Info Parameter Data associated with the audio frame. This\n metadata is in the form of the AVIAMFParamDefinition struct and contains\n information defined in sections 3.6.1 and 3.8.3 of the Immersive Audio Model\n and Formats standard."] AV_PKT_DATA_IAMF_RECON_GAIN_INFO_PARAM = 34 , # [doc = " Ambient viewing environment metadata, as defined by H.274. This metadata\n should be associated with a video stream and contains data in the form\n of the AVAmbientViewingEnvironment struct."] AV_PKT_DATA_AMBIENT_VIEWING_ENVIRONMENT = 35 , # [doc = " The number of pixels to discard from the top/bottom/left/right border of the\n decoded frame to obtain the sub-rectangle intended for presentation.\n\n @code\n u32le crop_top\n u32le crop_bottom\n u32le crop_left\n u32le crop_right\n @endcode"] AV_PKT_DATA_FRAME_CROPPING = 36 , # [doc = " Raw LCEVC payload data, as a uint8_t array, with NAL emulation\n bytes intact."] AV_PKT_DATA_LCEVC = 37 , # [doc = " This side data contains information about the reference display width(s)\n and reference viewing distance(s) as well as information about the\n corresponding reference stereo pair(s), i.e., the pair(s) of views to be\n displayed for the viewer's left and right eyes on the reference display\n at the reference viewing distance.\n The payload is the AV3DReferenceDisplaysInfo struct defined in\n libavutil/tdrdi.h."] AV_PKT_DATA_3D_REFERENCE_DISPLAYS = 38 , # [doc = " Contains the last received RTCP SR (Sender Report) information\n in the form of the AVRTCPSenderReport struct."] AV_PKT_DATA_RTCP_SR = 39 , # [doc = " Extensible image file format metadata. The payload is a buffer containing\n EXIF metadata, starting with either 49 49 2a 00, or 4d 4d 00 2a."] AV_PKT_DATA_EXIF = 40 , # [doc = " HDR dynamic metadata associated with a video frame. The payload is an\n AVDynamicHDRSmpte2094App5 type and contains information for color volume\n transform as specified in the SMPTE 2094-50 standard."] AV_PKT_DATA_DYNAMIC_HDR_SMPTE_2094_APP5 = 41 , # [doc = " Dolby Vision enhancement-layer HEVC decoder configuration.\n Parsed from the @c hvcE box in ISOM-based containers or the\n corresponding BlockAdditionMapping in Matroska. The data is a raw\n HEVCDecoderConfigurationRecord as defined in ISO 14496-15."] AV_PKT_DATA_HEVC_CONF = ...
    |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 --------------------------------------- not covered                                                                                                                                                                                                                                                                   --------------------- not covered
    = note: the matched value is of type `sys::AVPacketSideDataType`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern, a match arm with multiple or-patterns as shown, or multiple match arms
    |
152 ~             AV_PKT_DATA_EXIF => Type::EXIF,
153 ~             sys::AVPacketSideDataType::AV_PKT_DATA_DYNAMIC_HDR_SMPTE_2094_APP5 | sys::AVPacketSideDataType::AV_PKT_DATA_HEVC_CONF => todo!(),
    |

Some errors have detailed explanations: E0004, E0425, E0609.
For more information about an error, try `rustc --explain E0004`.
error: could not compile `ffmpeg-next` (lib) due to 14 previous errors
warning: build failed, waiting for other jobs to finish...
[3/4] Merging translations for data/app.fotema.Fotema.metainfo.xml
FAILED: [code=101] src/fotema 
/nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/w20n3pmhhd1av9llykxa3gd21c9jsm8l-cargo-1.98.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/fotema src/fotema
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

@pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563039
