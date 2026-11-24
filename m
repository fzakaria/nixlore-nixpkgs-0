From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 3.1.0 -> 3.1.4
Date: Tue, 24 Nov 2026 16:38:40 +0000
Message-ID: <592241.c7137986562@nixpkgs.nixlore.dev>
In-Reply-To: <592241@nixpkgs.nixlore.dev>
References: <592241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592241#issuecomment-7137986562
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592241`
Commit: `b29b6bdbaa83b0c64837e83056cfee9f3925b230`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- mistral-vibe

---
### `aarch64-linux`

  ✅ 1 package built:

- mistral-vibe

---
### `aarch64-darwin`

  ✅ 1 package built:

- mistral-vibe

---

mistral-vibe
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
1086.66s call     tests/app_server/test_unified_harness_backend_adapter.py::test_listing_restamps_a_cloud_stamp_no_local_project_goes_by
842.95s call     tests/app_server/test_unified_harness_backend_adapter.py::test_unified_session_keeps_its_project_stamp_and_forks_inherit_it
841.69s call     tests/app_server/test_unified_harness_backend_adapter.py::test_a_session_reopened_on_another_agent_than_its_first_runs_only_that_one
571.64s call     tests/app_server/test_session_runtime_owner.py::test_a_session_saved_before_owners_were_recorded_opens_as_local
569.82s call     tests/app_server/test_session_runtime_owner.py::test_a_session_cleared_with_the_opt_in_on_stays_local
543.62s call     tests/app_server/test_unified_harness_backend_adapter.py::test_listing_restamps_a_session_whose_local_project_was_removed
543.20s call     tests/app_server/test_unified_harness_backend_adapter.py::test_moving_an_attached_session_keeps_its_new_stamp_on_later_saves
541.60s call     tests/app_server/test_unified_harness_backend_adapter.py::test_a_spawned_start_from_a_custom_agent_session_an_older_build_saved
541.49s call     tests/app_server/test_unified_harness_backend_adapter.py::test_listing_stamps_a_session_open_here_through_its_adapter
541.42s call     tests/app_server/test_unified_harness_backend_adapter.py::test_a_move_made_while_a_listing_restamps_the_session_is_kept[True]
=========================== short test summary info ============================
FAILED tests/app_server/backend_contract/test_worktree_start.py::test_session_git_filters_survive_managed_move_and_live_fork[session_api-True-False] - vibe.app_server.client.AppServerConnectionClosed: App server client closed
FAILED tests/app_server/backend_contract/test_worktree_start.py::test_session_git_filters_survive_managed_move_and_live_fork[session_api-True-True] - vibe.app_server.client.AppServerConnectionClosed: App server client closed
= 2 failed, 13915 passed, 63 skipped, 6 xfailed, 3590 warnings in 1163.19s (0:19:23) =</pre>
