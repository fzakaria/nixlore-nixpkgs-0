From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.7.1
Date: Wed, 19 Aug 2026 09:22:13 +0000
Message-ID: <554233.c5340128315@nixpkgs.nixlore.dev>
In-Reply-To: <554233@nixpkgs.nixlore.dev>
References: <554233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554233#issuecomment-5340128315
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554233`
Commit: `27fe93039990b41f2fd679d9513065772c04f748`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- openlogi

---

openlogi
<pre>test tests::known_input_conflict_matches_curated_list ... ok
test tests::mouse_event_clone_and_debug ... ok
test tests::source_is_remappable_policy ... ok
test macos::tests::tap_callback_suppresses_normally_and_passes_through_panics ... FAILED

failures:

---- macos::tests::tap_callback_suppresses_normally_and_passes_through_panics stdout ----

thread &#x27;macos::tests::tap_callback_suppresses_normally_and_passes_through_panics&#x27; (14825977) panicked at crates/openlogi-hook/src/macos.rs:1026:14:
CGEventSourceCreate must succeed: ()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    macos::tests::tap_callback_suppresses_normally_and_passes_through_panics

test result: FAILED. 11 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p openlogi-hook --lib`</pre>
