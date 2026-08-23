From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.agent-client-protocol: 0.12.0 -> 0.12.1
Date: Sun, 23 Aug 2026 08:43:30 +0000
Message-ID: <555416.c5385120786@nixpkgs.nixlore.dev>
In-Reply-To: <555416@nixpkgs.nixlore.dev>
References: <555416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555416#issuecomment-5385120786
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555416`
Commit: `acae8e727d31f074238d886385e48994f803cd80`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mistral-vibe
- python313Packages.agent-client-protocol
- python314Packages.agent-client-protocol

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mistral-vibe

  :white_check_mark: 2 packages built:

- python313Packages.agent-client-protocol
- python314Packages.agent-client-protocol

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mistral-vibe

  :white_check_mark: 2 packages built:

- python313Packages.agent-client-protocol
- python314Packages.agent-client-protocol

---

mistral-vibe
<pre>  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
11.52s call     tests/core/test_history_properties.py::test_manual_edits_during_review_stay_projectable
8.91s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
8.30s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
8.09s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
8.01s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
7.57s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
7.07s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
6.90s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.90s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
6.01s call     tests/onboarding/test_ui_onboarding.py::test_ui_copy_url_has_no_success_or_failure_notification
=========================== short test summary info ============================
FAILED tests/cli/test_ui_skill_dispatch.py::test_skill_without_args_displays_literal_command - textual.worker.WorkerFailed: Worker raised exception: MountError(&quot;Can&#x27;t mount widget(s) before ToolGroup(classes=&#x27;tool-group&#x27;) is mounted&quot;)
FAILED tests/cli/test_ui_skill_dispatch.py::test_skill_without_args_does_not_add_extra_text - textual.worker.WorkerFailed: Worker raised exception: MountError(&quot;Can&#x27;t mount widget(s) before ToolGroup(classes=&#x27;tool-group&#x27;) is mounted&quot;)
FAILED tests/cli/test_ui_skill_dispatch.py::test_skill_with_args_displays_literal_command_with_args - textual.worker.WorkerFailed: Worker raised exception: MountError(&quot;Can&#x27;t mount widget(s) before ToolGroup(classes=&#x27;tool-group&#x27;) is mounted&quot;)
FAILED tests/cli/test_ui_skill_dispatch.py::test_idle_skill_fires_telemetry - textual.worker.WorkerFailed: Worker raised exception: MountError(&quot;Can&#x27;t mount widget(s) before ToolGroup(classes=&#x27;tool-group&#x27;) is mounted&quot;)
===== 4 failed, 9433 passed, 34 skipped, 100 warnings in 91.57s (0:01:31) ======</pre>

---

mistral-vibe
<pre>  /nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7/lib/python3.14/asyncio/locks.py:90: RuntimeWarning: coroutine &#x27;connect_tcp.&lt;locals&gt;.try_connect&#x27; was never awaited
    async def acquire(self):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
7.18s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
6.60s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.14s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
5.95s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.43s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
5.38s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
5.31s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
4.69s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
4.63s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
4.42s call     tests/onboarding/test_ui_onboarding.py::test_ui_delays_browser_sign_in_url_help
=========================== short test summary info ============================
FAILED tests/app_server/test_transport.py::test_stdio_server_uses_the_same_json_rpc_lifecycle - IndexError: list index out of range
===== 1 failed, 9429 passed, 34 skipped, 62 warnings in 157.81s (0:02:37) ======</pre>
