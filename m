From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.11.26 -> 0.11.28
Date: Wed, 15 Jul 2026 22:17:45 +0000
Message-ID: <542136.c4985813747@nixpkgs.nixlore.dev>
In-Reply-To: <542136@nixpkgs.nixlore.dev>
References: <542136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542136#issuecomment-4985813747
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542136`
Commit: `71135707791becebe43f7c42889c0a3f49fd14e4`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- anki
- ki
- mistral-vibe
- mnemosyne

  :white_check_mark: 17 packages built:

- fromager
- gcovr
- hatch (python314Packages.hatch)
- pipx (python314Packages.pipx)
- python313Packages.hatch
- python313Packages.ipycanvas
- python313Packages.langchain-perplexity
- python313Packages.nox
- python313Packages.perplexityai
- python313Packages.pipx
- python313Packages.uv
- python314Packages.ipycanvas
- python314Packages.langchain-perplexity
- python314Packages.nox
- python314Packages.perplexityai
- python314Packages.uv
- uv

---

mistral-vibe
<pre>11.90s call     tests/cli/textual_ui/test_lazy_startup_imports.py::test_constructing_deferred_agent_loop_does_not_import_mcp_package
11.59s call     tests/cli/textual_ui/test_lazy_startup_imports.py::test_importing_tui_app_does_not_import_deferred_startup_modules
11.27s call     tests/test_ui_rewind.py::test_rewind_skips_command_messages
10.92s call     tests/cli/textual_ui/test_lazy_startup_imports.py::test_importing_agent_loop_does_not_import_remote_tool_modules
10.86s call     tests/cli/test_lazy_audio_managers.py::test_importing_tui_app_does_not_import_optional_audio_modules
10.62s call     tests/cli/textual_ui/test_message_queue_ui.py::test_slash_command_rejected_with_warning_when_busy
10.38s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
10.04s call     tests/cli/textual_ui/test_lazy_startup_imports.py::test_importing_mcp_app_does_not_import_mcp_runtime
9.19s call     tests/cli/textual_ui/test_lazy_startup_imports.py::test_importing_cli_entrypoint_does_not_import_git
8.52s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
=========================== short test summary info ============================
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_bash_submitted_during_running_bash_is_queued - assert False
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_ctrl_c_pops_last_queued_item_lifo - AssertionError: assert 0 == 1
 +  where 0 = len(MessageQueue(_items=[], _paused=False))
 +    where MessageQueue(_items=[], _paused=False) = VibeApp(title=&#x27;VibeApp&#x27;, classes={&#x27;-dark-mode&#x27;, &#x27;-theme-ansi-dark&#x27;}, pseudo_classes={&#x27;dark&#x27;, &#x27;ansi&#x27;, &#x27;focus&#x27;})._input_queue
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_slash_command_rejected_with_warning_when_busy - assert False
 +  where False = any(&lt;generator object test_slash_command_rejected_with_warning_when_busy.&lt;locals&gt;.&lt;genexpr&gt; at 0x1281ec2b0&gt;)
FAILED tests/tools/test_ui_bash_execution.py::test_ui_queues_bash_submitted_while_command_running - AssertionError: assert None is not None
 +  where None = VibeApp(title=&#x27;VibeApp&#x27;, classes={&#x27;-dark-mode&#x27;, &#x27;-theme-ansi-dark&#x27;}, pseudo_classes={&#x27;dark&#x27;, &#x27;ansi&#x27;, &#x27;focus&#x27;})._bash_task
====== 4 failed, 4611 passed, 4 skipped, 28 warnings in 331.83s (0:05:31) ======</pre>
