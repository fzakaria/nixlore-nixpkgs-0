From: "brittonr" <brittonr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.13.1 -> 1.16.1
Date: Wed, 10 Dec 2025 23:19:30 +0000
Message-ID: <469716.c3639344295@nixpkgs.nixlore.dev>
In-Reply-To: <469716@nixpkgs.nixlore.dev>
References: <469716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469716#issuecomment-3639344295
X-GitHub-Login: brittonr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#469716](https://github.com/NixOS/nixpkgs/pull/469716)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469716`
Commit: [`4473e522a98e9b60c73d78a3ed1243b77e85a090`](https://github.com/NixOS/nixpkgs/commit/4473e522a98e9b60c73d78a3ed1243b77e85a090) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4473e522a98e9b60c73d78a3ed1243b77e85a090..pull/469716/head))
Merge: [`a2245c57a4ba5758d66b516ca8e107e8f4470fef`](https://github.com/NixOS/nixpkgs/commit/a2245c57a4ba5758d66b516ca8e107e8f4470fef)

Logs: https://github.com/brittonr/nixpkgs-review-gha/actions/runs/20113361399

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
  left: [Some(&quot;consistent-session-456&quot;), Some(&quot;integration-test-session-123&quot;)]
 right: [Some(&quot;integration-test-session-123&quot;)]
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_session_id_matches_across_calls stdout ----

thread &#x27;test_session_id_matches_across_calls&#x27; (202397) panicked at crates/goose/tests/session_id_propagation_test.rs:133:5:
assertion `left == right` failed
  left: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;)]
 right: [Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;), Some(&quot;consistent-session-456&quot;)]

failures:
    test_session_id_matches_across_calls
    test_session_id_propagation_to_llm

test result: FAILED. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.04s

error: test failed, to rerun pass `-p goose --test session_id_propagation_test`</pre>
