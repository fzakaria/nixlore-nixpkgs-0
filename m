From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drydock: init at 1.1.1
Date: Sat, 08 Aug 2026 01:53:49 +0000
Message-ID: <549628.c5223940891@nixpkgs.nixlore.dev>
In-Reply-To: <549628@nixpkgs.nixlore.dev>
References: <549628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549628#issuecomment-5223940891
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549628`
Commit: `d1a3647bfa8e307069dcfd424f47bfce0e1a87b0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- drydock

---

Error logs: `x86_64-linux`

drydock
<pre>test git::tests::a_tag_on_a_sibling_branch_is_still_a_release ... ok
test git::tests::commits_after_the_back_merge_still_count ... ok
test git::tests::a_merge_that_changes_the_tree_still_counts ... ok
test watch::tests::a_real_edit_reaches_the_callback ... FAILED

failures:

---- watch::tests::a_real_edit_reaches_the_callback stdout ----

thread &#x27;watch::tests::a_real_edit_reaches_the_callback&#x27; (2674) panicked at crates/drydock/src/watch.rs:291:14:
an edit should reach the callback: Timeout
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    watch::tests::a_real_edit_reaches_the_callback

test result: FAILED. 30 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 10.30s

error: test failed, to rerun pass `--bin drydock`</pre>
```
     > test git::tests::back_merge_is_not_unreleased_work ... ok
       > test git::tests::a_tag_on_a_sibling_branch_is_still_a_release ... ok
       > test git::tests::commits_after_the_back_merge_still_count ... ok
       > test git::tests::a_merge_that_changes_the_tree_still_counts ... ok
       > test watch::tests::a_real_edit_reaches_the_callback ... FAILED
       >
       > failures:
       >
       > ---- watch::tests::a_real_edit_reaches_the_callback stdout ----
       >
       > thread 'watch::tests::a_real_edit_reaches_the_callback' (2674) panicked at crates/drydock/src/watch.rs:291:14:
       > an edit should reach the callback: Timeout
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     watch::tests::a_real_edit_reaches_the_callback
       >
       > test result: FAILED. 30 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 10.30s
       >
       > error: test failed, to rerun pass `--bin drydock`
       For full logs, run:
         nix log /nix/store/rssjy37g50lc2slir3kq474y8vqdn1mp-drydock-0.1.5.drv
error: Cannot build '/nix/store/d928a1x0z5d6sj76myw2lxagmpwjynqa-review-shell.drv'.
```
