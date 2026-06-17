From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mcp: 1.26.0 -> 1.27.0; python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Wed, 17 Jun 2026 21:00:39 +0000
Message-ID: <532679.c4735384304@nixpkgs.nixlore.dev>
In-Reply-To: <532679@nixpkgs.nixlore.dev>
References: <532679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532679#issuecomment-4735384304
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532679`
Commit: `9c733567f67817e16a7e6f23693dada626c460cc`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 1 package failed to build:

- mistral-vibe

  :white_check_mark: 54 packages built:

- atopile (python313Packages.atopile)
- crewai (python313Packages.crewai)
- glitchtip
- ha-mcp
- lasuite-docs
- lean-lsp-mcp
- litellm
- markitdown-mcp
- mcp-nixos
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- open-webui
- oterm
- pentestgpt
- powerview
- python313Packages.claude-agent-sdk
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.gradio
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openai-agents
- python313Packages.outlines
- semgrep (python313Packages.semgrep)
- python313Packages.smolagents
- python313Packages.txtai
- whispers (python313Packages.whispers)
- python314Packages.atopile
- python314Packages.claude-agent-sdk
- python314Packages.crewai
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.gradio
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openai-agents
- python314Packages.semgrep
- python314Packages.smolagents
- python314Packages.txtai
- python314Packages.whispers
- rembg
- route-detect
- swaggerhole
- tests.home-assistant-components.mcp
- tests.home-assistant-components.mcp_server
- vectorcode
- vimPlugins.vectorcode-nvim

---

mistral-vibe
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
9.66s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
8.30s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
6.73s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.62s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
6.29s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
5.69s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
5.30s call     tests/onboarding/test_ui_onboarding.py::test_ui_preserves_completed_browser_sign_in_during_success_delay
5.24s call     tests/onboarding/test_ui_onboarding.py::test_ui_retry_hides_old_sign_in_url_and_uses_fresh_attempt_url
5.11s call     tests/onboarding/test_ui_onboarding.py::test_ui_completes_browser_sign_in_and_retries_after_failure
5.05s call     tests/onboarding/test_ui_onboarding.py::test_ui_delays_browser_sign_in_url_help
=========================== short test summary info ============================
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_bash_submitted_during_running_bash_is_queued - AssertionError: assert 0 == 1
 +  where 0 = len(MessageQueue(_items=[], _paused=False))
 +    where MessageQueue(_items=[], _paused=False) = VibeApp(title=&#x27;VibeApp&#x27;, classes={&#x27;-dark-mode&#x27;, &#x27;-theme-ansi-dark&#x27;}, pseudo_classes={&#x27;dark&#x27;, &#x27;ansi&#x27;, &#x27;focus&#x27;})._input_queue
=========== 1 failed, 3980 passed, 4 skipped, 25 warnings in 45.92s ============</pre>
