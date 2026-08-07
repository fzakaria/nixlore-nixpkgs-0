From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mistral-vibe: 2.23.3 -> 2.24.0
Date: Fri, 07 Aug 2026 07:48:39 +0000
Message-ID: <549949.c5214083704@nixpkgs.nixlore.dev>
In-Reply-To: <549949@nixpkgs.nixlore.dev>
References: <549949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549949#issuecomment-5214083704
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549949 --package mistral-vibe`
Commit: `4461629fe9790ff25ddc019417437b6a316f49e8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mistral-vibe

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mistral-vibe

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mistral-vibe

---

mistral-vibe
<pre>============================= slowest 10 durations =============================
6.79s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
6.55s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.17s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
5.78s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.59s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
5.30s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
5.30s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.14s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
4.75s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
4.46s call     tests/onboarding/test_ui_onboarding.py::test_ui_delays_browser_sign_in_url_help
=========================== short test summary info ============================
FAILED tests/core/config/test_fingerprint.py::TestCreateFileFingerprint::test_changes_when_file_changes - AssertionError: assert &#x27;32:7019604:1786088787524901663:7&#x27; != &#x27;32:7019604:1786088787524901663:7&#x27;
 +  where &#x27;32:7019604:1786088787524901663:7&#x27; = create_file_fingerprint(&lt;_io.BufferedReader name=&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw4/test_cwd75/config.toml&#x27;&gt;)
FAILED tests/e2e/test_cli_tui_fresh_install.py::test_fresh_wheel_install_can_spawn_cli_and_complete_happy_path - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;build&#x27;, &#x27;--wheel&#x27;, &#x27;--out-dir&#x27;, &#x27;/build/pytest-of-nixbld/pytest-0/popen-gw28/test_fresh_wheel_install_can_s0/dist&#x27;]&#x27; returned non-zero exit status 2.
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
========== 6 failed, 8495 passed, 15 skipped, 284 warnings in 25.85s ===========</pre>

---

mistral-vibe
<pre>============================= slowest 10 durations =============================
9.64s call     tests/core/test_history_properties.py::test_manual_edits_during_review_stay_projectable
9.14s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
7.42s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
7.11s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
6.74s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.58s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
6.28s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
6.02s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.73s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
5.19s call     tests/onboarding/test_ui_onboarding.py::test_ui_retry_hides_old_sign_in_url_and_uses_fresh_attempt_url
=========================== short test summary info ============================
FAILED tests/core/config/test_fingerprint.py::TestCreateFileFingerprint::test_changes_when_file_changes - AssertionError: assert &#x27;33:40004:1786088816838737972:7&#x27; != &#x27;33:40004:1786088816838737972:7&#x27;
 +  where &#x27;33:40004:1786088816838737972:7&#x27; = create_file_fingerprint(&lt;_io.BufferedReader name=&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw9/test_cwd175/config.toml&#x27;&gt;)
FAILED tests/e2e/test_cli_tui_fresh_install.py::test_fresh_wheel_install_can_spawn_cli_and_complete_happy_path - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;build&#x27;, &#x27;--wheel&#x27;, &#x27;--out-dir&#x27;, &#x27;/build/pytest-of-nixbld/pytest-0/popen-gw3/test_fresh_wheel_install_can_s0/dist&#x27;]&#x27; returned non-zero exit status 2.
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
========== 6 failed, 8495 passed, 15 skipped, 108 warnings in 58.61s ===========</pre>

---

mistral-vibe
<pre>5.19s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
4.64s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
4.54s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
=========================== short test summary info ============================
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_on_file_deletion - assert False
 +  where False = _wait_for(&lt;function test_updates_index_on_file_deletion.&lt;locals&gt;.&lt;lambda&gt; at 0x1144503b0&gt;)
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_on_file_creation - assert False
 +  where False = _wait_for(&lt;function test_updates_index_on_file_creation.&lt;locals&gt;.&lt;lambda&gt; at 0x114e9c670&gt;)
FAILED tests/autocompletion/test_file_indexer.py::test_rebuilds_index_when_mass_change_threshold_is_exceeded - assert False
 +  where False = _wait_for(&lt;function test_rebuilds_index_when_mass_change_threshold_is_exceeded.&lt;locals&gt;.&lt;lambda&gt; at 0x11750e400&gt;)
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_incrementally_by_default - assert False
 +  where False = _wait_for(&lt;function test_updates_index_incrementally_by_default.&lt;locals&gt;.&lt;lambda&gt; at 0x10b29eb90&gt;)
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_on_folder_rename - assert False
 +  where False = _wait_for(&lt;function test_updates_index_on_folder_rename.&lt;locals&gt;.&lt;lambda&gt; at 0x114be92d0&gt;)
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_on_file_rename - assert False
 +  where False = _wait_for(&lt;function test_updates_index_on_file_rename.&lt;locals&gt;.&lt;lambda&gt; at 0x115274930&gt;)
FAILED tests/autocompletion/test_file_indexer.py::test_watcher_toggle_flow_off_on_off - assert False
 +  where False = _wait_for(&lt;function _assert_created_file_is_indexed.&lt;locals&gt;.&lt;lambda&gt; at 0x113696770&gt;)
FAILED tests/e2e/test_cli_tui_fresh_install.py::test_fresh_wheel_install_can_spawn_cli_and_complete_happy_path - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;build&#x27;, &#x27;--wheel&#x27;, &#x27;--out-dir&#x27;, &#x27;/nix/var/nix/builds/nix-92914-1609160872/pytest-of-_nixbld1/pytest-0/popen-gw0/test_fresh_wheel_install_can_s0/dist&#x27;]&#x27; returned non-zero exit status 2.
===== 8 failed, 8493 passed, 15 skipped, 51 warnings in 138.97s (0:02:18) ======</pre>
