From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistralai: 2.9.4 -> 2.10.1
Date: Sat, 19 Sep 2026 21:20:12 +0000
Message-ID: <565017.c5745383042@nixpkgs.nixlore.dev>
In-Reply-To: <565017@nixpkgs.nixlore.dev>
References: <565017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565017#issuecomment-5745383042
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565017`
Commit: `fa42429891b15311ae84618b6d569a5c50c88285`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- mistral-vibe

  ✅ 8 packages built:

- python313Packages.mistralai
- python314Packages.mistralai
- lasuite-docs
- python313Packages.outlines
- python313Packages.kserve
- vllm
- python313Packages.torchrl
- python313Packages.vllm

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- mistral-vibe

  ✅ 4 packages built:

- python314Packages.mistralai
- python313Packages.mistralai
- python313Packages.outlines
- lasuite-docs

---
### `aarch64-darwin`

  ✅ 4 packages built:

- mistral-vibe
- python314Packages.mistralai
- python313Packages.mistralai
- python313Packages.outlines

---

mistral-vibe
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
7.29s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
6.69s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.29s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.03s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.95s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
5.94s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
5.60s call     tests/core/test_history_properties.py::test_manual_edits_during_review_stay_projectable
5.55s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.51s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
5.28s call     tests/cli/textual_ui/test_queue_selection_ui.py::test_edit_mode_hint_persists_until_exit
=========================== short test summary info ============================
FAILED tests/core/config/test_fingerprint.py::TestCreateFileFingerprint::test_changes_when_file_changes - AssertionError: assert &#x27;32:10663544:1789852755418314732:7&#x27; != &#x27;32:10663544:1789852755418314732:7&#x27;
 +  where &#x27;32:10663544:1789852755418314732:7&#x27; = create_file_fingerprint(&lt;_io.BufferedReader name=&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw60/test_cwd95/config.toml&#x27;&gt;)
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
========= 5 failed, 10480 passed, 239 skipped, 290 warnings in 41.91s ==========</pre>

---

mistral-vibe
<pre>    if asyncio.iscoroutinefunction(handler):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
6.88s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
6.72s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.16s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
5.86s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.53s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
5.38s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.24s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
5.12s call     tests/cli/textual_ui/test_queue_selection_ui.py::test_edit_mode_hint_persists_until_exit
4.75s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
4.66s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
=========================== short test summary info ============================
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
========= 4 failed, 10480 passed, 239 skipped, 114 warnings in 43.33s ==========</pre>
