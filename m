From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.7.13 -> 2.7.14
Date: Mon, 04 May 2026 03:19:05 +0000
Message-ID: <515766.c4367968867@nixpkgs.nixlore.dev>
In-Reply-To: <515766@nixpkgs.nixlore.dev>
References: <515766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515766#issuecomment-4367968867
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515766 -p deno`
Commit: [`b698aeff88422227fb5dcc3b1554988cfea4ea6a`](https://github.com/NixOS/nixpkgs/commit/b698aeff88422227fb5dcc3b1554988cfea4ea6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b698aeff88422227fb5dcc3b1554988cfea4ea6a..pull/515766/head))
Merge: [`e071115248e4341c437e2eacf218ed83b86317d9`](https://github.com/NixOS/nixpkgs/commit/e071115248e4341c437e2eacf218ed83b86317d9)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/25290846388

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- deno

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- deno

---

Error logs: `aarch64-darwin`

deno
<pre>test runtime::tests::snapshot::test_snapshot_callbacks ... ok(B
test runtime::tests::snapshot::es_snapshot ... ok(B
test runtime::tests::snapshot::test_snapshot_creator ... ok(B
test runtime::tests::snapshot::will_snapshot ... ok(B
test runtime::tests::snapshot::test_snapshot_creator_warmup ... ok(B
test source_map::tests::test_source_map_relative_path_existing_file ... ok(B
test source_map::tests::test_source_map_relative_path_nonexistent_file ... ok(B
test source_map::tests::test_source_mapper ... ok(B
test tasks::tests::test_spawner_parallel ... ok(B
test tasks::tests::test_spawner_serial ... ok(B
test tests::located_script_name ... ok(B
test uv_compat::tests::check_fires_callback ... ok(B
test uv_compat::tests::close_check_handle ... ok(B
test uv_compat::tests::close_fires_callback ... ok(B
deno_core-3148741efe31b6ec(13799,0x16c2d7000) malloc: *** error for object 0x600000372980: pointer being freed was not allocated
deno_core-3148741efe31b6ec(13799,0x16c2d7000) malloc: *** set a breakpoint in malloc_error_break to debug
error: test failed, to rerun pass `-p deno_core --lib`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-26794-522493937/source/target/aarch64-apple-darwin/release/deps/deno_core-3148741efe31b6ec &#x27;--skip=check::ts_no_recheck_on_redirect&#x27; &#x27;--skip=js_unit_tests::quic_test&#x27; &#x27;--skip=js_unit_tests::net_test&#x27; &#x27;--skip=node_unit_tests::http_test&#x27; &#x27;--skip=node_unit_tests::http2_test&#x27; &#x27;--skip=node_unit_tests::net_test&#x27; &#x27;--skip=node_unit_tests::tls_test&#x27; &#x27;--skip=npm::lock_file_lock_write&#x27; &#x27;--skip=js_unit_tests::webgpu_test&#x27; &#x27;--skip=js_unit_tests::jupyter_test&#x27; &#x27;--skip=specs::permission::proc_self_fd&#x27; &#x27;--skip=init::init_subcommand_serve&#x27; &#x27;--skip=serve::deno_serve_parallel&#x27; &#x27;--skip=js_unit_tests::stat_test&#x27; &#x27;--skip=repl::pty_complete_imports&#x27; &#x27;--skip=repl::pty_complete_expression&#x27; &#x27;--skip=repl::pty_complete_imports_no_panic_empty_specifier&#x27; &#x27;--skip=js_unit_tests::serve_test&#x27; &#x27;--skip=js_unit_tests::fetch_test&#x27; &#x27;--skip=upgrade::upgrade_prompt&#x27; &#x27;--skip=upgrade::upgrade_invalid_lockfile&#x27; &#x27;--skip=node_unit_tests::process_test&#x27; --skip=sqlite_extension_test &#x27;--skip=tests::test_rebuild_async_stubs&#x27; &#x27;--skip=external::tests::test_external_deref_after_take&#x27; &#x27;--skip=shared_library_tests::macos_shared_libraries&#x27; --skip=watcher &#x27;--skip=node_unit_tests::_fs_watch_test&#x27; &#x27;--skip=js_unit_tests::fs_events_test&#x27; &#x27;--skip=js_unit_tests::utime_test&#x27;` (signal: 6, SIGABRT: process abort signal)</pre>
