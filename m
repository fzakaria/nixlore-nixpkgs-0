From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websurfx: 1.24.22 -> 1.24.27
Date: Mon, 22 Sep 2025 12:30:57 +0000
Message-ID: <443303.c3318726127@nixpkgs.nixlore.dev>
In-Reply-To: <443303@nixpkgs.nixlore.dev>
References: <443303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443303#issuecomment-3318726127
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443303`
Commit: [`da2f0b1628e3ebe2f075bb14832b2a562e4bfaeb`](https://github.com/NixOS/nixpkgs/commit/da2f0b1628e3ebe2f075bb14832b2a562e4bfaeb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da2f0b1628e3ebe2f075bb14832b2a562e4bfaeb..pull/443303/head))
Merge: [`a057ad2b6e92dde5b0e3f31e07dfc00c05f96c61`](https://github.com/NixOS/nixpkgs/commit/a057ad2b6e92dde5b0e3f31e07dfc00c05f96c61)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17914740375

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- websurfx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- websurfx

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- websurfx

---

Error logs: `x86_64-darwin`

websurfx
<pre>     Running tests/index.rs (target/x86_64-apple-darwin/release/deps/index-35636adc0d7605ec)

running 1 test
test test_index ... FAILED

failures:

---- test_index stdout ----

thread &#x27;test_index&#x27; panicked at tests/index.rs:14:10:
Failed to bind random port: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_index

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--test index`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- websurfx

---

Error logs: `aarch64-darwin`

websurfx
<pre>     Running tests/index.rs (target/aarch64-apple-darwin/release/deps/index-addbc93a51325223)

running 1 test
test test_index ... FAILED

failures:

---- test_index stdout ----

thread &#x27;test_index&#x27; panicked at tests/index.rs:14:10:
Failed to bind random port: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_index

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--test index`</pre>
