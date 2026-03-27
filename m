From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.18.0 -> 0.20.4
Date: Fri, 27 Mar 2026 23:03:00 +0000
Message-ID: <496793.c4145821446@nixpkgs.nixlore.dev>
In-Reply-To: <496793@nixpkgs.nixlore.dev>
References: <496793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496793#issuecomment-4145821446
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the late answer, `alpaca` does build correctly now.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496793`
Commit: `6f27c3f6833f05d423bbfa7115193bff9fd55301`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- footage
- gradia
- packet
- recordbox
- televido

  :white_check_mark: 141 packages built:

- addwater
- adw-bluetooth
- adwsteamgtk
- ags
- alpaca
- aurea
- bazaar
- biblioteca
- binary
- blanket
- blueprint-compiler
- bottles
- bottles-unwrapped
- cartero
- cartridges
- cassette
- cavalier
- chance
- chcase
- cine
- clapgrep
- cobang
- commit
- concessio
- confy
- constrict
- daikhan
- decibels
- deja-dup
- denaro
- design
- devtoolbox
- dialect
- diebahn
- door-knocker
- dosage-tracker
- drum-machine
- dynamic-wallpaper
- eartag
- elastic
- eloquent
- embellish
- epiphany
- escambo
- eyedropper
- field-monitor
- flare-signal
- flowtime
- folio
- forge-sparks
- fractal
- fretboard
- gdm-settings
- geopard
- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim
- giara
- gnome-calculator
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-extension-manager
- gnome-feeds
- gnome-frog
- gnome-graphs
- gnome-solanum
- gnome-sudoku
- halftone
- health
- high-tide
- highscore
- highscore-unwrapped
- hydrapaper
- hyprpanel
- iconic
- identity
- ignition
- impression
- jogger
- junction
- karere
- keypunch
- komikku
- konbucase
- learn6502
- lenspect
- letterpress
- lock
- memorado
- mission-center
- morphosis
- multiplex
- musicus
- newsflash
- notify-client
- nucleus
- overskride
- pantheon.epiphany
- papers
- papers.dev
- papers.devdoc
- parabolic
- passes
- phosh
- phosh-mobile-settings
- pinit
- pipeline
- pomodoro-gtk
- quadrapassel
- raider
- reco
- refine
- rewaita
- saldo
- serigy
- showtime
- slobdict
- speedtest
- spot
- stockpile
- swaynotificationcenter
- swaysettings
- switcheroo
- tagger
- tangram
- textpieces
- ticketbooth
- turnon
- typewriter
- upscaler
- valuta
- video-trimmer
- warehouse
- wayfarer
- webfont-bundler
- whatip
- wildcard

---

Error logs: `x86_64-linux`

footage
<pre>/nix/store/aay8jyj44zii2l6k6y242s454d77nfrh-llvm-21.1.8-lib/lib/libLLVM.so.21.1(_ZN4llvm16parseBitcodeFileENS_15MemoryBufferRefERNS_11LLVMContextENS_15ParserCallbacksE+0x2ea) [0x7fffea057a6a]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xdf6857) [0x7ffff35f6857]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xcac25a) [0x7ffff34ac25a]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xd3923a) [0x7ffff353923a]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(_RINvNtNtCshxXAxsznRsg_3std3sys9backtrace28___rust_begin_short_backtraceNCINvXs0_Cs3pllgoKRtAW_18rustc_codegen_llvmNtB1g_18LlvmCodegenBackendNtNtNtCsgZq0fpmq1pd_17rustc_codegen_ssa6traits7backend19ExtraBackendMethods18spawn_named_threadNCINvNtNtB2k_4back5write19spawn_thin_lto_workB1O_E0uE0uEB1g_+0x159) [0x7ffff34a2639]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xcab078) [0x7ffff34ab078]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0x4315984) [0x7ffff6b15984]
/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6(+0x9dd53) [0x7ffff249dd53]
/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6(+0x12563c) [0x7ffff252563c]

note: we would appreciate a report at https://github.com/rust-lang/rust
help: you can increase rustc&#x27;s stack size by setting RUST_MIN_STACK=16777216
error: could not compile `zbus` (lib)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name zbus --edition=2021 /build/footage-1.3.2-vendor/source-registry-0/zbus-4.1.2/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --cfg &#x27;feature=&quot;async-executor&quot;&#x27; --cfg &#x27;feature=&quot;async-fs&quot;&#x27; --cfg &#x27;feature=&quot;async-io&quot;&#x27; --cfg &#x27;feature=&quot;async-lock&quot;&#x27; --cfg &#x27;feature=&quot;async-task&quot;&#x27; --cfg &#x27;feature=&quot;blocking&quot;&#x27; --cfg &#x27;feature=&quot;url&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;async-executor&quot;, &quot;async-fs&quot;, &quot;async-io&quot;, &quot;async-lock&quot;, &quot;async-task&quot;, &quot;blocking&quot;, &quot;bus-impl&quot;, &quot;chrono&quot;, &quot;default&quot;, &quot;option-as-array&quot;, &quot;p2p&quot;, &quot;time&quot;, &quot;tokio&quot;, &quot;tokio-vsock&quot;, &quot;url&quot;, &quot;uuid&quot;, &quot;vsock&quot;, &quot;windows-gdbus&quot;))&#x27; -C metadata=d3586960447957e7 -C extra-filename=-30a9ad8a3972437e --out-dir /build/source/build/src/release/deps -C linker=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc -C strip=debuginfo -L dependency=/build/source/build/src/release/deps --extern async_broadcast=/build/source/build/src/release/deps/libasync_broadcast-cffdc3a420627dd4.rmeta --extern async_executor=/build/source/build/src/release/deps/libasync_executor-6b47bd52697f9dca.rmeta --extern async_fs=/build/source/build/src/release/deps/libasync_fs-1cfbb9d87e86dc09.rmeta --extern async_io=/build/source/build/src/release/deps/libasync_io-2ed50aa3e4602627.rmeta --extern async_lock=/build/source/build/src/release/deps/libasync_lock-23565538ef106f48.rmeta --extern async_task=/build/source/build/src/release/deps/libasync_task-87cd6cfa66efc4aa.rmeta --extern async_trait=/build/source/build/src/release/deps/libasync_trait-6d955b7be82e55d5.so --extern blocking=/build/source/build/src/release/deps/libblocking-3c6ea9dfb54d8b42.rmeta --extern derivative=/build/source/build/src/release/deps/libderivative-7be20dc6aeb22940.so --extern enumflags2=/build/source/build/src/release/deps/libenumflags2-c5c86f1c14d976c1.rmeta --extern event_listener=/build/source/build/src/release/deps/libevent_listener-f19d12d1f0df5058.rmeta --extern futures_core=/build/source/build/src/release/deps/libfutures_core-f7293c95d2557f4e.rmeta --extern futures_sink=/build/source/build/src/release/deps/libfutures_sink-5d0fd6cf9bfaec88.rmeta --extern futures_util=/build/source/build/src/release/deps/libfutures_util-004e8d0c9851f3bc.rmeta --extern hex=/build/source/build/src/release/deps/libhex-21480f552edf865d.rmeta --extern nix=/build/source/build/src/release/deps/libnix-04567ebfab29ad83.rmeta --extern ordered_stream=/build/source/build/src/release/deps/libordered_stream-180663929482a3a5.rmeta --extern rand=/build/source/build/src/release/deps/librand-25847fa1a84c188e.rmeta --extern serde=/build/source/build/src/release/deps/libserde-299ed14c5f29e72d.rmeta --extern serde_repr=/build/source/build/src/release/deps/libserde_repr-a1295bfe10eb3b4b.so --extern sha1=/build/source/build/src/release/deps/libsha1-3404ef43dd33bb07.rmeta --extern static_assertions=/build/source/build/src/release/deps/libstatic_assertions-bb1e3760d05062f9.rmeta --extern tracing=/build/source/build/src/release/deps/libtracing-ce5459756e515617.rmeta --extern xdg_home=/build/source/build/src/release/deps/libxdg_home-321c662e36f536b4.rmeta --extern zbus_macros=/build/source/build/src/release/deps/libzbus_macros-3eb8f2dcf2f8d501.so --extern zbus_names=/build/source/build/src/release/deps/libzbus_names-c52e07bc69797bcd.rmeta --extern zvariant=/build/source/build/src/release/deps/libzvariant-6e5a1ec76b512ccd.rmeta --cap-lints allow -Cforce-frame-pointers=yes` (signal: 11, SIGSEGV: invalid memory reference)
warning: build failed, waiting for other jobs to finish...
FAILED: [code=101] src/footage
/nix/store/74sind1d6vf2bfwd7yklg8chsvzqxmmq-coreutils-9.10/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/xlli1a8m35h5kwavjajnp6nl90xmjgcx-cargo-1.94.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/footage src/footage
ninja: build stopped: subcommand failed.</pre>

