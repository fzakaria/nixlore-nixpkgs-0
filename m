From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.57.0 -> 0.61.1
Date: Tue, 02 Jun 2026 16:19:17 +0000
Message-ID: <527191.c4604410531@nixpkgs.nixlore.dev>
In-Reply-To: <527191@nixpkgs.nixlore.dev>
References: <527191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527191#issuecomment-4604410531
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527191`
Commit: [`38984a272d36512fbd98b2812c7fa87a856ad167`](https://github.com/NixOS/nixpkgs/commit/38984a272d36512fbd98b2812c7fa87a856ad167) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38984a272d36512fbd98b2812c7fa87a856ad167..pull/527191/head))
Merge: [`941d4a8c8a3466b36e2acca337865515425198c5`](https://github.com/NixOS/nixpkgs/commit/941d4a8c8a3466b36e2acca337865515425198c5)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/26831326619

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

nono
<pre>failures:

---- sandbox_state::cap_file_validation_tests::test_acceptable_temp_roots_includes_var_folders_on_macos stdout ----

thread &#x27;sandbox_state::cap_file_validation_tests::test_acceptable_temp_roots_includes_var_folders_on_macos&#x27; (138261) panicked at crates/nono-cli/src/sandbox_state.rs:709:14:
canonicalize /var/folders: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- sandbox_state::cap_file_validation_tests::test_validate_rejects_path_outside_temp stdout ----

thread &#x27;sandbox_state::cap_file_validation_tests::test_validate_rejects_path_outside_temp&#x27; (138269) panicked at crates/nono-cli/src/sandbox_state.rs:785:9:
error should mention temp directory: Capability state file validation failed: failed to canonicalize path: Operation not permitted (os error 1)

failures:
    sandbox_state::cap_file_validation_tests::test_acceptable_temp_roots_includes_var_folders_on_macos
    sandbox_state::cap_file_validation_tests::test_validate_rejects_path_outside_temp

test result: FAILED. 1113 passed; 2 failed; 0 ignored; 0 measured; 6 filtered out; finished in 1.45s

error: test failed, to rerun pass `-p nono-cli --bin nono`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

nono
<pre>failures:

---- sandbox_state::cap_file_validation_tests::test_acceptable_temp_roots_includes_var_folders_on_macos stdout ----

thread &#x27;sandbox_state::cap_file_validation_tests::test_acceptable_temp_roots_includes_var_folders_on_macos&#x27; (116753) panicked at crates/nono-cli/src/sandbox_state.rs:709:14:
canonicalize /var/folders: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- sandbox_state::cap_file_validation_tests::test_validate_rejects_path_outside_temp stdout ----

thread &#x27;sandbox_state::cap_file_validation_tests::test_validate_rejects_path_outside_temp&#x27; (116759) panicked at crates/nono-cli/src/sandbox_state.rs:785:9:
error should mention temp directory: Capability state file validation failed: failed to canonicalize path: Operation not permitted (os error 1)

failures:
    sandbox_state::cap_file_validation_tests::test_acceptable_temp_roots_includes_var_folders_on_macos
    sandbox_state::cap_file_validation_tests::test_validate_rejects_path_outside_temp

test result: FAILED. 1113 passed; 2 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.63s

error: test failed, to rerun pass `-p nono-cli --bin nono`</pre>
