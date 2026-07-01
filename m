From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.6.0 -> 0.8.2
Date: Wed, 01 Jul 2026 15:54:49 +0000
Message-ID: <537448.c4857301071@nixpkgs.nixlore.dev>
In-Reply-To: <537448@nixpkgs.nixlore.dev>
References: <537448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537448#issuecomment-4857301071
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537448`
Commit: `e33da78d58d221d54809ea02369b6d652a48a04e`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- kopuz

---

kopuz
<pre>
running 2 tests
test local_create_then_add_playlist_round_trips ... FAILED(B
test local_favorite_round_trips ... ok(B

failures:

---- local_create_then_add_playlist_round_trips stdout ----

thread &#x27;local_create_then_add_playlist_round_trips&#x27; (2014431) panicked at crates/server/tests/source.rs:24:43:
called `Result::unwrap()` on an `Err` value: Backend(&quot;error returned from database: (code: 5) database is locked&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    local_create_then_add_playlist_round_trips

test result: FAILED(B. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p kopuz-server --test source`</pre>