gradia
<pre>[8/20] Building translation po/pl/LC_MESSAGES/gradia-pl.mo
[9/20] Building translation po/kk/LC_MESSAGES/gradia-kk.mo
[10/20] Building translation po/ru/LC_MESSAGES/gradia-ru.mo
[11/20] Building translation po/uk/LC_MESSAGES/gradia-uk.mo
[12/20] Building translation po/tr/LC_MESSAGES/gradia-tr.mo
[13/20] Building translation po/te/LC_MESSAGES/gradia-te.mo
[14/20] Building translation po/zh_CN/LC_MESSAGES/gradia-zh_CN.mo
[15/20] Merging translations for data/be.alexandervanhee.gradia.desktop
[16/20] Compiling C object gradia/libgradient_gen.so.p/graphics_gradient_gen.c.o
[17/20] Merging translations for data/be.alexandervanhee.gradia.metainfo.xml
[18/20] Linking target gradia/libgradient_gen.so
[19/20] Generating data/ui/blueprints with a custom command
FAILED: [code=1] data/ui
/nix/store/c5r9b7d8kz8ynbfmkjayj45qd4by9iwx-blueprint-compiler-0.20.4/bin/blueprint-compiler batch-compile data/ui/. ../data/ui ../data/ui/selectors/gradient_selector.blp ../data/ui/selectors/image_selector.blp ../data/ui/selectors/solid_selector.blp ../data/ui/preferences/provider_list_page.blp ../data/ui/preferences/screenshot_guide_page.blp ../data/ui/preferences/provider_detail_page.blp ../data/ui/preferences/custom_provider_page.blp ../data/ui/background_selector.blp ../data/ui/drawing_tools_group.blp ../data/ui/image_sidebar.blp ../data/ui/image_stack.blp ../data/ui/main_window.blp ../data/ui/recent_picker.blp ../data/ui/text_entry_popover.blp ../data/ui/welcome_page.blp ../data/ui/preferences_window.blp ../data/ui/confirm_close_dialog.blp ../data/ui/image_generator_window.blp ../data/ui/gradient_step_dialog.blp ../data/ui/ocr_dialog.blp ../data/ui/preferences/ocr_model_page.blp
error: Cannot assign boolean to GLib.Variant
at ../data/ui/image_stack.blp line 97 column 38:
  97 |                      action-target: true;
     |                                     ^^^^

