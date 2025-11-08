From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: 1.11.0 -> 1.14.0
Date: Sat, 08 Nov 2025 17:14:42 +0000
Message-ID: <459792.c3506727543@nixpkgs.nixlore.dev>
In-Reply-To: <459792@nixpkgs.nixlore.dev>
References: <459792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459792#issuecomment-3506727543
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459792`
Commit: [`1a2c2d618cea4087799534c86ffa856c58080f36`](https://github.com/NixOS/nixpkgs/commit/1a2c2d618cea4087799534c86ffa856c58080f36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a2c2d618cea4087799534c86ffa856c58080f36..pull/459792/head))
Merge: [`ad22c152de68844f87d1a5b0fcdff09892cf20c7`](https://github.com/NixOS/nixpkgs/commit/ad22c152de68844f87d1a5b0fcdff09892cf20c7)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/19195313538

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-linux`

  :x: 1 package failed to build:

- goose-cli

---

Error logs: `aarch64-linux`

goose-cli
<pre>  left: []
 right: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;)]

---- test_different_sessions_have_different_ids stdout ----

thread &#x27;test_different_sessions_have_different_ids&#x27; panicked at crates/goose/tests/session_id_propagation_test.rs:148:5:
assertion `left == right` failed
  left: []
 right: [Some(&quot;session-one&quot;), Some(&quot;session-two&quot;)]

failures:
    test_different_sessions_have_different_ids
    test_no_session_id_when_absent
    test_session_id_matches_across_calls
    test_session_id_propagation_to_llm

test result: FAILED. 0 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p goose --test session_id_propagation_test`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- goose-cli

---

Error logs: `x86_64-darwin`

goose-cli
<pre>assertion `left == right` failed
  left: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;)]
 right: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;)]
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_session_id_propagation_to_llm stdout ----

thread &#x27;test_session_id_propagation_to_llm&#x27; panicked at crates/goose/tests/session_id_propagation_test.rs:109:5:
assertion `left == right` failed
  left: [Some(&quot;consistent-session-456&quot;), Some(&quot;integration-test-session-123&quot;)]
 right: [Some(&quot;integration-test-session-123&quot;)]

failures:
    test_session_id_matches_across_calls
    test_session_id_propagation_to_llm

test result: FAILED. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p goose --test session_id_propagation_test`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- goose-cli
