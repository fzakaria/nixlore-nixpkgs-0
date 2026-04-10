From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.7.3 -> 2.9.2
Date: Fri, 10 Apr 2026 17:14:21 +0000
Message-ID: <508679.c4225478006@nixpkgs.nixlore.dev>
In-Reply-To: <508679@nixpkgs.nixlore.dev>
References: <508679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508679#issuecomment-4225478006
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508679`
Commit: `846957e794c81b89b03d0f6e9268e2eff43bb0c7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mistral-vibe
- mistral-vibe.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mistral-vibe
- mistral-vibe.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- mistral-vibe
- mistral-vibe.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- mistral-vibe
- mistral-vibe.dist

---

Error logs: `x86_64-linux`

mistral-vibe
<pre>  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
6.52s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
6.02s call     tests/onboarding/test_ui_onboarding.py::test_ui_gets_through_the_onboarding_successfully
4.05s call     tests/test_ui_rewind.py::test_rewind_skips_command_messages
3.71s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_pressing_enter_submits_selected_command_and_hides_popup
3.65s call     tests/test_ui_rewind.py::test_rewind_mode_activates_on_alt_up
3.57s call     tests/test_ui_rewind.py::test_rewind_navigates_to_previous_message
3.48s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_path_completion_popup_shows_up_to_ten_results
3.42s call     tests/test_ui_rewind.py::test_rewind_escape_exits_mode
3.33s call     tests/cli/textual_ui/test_manual_command_output_cap.py::test_large_bang_command_output_is_capped_in_history
3.32s call     tests/test_ui_rewind.py::test_rewind_ctrl_p_n_alternate_bindings
=========================== short test summary info ============================
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
=========== 4 failed, 2207 passed, 4 skipped, 67 warnings in 24.38s ============</pre>

---

Error logs: `aarch64-linux`

mistral-vibe
<pre>  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
7.16s call     tests/core/test_auth_crypto.py::TestEncryptDecrypt::test_encrypt_decrypt_roundtrip
6.34s call     tests/onboarding/test_ui_onboarding.py::test_ui_gets_through_the_onboarding_successfully
5.44s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
3.06s call     tests/test_ui_rewind.py::test_rewind_ctrl_p_n_alternate_bindings
3.06s call     tests/test_ui_rewind.py::test_rewind_skips_command_messages
3.05s call     tests/test_ui_rewind.py::test_rewind_navigates_down
2.91s call     tests/test_ui_rewind.py::test_rewind_navigates_to_previous_message
2.89s call     tests/test_ui_rewind.py::test_rewind_escape_exits_mode
2.81s call     tests/test_ui_rewind.py::test_rewind_highlights_last_user_message
2.66s call     tests/test_ui_rewind.py::test_rewind_mode_activates_on_alt_up
=========================== short test summary info ============================
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
=========== 4 failed, 2207 passed, 4 skipped, 23 warnings in 19.62s ============</pre>
