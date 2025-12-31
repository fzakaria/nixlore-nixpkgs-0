From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jogger: 1.2.5 -> 1.3.2
Date: Wed, 31 Dec 2025 14:52:36 +0000
Message-ID: <475619.c3702337669@nixpkgs.nixlore.dev>
In-Reply-To: <475619@nixpkgs.nixlore.dev>
References: <475619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475619#issuecomment-3702337669
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475619
- Attribute: `jogger`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; jogger.src'`
- **Status**: Exit Code: 0

src Build Logs
```
/nix/store/zacqlpkj1w04bf05w8fmcsd9ygrpr0nx-source

```
### Step 2: Build `.cargoDeps`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; jogger.cargoDeps'`
- **Status**: Exit Code: 0

cargoDeps Build Logs (Last 100 lines)
```
...
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/thiserror-impl-1.0.69
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/thiserror-impl-2.0.17
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/thread_local-1.1.9
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/time-0.3.44
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/time-core-0.1.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/time-macros-0.2.24
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tinystr-0.8.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tinyvec-1.10.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tinyvec_macros-0.1.1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tokio-1.48.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/toml-0.9.8
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/toml_datetime-0.7.3
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/toml_edit-0.23.9
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/toml_parser-1.0.4
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/toml_writer-1.0.4
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tracing-0.1.43
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tracing-attributes-0.1.31
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tracing-core-0.1.35
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tracing-log-0.2.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/tracing-subscriber-0.3.22
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/typenum-1.19.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/uds_windows-1.1.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/unicode-ident-1.0.22
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/unicode-segmentation-1.12.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/unicode-width-0.1.14
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/unicode-xid-0.1.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/unicode-xid-0.2.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/untrusted-0.9.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/uom-0.37.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/url-2.5.7
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/utf8_iter-1.0.4
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/uuid-1.19.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/valuable-0.1.1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/vcpkg-0.2.15
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/vec_map-0.8.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/version-compare-0.2.1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/version_check-0.9.5
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/walkdir-2.5.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/wasi-0.11.1+wasi-snapshot-preview1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/wasip2-1.0.1+wasi-0.2.4
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/wasm-bindgen-0.2.106
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/wasm-bindgen-futures-0.4.56
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/wasm-bindgen-macro-0.2.106
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/wasm-bindgen-macro-support-0.2.106
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/wasm-bindgen-shared-0.2.106
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/web-sys-0.3.83
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/webpki-roots-0.25.4
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/winapi-0.3.9
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/winapi-i686-pc-windows-gnu-0.4.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/winapi-util-0.1.11
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/winapi-x86_64-pc-windows-gnu-0.4.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-0.54.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-core-0.54.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-core-0.62.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-implement-0.60.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-interface-0.59.3
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-link-0.2.1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-result-0.1.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-result-0.4.1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-strings-0.5.1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-sys-0.45.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-sys-0.52.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-sys-0.61.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-targets-0.42.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows-targets-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_aarch64_gnullvm-0.42.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_aarch64_gnullvm-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_aarch64_msvc-0.42.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_aarch64_msvc-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_i686_gnu-0.42.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_i686_gnu-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_i686_gnullvm-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_i686_msvc-0.42.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_i686_msvc-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_x86_64_gnu-0.42.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_x86_64_gnu-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_x86_64_gnullvm-0.42.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_x86_64_gnullvm-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_x86_64_msvc-0.42.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/windows_x86_64_msvc-0.52.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/winnow-0.7.14
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/wit-bindgen-0.46.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/writeable-0.6.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/x11-2.21.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/yoke-0.8.1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/yoke-derive-0.8.1
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zbus-5.12.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zbus_macros-5.12.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zbus_names-4.2.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zerocopy-0.8.31
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zerocopy-derive-0.8.31
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zerofrom-0.1.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zerofrom-derive-0.1.6
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zerotrie-0.2.3
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zerovec-0.11.5
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zerovec-derive-0.11.2
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zvariant-5.8.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zvariant_derive-5.8.0
Unpacking to /nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor/zvariant_utils-3.2.1
/nix/store/ywp52g1xwjk4kjg852hqn4g6ppqyjaaw-jogger-1.3.2-vendor
```
### Step 3: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).jogger'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
jogger>    Compiling minreq v2.14.1
jogger>    Compiling gtts_rs v0.1.0
jogger>    Compiling zbus_names v4.2.0
jogger>    Compiling zbus_macros v5.12.0
jogger>    Compiling diesel v2.3.4
jogger>    Compiling zbus v5.12.0
jogger>    Compiling gio v0.21.5
jogger>    Compiling cairo-rs v0.21.5
jogger>    Compiling graphene-rs v0.21.5
jogger>    Compiling diesel_migrations v2.3.1
jogger>    Compiling pango v0.21.5
jogger>    Compiling gdk-pixbuf v0.21.5
jogger>    Compiling gdk4 v0.10.3
jogger>    Compiling pangocairo v0.21.5
jogger>    Compiling gsk4 v0.10.3
jogger>    Compiling gdk4-x11 v0.10.3
jogger>    Compiling gdk4-wayland v0.10.3
jogger>    Compiling gtk4 v0.10.3
jogger>    Compiling libshumate v0.7.0
jogger>    Compiling plotters-gtk4 v0.6.0
jogger>    Compiling ashpd v0.12.0
jogger>    Compiling libadwaita v0.8.1
jogger>    Compiling jogger v1.3.2 (/build/source)
jogger>     Finished `release` profile [optimized] target(s) in 5m 20s
jogger> [16/18] Generating data/blueprints with a custom command
jogger> warning: Gtk.ShortcutsWindow is deprecated
jogger> at ../data/ui/help-overlay.blp line 3 column 1:
jogger>    3 |ShortcutsWindow help_overlay {
jogger>      |^^^^^^^^^^^^^^^
jogger> hint: This widget will be removed in GTK 5
jogger> 
jogger> warning: Gtk.ShortcutsSection is deprecated
jogger> at ../data/ui/help-overlay.blp line 6 column 3:
jogger>    6 |  ShortcutsSection {
jogger>      |  ^^^^^^^^^^^^^^^^
jogger> hint: This widget will be removed in GTK 5
jogger> 
jogger> warning: Gtk.ShortcutsGroup is deprecated
jogger> at ../data/ui/help-overlay.blp line 10 column 5:
jogger>   10 |    ShortcutsGroup {
jogger>      |    ^^^^^^^^^^^^^^
jogger> hint: This widget will be removed in GTK 5
jogger> 
jogger> warning: Gtk.ShortcutsShortcut is deprecated
jogger> at ../data/ui/help-overlay.blp line 13 column 7:
jogger>   13 |      ShortcutsShortcut {
jogger>      |      ^^^^^^^^^^^^^^^^^
jogger> hint: This widget will be removed in GTK 5
jogger> 
jogger> warning: Gtk.ShortcutsShortcut is deprecated
jogger> at ../data/ui/help-overlay.blp line 18 column 7:
jogger>   18 |      ShortcutsShortcut {
jogger>      |      ^^^^^^^^^^^^^^^^^
jogger> hint: This widget will be removed in GTK 5
jogger> 
jogger> [17/18] Generating data/jogger_gresource with a custom command
jogger> xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
jogger> buildPhase completed in 5 minutes 21 seconds
jogger> Running phase: glibPreInstallPhase
jogger> Running phase: glibPreInstallPhase
jogger> Running phase: glibPreInstallPhase
jogger> Running phase: installPhase
jogger> mesonInstallPhase flags: ''
jogger> Installing data/xyz.slothlife.Jogger.desktop to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/applications
jogger> Installing data/xyz.slothlife.Jogger.appdata.xml to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/appdata
jogger> Installing data/jogger.gresource to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/jogger
jogger> Installing src/jogger to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/bin
jogger> Installing po/de/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/de/LC_MESSAGES
jogger> Installing po/en_GB/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/en_GB/LC_MESSAGES
jogger> Installing po/el/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/el/LC_MESSAGES
jogger> Installing po/es/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/es/LC_MESSAGES
jogger> Installing po/fi/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/fi/LC_MESSAGES
jogger> Installing po/fr/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/fr/LC_MESSAGES
jogger> Installing po/it/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/it/LC_MESSAGES
jogger> Installing po/nb_NO/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/nb_NO/LC_MESSAGES
jogger> Installing po/nl/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/nl/LC_MESSAGES
jogger> Installing po/pl/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/pl/LC_MESSAGES
jogger> Installing po/ru/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/ru/LC_MESSAGES
jogger> Installing po/tr/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/tr/LC_MESSAGES
jogger> Installing po/zh_Hant/LC_MESSAGES/Jogger.mo to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/locale/zh_Hant/LC_MESSAGES
jogger> Installing /build/source/data/xyz.slothlife.Jogger.gschema.xml to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/glib-2.0/schemas
jogger> Installing /build/source/data/icons/hicolor/scalable/apps/xyz.slothlife.Jogger.svg to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/icons/hicolor/scalable/apps
jogger> Installing /build/source/data/icons/hicolor/symbolic/apps/xyz.slothlife.Jogger-symbolic.svg to /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/icons/hicolor/symbolic/apps
jogger> Running custom install script '/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/bin/glib-compile-schemas /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/glib-2.0/schemas'
jogger> Running custom install script '/nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3/bin/gtk4-update-icon-cache -q -t -f /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/icons/hicolor'
jogger> Running custom install script '/nix/store/5ridz8xqki02m7zpjpnbnmx6pjgcc68d-desktop-file-utils-0.28/bin/update-desktop-database -q /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/applications'
jogger> Running phase: gappsWrapperArgsHook
jogger> Running phase: dropIconThemeCache
jogger> Removing /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/share/icons/hicolor/icon-theme.cache
jogger> Running phase: mimeinfoPreFixupPhase
jogger> Running phase: dropIconThemeCache
jogger> Running phase: dropIconThemeCache
jogger> Running phase: fixupPhase
jogger> Wrapping program '/nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/bin/jogger'
jogger> shrinking RPATHs of ELF executables and libraries in /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2
jogger> shrinking /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/bin/.jogger-wrapped
jogger> shrinking /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/bin/jogger
jogger> checking for references to /build/ in /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2...
jogger> patching script interpreter paths in /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2
jogger> stripping (with command strip and flags -S -p) in  /nix/store/68xa0n9bv4kqh2dw9rz6nqwq1kpd7q0b-jogger-1.3.2/bin
```