ninja: build stopped: subcommand failed.</pre>

packet
<pre>/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xdff3d2) [0x7ffff35ff3d2]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xd0356c) [0x7ffff350356c]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xd0993b) [0x7ffff350993b]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xca10c2) [0x7ffff34a10c2]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(_RINvNtNtCshxXAxsznRsg_3std3sys9backtrace28___rust_begin_short_backtraceNCINvXs0_Cs3pllgoKRtAW_18rustc_codegen_llvmNtB1g_18LlvmCodegenBackendNtNtNtCsgZq0fpmq1pd_17rustc_codegen_ssa6traits7backend19ExtraBackendMethods18spawn_named_threadNCINvNtNtB2k_4back5write10spawn_workB1O_E0uE0uEB1g_+0xe8) [0x7ffff34a2188]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0xcaaeb8) [0x7ffff34aaeb8]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0x4315984) [0x7ffff6b15984]
/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6(+0x9dd53) [0x7ffff249dd53]
/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6(+0x12563c) [0x7ffff252563c]

note: we would appreciate a report at https://github.com/rust-lang/rust
help: you can increase rustc&#x27;s stack size by setting RUST_MIN_STACK=16777216
note: backtrace dumped due to SIGSEGV! resuming signal
error: could not compile `packet` (bin &quot;packet&quot;)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name packet --edition=2024 src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C lto --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values())&#x27; -C metadata=83a11586227aa7d4 -C extra-filename=-920a38d8a1b5d136 --out-dir /build/source/build/src/release/deps -C linker=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc -C strip=debuginfo -L dependency=/build/source/build/src/release/deps --extern anyhow=/build/source/build/src/release/deps/libanyhow-2a516329a2d655c9.rlib --extern ashpd=/build/source/build/src/release/deps/libashpd-e430cad6ae44ef86.rlib --extern async_channel=/build/source/build/src/release/deps/libasync_channel-55d32eea8674787f.rlib --extern better_default=/build/source/build/src/release/deps/libbetter_default-fae94a14c9a9470e.so --extern dirs=/build/source/build/src/release/deps/libdirs-a0406f04888fb6bc.rlib --extern formatx=/build/source/build/src/release/deps/libformatx-2790154e0d24aa95.rlib --extern fs_err=/build/source/build/src/release/deps/libfs_err-bd4bbbaaa74b4574.rlib --extern futures_lite=/build/source/build/src/release/deps/libfutures_lite-00ce5d9836ba93b0.rlib --extern futures_timer=/build/source/build/src/release/deps/libfutures_timer-903cfa1cef3cfb4a.rlib --extern gettextrs=/build/source/build/src/release/deps/libgettextrs-e8e7bd5a02c3bdd9.rlib --extern gtk=/build/source/build/src/release/deps/libgtk4-2fb3edb4d92e92e1.rlib --extern human_bytes=/build/source/build/src/release/deps/libhuman_bytes-8c703eda292a5817.rlib --extern adw=/build/source/build/src/release/deps/liblibadwaita-93314ed947262733.rlib --extern port_scanner=/build/source/build/src/release/deps/libport_scanner-31c3c7576a04d019.rlib --extern rqs_lib=/build/source/build/src/release/deps/librqs_lib-bb32eecccb3eb1cf.rlib --extern tokio=/build/source/build/src/release/deps/libtokio-d0eaa635927070af.rlib --extern tokio_util=/build/source/build/src/release/deps/libtokio_util-0834b1c659fb6c39.rlib --extern tracing=/build/source/build/src/release/deps/libtracing-74a9b55a31ea123c.rlib --extern tracing_appender=/build/source/build/src/release/deps/libtracing_appender-08ed7a597f3e7314.rlib --extern tracing_subscriber=/build/source/build/src/release/deps/libtracing_subscriber-e09deab6d2603e8a.rlib --extern whoami=/build/source/build/src/release/deps/libwhoami-2fefe2d3344ae170.rlib --extern zbus=/build/source/build/src/release/deps/libzbus-1d9cbab1517b43ab.rlib -Cforce-frame-pointers=yes -L native=/nix/store/hz7j03fzmdw1mpvhbysnjx6f7h4qq77j-cairo-1.18.4/lib -L native=/nix/store/hz7j03fzmdw1mpvhbysnjx6f7h4qq77j-cairo-1.18.4/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/argh931zkmvlr78nkwxz45c6y49dnri0-gdk-pixbuf-2.44.5/lib -L native=/nix/store/hjp25ksf3axb4czp7sllvzl1bkpfwsyg-gtk4-4.20.3/lib -L native=/nix/store/hz7j03fzmdw1mpvhbysnjx6f7h4qq77j-cairo-1.18.4/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/argh931zkmvlr78nkwxz45c6y49dnri0-gdk-pixbuf-2.44.5/lib -L native=/nix/store/1h06bl72cj25gmv34cazvkixnvysj9q2-graphene-1.10.8/lib -L native=/nix/store/apbb9j812kbr57qw1f1dgrqxf4gzbd3m-pango-1.57.0/lib -L native=/nix/store/bicq9gpqf10dx09li6q0pxd73wc5yx2x-harfbuzz-12.3.0/lib -L native=/nix/store/7krvb015vp4wq7lj6v3wadjy4q9asc8q-vulkan-loader-1.4.341.0/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/apbb9j812kbr57qw1f1dgrqxf4gzbd3m-pango-1.57.0/lib -L native=/nix/store/bicq9gpqf10dx09li6q0pxd73wc5yx2x-harfbuzz-12.3.0/lib -L native=/nix/store/hjp25ksf3axb4czp7sllvzl1bkpfwsyg-gtk4-4.20.3/lib -L native=/nix/store/hz7j03fzmdw1mpvhbysnjx6f7h4qq77j-cairo-1.18.4/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/argh931zkmvlr78nkwxz45c6y49dnri0-gdk-pixbuf-2.44.5/lib -L native=/nix/store/1h06bl72cj25gmv34cazvkixnvysj9q2-graphene-1.10.8/lib -L native=/nix/store/apbb9j812kbr57qw1f1dgrqxf4gzbd3m-pango-1.57.0/lib -L native=/nix/store/bicq9gpqf10dx09li6q0pxd73wc5yx2x-harfbuzz-12.3.0/lib -L native=/nix/store/indd6wy8j1j62njhdq6m37rkajpvzc3v-wayland-1.24.0/lib -L native=/nix/store/7krvb015vp4wq7lj6v3wadjy4q9asc8q-vulkan-loader-1.4.341.0/lib -L native=/nix/store/hjp25ksf3axb4czp7sllvzl1bkpfwsyg-gtk4-4.20.3/lib -L native=/nix/store/hz7j03fzmdw1mpvhbysnjx6f7h4qq77j-cairo-1.18.4/lib -L native=/nix/store/qi7spcan9lv78ag41bsmjrrhqrw496kq-libx11-1.8.13/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/argh931zkmvlr78nkwxz45c6y49dnri0-gdk-pixbuf-2.44.5/lib -L native=/nix/store/1h06bl72cj25gmv34cazvkixnvysj9q2-graphene-1.10.8/lib -L native=/nix/store/apbb9j812kbr57qw1f1dgrqxf4gzbd3m-pango-1.57.0/lib -L native=/nix/store/bicq9gpqf10dx09li6q0pxd73wc5yx2x-harfbuzz-12.3.0/lib -L native=/nix/store/7krvb015vp4wq7lj6v3wadjy4q9asc8q-vulkan-loader-1.4.341.0/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/1h06bl72cj25gmv34cazvkixnvysj9q2-graphene-1.10.8/lib -L native=/nix/store/hjp25ksf3axb4czp7sllvzl1bkpfwsyg-gtk4-4.20.3/lib -L native=/nix/store/hz7j03fzmdw1mpvhbysnjx6f7h4qq77j-cairo-1.18.4/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/argh931zkmvlr78nkwxz45c6y49dnri0-gdk-pixbuf-2.44.5/lib -L native=/nix/store/1h06bl72cj25gmv34cazvkixnvysj9q2-graphene-1.10.8/lib -L native=/nix/store/apbb9j812kbr57qw1f1dgrqxf4gzbd3m-pango-1.57.0/lib -L native=/nix/store/bicq9gpqf10dx09li6q0pxd73wc5yx2x-harfbuzz-12.3.0/lib -L native=/nix/store/7krvb015vp4wq7lj6v3wadjy4q9asc8q-vulkan-loader-1.4.341.0/lib -L native=/nix/store/hjp25ksf3axb4czp7sllvzl1bkpfwsyg-gtk4-4.20.3/lib -L native=/nix/store/hz7j03fzmdw1mpvhbysnjx6f7h4qq77j-cairo-1.18.4/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/argh931zkmvlr78nkwxz45c6y49dnri0-gdk-pixbuf-2.44.5/lib -L native=/nix/store/1h06bl72cj25gmv34cazvkixnvysj9q2-graphene-1.10.8/lib -L native=/nix/store/apbb9j812kbr57qw1f1dgrqxf4gzbd3m-pango-1.57.0/lib -L native=/nix/store/bicq9gpqf10dx09li6q0pxd73wc5yx2x-harfbuzz-12.3.0/lib -L native=/nix/store/7krvb015vp4wq7lj6v3wadjy4q9asc8q-vulkan-loader-1.4.341.0/lib -L native=/nix/store/hjp25ksf3axb4czp7sllvzl1bkpfwsyg-gtk4-4.20.3/lib -L native=/nix/store/hz7j03fzmdw1mpvhbysnjx6f7h4qq77j-cairo-1.18.4/lib -L native=/nix/store/d864rlg855kf2hnnnfdzcx54grp8n10x-glib-2.86.3/lib -L native=/nix/store/argh931zkmvlr78nkwxz45c6y49dnri0-gdk-pixbuf-2.44.5/lib -L native=/nix/store/1h06bl72cj25gmv34cazvkixnvysj9q2-graphene-1.10.8/lib -L native=/nix/store/apbb9j812kbr57qw1f1dgrqxf4gzbd3m-pango-1.57.0/lib -L native=/nix/store/bicq9gpqf10dx09li6q0pxd73wc5yx2x-harfbuzz-12.3.0/lib -L native=/nix/store/7krvb015vp4wq7lj6v3wadjy4q9asc8q-vulkan-loader-1.4.341.0/lib -L native=/nix/store/l5lxgdqp0j9vbw8gygsq6xanshcpz18y-libadwaita-1.8.4/lib -L native=/nix/store/mx745sg11i2na27igmmgnlf450h9dl65-dbus-1.16.2-lib/lib` (signal: 11, SIGSEGV: invalid memory reference)
FAILED: [code=101] src/packet
/nix/store/74sind1d6vf2bfwd7yklg8chsvzqxmmq-coreutils-9.10/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/xlli1a8m35h5kwavjajnp6nl90xmjgcx-cargo-1.94.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/packet src/packet
ninja: build stopped: subcommand failed.</pre>

