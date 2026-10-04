From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: fix build
Date: Sun, 04 Oct 2026 14:24:21 +0000
Message-ID: <570142.c5981014621@nixpkgs.nixlore.dev>
In-Reply-To: <570142@nixpkgs.nixlore.dev>
References: <570142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570142#issuecomment-5981014621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570142`
Commit: `1cf2c705bbb491929d03e49f841657f830f5cb84`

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
<pre>tests/cli/textual_ui/test_message_queue_ui.py: 1 warning
  /build/source/vibe/cli/textual_ui/app.py:2456: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(handler):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
7.45s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
7.27s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.70s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.67s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
6.60s call     tests/core/test_history_properties.py::test_manual_edits_during_review_stay_projectable
6.31s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
5.86s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.66s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
5.47s call     tests/cli/textual_ui/test_queue_selection_ui.py::test_edit_mode_hint_persists_until_exit
5.14s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
=========================== short test summary info ============================
FAILED tests/core/config/test_fingerprint.py::TestCreateFileFingerprint::test_changes_when_file_changes - AssertionError: assert &#x27;32:12420401:1791121218777702442:7&#x27; != &#x27;32:12420401:1791121218777702442:7&#x27;
 +  where &#x27;32:12420401:1791121218777702442:7&#x27; = create_file_fingerprint(&lt;_io.BufferedReader name=&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw48/test_cwd72/config.toml&#x27;&gt;)
==== 1 failed, 10480 passed, 239 skipped, 290 warnings in 697.17s (0:11:37) ====</pre>
