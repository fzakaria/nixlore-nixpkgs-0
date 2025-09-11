From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.1.2 -> 2.2.0
Date: Thu, 11 Sep 2025 10:37:37 +0000
Message-ID: <432101.c3279836790@nixpkgs.nixlore.dev>
In-Reply-To: <432101@nixpkgs.nixlore.dev>
References: <432101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432101#issuecomment-3279836790
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432101`
Commit: [`30b6808a747dd3302a44a253af723db24c906949`](https://github.com/NixOS/nixpkgs/commit/30b6808a747dd3302a44a253af723db24c906949) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30b6808a747dd3302a44a253af723db24c906949..pull/432101/head))
Merge: [`90e1325465e4a0847ee731d34f3b6887fe6e56c5`](https://github.com/NixOS/nixpkgs/commit/90e1325465e4a0847ee731d34f3b6887fe6e56c5)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17641397653

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reaction

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reaction

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reaction

---

Error logs: `x86_64-darwin`

reaction
<pre>
failures:

---- ip stdout ----
{}
{}

thread &#x27;ip&#x27; panicked at tests/ip.rs:158:5:
assertion `left == right` failed
  left: &quot;5.5.5.5&quot;
 right: &quot;1.2.3.4\n204:31::/64\n5.5.5.5\ndel 1.2.3.4\ndel 204:31::/64&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    ip

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.00s

error: test failed, to rerun pass `--test ip`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reaction

---

Error logs: `aarch64-darwin`

reaction
<pre>
failures:

---- ip stdout ----
{}
{}

thread &#x27;ip&#x27; panicked at tests/ip.rs:158:5:
assertion `left == right` failed
  left: &quot;5.5.5.5&quot;
 right: &quot;1.2.3.4\n204:31::/64\n5.5.5.5\ndel 1.2.3.4\ndel 204:31::/64&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    ip

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.69s

error: test failed, to rerun pass `--test ip`</pre>
