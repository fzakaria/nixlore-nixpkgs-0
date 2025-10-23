From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdserve: 0.4.1 -> 0.5.0
Date: Thu, 23 Oct 2025 19:35:22 +0000
Message-ID: <455000.c3438795833@nixpkgs.nixlore.dev>
In-Reply-To: <455000@nixpkgs.nixlore.dev>
References: <455000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455000#issuecomment-3438795833
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455000`
Commit: [`3de5254b4bdafcc8f5f7a1fd05d334c9f6b30d17`](https://github.com/NixOS/nixpkgs/commit/3de5254b4bdafcc8f5f7a1fd05d334c9f6b30d17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3de5254b4bdafcc8f5f7a1fd05d334c9f6b30d17..pull/455000/head))
Merge: [`723011695593602746d19e6d2c61b4d645c2701b`](https://github.com/NixOS/nixpkgs/commit/723011695593602746d19e6d2c61b4d645c2701b)

Logs: https://github.com/vinnymeller/nixpkgs-review-gha/actions/runs/18759418886

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdserve

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mdserve

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mdserve

---

Error logs: `x86_64-darwin`

mdserve
<pre>---- test_directory_mode_websocket_file_modification stdout ----

thread &#x27;test_directory_mode_websocket_file_modification&#x27; panicked at tests/integration_test.rs:667:13:
Timeout waiting for WebSocket update after file modification
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_no_404_during_editor_save_sequence stdout ----

thread &#x27;test_no_404_during_editor_save_sequence&#x27; panicked at tests/integration_test.rs:862:5:
Should receive reload after save

failures:
    test_directory_mode_new_file_triggers_reload
    test_directory_mode_websocket_file_modification
    test_no_404_during_editor_save_sequence

test result: FAILED. 21 passed; 3 failed; 0 ignored; 0 measured; 1 filtered out; finished in 5.78s

error: test failed, to rerun pass `--test integration_test`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mdserve

---

Error logs: `aarch64-darwin`

mdserve
<pre>
---- test_directory_mode_new_file_triggers_reload stdout ----

thread &#x27;test_directory_mode_new_file_triggers_reload&#x27; panicked at tests/integration_test.rs:703:13:
Timeout waiting for WebSocket update after new file creation

---- test_no_404_during_editor_save_sequence stdout ----

thread &#x27;test_no_404_during_editor_save_sequence&#x27; panicked at tests/integration_test.rs:862:5:
Should receive reload after save

failures:
    test_directory_mode_new_file_triggers_reload
    test_directory_mode_websocket_file_modification
    test_no_404_during_editor_save_sequence

test result: FAILED. 21 passed; 3 failed; 0 ignored; 0 measured; 1 filtered out; finished in 5.71s

error: test failed, to rerun pass `--test integration_test`</pre>
