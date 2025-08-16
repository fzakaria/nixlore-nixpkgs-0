From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 11:03:03 +0000
Message-ID: <434081.c3193588507@nixpkgs.nixlore.dev>
In-Reply-To: <434081@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#issuecomment-3193588507
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434081`
Commit: `ee7754de47d7907428ab6e9801995ee4576674d1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- radicle-tui

---

Error logs: `x86_64-linux`

radicle-tui
<pre>    commands::tui_patch::cli::empty_operation_is_not_forwarded_explicitly
    commands::tui_patch::cli::empty_operation_with_help_is_forwarded
    commands::tui_patch::cli::list_operation_is_not_forwarded
    commands::tui_patch::cli::list_operation_is_not_forwarded_explicitly
    commands::tui_patch::cli::list_operation_with_help_is_forwarded
    commands::tui_patch::cli::unknown_operation_edit_is_forwarded
    commands::tui_patch::cli::unknown_operation_is_not_forwarded
    commands::tui_patch::cli::unknown_operation_show_is_forwarded
    commands::tui_patch::review::test::app_with_single_file_multiple_hunks_can_be_constructed
    commands::tui_patch::review::test::app_with_single_hunk_can_be_constructed
    commands::tui_patch::review::test::first_hunk_is_selected_by_default
    commands::tui_patch::review::test::hunk_can_be_selected
    commands::tui_patch::review::test::hunks_are_rejected_by_default
    commands::tui_patch::review::test::multiple_files_single_hunk_can_be_accepted
    commands::tui_patch::review::test::single_file_multiple_hunks_only_last_can_be_accepted
    commands::tui_patch::review::test::single_file_single_hunk_can_be_accepted

test result: FAILED. 23 passed; 30 failed; 14 ignored; 0 measured; 0 filtered out; finished in 0.06s

error: test failed, to rerun pass `--bin rad-tui`</pre>
