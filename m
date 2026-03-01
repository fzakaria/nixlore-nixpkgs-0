From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] turbo-unwrapped: 2.7.6 -> 2.8.12
Date: Sun, 01 Mar 2026 19:54:42 +0000
Message-ID: <495585.r3873324842@nixpkgs.nixlore.dev>
In-Reply-To: <495585@nixpkgs.nixlore.dev>
References: <495585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495585#pullrequestreview-3873324842
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495585`
Commit: [`7f6dac33b90d443f2dafeef29a8ae77bb61faa08`](https://github.com/NixOS/nixpkgs/commit/7f6dac33b90d443f2dafeef29a8ae77bb61faa08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f6dac33b90d443f2dafeef29a8ae77bb61faa08..pull/495585/head))
Merge: [`e485680f4ac4ecb65bbb01dcdbf717f1932b1206`](https://github.com/NixOS/nixpkgs/commit/e485680f4ac4ecb65bbb01dcdbf717f1932b1206)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/22550727311

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- perses
- perses.cue
- turbo
- turbo-unwrapped

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495585`
Commit: [`7f6dac33b90d443f2dafeef29a8ae77bb61faa08`](https://github.com/NixOS/nixpkgs/commit/7f6dac33b90d443f2dafeef29a8ae77bb61faa08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f6dac33b90d443f2dafeef29a8ae77bb61faa08..pull/495585/head))
Merge: [`e485680f4ac4ecb65bbb01dcdbf717f1932b1206`](https://github.com/NixOS/nixpkgs/commit/e485680f4ac4ecb65bbb01dcdbf717f1932b1206)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/22550444665

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gitbutler

  :white_check_mark: 4 packages built:

- perses
- perses.cue
- turbo
- turbo-unwrapped

---

Error logs: `aarch64-linux`

gitbutler
<pre>   Compiling but-api v0.0.0 (/build/source/crates/but-api)
   Compiling tauri-plugin-single-instance v2.3.2
   Compiling gitbutler-watcher v0.0.0 (/build/source/crates/gitbutler-watcher)
   Compiling but-bot v0.1.0 (/build/source/crates/but-bot)
   Compiling tracing-appender v0.2.3
   Compiling tracing-forest v0.2.0
warning: unused import: `env`
  --&gt; crates/gitbutler-tauri/src/main.rs:21:56
   |
21 |     action, askpass, bot, cli, commands, config, diff, env, forge, github, logs, menu, modes, open,
   |                                                        ^^^
   |
   = note: `#[warn(unused_imports)]` (part of `#[warn(unused)]`) on by default

warning: `gitbutler-tauri` (bin &quot;gitbutler-tauri&quot;) generated 1 warning (run `cargo fix --bin &quot;gitbutler-tauri&quot;` to apply 1 suggestion)
error: could not compile `gitbutler-tauri` (bin &quot;gitbutler-tauri&quot;); 1 warning emitted

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name gitbutler_tauri --edition=2021 crates/gitbutler-tauri/src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=s -C lto -C codegen-units=1 -C debuginfo=2 &#x27;--deny=clippy::perf&#x27; &#x27;--deny=clippy::correctness&#x27; &#x27;--deny=clippy::all&#x27; --cfg &#x27;feature=&quot;custom-protocol&quot;&#x27; --cfg &#x27;feature=&quot;default&quot;&#x27; --cfg &#x27;feature=&quot;devtools&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;custom-protocol&quot;, &quot;default&quot;, &quot;devtools&quot;, &quot;error-context&quot;, &quot;windows&quot;))&#x27; -C metadata=d12b40e505fb45c6 -C extra-filename=-21f4355c0d20824a --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/90dbyj20vchd0glhaqwcq1cjm3kvqxpg-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-b176dbb7d350504f.rlib --extern but_action=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_action-5d60139728ddcff4.rlib --extern but_api=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_api-b53de1f5c54d2155.rlib --extern but_bot=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_bot-c95ec818c2f8fb87.rlib --extern but_core=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_core-82aea9da54c27f2c.rlib --extern but_db=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_db-83701a86317de5a1.rlib --extern but_graph=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_graph-f8baa699dd6031ac.rlib --extern but_hunk_assignment=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_hunk_assignment-6936099c691b0c9f.rlib --extern but_hunk_dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_hunk_dependency-f292706471f3585e.rlib --extern but_path=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_path-4aecdcb4884f59d1.rlib --extern but_rules=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_rules-1a080bd0d6c5d17d.rlib --extern but_settings=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_settings-df7d8676239f91fe.rlib --extern but_workspace=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_workspace-fec203e439465f46.rlib --extern console_subscriber=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libconsole_subscriber-e8e4dfb1ec51340d.rlib --extern dirs=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libdirs-8baae346e1c5b1ae.rlib --extern git2=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgit2-4dac13638dc95f24.rlib --extern gitbutler_branch=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_branch-4635b79832148380.rlib --extern gitbutler_branch_actions=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_branch_actions-3ce07e2c0a0c5ca5.rlib --extern gitbutler_command_context=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_command_context-afa814f6512336b6.rlib --extern gitbutler_diff=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_diff-78e636632048df57.rlib --extern gitbutler_edit_mode=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_edit_mode-2741eba7278cb4de.rlib --extern gitbutler_error=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_error-1cd7da8af79a808b.rlib --extern gitbutler_feedback=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_feedback-478676130b3eb9ca.rlib --extern gitbutler_forge=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_forge-a29c6e8bd744507e.rlib --extern gitbutler_id=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_id-fe423685d6532503.rlib --extern gitbutler_operating_modes=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_operating_modes-3e63118e7e49290b.rlib --extern gitbutler_oplog=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_oplog-25182949b78f51a4.rlib --extern gitbutler_oxidize=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_oxidize-0034e029a9fe5f0a.rlib --extern gitbutler_project=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_project-6e4a926aec14d9cd.rlib --extern gitbutler_reference=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_reference-79c24ef6e6baf448.rlib --extern gitbutler_repo=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_repo-2f2463a556af292a.rlib --extern gitbutler_repo_actions=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_repo_actions-60c98bc8bc7d7125.rlib --extern gitbutler_secret=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_secret-97de050b249e6ce5.rlib --extern gitbutler_stack=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_stack-f9d49f657019e6eb.rlib --extern gitbutler_sync=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_sync-2bf3a22e009d53f9.rlib --extern gitbutler_tauri=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_tauri.rlib --extern gitbutler_user=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_user-21b5d31a72151ee6.rlib --extern gitbutler_watcher=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_watcher-2c6dfd7419f37279.rlib --extern gix=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgix-90849315aefdb3d7.rlib --extern log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liblog-65063ed13d05b6fd.rlib --extern open=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libopen-c8dfaa6656c9e9d2.rlib --extern parking_lot=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libparking_lot-2cf16668147425da.rlib --extern reqwest=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libreqwest-c25840ed032f4cb7.rlib --extern serde=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde-41ae3ce4b8af8e3a.rlib --extern serde_error=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_error-dd35887b09deb819.rlib --extern serde_json=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-5fac0899fe88a388.rlib --extern tauri=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri-bbeed624327f344a.rlib --extern tauri_plugin_clipboard_manager=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_clipboard_manager-b5e78923af3f885c.rlib --extern tauri_plugin_dialog=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_dialog-f3040b5a5e343bb7.rlib --extern tauri_plugin_fs=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_fs-8361e02dccbf2de4.rlib --extern tauri_plugin_http=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_http-ce3b3510ace0cfec.rlib --extern tauri_plugin_log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_log-b15cf4e011e2c95a.rlib --extern tauri_plugin_os=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_os-a4ae543dcd43bc0a.rlib --extern tauri_plugin_process=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_process-3b4137f40e48f4e8.rlib --extern tauri_plugin_shell=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_shell-b5a2e4ecd6bdb505.rlib --extern tauri_plugin_single_instance=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_single_instance-6f6207bf2255a68b.rlib --extern tauri_plugin_store=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_store-7a9ca31593763eee.rlib --extern tauri_plugin_updater=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_updater-4b5232df97ee3fb2.rlib --extern tauri_plugin_window_state=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_window_state-b683b71456f49a70.rlib --extern tokio=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtokio-e1a29a9dd9c9473f.rlib --extern tracing=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing-fdb530e048add928.rlib --extern tracing_appender=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_appender-bde76adbf3d86786.rlib --extern tracing_forest=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_forest-db54c911f4b54965.rlib --extern tracing_subscriber=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_subscriber-e5c13c23e3b29354.rlib --extern url=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liburl-31e040d8602d5663.rlib --cfg tokio_unstable -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-9bd711b61cead3f9/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libssh2-sys-eb0298aa54175ad9/out/build -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/curl-sys-9dcb8a904519c9db/out/build -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libsqlite3-sys-0b07a07f47fae3cc/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/lzma-sys-40cf52c4d4577b8a/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/zstd-sys-5a74de6f6ab95491/out -L native=/nix/store/avdwa9rdrfhq29s7pnqr32iyfx82b5i3-openssl-3.6.1/lib -L native=/nix/store/pqs77wvmprygb29wy4s6ahi5cirw23a3-libgit2-1.9.2-lib/lib -L native=/nix/store/046lzpf3pxmv5mmvmlkf9vpcpqp0kmnm-zlib-1.3.1/lib -L native=/nix/store/wkxl921kawz5pdw7k5p45k8kk7wxw5iy-dbus-1.14.10-lib/lib -L native=/nix/store/3mq0snz6k3z8n0f43prps9i9lkd58xag-bzip2-1.0.8/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/0wgmdp715pp2sjzp5q7lf76w5gj8p3x2-at-spi2-core-2.58.2/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/wpgyl6k7nhvpi7k20zci4c0s4qd7yfdn-cairo-1.18.4/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/wpgyl6k7nhvpi7k20zci4c0s4qd7yfdn-cairo-1.18.4/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/cp3p425386h6mp1zdi7bpa023m9p3ahg-gdk-pixbuf-2.44.4/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/cp3p425386h6mp1zdi7bpa023m9p3ahg-gdk-pixbuf-2.44.4/lib -L native=/nix/store/wpgyl6k7nhvpi7k20zci4c0s4qd7yfdn-cairo-1.18.4/lib -L native=/nix/store/59ggszrflgz7v0b7g5i36yni1psih1d6-pango-1.57.0/lib -L native=/nix/store/3jbgsmkrk8m9cpfpxby15gdldx9b7d7y-harfbuzz-12.1.0/lib -L native=/nix/store/lq1rvrcks7f4v9p2agmsb4amwz83r62d-gtk+3-3.24.51/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/59ggszrflgz7v0b7g5i36yni1psih1d6-pango-1.57.0/lib -L native=/nix/store/3jbgsmkrk8m9cpfpxby15gdldx9b7d7y-harfbuzz-12.1.0/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/cp3p425386h6mp1zdi7bpa023m9p3ahg-gdk-pixbuf-2.44.4/lib -L native=/nix/store/wpgyl6k7nhvpi7k20zci4c0s4qd7yfdn-cairo-1.18.4/lib -L native=/nix/store/59ggszrflgz7v0b7g5i36yni1psih1d6-pango-1.57.0/lib -L native=/nix/store/3jbgsmkrk8m9cpfpxby15gdldx9b7d7y-harfbuzz-12.1.0/lib -L native=/nix/store/lq1rvrcks7f4v9p2agmsb4amwz83r62d-gtk+3-3.24.51/lib -L native=/nix/store/0wgmdp715pp2sjzp5q7lf76w5gj8p3x2-at-spi2-core-2.58.2/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/cp3p425386h6mp1zdi7bpa023m9p3ahg-gdk-pixbuf-2.44.4/lib -L native=/nix/store/wpgyl6k7nhvpi7k20zci4c0s4qd7yfdn-cairo-1.18.4/lib -L native=/nix/store/59ggszrflgz7v0b7g5i36yni1psih1d6-pango-1.57.0/lib -L native=/nix/store/3jbgsmkrk8m9cpfpxby15gdldx9b7d7y-harfbuzz-12.1.0/lib -L native=/nix/store/lq1rvrcks7f4v9p2agmsb4amwz83r62d-gtk+3-3.24.51/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/sqx8zdjqjnpz09pf1jk0a074niw5n2hj-webkitgtk-2.50.5+abi=4.1/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/vpnkasq90y7b7g1mxhr5nmh76w6nmzb2-libsoup-3.6.5/lib -L native=/nix/store/b4j2bl763p0hi4a33qvgkls58bm6ih5x-glib-2.86.3/lib -L native=/nix/store/cp3p425386h6mp1zdi7bpa023m9p3ahg-gdk-pixbuf-2.44.4/lib -L native=/nix/store/wpgyl6k7nhvpi7k20zci4c0s4qd7yfdn-cairo-1.18.4/lib -L native=/nix/store/59ggszrflgz7v0b7g5i36yni1psih1d6-pango-1.57.0/lib -L native=/nix/store/3jbgsmkrk8m9cpfpxby15gdldx9b7d7y-harfbuzz-12.1.0/lib -L native=/nix/store/sqx8zdjqjnpz09pf1jk0a074niw5n2hj-webkitgtk-2.50.5+abi=4.1/lib -L native=/nix/store/lq1rvrcks7f4v9p2agmsb4amwz83r62d-gtk+3-3.24.51/lib -L native=/nix/store/0wgmdp715pp2sjzp5q7lf76w5gj8p3x2-at-spi2-core-2.58.2/lib -L native=/nix/store/vpnkasq90y7b7g1mxhr5nmh76w6nmzb2-libsoup-3.6.5/lib --cfg desktop --check-cfg &#x27;cfg(desktop)&#x27; --check-cfg &#x27;cfg(mobile)&#x27; --check-cfg &#x27;cfg(dev)&#x27;` (signal: 9, SIGKILL: kill)
       Error failed to build app: failed to build app</pre>

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
