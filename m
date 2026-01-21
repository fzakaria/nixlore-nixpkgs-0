From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nufmt: 0-unstable-2025-06-19 -> 0-unstable-2025-12-29
Date: Wed, 21 Jan 2026 14:36:01 +0000
Message-ID: <482140.r3687585418@nixpkgs.nixlore.dev>
In-Reply-To: <482140@nixpkgs.nixlore.dev>
References: <482140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482140#pullrequestreview-3687585418
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review failed across all four major GHA runners.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482140`
Commit: `ed0592954cd52afea49ef3984dd553db905498b6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nufmt

---

Error logs: `x86_64-linux`

nufmt
<pre>    idempotency_nothing
    idempotency_overlay
    idempotency_pipeline
    idempotency_range
    idempotency_record
    idempotency_return_statement
    idempotency_source
    idempotency_spread
    idempotency_string_interpolation
    idempotency_subexpression
    idempotency_table
    idempotency_try_catch
    idempotency_use_statement
    idempotency_value_with_unit
    idempotency_where_clause
    idempotency_while_loop

test result: FAILED. 0 passed; 84 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--test ground_truth`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nufmt

---

Error logs: `aarch64-linux`

nufmt
<pre>    idempotency_nothing
    idempotency_overlay
    idempotency_pipeline
    idempotency_range
    idempotency_record
    idempotency_return_statement
    idempotency_source
    idempotency_spread
    idempotency_string_interpolation
    idempotency_subexpression
    idempotency_table
    idempotency_try_catch
    idempotency_use_statement
    idempotency_value_with_unit
    idempotency_where_clause
    idempotency_while_loop

test result: FAILED. 0 passed; 84 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--test ground_truth`</pre>

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nufmt

---

Error logs: `x86_64-darwin`

nufmt
<pre>    idempotency_nothing
    idempotency_overlay
    idempotency_pipeline
    idempotency_range
    idempotency_record
    idempotency_return_statement
    idempotency_source
    idempotency_spread
    idempotency_string_interpolation
    idempotency_subexpression
    idempotency_table
    idempotency_try_catch
    idempotency_use_statement
    idempotency_value_with_unit
    idempotency_where_clause
    idempotency_while_loop

test result: FAILED. 0 passed; 84 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--test ground_truth`</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nufmt

---

Error logs: `aarch64-darwin`

nufmt
<pre>    idempotency_nothing
    idempotency_overlay
    idempotency_pipeline
    idempotency_range
    idempotency_record
    idempotency_return_statement
    idempotency_source
    idempotency_spread
    idempotency_string_interpolation
    idempotency_subexpression
    idempotency_table
    idempotency_try_catch
    idempotency_use_statement
    idempotency_value_with_unit
    idempotency_where_clause
    idempotency_while_loop

test result: FAILED. 0 passed; 84 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--test ground_truth`</pre>
