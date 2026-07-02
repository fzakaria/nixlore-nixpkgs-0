From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anchor: 1.0.2 -> 1.1.2
Date: Thu, 02 Jul 2026 20:23:54 +0000
Message-ID: <537633.c4870168036@nixpkgs.nixlore.dev>
In-Reply-To: <537633@nixpkgs.nixlore.dev>
References: <537633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537633#issuecomment-4870168036
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537633`
Commit: `34bfd87e4a613dd407bfe4af9f7faaadaedfb56b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- anchor

---

anchor
<pre>

---- program::tests::discover_solana_programs_lists_all_members_from_nested_member stdout ----

thread &#x27;program::tests::discover_solana_programs_lists_all_members_from_nested_member&#x27; (1563401) panicked at cli/src/program.rs:2815:18:
called `Result::unwrap()` on an `Err` value: &#x27;cargo metadata&#x27; failed with: shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
error: couldn&#x27;t get the current directory of the process

Caused by:
  No such file or directory (os error 2)

failures:
    program::tests::discover_solana_programs_finds_sibling_programs_from_nested_member
    program::tests::discover_solana_programs_lists_all_members_from_nested_member

test result: FAILED. 115 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s

error: test failed, to rerun pass `-p anchor-cli --lib`</pre>
