From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 12:23:40 +0000
Message-ID: <511735.c5302205064@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#issuecomment-5302205064
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511735 --additional-package goose-desktop.tests.smoke`
Commit: [`1c4f23bb1fed61060b3f16347e52b742b0e7873f`](https://github.com/NixOS/nixpkgs/commit/1c4f23bb1fed61060b3f16347e52b742b0e7873f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c4f23bb1fed61060b3f16347e52b742b0e7873f..pull/511735/head))
Merge: [`b5b10e6130ac6cd0b9d1ff2e205bb91cfe74bc20`](https://github.com/NixOS/nixpkgs/commit/b5b10e6130ac6cd0b9d1ff2e205bb91cfe74bc20)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/31879748298

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- goose-cli
- goose-desktop
- goose-desktop.tests.smoke

---

Error logs: `x86_64-linux`

goose-cli
<pre>test test_developer_fs_requests_use_acp_session_id ... ok
test test_provider_switching_updates_session_state ... ok
test test_raw_config_and_secret_methods_are_removed ... ok
test test_steer_session_adds_input_to_active_prompt ... FAILED

failures:

---- test_steer_session_adds_input_to_active_prompt stdout ----

thread &#x27;acp-test&#x27; (38263) panicked at crates/goose/tests/acp_custom_requests_test.rs:617:9:
test never observed an active run id
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_steer_session_adds_input_to_active_prompt

test result: FAILED. 19 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.41s

error: test failed, to rerun pass `-p goose --test acp_custom_requests_test`</pre>
