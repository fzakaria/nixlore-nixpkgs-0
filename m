From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdrant: 1.14.0 -> 1.15.4
Date: Tue, 16 Sep 2025 16:50:03 +0000
Message-ID: <443426.c3299583071@nixpkgs.nixlore.dev>
In-Reply-To: <443426@nixpkgs.nixlore.dev>
References: <443426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443426#issuecomment-3299583071
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443426`
Commit: [`9f383f39a594cb1eadb296be473ca472fc5de141`](https://github.com/NixOS/nixpkgs/commit/9f383f39a594cb1eadb296be473ca472fc5de141) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f383f39a594cb1eadb296be473ca472fc5de141..pull/443426/head))
Merge: [`d831ca8d07fbcea12e6329816bfe1d4024b6eaf9`](https://github.com/NixOS/nixpkgs/commit/d831ca8d07fbcea12e6329816bfe1d4024b6eaf9)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17768367684

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qdrant

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qdrant

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qdrant

---

Error logs: `x86_64-darwin`

qdrant
<pre>test common::helpers::tests::test_is_ready ... ok

failures:

---- common::inference::service::test::test_bm25_end_to_end stdout ----

thread &#x27;&lt;unnamed&gt;&#x27; panicked at /nix/build/nix-build-qdrant-1.15.4.drv-16552-3391073198/qdrant-1.15.4-vendor/mockito-1.7.0/src/server.rs:334:56:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;Operation not permitted (os error 1)&quot;) }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;common::inference::service::test::test_bm25_end_to_end&#x27; panicked at /nix/build/nix-build-qdrant-1.15.4.drv-16552-3391073198/qdrant-1.15.4-vendor/mockito-1.7.0/src/server.rs:216:39:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;the server is not running (context: receiving on a closed channel)&quot;) }

failures:
    common::inference::service::test::test_bm25_end_to_end

test result: FAILED. 49 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.13s

error: test failed, to rerun pass `--bin qdrant`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qdrant

---

Error logs: `aarch64-darwin`

qdrant
<pre>test common::helpers::tests::test_is_ready ... ok

failures:

---- common::inference::service::test::test_bm25_end_to_end stdout ----

thread &#x27;&lt;unnamed&gt;&#x27; panicked at /nix/build/nix-build-qdrant-1.15.4.drv-5679-2703858262/qdrant-1.15.4-vendor/mockito-1.7.0/src/server.rs:334:56:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;Operation not permitted (os error 1)&quot;) }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;common::inference::service::test::test_bm25_end_to_end&#x27; panicked at /nix/build/nix-build-qdrant-1.15.4.drv-5679-2703858262/qdrant-1.15.4-vendor/mockito-1.7.0/src/server.rs:216:39:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;the server is not running (context: receiving on a closed channel)&quot;) }

failures:
    common::inference::service::test::test_bm25_end_to_end

test result: FAILED. 49 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.22s

error: test failed, to rerun pass `--bin qdrant`</pre>
