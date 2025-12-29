From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.65
Date: Mon, 29 Dec 2025 16:23:10 +0000
Message-ID: <475070.c3696957406@nixpkgs.nixlore.dev>
In-Reply-To: <475070@nixpkgs.nixlore.dev>
References: <475070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475070#issuecomment-3696957406
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#475070](https://github.com/NixOS/nixpkgs/pull/475070)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475070`
Commit: [`ee3c948eef281b71648cebc97f21af31f661a278`](https://github.com/NixOS/nixpkgs/commit/ee3c948eef281b71648cebc97f21af31f661a278) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee3c948eef281b71648cebc97f21af31f661a278..pull/475070/head))
Merge: [`30338445da5e6f7703363c705914b9a42012cb42`](https://github.com/NixOS/nixpkgs/commit/30338445da5e6f7703363c705914b9a42012cb42)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/20576406673

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fresh-editor

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fresh-editor

---

Error logs: `x86_64-darwin`

fresh-editor
<pre>
thread &#x27;services::release_checker::tests::test_periodic_update_checker_shutdown_clean&#x27; (185081) panicked at src/services/release_checker.rs:587:61:
Failed to start test server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- services::release_checker::tests::test_periodic_update_checker_with_local_server stdout ----

thread &#x27;services::release_checker::tests::test_periodic_update_checker_with_local_server&#x27; (185082) panicked at src/services/release_checker.rs:587:61:
Failed to start test server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    services::release_checker::tests::test_periodic_update_checker_api_before_result
    services::release_checker::tests::test_periodic_update_checker_multiple_cycles_production
    services::release_checker::tests::test_periodic_update_checker_no_update_when_current
    services::release_checker::tests::test_periodic_update_checker_shutdown_clean
    services::release_checker::tests::test_periodic_update_checker_with_local_server

test result: FAILED. 1216 passed; 5 failed; 2 ignored; 0 measured; 0 filtered out; finished in 8.24s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fresh-editor

---

Error logs: `aarch64-darwin`

fresh-editor
<pre>
thread &#x27;services::release_checker::tests::test_periodic_update_checker_shutdown_clean&#x27; (112373) panicked at src/services/release_checker.rs:587:61:
Failed to start test server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- services::release_checker::tests::test_periodic_update_checker_with_local_server stdout ----

thread &#x27;services::release_checker::tests::test_periodic_update_checker_with_local_server&#x27; (112374) panicked at src/services/release_checker.rs:587:61:
Failed to start test server: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    services::release_checker::tests::test_periodic_update_checker_api_before_result
    services::release_checker::tests::test_periodic_update_checker_multiple_cycles_production
    services::release_checker::tests::test_periodic_update_checker_no_update_when_current
    services::release_checker::tests::test_periodic_update_checker_shutdown_clean
    services::release_checker::tests::test_periodic_update_checker_with_local_server

test result: FAILED. 1216 passed; 5 failed; 2 ignored; 0 measured; 0 filtered out; finished in 4.90s

error: test failed, to rerun pass `--lib`</pre>

---

invalid tests are marked as skip for darwin.
