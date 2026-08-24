From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Mon, 24 Aug 2026 06:24:59 +0000
Message-ID: <511735.c5391506325@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#issuecomment-5391506325
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511735`
Commit: [`f4702a924d4fb06644d126cc3d68b7d2d21667a5`](https://github.com/NixOS/nixpkgs/commit/f4702a924d4fb06644d126cc3d68b7d2d21667a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4702a924d4fb06644d126cc3d68b7d2d21667a5..pull/511735/head))
Merge: [`7de854811481a04c741e32f39f28fa9a1351a553`](https://github.com/NixOS/nixpkgs/commit/7de854811481a04c741e32f39f28fa9a1351a553)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/32691488852

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- goose-cli

---

Error logs: `aarch64-darwin`

goose-cli
<pre>test test_raw_config_and_secret_methods_are_removed ... ok

failures:

---- test_custom_dictation_secret_save_delete stdout ----

thread &#x27;tokio-rt-worker&#x27; (418454) panicked at /rustc/8bab26f4f68e0e26f0bb7960be334d5b520ea452/library/alloc/src/vec/mod.rs:2255:13:
swap_remove index (is 0) should be &lt; len (is 0)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;acp-test&#x27; (418452) panicked at crates/goose/tests/acp_custom_requests_test.rs:982:10:
dictation config should succeed: Error { code: -32603: Internal error, message: &quot;Incoming transport closed&quot;, data: Some(Object {&quot;reason&quot;: String(&quot;incoming_transport_closed&quot;), &quot;method&quot;: String(&quot;_goose/unstable/dictation/config&quot;)}) }

failures:
    test_custom_dictation_secret_save_delete

test result: FAILED. 18 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.66s

error: test failed, to rerun pass `-p goose --test acp_custom_requests_test`</pre>
