From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websurfx: 1.24.6 -> 1.24.22
Date: Fri, 25 Jul 2025 11:20:53 +0000
Message-ID: <427514.c3117425162@nixpkgs.nixlore.dev>
In-Reply-To: <427514@nixpkgs.nixlore.dev>
References: <427514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427514#issuecomment-3117425162
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427514`

Logs: https://github.com/theobori/nixpkgs-review-gha/actions/runs/16520351141

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- websurfx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- websurfx

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- websurfx

---

Error logs: `x86_64-darwin`

websurfx
<pre>     Running tests/index.rs (target/x86_64-apple-darwin/release/deps/index-07763313bcd83a68)

running 1 test
test test_index ... FAILED

failures:

---- test_index stdout ----

thread 'test_index' panicked at tests/index.rs:14:10:
Failed to bind random port: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_index

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--test index`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- websurfx

---

Error logs: `aarch64-darwin`

websurfx
<pre>     Running tests/index.rs (target/aarch64-apple-darwin/release/deps/index-d4b1b012aec9e49c)

running 1 test
test test_index ... FAILED

failures:

---- test_index stdout ----

thread 'test_index' panicked at tests/index.rs:14:10:
Failed to bind random port: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_index

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--test index`</pre>
