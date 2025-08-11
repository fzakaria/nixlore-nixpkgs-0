From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] impression: 3.4.0 -> 3.5.0
Date: Mon, 11 Aug 2025 22:54:54 +0000
Message-ID: <432910.c3177125594@nixpkgs.nixlore.dev>
In-Reply-To: <432910@nixpkgs.nixlore.dev>
References: <432910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432910#issuecomment-3177125594
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs unstable features. Not sure if it can be backported

Failure log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/bnw70k0qpxgs145dd4465mpx6lrdb5g7-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/impression-3.5.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0 --libdir=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/lib --libexecdir=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/libexec --bindir=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/bin --sbindir=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/sbin --includedir=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/include --mandir=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/share/man --infodir=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/share/info --localedir=/nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
[1mThe Meson build system[0m
Version: 1.7.2
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mimpression[0m
Project version: [1m3.5.0[0m
Rust compiler for the host machine: [1mrustc -C linker=gcc[0m (rustc 1.86.0)
Rust linker for the host machine: [1mrustc -C linker=gcc[0m ld.bfd 2.44
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/284df5f5mq01h1wmsz9grrqzraa3r9vi-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mgtk4[0m found: [1;32mYES[0m [36m4.18.6[0m
Run-time dependency [1mlibadwaita-1[0m found: [1;32mYES[0m [36m1.7.5[0m
Program [1mglib-compile-resources[0m found: [1;32mYES[0m (/nix/store/6bxya7in7mxb1r50jhp1i0vk66w1ypdj-glib-2.84.3-dev/bin/glib-compile-resources)
Program [1mglib-compile-schemas[0m found: [1;32mYES[0m (/nix/store/6bxya7in7mxb1r50jhp1i0vk66w1ypdj-glib-2.84.3-dev/bin/glib-compile-schemas)
Program [1mdesktop-file-validate[0m found: [1;32mYES[0m (/nix/store/3njkjkvw1ah4i6x4qzwsczkjiw33rirx-desktop-file-utils-0.28/bin/desktop-file-validate)
Program [1mappstreamcli[0m found: [1;31mNO[0m
Program [1mcargo[0m found: [1;32mYES[0m (/nix/store/hjyjij6hgk4xn9k6i66c79a3h9cpcs0j-cargo-1.86.0/bin/cargo)
Program [1mblueprint-compiler[0m found: [1;32mYES[0m (/nix/store/95sinajvl1max7p9qasc0141y5vnrw9a-blueprint-compiler-0.16.0/bin/blueprint-compiler)
Build-time dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.84.3[0m
Program [1m/nix/store/6bxya7in7mxb1r50jhp1i0vk66w1ypdj-glib-2.84.3-dev/bin/glib-compile-resources[0m found: [1;32mYES[0m (/nix/store/6bxya7in7mxb1r50jhp1i0vk66w1ypdj-glib-2.84.3-dev/bin/glib-compile-resources)
Configuring [1mio.gitlab.adhami3310.Impression.desktop.in[0m using configuration
Program [1mmsgfmt[0m found: [1;32mYES[0m (/nix/store/ava9h9a35fg419f4r1h3ib2hwqx6lr8k-gettext-0.22.5/bin/msgfmt)
Configuring [1mio.gitlab.adhami3310.Impression.metainfo.xml.in[0m using configuration
Configuring [1mio.gitlab.adhami3310.Impression.gschema.xml[0m using configuration
Configuring [1mio.gitlab.adhami3310.Impression.service[0m using configuration
Program [1mmsginit[0m found: [1;32mYES[0m (/nix/store/ava9h9a35fg419f4r1h3ib2hwqx6lr8k-gettext-0.22.5/bin/msginit)
Program [1mmsgmerge[0m found: [1;32mYES[0m (/nix/store/ava9h9a35fg419f4r1h3ib2hwqx6lr8k-gettext-0.22.5/bin/msgmerge)
Program [1mxgettext[0m found: [1;32mYES[0m (/nix/store/ava9h9a35fg419f4r1h3ib2hwqx6lr8k-gettext-0.22.5/bin/xgettext)
Configuring [1mconfig.rs[0m using configuration
[1mMessage:[0m Building in release mode
Dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.84.3[0m [1;34m(cached)[0m
Program [1m/nix/store/6bxya7in7mxb1r50jhp1i0vk66w1ypdj-glib-2.84.3-dev/bin/glib-compile-schemas[0m found: [1;32mYES[0m (/nix/store/6bxya7in7mxb1r50jhp1i0vk66w1ypdj-glib-2.84.3-dev/bin/glib-compile-schemas)
Program [1mgtk4-update-icon-cache[0m found: [1;32mYES[0m (/nix/store/z10jwfk21zdi9wlnfp22bdyjca6ndsw0-gtk4-4.18.6/bin/gtk4-update-icon-cache)
Program [1mupdate-desktop-database[0m found: [1;32mYES[0m (/nix/store/3njkjkvw1ah4i6x4qzwsczkjiw33rirx-desktop-file-utils-0.28/bin/update-desktop-database)
Build targets in project: [1m25[0m

impression [36m3.5.0[0m

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/bin
    buildtype    : plain
    includedir   : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/include
    infodir      : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/share/info
    libdir       : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/lib
    libexecdir   : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/libexec
    localedir    : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/share/locale
    mandir       : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/share/man
    prefix       : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0
    sbindir      : /nix/store/hlzqgdffra20q160ym54hfrzbgrflsn1-impression-3.5.0/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/zyadqmyg0gk720pljxcvgq2ckkp17c9a-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/22] Building translation po/ar/LC_MESSAGES/impression-ar.mo
[2/22] Building translation po/cs/LC_MESSAGES/impression-cs.mo
[3/22] Building translation po/de/LC_MESSAGES/impression-de.mo
[4/22] Building translation po/fi/LC_MESSAGES/impression-fi.mo
[5/22] Building translation po/es/LC_MESSAGES/impression-es.mo
[6/22] Building translation po/fr/LC_MESSAGES/impression-fr.mo
[7/22] Building translation po/hr/LC_MESSAGES/impression-hr.mo
[8/22] Building translation po/it/LC_MESSAGES/impression-it.mo
[9/22] Building translation po/kab/LC_MESSAGES/impression-kab.mo
[10/22] Building translation po/nb/LC_MESSAGES/impression-nb.mo
[11/22] Building translation po/oc/LC_MESSAGES/impression-oc.mo
[12/22] Building translation po/pl/LC_MESSAGES/impression-pl.mo
[13/22] Building translation po/zh_CN/LC_MESSAGES/impression-zh_CN.mo
[14/22] Building translation po/tr/LC_MESSAGES/impression-tr.mo
[15/22] Building translation po/pt_BR/LC_MESSAGES/impression-pt_BR.mo
[16/22] Building translation po/ru/LC_MESSAGES/impression-ru.mo
[17/22] Building translation po/sk/LC_MESSAGES/impression-sk.mo
[18/22] Merging translations for data/io.gitlab.adhami3310.Impression.desktop
[19/22] Merging translations for data/io.gitlab.adhami3310.Impression.metainfo.xml
[20/22] Generating data/resources/blueprints with a custom command
warning: Gtk.ShortcutsWindow is deprecated
at ../data/resources/blueprints/help-overlay.blp line 3 column 1:
   3 |ShortcutsWindow help_overlay {
     |^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsSection is deprecated
at ../data/resources/blueprints/help-overlay.blp line 6 column 3:
   6 |  ShortcutsSection {
     |  ^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsGroup is deprecated
at ../data/resources/blueprints/help-overlay.blp line 10 column 5:
  10 |    ShortcutsGroup {
     |    ^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsShortcut is deprecated
at ../data/resources/blueprints/help-overlay.blp line 13 column 7:
  13 |      ShortcutsShortcut {
     |      ^^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsShortcut is deprecated
at ../data/resources/blueprints/help-overlay.blp line 18 column 7:
  18 |      ShortcutsShortcut {
     |      ^^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

warning: Gtk.ShortcutsShortcut is deprecated
at ../data/resources/blueprints/help-overlay.blp line 23 column 7:
  23 |      ShortcutsShortcut {
     |      ^^^^^^^^^^^^^^^^^
hint: This widget will be removed in GTK 5

[21/22] Generating data/resources/resources_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[21/22] Generating src/cargo-build with a custom command
   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.18
   Compiling serde v1.0.219
   Compiling equivalent v1.0.2
   Compiling winnow v0.7.12
   Compiling hashbrown v0.15.4
   Compiling pkg-config v0.3.32
   Compiling libc v0.2.174
   Compiling target-lexicon v0.13.2
   Compiling smallvec v1.15.1
   Compiling heck v0.5.0
   Compiling version-compare v0.2.0
   Compiling pin-project-lite v0.2.16
   Compiling futures-core v0.3.31
   Compiling memchr v2.7.5
   Compiling futures-io v0.3.31
   Compiling slab v0.4.10
   Compiling bitflags v2.9.1
   Compiling futures-sink v0.3.31
   Compiling futures-channel v0.3.31
   Compiling pin-utils v0.1.0
   Compiling crossbeam-utils v0.8.21
   Compiling futures-task v0.3.31
   Compiling stable_deref_trait v1.2.0
   Compiling cfg-if v1.0.1
   Compiling bytes v1.10.1
   Compiling shlex v1.3.0
   Compiling autocfg v1.5.0
   Compiling parking v2.2.1
   Compiling indexmap v2.10.0
   Compiling litemap v0.8.0
   Compiling cc v1.2.30
   Compiling once_cell v1.21.3
   Compiling quote v1.0.40
   Compiling cfg-expr v0.20.1
   Compiling writeable v0.6.1
   Compiling icu_properties_data v2.0.1
   Compiling syn v2.0.104
   Compiling icu_normalizer_data v2.0.0
   Compiling concurrent-queue v2.5.0
   Compiling percent-encoding v2.3.1
   Compiling event-listener v5.4.0
   Compiling itoa v1.0.15
   Compiling vcpkg v0.2.15
   Compiling static_assertions v1.1.0
   Compiling fastrand v2.3.0
   Compiling atomic-waker v1.1.2
   Compiling event-listener-strategy v0.5.4
   Compiling memoffset v0.9.1
   Compiling tracing-core v0.1.34
   Compiling rustix v1.0.8
   Compiling fnv v1.0.7
   Compiling form_urlencoded v1.2.1
   Compiling futures-lite v2.6.0
   Compiling http v1.3.1
   Compiling gio v0.21.0
   Compiling utf8_iter v1.0.4
   Compiling semver v1.0.26
   Compiling linux-raw-sys v0.9.4
   Compiling aho-corasick v1.1.3
   Compiling regex-syntax v0.8.5
   Compiling openssl-sys v0.9.109
   Compiling signal-hook-registry v1.4.5
   Compiling socket2 v0.6.0
   Compiling mio v1.0.4
   Compiling http-body v1.0.1
   Compiling async-lock v3.4.0
   Compiling tokio v1.47.0
   Compiling log v0.4.27
   Compiling zerocopy v0.8.26
   Compiling openssl v0.10.73
   Compiling foreign-types-shared v0.1.1
   Compiling endi v1.1.0
   Compiling cfg_aliases v0.2.1
   Compiling httparse v1.10.1
   Compiling async-task v4.7.1
   Compiling getrandom v0.3.3
   Compiling regex-automata v0.4.9
   Compiling nix v0.30.1
   Compiling foreign-types v0.3.2
   Compiling rustc_version v0.4.1
   Compiling async-channel v2.5.0
   Compiling try-lock v0.2.5
   Compiling temp-dir v0.1.16
   Compiling tower-service v0.3.3
   Compiling native-tls v0.2.14
   Compiling gettext-sys v0.22.5
   Compiling synstructure v0.13.2
   Compiling want v0.3.1
   Compiling field-offset v0.3.6
   Compiling piper v0.2.4
   Compiling openssl-probe v0.1.6
   Compiling blocking v1.6.2
   Compiling rand_core v0.9.3
   Compiling async-executor v1.13.2
   Compiling async-broadcast v0.7.2
   Compiling crossbeam-epoch v0.9.18
   Compiling num-traits v0.2.19
   Compiling ordered-stream v0.2.0
   Compiling regex v1.11.1
   Compiling sync_wrapper v1.0.2
   Compiling syn v1.0.109
   Compiling lazy_static v1.5.0
   Compiling tower-layer v0.3.3
   Compiling base64 v0.22.1
   Compiling ryu v1.0.20
   Compiling serde_derive v1.0.219
   Compiling zerofrom-derive v0.1.6
   Compiling futures-macro v0.3.31
   Compiling yoke-derive v0.8.0
   Compiling zerovec-derive v0.11.1
   Compiling displaydoc v0.2.5
   Compiling futures-util v0.3.31
   Compiling enumflags2_derive v0.7.12
   Compiling zerofrom v0.1.6
   Compiling tracing-attributes v0.1.30
   Compiling yoke v0.8.0
   Compiling zerotrie v0.2.2
   Compiling polling v3.9.0
   Compiling zerovec v0.11.2
   Compiling async-io v2.5.0
   Compiling tokio-util v0.7.15
   Compiling openssl-macros v0.1.1
   Compiling tinystr v0.8.1
   Compiling potential_utf v0.1.2
   Compiling tracing v0.1.41
   Compiling icu_collections v2.0.0
   Compiling icu_locale_core v2.0.0
   Compiling h2 v0.4.11
   Compiling async-signal v0.2.12
   Compiling futures-executor v0.3.31
   Compiling icu_provider v2.0.0
   Compiling async-process v2.4.0
   Compiling icu_normalizer v2.0.0
   Compiling icu_properties v2.0.1
   Compiling ppv-lite86 v0.2.21
   Compiling serde_repr v0.1.20
   Compiling async-trait v0.1.88
   Compiling idna_adapter v1.2.1
   Compiling idna v1.0.3
   Compiling serde_spanned v0.6.9
   Compiling toml_datetime v0.6.11
   Compiling zvariant_utils v3.2.0
   Compiling url v2.5.4
   Compiling toml_edit v0.22.27
   Compiling enumflags2 v0.7.12
   Compiling hyper v1.6.0
   Compiling hex v0.4.3
   Compiling rayon-core v1.12.1
   Compiling serde_json v1.0.141
   Compiling ipnet v2.11.0
   Compiling tokio-native-tls v0.3.1
   Compiling rand_chacha v0.9.0
   Compiling toml v0.8.23
   Compiling proc-macro-crate v3.3.0
   Compiling system-deps v7.0.5
   Compiling hyper-util v0.1.16
   Compiling tower v0.5.2
   Compiling locale_config v0.3.0
   Compiling crossbeam-deque v0.8.6
   Compiling glib-macros v0.21.0
   Compiling zvariant_derive v5.6.0
   Compiling gtk4-macros v0.10.0
   Compiling glib-sys v0.21.0
   Compiling gobject-sys v0.21.0
   Compiling gio-sys v0.21.0
   Compiling gdk-pixbuf-sys v0.21.0
   Compiling cairo-sys-rs v0.21.0
   Compiling pango-sys v0.21.0
   Compiling graphene-sys v0.21.0
   Compiling gdk4-sys v0.10.0
   Compiling gsk4-sys v0.10.0
   Compiling gtk4-sys v0.10.0
   Compiling zvariant v5.6.0
   Compiling libadwaita-sys v0.8.0
   Compiling http-body-util v0.1.3
   Compiling is-terminal v0.4.16
   Compiling zeroize v1.8.1
   Compiling iri-string v0.7.8
   Compiling thiserror v2.0.12
   Compiling anyhow v1.0.98
   Compiling humantime v2.2.0
   Compiling termcolor v1.4.1
   Compiling either v1.15.0
   Compiling hyper-tls v0.6.0
   Compiling env_logger v0.10.2
   Compiling rustls-pki-types v1.12.0
   Compiling gettext-rs v0.7.2
   Compiling rand v0.9.2
   Compiling zbus_names v4.2.0
   Compiling glib v0.21.0
   Compiling tower-http v0.6.6
   Compiling serde_urlencoded v0.7.1
   Compiling thiserror-impl v2.0.12
   Compiling zbus_macros v5.9.0
   Compiling encoding_rs v0.8.35
   Compiling iana-time-zone v0.1.63
   Compiling mime v0.3.17
   Compiling chrono v0.4.41
   Compiling rayon v1.10.0
   Compiling pretty_env_logger v0.5.0
   Compiling reqwest v0.12.22
   Compiling itertools v0.14.0
   Compiling derivative v2.2.0
   Compiling futures v0.3.31
   Compiling roxmltree v0.20.0
   Compiling zbus v5.9.0
   Compiling cairo-rs v0.21.0
   Compiling graphene-rs v0.21.0
   Compiling udisks2 v0.3.1
   Compiling ashpd v0.11.0
   Compiling gdk-pixbuf v0.21.0
   Compiling pango v0.21.0
   Compiling gdk4 v0.10.0
   Compiling gsk4 v0.10.0
   Compiling gtk4 v0.10.0
   Compiling libadwaita v0.8.0
   Compiling impression v3.5.0 (/build/source)
error[E0658]: `let` expressions in this position are unstable
   --> src/application.rs:141:20
    |
141 |                   && let Err(e) = (|| {
    |  ____________________^
142 | |                     for entry in std::fs::read_dir(glib::user_cache_dir())? {
143 | |                         let entry = entry?;
144 | |                         if entry.file_type()?.is_file()
...   |
152 | |                     Ok::<(), std::io::Error>(())
153 | |                 })()
    | |____________________^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/window.rs:235:20
    |
235 |                 if let Ok(file_list) = value.get::<gdk::FileList>()
    |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/window.rs:236:24
    |
236 |                     && let Some(input_file) = file_list.files().into_iter().next()
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `impression` (bin "impression") due to 3 previous errors
FAILED: src/impression 
/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/hjyjij6hgk4xn9k6i66c79a3h9cpcs0j-cargo-1.86.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/impression src/impression
ninja: build stopped: subcommand failed.
```
