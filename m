From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] managarr: 0.7.1 -> 0.7.2
Date: Sat, 09 May 2026 22:56:01 +0000
Message-ID: <518153.c4413897261@nixpkgs.nixlore.dev>
In-Reply-To: <518153@nixpkgs.nixlore.dev>
References: <518153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518153#issuecomment-4413897261
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518153`
Commit: [`045ec4b25ba92f33ed27d7c4d083fc0bd3173fee`](https://github.com/NixOS/nixpkgs/commit/045ec4b25ba92f33ed27d7c4d083fc0bd3173fee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/045ec4b25ba92f33ed27d7c4d083fc0bd3173fee..pull/518153/head))
Merge: [`3864831c671cbe3f6a9588d4c9bbf09c8f23ca68`](https://github.com/NixOS/nixpkgs/commit/3864831c671cbe3f6a9588d4c9bbf09c8f23ca68)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/25613226502

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- managarr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- managarr

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- managarr

---

Error logs: `x86_64-darwin`

managarr
<pre>    network::sonarr_network::sonarr_network_tests::test::test_extract_and_add_sonarr_tag_ids_vec_add_missing_tags_first
    network::sonarr_network::sonarr_network_tests::test::test_handle_add_sonarr_tag
    network::sonarr_network::sonarr_network_tests::test::test_handle_delete_sonarr_tag_event
    network::sonarr_network::sonarr_network_tests::test::test_handle_get_sonarr_healthcheck_event
    network::sonarr_network::sonarr_network_tests::test::test_handle_get_sonarr_language_profiles_event
    network::sonarr_network::sonarr_network_tests::test::test_handle_get_sonarr_quality_profiles_event
    network::sonarr_network::sonarr_network_tests::test::test_handle_get_sonarr_tags_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_queued_sonarr_events_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_diskspace_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_host_config_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_logs_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_security_config_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_tasks_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_updates_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_status_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_start_sonarr_task_event

test result: FAILED. 5326 passed; 285 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.78s

error: test failed, to rerun pass `--bin managarr`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- managarr

---

Error logs: `aarch64-darwin`

managarr
<pre>    network::sonarr_network::sonarr_network_tests::test::test_extract_and_add_sonarr_tag_ids_vec_add_missing_tags_first
    network::sonarr_network::sonarr_network_tests::test::test_handle_add_sonarr_tag
    network::sonarr_network::sonarr_network_tests::test::test_handle_delete_sonarr_tag_event
    network::sonarr_network::sonarr_network_tests::test::test_handle_get_sonarr_healthcheck_event
    network::sonarr_network::sonarr_network_tests::test::test_handle_get_sonarr_language_profiles_event
    network::sonarr_network::sonarr_network_tests::test::test_handle_get_sonarr_quality_profiles_event
    network::sonarr_network::sonarr_network_tests::test::test_handle_get_sonarr_tags_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_queued_sonarr_events_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_diskspace_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_host_config_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_logs_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_security_config_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_tasks_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_sonarr_updates_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_get_status_event
    network::sonarr_network::system::sonarr_system_network_tests::tests::test_handle_start_sonarr_task_event

test result: FAILED. 5326 passed; 285 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.00s

error: test failed, to rerun pass `--bin managarr`</pre>
