From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websocat: 1.14.0 -> 1.14.1, adopt
Date: Sun, 29 Mar 2026 21:36:44 +0000
Message-ID: <504808.c4151139153@nixpkgs.nixlore.dev>
In-Reply-To: <504808@nixpkgs.nixlore.dev>
References: <504808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504808#issuecomment-4151139153
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504808`
Commit: [`c9bd639d90fa030d94f59cee630cc8cea8e57aaf`](https://github.com/NixOS/nixpkgs/commit/c9bd639d90fa030d94f59cee630cc8cea8e57aaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9bd639d90fa030d94f59cee630cc8cea8e57aaf..pull/504808/head))
Merge: [`7d1dd41764482cacd04368f3c70b60407fedd2f5`](https://github.com/NixOS/nixpkgs/commit/7d1dd41764482cacd04368f3c70b60407fedd2f5)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/23719515033

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- websocat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- websocat

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- websocat

---

Error logs: `x86_64-darwin`

websocat
<pre>
thread &#x27;ws_ll&#x27; (46023) panicked at tests/test.rs:136:17:
explicit panic

---- ws_persist stdout ----
Operation not permitted (os error 1)

thread &#x27;ws_persist&#x27; (46024) panicked at tests/test.rs:169:17:
explicit panic

failures:
    tcp
    ws
    ws_ll
    ws_persist

test result: FAILED. 2 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.25s

error: test failed, to rerun pass `--test test`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- websocat

---

Error logs: `aarch64-darwin`

websocat
<pre>
thread &#x27;ws_ll&#x27; (24344) panicked at tests/test.rs:136:17:
explicit panic

---- ws_persist stdout ----
Operation not permitted (os error 1)

thread &#x27;ws_persist&#x27; (24345) panicked at tests/test.rs:169:17:
explicit panic

failures:
    tcp
    ws
    ws_ll
    ws_persist

test result: FAILED. 2 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.21s

error: test failed, to rerun pass `--test test`</pre>
