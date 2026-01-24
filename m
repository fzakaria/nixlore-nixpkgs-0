From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo-unwrapped: 2.7.3 -> 2.7.6, adopt
Date: Sat, 24 Jan 2026 23:06:17 +0000
Message-ID: <480028.c3795678653@nixpkgs.nixlore.dev>
In-Reply-To: <480028@nixpkgs.nixlore.dev>
References: <480028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480028#issuecomment-3795678653
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480028`
Commit: [`b5ee38fdee2f3a581b27d553df0787825b1303c0`](https://github.com/NixOS/nixpkgs/commit/b5ee38fdee2f3a581b27d553df0787825b1303c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5ee38fdee2f3a581b27d553df0787825b1303c0..pull/480028/head))
Merge: [`565f2c76ca50ff02ed263230c92348d58eb06518`](https://github.com/NixOS/nixpkgs/commit/565f2c76ca50ff02ed263230c92348d58eb06518)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21320339966

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480028-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wkzdmir9mybpcq01hq63zlsjz8ippin1-gitbutler-0.15.10 \
  /nix/store/zpzrdpjr3jgihnl6pmihx6vrj1mqqba1-modrinth-app-unwrapped-0.10.26 \
  /nix/store/zg3rdwvvf8qqw9a2bmynr2s884280cv3-modrinth-app-0.10.26 \
  /nix/store/qhzz812vhlakisi56m3xq249byhxwm52-perses-0.52.0 \
  /nix/store/5df1pl9d77z9hmxa29hzlmkcyvmnbrsk-perses-0.52.0-cue \
  /nix/store/1iqh4cpgy6qyzwlfilmzk5d59slgq507-turbo-unwrapped-2.7.5 \
  /nix/store/4p8bdf4kypv8nzrsnj3i5lbxlbx5khl6-turbo-2.7.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480028-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ias3azw4idar6yk3l3j9bkyc187if7xm-perses-0.52.0 \
  /nix/store/0zy9i2jnn7mg873jk22vcrz8aq10nibs-perses-0.52.0-cue \
  /nix/store/xw2xg18d1fn1r7zj7vvhn48rf770fgjv-turbo-2.7.5 \
  /nix/store/ahl1r8w6hmyn2667dxpzhpb9r4fyznm9-turbo-unwrapped-2.7.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480028-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dpwkkb47y5982m247sxx45pbzvl6ar26-gitbutler-0.15.10 \
  /nix/store/vfnd4kc7xsjx6zcgzydh0xim4kfmr5xp-perses-0.52.0 \
  /nix/store/20fzvjahnygjj19v9nf4b4sxllxyngxl-perses-0.52.0-cue \
  /nix/store/jb8xrbck5sc025hmcv7d1528ml6256z4-turbo-unwrapped-2.7.5 \
  /nix/store/22cbwcgwkxqgg80kv59b9wkpzgz8zypc-turbo-2.7.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480028-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x0cyys0xv9by5r8y85bwzijgdl9y3b24-gitbutler-0.15.10 \
  /nix/store/0qs77fd9dn78qssd0xykn1hlk0xr7ww4-perses-0.52.0 \
  /nix/store/ycslgcpbq4fdxgpngx1sgyhwm7kj638r-perses-0.52.0-cue \
  /nix/store/jvihxp97hv152gkk0qywr9fckzh98a8j-turbo-2.7.5 \
  /nix/store/njqv91wsfz6pqkdc2q3yl5g00cipbgag-turbo-unwrapped-2.7.5
```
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
   Compiling but-bot v0.1.0 (/build/source/crates/but-bot)
   Compiling gitbutler-watcher v0.0.0 (/build/source/crates/gitbutler-watcher)
   Compiling tracing-appender v0.2.3
   Compiling tracing-forest v0.2.0
warning: unused import: `env`
  --&gt; crates/gitbutler-tauri/src/main.rs:21:56
   |
