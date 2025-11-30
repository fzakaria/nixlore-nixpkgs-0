From: "brittonr" <brittonr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.16.1 -> 1.19.1
Date: Sun, 30 Nov 2025 16:42:35 +0000
Message-ID: <454748.c3592812864@nixpkgs.nixlore.dev>
In-Reply-To: <454748@nixpkgs.nixlore.dev>
References: <454748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454748#issuecomment-3592812864
X-GitHub-Login: brittonr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#454748](https://github.com/NixOS/nixpkgs/pull/454748)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454748`
Commit: [`9792889a0ad4c2a3bd42d1be3d96bdfe0141d696`](https://github.com/NixOS/nixpkgs/commit/9792889a0ad4c2a3bd42d1be3d96bdfe0141d696) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9792889a0ad4c2a3bd42d1be3d96bdfe0141d696..pull/454748/head))
Merge: [`d5b3501bcbc169ccf2c5be438128f8d1bc6165c4`](https://github.com/NixOS/nixpkgs/commit/d5b3501bcbc169ccf2c5be438128f8d1bc6165c4)

Logs: https://github.com/brittonr/nixpkgs-review-gha/actions/runs/19793815703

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

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- goose-cli

---

Error logs: `aarch64-darwin`

goose-cli
<pre>assertion `left == right` failed
  left: [Some(&quot;session-two&quot;), Some(&quot;integration-test-session-123&quot;)]
 right: [Some(&quot;integration-test-session-123&quot;)]

---- test_different_sessions_have_different_ids stdout ----

thread &#x27;test_different_sessions_have_different_ids&#x27; (202501) panicked at crates/goose/tests/session_id_propagation_test.rs:148:5:
assertion `left == right` failed
  left: [Some(&quot;session-one&quot;)]
 right: [Some(&quot;session-one&quot;), Some(&quot;session-two&quot;)]
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_different_sessions_have_different_ids
    test_session_id_propagation_to_llm

test result: FAILED. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p goose --test session_id_propagation_test`</pre>
