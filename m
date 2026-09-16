From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agent-client-protocol: 0.12.0 -> 0.12.1
Date: Wed, 16 Sep 2026 20:50:53 +0000
Message-ID: <558455.c5704325941@nixpkgs.nixlore.dev>
In-Reply-To: <558455@nixpkgs.nixlore.dev>
References: <558455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558455#issuecomment-5704325941
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558455 --skip-package python313Packages.torchrl`
Commit: `2fccda48113bf8817058c749276e9cc7e593949d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- mistral-vibe

  ✅ 9 packages built:

- python314Packages.mistralai
- python314Packages.agent-client-protocol
- python313Packages.mistralai
- python313Packages.agent-client-protocol
- python313Packages.outlines
- vllm
- python313Packages.vllm
- lasuite-docs
- python313Packages.kserve

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- mistral-vibe

  ✅ 6 packages built:

- python314Packages.agent-client-protocol
- python314Packages.mistralai
- python313Packages.agent-client-protocol
- python313Packages.mistralai
- python313Packages.outlines
- lasuite-docs

---
### `aarch64-darwin`

  ✅ 6 packages built:

- python313Packages.agent-client-protocol
- python313Packages.mistralai
- mistral-vibe
- python314Packages.agent-client-protocol
- python314Packages.mistralai
- python313Packages.outlines

---

mistral-vibe
<pre>============================= slowest 10 durations =============================
8.31s call     tests/core/test_history_properties.py::test_manual_edits_during_review_stay_projectable
7.86s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
7.61s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
7.52s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
7.20s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
7.03s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
6.84s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
6.40s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.94s call     tests/onboarding/test_ui_onboarding.py::test_ui_copy_url_has_no_success_or_failure_notification
5.91s call     tests/cli/textual_ui/test_queue_selection_ui.py::test_edit_mode_hint_persists_until_exit
=========================== short test summary info ============================
FAILED tests/core/config/test_fingerprint.py::TestCreateFileFingerprint::test_changes_when_file_changes - AssertionError: assert &#x27;32:16293967:1789591792660743103:7&#x27; != &#x27;32:16293967:1789591792660743103:7&#x27;
 +  where &#x27;32:16293967:1789591792660743103:7&#x27; = create_file_fingerprint(&lt;_io.BufferedReader name=&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw46/test_cwd65/config.toml&#x27;&gt;)
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_steer_requests_invoked_skill_injection - assert False
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
========= 6 failed, 10479 passed, 239 skipped, 290 warnings in 53.68s ==========</pre>

---

mistral-vibe
<pre>============================= slowest 10 durations =============================
6.96s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
6.75s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.23s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
5.97s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.46s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
5.44s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.26s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
5.19s call     tests/cli/textual_ui/test_queue_selection_ui.py::test_edit_mode_hint_persists_until_exit
5.05s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
4.71s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
=========================== short test summary info ============================
FAILED tests/app_server/test_transport.py::test_stdio_session_start_maps_agent_config_workdir_to_runtime_cwd - assert 0 == 1
 +  where 0 = len([])
FAILED tests/cli/test_ui_teleport_availability.py::test_account_read_updates_subscription_banner - textual.worker.WorkerFailed: Worker raised exception: NoMatches(&quot;No nodes match &#x27;#chat&#x27; on WordSelectScreen(id=&#x27;_default&#x27;)&quot;)
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
========= 6 failed, 10478 passed, 239 skipped, 114 warnings in 41.70s ==========</pre>