21 |     action, askpass, bot, cli, commands, config, diff, env, forge, github, logs, menu, modes, open,
   |                                                        ^^^
   |
   = note: `#[warn(unused_imports)]` (part of `#[warn(unused)]`) on by default

warning: `gitbutler-tauri` (bin &quot;gitbutler-tauri&quot;) generated 1 warning (run `cargo fix --bin &quot;gitbutler-tauri&quot; -p gitbutler-tauri` to apply 1 suggestion)
error: could not compile `gitbutler-tauri` (bin &quot;gitbutler-tauri&quot;); 1 warning emitted

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name gitbutler_tauri --edition=2021 crates/gitbutler-tauri/src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=s -C lto -C codegen-units=1 -C debuginfo=2 &#x27;--deny=clippy::perf&#x27; &#x27;--deny=clippy::correctness&#x27; &#x27;--deny=clippy::all&#x27; --cfg &#x27;feature=&quot;custom-protocol&quot;&#x27; --cfg &#x27;feature=&quot;default&quot;&#x27; --cfg &#x27;feature=&quot;devtools&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;custom-protocol&quot;, &quot;default&quot;, &quot;devtools&quot;, &quot;error-context&quot;, &quot;windows&quot;))&#x27; -C metadata=256d428a1214ce9d -C extra-filename=-b6055947fdea1757 --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-c2c03cabc5564a29.rlib --extern but_action=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_action-60c37a110ea6c5dd.rlib --extern but_api=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_api-47d1f1a9df3d52fd.rlib --extern but_bot=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_bot-4b58671a44e93cff.rlib --extern but_core=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_core-099941eea8cb7e91.rlib --extern but_db=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_db-ba5f2a180a35ac61.rlib --extern but_graph=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_graph-795986b39f704b49.rlib --extern but_hunk_assignment=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_hunk_assignment-9ed1fb22e820ff09.rlib --extern but_hunk_dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_hunk_dependency-7afe411808875323.rlib --extern but_path=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_path-568b625d73616fbc.rlib --extern but_rules=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_rules-9bb67a99851ce1e5.rlib --extern but_settings=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_settings-4b33d4f4eb159d87.rlib --extern but_workspace=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbut_workspace-c63816bbbccf0ea3.rlib --extern console_subscriber=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libconsole_subscriber-21a923e85642b004.rlib --extern dirs=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libdirs-e8b3489ebfb7adcc.rlib --extern git2=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgit2-57e6dfe53b34cdc5.rlib --extern gitbutler_branch=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_branch-d1eda93f694a3b0a.rlib --extern gitbutler_branch_actions=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_branch_actions-716f058d88b326bc.rlib --extern gitbutler_command_context=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_command_context-f995c567a9527dfa.rlib --extern gitbutler_diff=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_diff-856ca3343615e07a.rlib --extern gitbutler_edit_mode=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_edit_mode-630db8d93a346ee3.rlib --extern gitbutler_error=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_error-f4779bcc93486669.rlib --extern gitbutler_feedback=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_feedback-5c0413a121ad2e2b.rlib --extern gitbutler_forge=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_forge-b70ff5a3bdcf8d8e.rlib --extern gitbutler_id=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_id-309a2b72657b94c8.rlib --extern gitbutler_operating_modes=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_operating_modes-2aa66f2fc9888a48.rlib --extern gitbutler_oplog=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_oplog-226e0bffad8ccd0c.rlib --extern gitbutler_oxidize=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_oxidize-508f2189363babd0.rlib --extern gitbutler_project=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_project-32f2584b654ab67a.rlib --extern gitbutler_reference=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_reference-1e6d491381e53034.rlib --extern gitbutler_repo=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_repo-e2a26a8e6dbac3a9.rlib --extern gitbutler_repo_actions=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_repo_actions-97d0c244c611bcc1.rlib --extern gitbutler_secret=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_secret-3aae959a418bd331.rlib --extern gitbutler_stack=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_stack-414c36d309b742cc.rlib --extern gitbutler_sync=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_sync-798051f6573c597f.rlib --extern gitbutler_tauri=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_tauri.rlib --extern gitbutler_user=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_user-2d4fee31c224b6e9.rlib --extern gitbutler_watcher=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgitbutler_watcher-751e9a7d6cf1450b.rlib --extern gix=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgix-1973460096a97ec6.rlib --extern log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liblog-8f10dbe6d7cdf189.rlib --extern open=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libopen-e95a6c46b9f47c76.rlib --extern parking_lot=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libparking_lot-a5ad4b0c66f814de.rlib --extern reqwest=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libreqwest-959c09be230c2551.rlib --extern serde=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde-7b511df0257a0149.rlib --extern serde_error=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_error-561c1632dcb343e4.rlib --extern serde_json=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-105eac5dbbeef95b.rlib --extern tauri=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri-c58935bc885c7680.rlib --extern tauri_plugin_clipboard_manager=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_clipboard_manager-d8d100fd21e0e732.rlib --extern tauri_plugin_dialog=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_dialog-5db562f49270e057.rlib --extern tauri_plugin_fs=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_fs-b86bd22e6d67fb85.rlib --extern tauri_plugin_http=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_http-612424ab6bab939b.rlib --extern tauri_plugin_log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_log-a0119e74d5cd734c.rlib --extern tauri_plugin_os=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_os-c786f1acfdc4a669.rlib --extern tauri_plugin_process=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_process-4328fbc1194e615f.rlib --extern tauri_plugin_shell=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_shell-e5d24a606c569c69.rlib --extern tauri_plugin_single_instance=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_single_instance-d87c8b529f28bad8.rlib --extern tauri_plugin_store=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_store-f877ac214cb2528a.rlib --extern tauri_plugin_updater=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_updater-06ef5ac24c1cd035.rlib --extern tauri_plugin_window_state=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtauri_plugin_window_state-8be596412b063408.rlib --extern tokio=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtokio-7e247b608911db9e.rlib --extern tracing=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing-50ca2ea74408479f.rlib --extern tracing_appender=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_appender-4c54317b263c7dba.rlib --extern tracing_forest=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_forest-a92e74ab5dc5863c.rlib --extern tracing_subscriber=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_subscriber-286cc61cc7195e6a.rlib --extern url=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liburl-9346cad4608200a6.rlib --cfg tokio_unstable -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-2235bf4184c57b7b/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libssh2-sys-42f7cc9cb4f3a00c/out/build -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/curl-sys-8640e5211887ba59/out/build -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libsqlite3-sys-49fdce2f536a54d9/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/lzma-sys-37a53ef6a0df2436/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/zstd-sys-b78298211fd5df38/out -L native=/nix/store/hw4x8wh7fpipsqc96icii9s3pvndxc1v-openssl-3.6.0/lib -L native=/nix/store/1hvrkjq5j5fjax5h468ip08m9kfs5mx4-libgit2-1.9.2-lib/lib -L native=/nix/store/dmd0z39kxj3bgp9gppvp8535hd1slajq-zlib-1.3.1/lib -L native=/nix/store/ggxnvd76s798lkpmlssi2gz4ks5nfsdf-dbus-1.14.10-lib/lib -L native=/nix/store/ilpbfm149dh2m4plzx94irdi56qw3nz9-bzip2-1.0.8/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/qm5zgfzrxqx6ba0wnyv30hbywf0hv4xx-at-spi2-core-2.58.2/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/kd0dz6zdcfgb58ajfk1gs12jv4s4h1sy-cairo-1.18.4/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/kd0dz6zdcfgb58ajfk1gs12jv4s4h1sy-cairo-1.18.4/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/g23f1psgw5ljv16x8s965wv9x14kazjv-gdk-pixbuf-2.44.4/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/g23f1psgw5ljv16x8s965wv9x14kazjv-gdk-pixbuf-2.44.4/lib -L native=/nix/store/kd0dz6zdcfgb58ajfk1gs12jv4s4h1sy-cairo-1.18.4/lib -L native=/nix/store/jcf6dkbgar61fdmfj7kgxccj419cxbha-pango-1.57.0/lib -L native=/nix/store/y3vzypvgi08s7f65rllm66k1k96k4h1j-harfbuzz-12.3.0/lib -L native=/nix/store/s7wfhgk2kn469a3cr9dvrkfdzlnc7nkh-gtk+3-3.24.51/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/jcf6dkbgar61fdmfj7kgxccj419cxbha-pango-1.57.0/lib -L native=/nix/store/y3vzypvgi08s7f65rllm66k1k96k4h1j-harfbuzz-12.3.0/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/g23f1psgw5ljv16x8s965wv9x14kazjv-gdk-pixbuf-2.44.4/lib -L native=/nix/store/kd0dz6zdcfgb58ajfk1gs12jv4s4h1sy-cairo-1.18.4/lib -L native=/nix/store/jcf6dkbgar61fdmfj7kgxccj419cxbha-pango-1.57.0/lib -L native=/nix/store/y3vzypvgi08s7f65rllm66k1k96k4h1j-harfbuzz-12.3.0/lib -L native=/nix/store/s7wfhgk2kn469a3cr9dvrkfdzlnc7nkh-gtk+3-3.24.51/lib -L native=/nix/store/qm5zgfzrxqx6ba0wnyv30hbywf0hv4xx-at-spi2-core-2.58.2/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/g23f1psgw5ljv16x8s965wv9x14kazjv-gdk-pixbuf-2.44.4/lib -L native=/nix/store/kd0dz6zdcfgb58ajfk1gs12jv4s4h1sy-cairo-1.18.4/lib -L native=/nix/store/jcf6dkbgar61fdmfj7kgxccj419cxbha-pango-1.57.0/lib -L native=/nix/store/y3vzypvgi08s7f65rllm66k1k96k4h1j-harfbuzz-12.3.0/lib -L native=/nix/store/s7wfhgk2kn469a3cr9dvrkfdzlnc7nkh-gtk+3-3.24.51/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/h8ss505fpwbj96lszr0kbwfhhf63q2pj-webkitgtk-2.50.4+abi=4.1/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/l4ll00avir63knggly1gi1w8hskc3rb0-libsoup-3.6.5/lib -L native=/nix/store/szgf4jakwi500f44yq5xbrm67g47siyf-glib-2.86.3/lib -L native=/nix/store/g23f1psgw5ljv16x8s965wv9x14kazjv-gdk-pixbuf-2.44.4/lib -L native=/nix/store/kd0dz6zdcfgb58ajfk1gs12jv4s4h1sy-cairo-1.18.4/lib -L native=/nix/store/jcf6dkbgar61fdmfj7kgxccj419cxbha-pango-1.57.0/lib -L native=/nix/store/y3vzypvgi08s7f65rllm66k1k96k4h1j-harfbuzz-12.3.0/lib -L native=/nix/store/h8ss505fpwbj96lszr0kbwfhhf63q2pj-webkitgtk-2.50.4+abi=4.1/lib -L native=/nix/store/s7wfhgk2kn469a3cr9dvrkfdzlnc7nkh-gtk+3-3.24.51/lib -L native=/nix/store/qm5zgfzrxqx6ba0wnyv30hbywf0hv4xx-at-spi2-core-2.58.2/lib -L native=/nix/store/l4ll00avir63knggly1gi1w8hskc3rb0-libsoup-3.6.5/lib --cfg desktop --check-cfg &#x27;cfg(desktop)&#x27; --check-cfg &#x27;cfg(mobile)&#x27; --check-cfg &#x27;cfg(dev)&#x27;` (signal: 9, SIGKILL: kill)
       Error failed to build app: failed to build app</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- gitbutler
- perses
- perses.cue
- turbo
- turbo-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- gitbutler
- perses
- perses.cue
- turbo
- turbo-unwrapped
