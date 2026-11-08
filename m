From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rift-wm: 0.6.7 -> 0.8.5
Date: Sun, 08 Nov 2026 16:29:15 +0000
Message-ID: <576297.c6724029137@nixpkgs.nixlore.dev>
In-Reply-To: <576297@nixpkgs.nixlore.dev>
References: <576297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576297#issuecomment-6724029137
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576297`
Commit: `7bd0fd752023bf954c31f1228150ed0d4f7a2001`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- rift-wm

---

rift-wm
<pre>assertion `left == right` failed
  left: 3
 right: 2

---- actor::reactor::tests::hidden_window_can_move_to_another_native_space_without_staying_pinned_to_old_display stdout ----

thread &#x27;actor::reactor::tests::hidden_window_can_move_to_another_native_space_without_staying_pinned_to_old_display&#x27; (3021286) panicked at src/actor/reactor/tests.rs:2413:5:
assertion `left == right` failed
  left: Some(SpaceId(229))
 right: Some(SpaceId(2))

failures:
    actor::reactor::tests::claims::display_churn_while_claimed_rehomes_the_window_on_release
    actor::reactor::tests::claims::release_arranges_each_affected_space_once_through_the_visible_path
    actor::reactor::tests::hidden_window_can_move_to_another_native_space_without_staying_pinned_to_old_display

test result: FAILED(B. 886 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.44s

error: test failed, to rerun pass `--lib`</pre>
