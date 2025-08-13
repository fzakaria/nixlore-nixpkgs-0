From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yffi: init at 0.24.0
Date: Wed, 13 Aug 2025 12:55:06 +0000
Message-ID: <433309.c3183807960@nixpkgs.nixlore.dev>
In-Reply-To: <433309@nixpkgs.nixlore.dev>
References: <433309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433309#issuecomment-3183807960
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433309`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/16937661420

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yffi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yffi

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- yffi

---

Error logs: `x86_64-darwin`

yffi
<pre>[doctest] run with "--help" for options
===============================================================================
tests-ffi/main.cpp:1430:
TEST CASE:  YDoc observe after transaction

tests-ffi/main.cpp:1427: FATAL ERROR: REQUIRE( ydelete_set_eq(&t->delete_set, &e->delete_set) ) is NOT correct!
  values: REQUIRE( 0 )

thread '<unnamed>' panicked at library/core/src/panicking.rs:226:5:
panic in a function that cannot unwind
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread caused non-unwinding panic. aborting.
tests-ffi/main.cpp:1430: FATAL ERROR: test case CRASHED: SIGABRT - Abort (abnormal termination) signal

===============================================================================
[doctest] test cases:  18 |  17 passed | 1 failed | 21 skipped
[doctest] assertions: 228 | 227 passed | 1 failed |
[doctest] Status: FAILURE!
/nix/store/3bzym0cm3766h6lh3hx7qrw7z10pb5da-stdenv-darwin/setup: line 278:  6745 Abort trap: 6              ./yrs-ffi-tests</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- yffi

---

Error logs: `aarch64-darwin`

yffi
<pre>[doctest] run with "--help" for options
===============================================================================
tests-ffi/main.cpp:1430:
TEST CASE:  YDoc observe after transaction

tests-ffi/main.cpp:1427: FATAL ERROR: REQUIRE( ydelete_set_eq(&t->delete_set, &e->delete_set) ) is NOT correct!
  values: REQUIRE( 0 )

thread '<unnamed>' panicked at library/core/src/panicking.rs:226:5:
panic in a function that cannot unwind
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread caused non-unwinding panic. aborting.
tests-ffi/main.cpp:1430: FATAL ERROR: test case CRASHED: SIGABRT - Abort (abnormal termination) signal

===============================================================================
[doctest] test cases:  18 |  17 passed | 1 failed | 21 skipped
[doctest] assertions: 228 | 227 passed | 1 failed |
[doctest] Status: FAILURE!
/nix/store/wh4pfajrrg24pziy70g6q1zsc2s4dpb4-stdenv-darwin/setup: line 278:  5091 Abort trap: 6              ./yrs-ffi-tests</pre>
