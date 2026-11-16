From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sofka: init at 0.43.0
Date: Mon, 16 Nov 2026 02:45:37 +0000
Message-ID: <588717.c6905861143@nixpkgs.nixlore.dev>
In-Reply-To: <588717@nixpkgs.nixlore.dev>
References: <588717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588717#issuecomment-6905861143
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work locally?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588717`
Commit: `0d1f8d4fd4cb67d9b773b6f1d51af46dea0d4230`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- sofka

---

sofka
<pre>    app::tests::package_report_renders_tables_and_remains_searchable
    app::tests::package_request_uses_the_selected_snapshot_and_limits_large_objects
    app::tests::plugin_activity_ctrl_c_kills_descendants_and_rejects_stale_completion_and_diagnostics
    app::tests::plugin_activity_ctrl_c_preserves_completed_outcome_and_duration
    app::tests::plugin_activity_hidden_completion_preserves_palette_and_reopens_report
    app::tests::plugin_activity_toggle_restores_completed_diagnostics_and_enter_opens_report
    app::tests::plugin_package_reload_loads_valid_packages_and_isolates_invalid_ones
    app::tests::plugin_reload_cancel_keeps_connection_and_later_selection_reconnects
    app::tests::plugin_reload_ignores_failed_invalid_and_plain_output
    app::tests::plugin_reload_opens_contexts_and_reconnects_only_after_enter
    app::tests::plugin_timeout_is_visible_through_the_command_path
    app::tests::reload_keeps_a_package_published_for_a_target_this_build_does_not_know
    app::tests::reload_loads_a_managed_install_and_keeps_the_first_of_two_palette_commands
    plugins::tests::existing_forward_does_not_spawn_another_process
    plugins::tests::managed_forward_waits_for_readiness_and_supplies_local_port
    plugins::tests::timeout_kills_adapter_descendants

test result: FAILED. 2521 passed; 24 failed; 2 ignored; 0 measured; 0 filtered out; finished in 27.82s

error: test failed, to rerun pass `--lib`</pre>
