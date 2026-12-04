From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr-core: 0.1.20 -> 0.1.22, herdr-desktop: 0.1.15 -> 0.1.18
Date: Fri, 04 Dec 2026 18:23:48 +0000
Message-ID: <595558.c7420350053@nixpkgs.nixlore.dev>
In-Reply-To: <595558@nixpkgs.nixlore.dev>
References: <595558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595558#issuecomment-7420350053
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595558`
Commit: `d9b49d25471485d5d4db4bc5ec4192880539131e`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- herdr-desktop

  ✅ 1 package built:

- herdr-core

---
### `aarch64-darwin`

  ✅ 2 packages built:

- herdr-core
- herdr-desktop

---

herdr-desktop
<pre>test window::tests::persistent_load_errors_do_not_restart_on_layout_switches ... ok
test window::tests::unchanged_mod_events_do_not_restart_a_healthy_vm ... ok
test window::tests::reload_errors_share_the_load_recovery_cap ... ok
test window::tests::repeated_mod_edits_start_a_new_vm_before_the_old_one_fills ... ok
test window::tests::failed_mass_mounts_retry_on_a_fresh_vm ... ok

failures:

---- links::tests::a_non_utf8_path_is_null_in_the_payload_and_exact_for_a_pass stdout ----

thread &#x27;links::tests::a_non_utf8_path_is_null_in_the_payload_and_exact_for_a_pass&#x27; (32644) panicked at src/links.rs:729:39:
called `Result::unwrap()` on an `Err` value: Os { code: 84, kind: Uncategorized, message: &quot;Invalid or incomplete multibyte or wide character&quot; }

failures:
    links::tests::a_non_utf8_path_is_null_in_the_payload_and_exact_for_a_pass

test result: FAILED. 559 passed; 1 failed; 2 ignored; 0 measured; 2 filtered out; finished in 13.92s

error: test failed, to rerun pass `--bin herdr-app`</pre>
