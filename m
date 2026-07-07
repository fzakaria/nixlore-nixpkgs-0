From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Tue, 07 Jul 2026 12:36:49 +0000
Message-ID: <538919.c4903858449@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#issuecomment-4903858449
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538919`
Commit: `df7cbd3d967604eb92613318571eb936d2040d57`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- authelia
- chiri
- folo
- gitbutler

  :white_check_mark: 12 packages built:

- ansible-language-server
- element-desktop
- element-web (element-web-unwrapped)
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- murmure
- siyuan
- sparkle
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- woodpecker-server

---

gitbutler
<pre>test create_wd_tree::tracked_directory_becomes_file_in_worktree ... ok
test create_wd_tree::tree_behavior ... ok
test traversal::commit_ids_excluding_reachable_from_matches_hidden_walk_for_merge_history ... ok
test create_wd_tree::intent_to_add_is_picked_up_just_like_untracked ... ok
test create_wd_tree::submodule_change ... ok
test create_wd_tree::submodule_in_index_is_picked_up ... ok
test hooks::pre_push_hook_failure ... ok

failures:

---- hooks::pre_push_resolves_relative_core_hooks_path_against_workdir stdout ----
Error: Text file busy (os error 26)

failures:
    hooks::pre_push_resolves_relative_core_hooks_path_against_workdir

test result: FAILED. 70 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.09s

error: test failed, to rerun pass `-p gitbutler-repo --test repo`</pre>
