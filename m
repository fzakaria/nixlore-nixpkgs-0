From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.19.1 -> 1.23.2
Date: Sun, 08 Feb 2026 16:47:25 +0000
Message-ID: <488307.c3867537549@nixpkgs.nixlore.dev>
In-Reply-To: <488307@nixpkgs.nixlore.dev>
References: <488307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488307#issuecomment-3867537549
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488307`
Commit: [`e67c518342b7e55574ceba71adf800ab80bd082e`](https://github.com/NixOS/nixpkgs/commit/e67c518342b7e55574ceba71adf800ab80bd082e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e67c518342b7e55574ceba71adf800ab80bd082e..pull/488307/head))
Merge: [`ab15ebbdb0260b2ace6d672ed3bc36536e9b22f4`](https://github.com/NixOS/nixpkgs/commit/ab15ebbdb0260b2ace6d672ed3bc36536e9b22f4)

Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/21800486547

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goose-cli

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

thread &#x27;test_session_id_propagation_to_llm&#x27; (362871) panicked at crates/goose/tests/session_id_propagation_test.rs:97:5:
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

  :x: 1 package failed to build:

- goose-cli

---

Error logs: `aarch64-darwin`

goose-cli
<pre>assertion `left == right` failed
  left: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;)]
 right: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;)]
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_session_id_propagation_to_llm stdout ----

thread &#x27;test_session_id_propagation_to_llm&#x27; (175153) panicked at crates/goose/tests/session_id_propagation_test.rs:97:5:
assertion `left == right` failed
  left: [Some(&quot;consistent-session-456&quot;), Some(&quot;integration-test-session-123&quot;)]
 right: [Some(&quot;integration-test-session-123&quot;)]

failures:
    test_session_id_matches_across_calls
    test_session_id_propagation_to_llm

test result: FAILED. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.04s

error: test failed, to rerun pass `-p goose --test session_id_propagation_test`</pre>
