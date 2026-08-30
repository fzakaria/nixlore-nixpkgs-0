From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drydock: init at 1.1.1
Date: Sun, 30 Aug 2026 18:59:17 +0000
Message-ID: <549628.c5470637498@nixpkgs.nixlore.dev>
In-Reply-To: <549628@nixpkgs.nixlore.dev>
References: <549628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549628#issuecomment-5470637498
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549628`
Commit: `97395cc79051bfd47368c42628167a77e5e09669`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 1 package failed to build:

- drydock

---

drydock
<pre>test git::tests::back_merge_is_not_unreleased_work ... ok
test git::tests::a_tag_on_a_sibling_branch_is_still_a_release ... ok
test git::tests::a_merge_that_changes_the_tree_still_counts ... ok
test watch::tests::a_real_edit_reaches_the_callback ... FAILED

failures:

---- watch::tests::a_real_edit_reaches_the_callback stdout ----

thread &#x27;watch::tests::a_real_edit_reaches_the_callback&#x27; (2671) panicked at crates/drydock/src/watch.rs:291:14:
an edit should reach the callback: Timeout
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    watch::tests::a_real_edit_reaches_the_callback

test result: FAILED. 30 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 10.30s

error: test failed, to rerun pass `--bin drydock`</pre>
