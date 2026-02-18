From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.6.9 -> 2.6.10
Date: Wed, 18 Feb 2026 13:16:27 +0000
Message-ID: <491454.c3920781822@nixpkgs.nixlore.dev>
In-Reply-To: <491454@nixpkgs.nixlore.dev>
References: <491454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491454#issuecomment-3920781822
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofalvai @06kellyjac @SuperSandro2000
```
error: Cannot build '/nix/store/jpbmpm028kc9zr7rll327xxp9fcandq2-deno-2.6.10.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/cl3mcfy47p00f21rwfsbacnnl4n41bpv-deno-2.6.10
       Last 25 log lines:
       >     --> cli/tools/upgrade.rs:1124:10
       >      |
       > 1123 | impl CheckVersionFile {
       >      | --------------------- associated items in this implementation
       > 1124 |   pub fn parse(content: String) -> Option<Self> {
       >      |          ^^^^^
       > ...
       > 1165 |   fn serialize(&self) -> String {
       >      |      ^^^^^^^^^
       > ...
       > 1176 |   fn with_last_prompt(self, dt: chrono::DateTime<chrono::Utc>) -> Self {
       >      |      ^^^^^^^^^^^^^^^^
       >
       > warning: `deno` (lib) generated 39 warnings (run `cargo fix --lib -p deno` to apply 4 suggestions)
       >     Finished `release` profile [optimized + debuginfo] target(s) in 12m 08s
       > Executing cargoInstallPostBuildHook
       > Finished cargoInstallPostBuildHook
       > Finished cargoBuildHook
       > buildPhase completed in 12 minutes 10 seconds
       > Running phase: checkPhase
       > Executing cargoCheckHook
       > cargoCheckHook flags: -j 32 --profile release --no-default-features --features=__vendored_zlib_ng --target x86_64-unknown-linux-gnu --offline --lib --test=integration_tests -- --skip=check::ts_no_recheck_on_redirect --skip=js_unit_tests::quic_test --skip=js_unit_tests::net_test --skip=node_unit_tests::http_test --skip=node_unit_tests::http2_test --skip=node_unit_tests::net_test --skip=node_unit_tests::tls_test --skip=npm::lock_file_lock_write --skip=js_unit_tests::webgpu_test --skip=js_unit_tests::jupyter_test --skip=specs::permission::proc_self_fd --skip=init::init_subcommand_serve --skip=serve::deno_serve_parallel --skip=js_unit_tests::stat_test --skip=repl::pty_complete_imports --skip=repl::pty_complete_expression --skip=repl::pty_complete_imports_no_panic_empty_specifier --skip=js_unit_tests::serve_test --skip=js_unit_tests::fetch_test --skip=upgrade::upgrade_prompt --skip=upgrade::upgrade_invalid_lockfile --skip=node_unit_tests::process_test --skip=sqlite_extension_test --skip=tests::test_userspace_resolver
       > error: no test target named `integration_tests` in default-run packages
       >
       > help: a target with a similar name exists: `integration_test`
       For full logs, run:
         nix log /nix/store/jpbmpm028kc9zr7rll327xxp9fcandq2-deno-2.6.10.drv
```
