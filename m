From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix build with sys lib, modernize
Date: Sun, 08 Nov 2026 14:42:36 +0000
Message-ID: <584958.c6722862497@nixpkgs.nixlore.dev>
In-Reply-To: <584958@nixpkgs.nixlore.dev>
References: <584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584958#issuecomment-6722862497
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584958`
Commit: `7eb4b330b96823772cfba9e378c4fb21b7f837af`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- neocmakelsp

  ✅ 8 packages built:

- shore
- fzf-make
- hongdown
- scooter
- polarity
- rusty-man
- rune
- adrs

---
### `aarch64-linux`

  ✅ 9 packages built:

- hongdown
- adrs
- neocmakelsp
- fzf-make
- rune
- shore
- rusty-man
- polarity
- scooter

---
### `aarch64-darwin`

  ✅ 9 packages built:

- adrs
- neocmakelsp
- rune
- hongdown
- scooter
- fzf-make
- rusty-man
- polarity
- shore

---

neocmakelsp
<pre>test utils::treehelper::tests::test_postype ... ok
test complete::builtin::tests::test_gen_builtin_command_signature_resource ... ok
test document_symbol::tests::test_ast_2 ... ok
test semantic_token::tests::test_hl ... ok

failures:

---- document_link::tests::test_document_link_search stdout ----

thread &#x27;document_link::tests::test_document_link_search&#x27; (3819) panicked at src/document_link.rs:249:13:
assertion failed: links.contains(&amp;link)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    document_link::tests::test_document_link_search

test result: FAILED. 91 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--bin neocmakelsp`</pre>
