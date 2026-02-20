From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.2.0 -> 2.2.1
Date: Fri, 20 Feb 2026 09:58:33 +0000
Message-ID: <492276.r3831109597@nixpkgs.nixlore.dev>
In-Reply-To: <492276@nixpkgs.nixlore.dev>
References: <492276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492276#pullrequestreview-3831109597
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#492276](https://github.com/NixOS/nixpkgs/pull/492276)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492276`
Commit: [`b9c8ff848dd40cf9a2b780b7c9054066889e6c67`](https://github.com/NixOS/nixpkgs/commit/b9c8ff848dd40cf9a2b780b7c9054066889e6c67) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9c8ff848dd40cf9a2b780b7c9054066889e6c67..pull/492276/head))
Merge: [`ac1e7b44975390ba4e747a8c05e269b2845ec89d`](https://github.com/NixOS/nixpkgs/commit/ac1e7b44975390ba4e747a8c05e269b2845ec89d)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22216998618

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mistral-vibe
- mistral-vibe.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mistral-vibe
- mistral-vibe.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mistral-vibe
- mistral-vibe.dist

---

Error logs: `x86_64-darwin`

mistral-vibe
<pre>  /nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
6.82s call     tests/onboarding/test_ui_onboarding.py::test_ui_gets_through_the_onboarding_successfully
6.15s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
4.37s call     tests/autocompletion/test_file_indexer.py::test_watcher_toggle_flow_off_on_off
2.31s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_fuzzy_matches_subsequence_characters
2.14s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_path_completion_popup_shows_up_to_ten_results
1.92s call     tests/update_notifier/test_ui_update_notification.py::test_ui_displays_whats_new_message_when_content_exists
1.91s call     tests/core/test_auth_crypto.py::TestEncryptDecrypt::test_encrypt_decrypt_roundtrip
1.85s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_pressing_enter_submits_selected_command_and_hides_popup
1.78s call     tests/cli/test_ui_session_resume.py::test_ui_displays_messages_when_resuming_session
1.72s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_fuzzy_matches_word_boundaries
=========================== short test summary info ============================
FAILED tests/autocompletion/test_file_indexer.py::test_watcher_toggle_flow_off_on_off - assert False
 +  where False = _wait_for(&lt;function _assert_created_file_is_indexed.&lt;locals&gt;.&lt;lambda&gt; at 0x1139371a0&gt;)
============ 1 failed, 1207 passed, 4 skipped, 4 warnings in 59.90s ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mistral-vibe
- mistral-vibe.dist

---

Error logs: `aarch64-darwin`

mistral-vibe
<pre>  /nix/store/znmsw270qla0wancc78w2vm71bkin5h2-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
5.95s call     tests/onboarding/test_ui_onboarding.py::test_ui_gets_through_the_onboarding_successfully
5.62s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
4.36s call     tests/autocompletion/test_file_indexer.py::test_watcher_toggle_flow_off_on_off
2.20s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_fuzzy_matches_subsequence_characters
1.83s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_pressing_enter_submits_selected_command_and_hides_popup
1.77s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_path_completion_popup_shows_up_to_ten_results
1.69s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_fuzzy_matches_word_boundaries
1.57s call     tests/backend/test_backend.py::TestBackend::test_backend_complete_streaming_error[https://api.fireworks.ai-GenericBackend-response0]
1.57s call     tests/backend/test_backend.py::TestBackend::test_backend_complete_streaming_error[https://api.fireworks.ai-GenericBackend-response1]
1.44s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_pressing_enter_writes_selected_path_name_and_hides_popup
=========================== short test summary info ============================
FAILED tests/autocompletion/test_file_indexer.py::test_watcher_toggle_flow_off_on_off - assert False
 +  where False = _wait_for(&lt;function _assert_created_file_is_indexed.&lt;locals&gt;.&lt;lambda&gt; at 0x11311ca40&gt;)
============ 1 failed, 1207 passed, 4 skipped, 4 warnings in 35.42s ============</pre>
