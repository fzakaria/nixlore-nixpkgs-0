From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Cosmic stable 1.9.0
Date: Tue, 29 Sep 2026 06:01:11 +0000
Message-ID: <566696.c5884608317@nixpkgs.nixlore.dev>
In-Reply-To: <566696@nixpkgs.nixlore.dev>
References: <566696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566696#issuecomment-5884608317
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566696 --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic`
Commit: `ca282c0458f93534b247cb7748acf34f40eab954`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 5 packages failed to build:

- cosmic-comp
- nixosTests.cosmic-autologin
- nixosTests.cosmic-noxwayland
- nixosTests.cosmic
- nixosTests.cosmic-autologin-noxwayland

  ✅ 49 packages built:

- android-mic
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-mare-player
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-applet-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-osk
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-settings-daemon
- cosmic-sound-theme
- cosmic-design-demo
- cosmic-term
- cosmic-viewer
- cosmic-store
- cosmic-workspaces-epoch
- examine
- forecast
- libcosmicAppHook
- miro
- cosmic-applets
- cosmic-app-library
- cosmic-wallpapers
- cosmic-bg
- oboete
- open-scq30
- quick-webapps
- tasks
- xdg-desktop-portal-cosmic

---

cosmic-comp
<pre>   Compiling cosmic-settings-config v0.1.0 (https://github.com/pop-os/cosmic-settings-daemon#e37160f1)
   Compiling sanitize-filename v0.6.0
   Compiling tracy-client v0.18.4
   Compiling cosmic-comp-config v1.0.0 (/build/source/cosmic-comp-config)
   Compiling tracing-journald v0.3.2
   Compiling log-panics v2.1.0
   Compiling cosmic-settings-daemon-config v0.1.0 (https://github.com/pop-os/cosmic-settings-daemon#e37160f1)
   Compiling logind-zbus v5.3.2
   Compiling cosmic-protocols v0.2.0 (https://github.com/pop-os//cosmic-protocols?branch=main#c0cff4db)
   Compiling ordered-float v5.1.0
   Compiling clap_lex v1.0.0
   Compiling libsystemd v0.7.2

thread &#x27;main&#x27; (10533) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
rustc was terminated by a deadly signal
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `cosmic-comp` (bin &quot;cosmic-comp&quot;)

Caused by:
  process didn&#x27;t exit successfully: `/nix/store/hlb5ksyq1hf2zps2fvl4hjzhh6nd6j17-cargo-auditable-0.7.5/bin/cargo-auditable rustc --crate-name cosmic_comp --edition=2024 src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C lto=fat --cfg &#x27;feature=&quot;default&quot;&#x27; --cfg &#x27;feature=&quot;libsystemd&quot;&#x27; --cfg &#x27;feature=&quot;logind&quot;&#x27; --cfg &#x27;feature=&quot;logind-zbus&quot;&#x27; --cfg &#x27;feature=&quot;systemd&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;debug&quot;, &quot;default&quot;, &quot;egui&quot;, &quot;egui_plot&quot;, &quot;libsystemd&quot;, &quot;logind&quot;, &quot;logind-zbus&quot;, &quot;profile-with-tracy&quot;, &quot;profile-with-tracy-gpu&quot;, &quot;smithay-egui&quot;, &quot;systemd&quot;))&#x27; -C metadata=7916c78f7fc87ef5 -C extra-filename=-20610c1f586770fd --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libanyhow-a28e008a32a03817.rlib --extern bitflags=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbitflags-74d359356664eb44.rlib --extern calloop=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcalloop-963ce1984be7d8e8.rlib --extern clap_lex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libclap_lex-bdc35f530d7f760d.rlib --extern cosmic_comp=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_comp-71705cce546b7e02.rlib --extern cosmic_comp_config=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_comp_config-079b75028604dc21.rlib --extern cosmic_config=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_config-ba54b86b875520c5.rlib --extern cosmic_protocols=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_protocols-d2c091a6a5f3c784.rlib --extern cosmic_settings_config=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_settings_config-a5b6b94ed909e1c3.rlib --extern cosmic_settings_daemon_config=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_settings_daemon_config-e4cea5c24127cadd.rlib --extern cosmic_text=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_text-7f1e0d4e67a96bc4.rlib --extern futures_executor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures_executor-b8e2854b14b82646.rlib --extern futures_util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures_util-87c0deed59360da1.rlib --extern glam=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libglam-a30d3d6cdab034fd.rlib --extern i18n_embed=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libi18n_embed-58a655d1eb7a6198.rlib --extern i18n_embed_fl=/build/source/target/release/deps/libi18n_embed_fl-24fec2ccce6f715e.so --extern iced_graphics=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_graphics-85e2c0f32b3d4211.rlib --extern iced_tiny_skia=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libiced_tiny_skia-6e97f79ab77e3d25.rlib --extern id_tree=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libid_tree-bd8ad6e13367f25f.rlib --extern indexmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libindexmap-d43fc0af747ba020.rlib --extern jiff=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libjiff-ed96314b5d1cf6e4.rlib --extern keyframe=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libkeyframe-acc8465271fac032.rlib --extern cosmic=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic-0eb6ad28a9ff704d.rlib --extern libdisplay_info=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibdisplay_info-60a69e4462c056de.rlib --extern libsystemd=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibsystemd-6f7a4a9c558800c4.rlib --extern log_panics=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblog_panics-5547e4d37003d3ea.rlib --extern logind_zbus=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblogind_zbus-572746f3caa70d55.rlib --extern ordered_float=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libordered_float-929794420792db78.rlib --extern parking_lot=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libparking_lot-14f6f1564db08400.rlib --extern png=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpng-158c06219213f566.rlib --extern profiling=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libprofiling-5e8d32289333fb54.rlib --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-8d3eb695d38bdd0d.rlib --extern regex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregex-329b2694e9726215.rlib --extern resvg=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libresvg-e8fd35508d1f2b1d.rlib --extern ron=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libron-b53107ebc906a629.rlib --extern rust_embed=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librust_embed-089e20cb9fa45bc5.rlib --extern rustix=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librustix-78f849acfb775111.rlib --extern sanitize_filename=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsanitize_filename-9db014c404e29671.rlib --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-be8a8380805366aa.rlib --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-41b081d70cc48a70.rlib --extern smallvec=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmallvec-a7153bae33b6ef41.rlib --extern smithay=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmithay-5baa6c4febcb202e.rlib --extern thiserror=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libthiserror-82455cce6559574f.rlib --extern tiny_skia=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtiny_skia-bdf0d9bd6d974712.rlib --extern tracing=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing-611c13d4257010fb.rlib --extern tracing_journald=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing_journald-a6dc697bb4ccaf5e.rlib --extern tracing_subscriber=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracing_subscriber-27181d77464b63c5.rlib --extern tracy_client=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtracy_client-eb2f3c37dc28f5aa.rlib --extern wayland_backend=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_backend-734df74e3e20d250.rlib --extern wayland_scanner=/build/source/target/release/deps/libwayland_scanner-0f2aa812d4e9abcd.so --extern xcursor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxcursor-2a57a9ba0f726075.rlib --extern xdg=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxdg-be8842bf5419dbd8.rlib --extern xdg_user=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxdg_user-c6b27afdfad64d28.rlib --extern xkbcommon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxkbcommon-b9f4bb55c9386ef0.rlib --extern zbus=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzbus-0895e91535cd9a96.rlib -Cforce-frame-pointers=yes -C link-arg=-Wl,--push-state,--no-as-needed -C link-arg=-lEGL -C link-arg=-lxkbcommon -C link-arg=-lX11 -C link-arg=-lX11-xcb -C link-arg=-lXcursor -C link-arg=-lXi -C link-arg=-lxcb -C link-arg=-lwayland-client -C link-arg=-lwayland-egl -C link-arg=-lvulkan -C link-arg=-Wl,--pop-state -L native=/nix/store/gvhdvn542cwd3wr2978nh4ydzp89msq7-systemd-minimal-libs-261.3/lib -L native=/nix/store/zklw0r77jy51nadxs1p7admy0pzn0r80-libdisplay-info-0.3.0/lib -L native=/nix/store/knm96d081dl0mhbbdbmi2gwqj2sn0jbh-mesa-libgbm-26.1.3/lib -L native=/nix/store/knm96d081dl0mhbbdbmi2gwqj2sn0jbh-mesa-libgbm-26.1.3/lib -L native=/nix/store/1jnz6709p77dvkqa846y43iz66q4w9v6-seatd-0.9.3/lib` (exit status: 101)</pre>
