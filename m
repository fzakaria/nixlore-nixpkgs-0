From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.23.2 -> 1.28.0
Date: Fri, 20 Mar 2026 19:26:06 +0000
Message-ID: <501677.c4100503499@nixpkgs.nixlore.dev>
In-Reply-To: <501677@nixpkgs.nixlore.dev>
References: <501677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501677#issuecomment-4100503499
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501677`
Commit: [`6ec1e96e19af8e918b0a875a16685faec994c404`](https://github.com/NixOS/nixpkgs/commit/6ec1e96e19af8e918b0a875a16685faec994c404) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ec1e96e19af8e918b0a875a16685faec994c404..pull/501677/head))
Merge: [`24c348085572f6faeb8af37c1088cc7c561d8bc5`](https://github.com/NixOS/nixpkgs/commit/24c348085572f6faeb8af37c1088cc7c561d8bc5)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23354370042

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
<pre>assertion `left == right` failed
  left: []
 right: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;)]
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_session_id_propagation_to_llm stdout ----

thread &#x27;test_session_id_propagation_to_llm&#x27; (36425) panicked at crates/goose/tests/session_id_propagation_test.rs:149:5:
assertion `left == right` failed
  left: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;), Some(&quot;integration-test-session-123&quot;)]
 right: [Some(&quot;integration-test-session-123&quot;)]

failures:
    test_session_id_matches_across_calls
    test_session_id_propagation_to_llm

test result: FAILED. 3 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `-p goose --test session_id_propagation_test`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- goose-cli