televido
<pre>/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0x932ffc) [0x7ffff3132ffc]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0x96548e) [0x7ffff316548e]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0x915792) [0x7ffff3115792]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0x94aa4f) [0x7ffff314aa4f]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0x94eeb5) [0x7ffff314eeb5]
/nix/store/yg8bg3shg4rrxc8yy2qbmbay1mjv48v5-rustc-1.94.0/bin/../lib/librustc_driver-f5fd164e93bbc1cc.so(+0x4315984) [0x7ffff6b15984]
/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6(+0x9dd53) [0x7ffff249dd53]
/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6(+0x12563c) [0x7ffff252563c]

note: we would appreciate a report at https://github.com/rust-lang/rust
help: you can increase rustc&#x27;s stack size by setting RUST_MIN_STACK=16777216
note: backtrace dumped due to SIGSEGV! resuming signal
error: could not compile `zbus` (lib)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name zbus --edition=2021 /build/televido-0.5.0-vendor/source-registry-0/zbus-5.5.0/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --warn=unexpected_cfgs --check-cfg &#x27;cfg(tokio_unstable)&#x27; --cfg &#x27;feature=&quot;tokio&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;async-executor&quot;, &quot;async-fs&quot;, &quot;async-io&quot;, &quot;async-lock&quot;, &quot;async-process&quot;, &quot;async-task&quot;, &quot;blocking&quot;, &quot;blocking-api&quot;, &quot;bus-impl&quot;, &quot;camino&quot;, &quot;chrono&quot;, &quot;default&quot;, &quot;heapless&quot;, &quot;option-as-array&quot;, &quot;p2p&quot;, &quot;serde_bytes&quot;, &quot;time&quot;, &quot;tokio&quot;, &quot;tokio-vsock&quot;, &quot;url&quot;, &quot;uuid&quot;, &quot;vsock&quot;))&#x27; -C metadata=78ec44c7baf73543 -C extra-filename=-6c0776584c9aba24 --out-dir /build/source/target/release/deps -C linker=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc -C strip=debuginfo -L dependency=/build/source/target/release/deps --extern async_broadcast=/build/source/target/release/deps/libasync_broadcast-40f54e9fba01a8b5.rmeta --extern async_trait=/build/source/target/release/deps/libasync_trait-dfb79568dc4d914a.so --extern enumflags2=/build/source/target/release/deps/libenumflags2-22ca519bbab9118e.rmeta --extern event_listener=/build/source/target/release/deps/libevent_listener-287e0ff34a9045a4.rmeta --extern futures_core=/build/source/target/release/deps/libfutures_core-ab9bdcfbd439b1ab.rmeta --extern futures_lite=/build/source/target/release/deps/libfutures_lite-317f2eea993a2236.rmeta --extern hex=/build/source/target/release/deps/libhex-21480f552edf865d.rmeta --extern nix=/build/source/target/release/deps/libnix-80faa36b0aa51a67.rmeta --extern ordered_stream=/build/source/target/release/deps/libordered_stream-59947f298baaf54b.rmeta --extern serde=/build/source/target/release/deps/libserde-19748152ad7d429c.rmeta --extern serde_repr=/build/source/target/release/deps/libserde_repr-ae1b05d07055da47.so --extern static_assertions=/build/source/target/release/deps/libstatic_assertions-bb1e3760d05062f9.rmeta --extern tokio=/build/source/target/release/deps/libtokio-b525a5224c578df2.rmeta --extern tracing=/build/source/target/release/deps/libtracing-084116ee451f0b0a.rmeta --extern winnow=/build/source/target/release/deps/libwinnow-1baa4917a9a8c939.rmeta --extern xdg_home=/build/source/target/release/deps/libxdg_home-32560286fe9dcd7f.rmeta --extern zbus_macros=/build/source/target/release/deps/libzbus_macros-424eb0961f113b36.so --extern zbus_names=/build/source/target/release/deps/libzbus_names-42c278496d037ad0.rmeta --extern zvariant=/build/source/target/release/deps/libzvariant-9f206edc9f6246f1.rmeta --cap-lints allow -Cforce-frame-pointers=yes` (signal: 11, SIGSEGV: invalid memory reference)
warning: build failed, waiting for other jobs to finish...
FAILED: [code=101] src/televido
/nix/store/xlli1a8m35h5kwavjajnp6nl90xmjgcx-cargo-1.94.0/bin/cargo build --manifest-path /build/source/Cargo.toml --release &amp;&amp; cp /build/source/target/release/televido src/televido
ninja: build stopped: subcommand failed.</pre>
