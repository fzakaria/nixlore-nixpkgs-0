From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixseparatedebuginfod2: v0.1.0 -> 1.0.1, replace nixseparatedebuginfod
Date: Wed, 15 Oct 2025 12:10:19 +0000
Message-ID: <452053.c3406091377@nixpkgs.nixlore.dev>
In-Reply-To: <452053@nixpkgs.nixlore.dev>
References: <452053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452053#issuecomment-3406091377
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452053`
Commit: [`de8de87be2596a05803360f4ca9db86920651c7c`](https://github.com/NixOS/nixpkgs/commit/de8de87be2596a05803360f4ca9db86920651c7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de8de87be2596a05803360f4ca9db86920651c7c..pull/452053/head))
Merge: [`14e4f31f5e9eba821a051b149ffee63c6d5e69de`](https://github.com/NixOS/nixpkgs/commit/14e4f31f5e9eba821a051b149ffee63c6d5e69de)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18527709219

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixseparatedebuginfod2

---

Error logs: `x86_64-linux`

nixseparatedebuginfod2
<pre>thread &#x27;substituter::http::tests::test_build_id_to_debug_output_missing&#x27; panicked at src/substituter/http.rs:250:18:
called `Result::unwrap()` on an `Err` value: connecting to http://127.0.0.1:39207/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293

Caused by:
    0: error sending request for url (http://127.0.0.1:39207/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293)
    1: client error (Connect)
    2: tcp connect error
    3: Connection refused (os error 111)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
❯ Server is now running at http://127.0.0.1:39207
  Document root: /build/source/tests/fixtures/file_binary_cache
  Press Ctrl+C to stop the server.

failures:
    substituter::http::tests::test_build_id_to_debug_output_missing

test result: FAILED. 83 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 4.26s

error: test failed, to rerun pass `--bin nixseparatedebuginfod2`</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixseparatedebuginfod2
