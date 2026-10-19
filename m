From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordcraft: 0.6.1 -> 0.9.0
Date: Mon, 19 Oct 2026 19:22:47 +0000
Message-ID: <575546.c6275375945@nixpkgs.nixlore.dev>
In-Reply-To: <575546@nixpkgs.nixlore.dev>
References: <575546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575546#issuecomment-6275375945
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575546`
Commit: `4e515c14f7dea1171a7dcc4360290ca9572d6d83`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- wordcraft

---

wordcraft
<pre>
thread &#x27;tests::a_floating_table_ignores_a_paragraphs_empty_lines&#x27; (77871) panicked at crates/layout/src/tests.rs:3856:5:
table rows on pages [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tests::a_row_with_less_room_than_its_minimum_height_moves_on_whole stdout ----

thread &#x27;tests::a_row_with_less_room_than_its_minimum_height_moves_on_whole&#x27; (77886) panicked at crates/layout/src/tests.rs:4467:5:
assertion `left == right` failed: a row with a minimum height that doesn&#x27;t fit moves on
  left: Some(0)
 right: Some(1)

failures:
    tests::a_floating_table_ignores_a_paragraphs_empty_lines
    tests::a_row_with_less_room_than_its_minimum_height_moves_on_whole

test result: FAILED. 329 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 5.12s

error: test failed, to rerun pass `-p wordcraft-layout --lib`</pre>
