From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.231.2 -> 0.232.2
Date: Thu, 16 Apr 2026 17:20:53 +0000
Message-ID: <510555.c4262064746@nixpkgs.nixlore.dev>
In-Reply-To: <510555@nixpkgs.nixlore.dev>
References: <510555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510555#issuecomment-4262064746
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510555`
Commit: [`8deccdeafb34c432178147338b61ed003131a64d`](https://github.com/NixOS/nixpkgs/commit/8deccdeafb34c432178147338b61ed003131a64d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8deccdeafb34c432178147338b61ed003131a64d..pull/510555/head))
Merge: [`13dd63f626437e18c251652e9458b63ef6911a1a`](https://github.com/NixOS/nixpkgs/commit/13dd63f626437e18c251652e9458b63ef6911a1a)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/24514931126

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- zed-editor
- zed-editor-fhs
- zed-editor.remote_server

---

Error logs: `x86_64-linux`

zed-editor
<pre>    [2026-04-16T16:34:38Z ERROR search::buffer_search] loading regex language

        Caused by:
            language not found
    [2026-04-16T16:34:38Z ERROR search::buffer_search] loading regex language

        Caused by:
            language not found

    thread &#x27;zed::open_listener::tests::test_e2e_prompt_user_picks_new_window&#x27; (37554) panicked at crates/zed/src/zed/open_listener.rs:2092:9:
    prompt should be shown
    note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

        PASS [   0.278s] zed::bin/zed zed::open_listener::tests::test_open_workspace_with_directory
------------
     Summary [   1.100s] 12/54 tests run: 10 passed, 2 failed, 1 skipped
        FAIL [   0.276s] zed::bin/zed zed::open_listener::tests::test_e2e_prompt_user_picks_existing_window
        FAIL [   0.262s] zed::bin/zed zed::open_listener::tests::test_e2e_prompt_user_picks_new_window
warning: 42/54 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
error: test run failed</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- zed-editor
- zed-editor-fhs
- zed-editor.remote_server

---

Error logs: `aarch64-linux`

zed-editor
<pre>   Compiling journal v0.1.0 (/build/source/crates/journal)
   Compiling install_cli v0.1.0 (/build/source/crates/install_cli)
   Compiling svg_preview v0.1.0 (/build/source/crates/svg_preview)
   Compiling miniprofiler_ui v0.1.0 (/build/source/crates/miniprofiler_ui)
   Compiling ui_prompt v0.1.0 (/build/source/crates/ui_prompt)
   Compiling language_extension v0.1.0 (/build/source/crates/language_extension)
   Compiling theme_extension v0.1.0 (/build/source/crates/theme_extension)
   Compiling debug_adapter_extension v0.1.0 (/build/source/crates/debug_adapter_extension)
   Compiling zlog_settings v0.1.0 (/build/source/crates/zlog_settings)
    Finished `release` profile [optimized + debuginfo] target(s) in 37m 41s
error: creating test list failed

Caused by:
  for `zed::bin/zed`, command `/build/source/target/aarch64-unknown-linux-gnu/release/deps/zed-53ca162d0e56c674 --list --format terse` exited with exit code 127
  --- stdout:

  --- stderr:
  /build/source/target/aarch64-unknown-linux-gnu/release/deps/zed-53ca162d0e56c674: error while loading shared libraries: libwebrtc.so: cannot open shared object file: No such file or directory

  ---</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- zed-editor
- zed-editor.remote_server

---

Error logs: `aarch64-darwin`

zed-editor
<pre>    [2026-04-16T17:20:01Z ERROR search::buffer_search] loading regex language

        Caused by:
            language not found
    [2026-04-16T17:20:01Z ERROR search::buffer_search] loading regex language

        Caused by:
            language not found

    thread &#x27;zed::open_listener::tests::test_e2e_prompt_user_picks_new_window&#x27; (622411) panicked at crates/zed/src/zed/open_listener.rs:2092:9:
    prompt should be shown
    note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

        PASS [   0.214s] zed::bin/zed zed::open_listener::tests::test_e2e_setting_already_configured_no_prompt
------------
     Summary [   0.889s] 11/59 tests run: 9 passed, 2 failed, 4 skipped
        FAIL [   0.239s] zed::bin/zed zed::open_listener::tests::test_e2e_prompt_user_picks_existing_window
        FAIL [   0.227s] zed::bin/zed zed::open_listener::tests::test_e2e_prompt_user_picks_new_window
warning: 48/59 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
error: test run failed</pre>
