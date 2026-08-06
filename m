From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp: 1.27.1 -> 1.29.0
Date: Thu, 06 Aug 2026 18:51:07 +0000
Message-ID: <549359.c5208338569@nixpkgs.nixlore.dev>
In-Reply-To: <549359@nixpkgs.nixlore.dev>
References: <549359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549359#issuecomment-5208338569
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549359`
Commit: `28c95d393d821210e6dde5a4e6e44b53d54f2e19`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mistral-vibe
- python313Packages.torchrl

  :white_check_mark: 71 packages built:

- atopile
- cai
- crewai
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
- music-assistant
- open-webui
- oterm
- pdf-mcp
- pentestgpt
- powerview
- python313Packages.atopile
- python313Packages.claude-agent-sdk
- python313Packages.crewai
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.gradio
- python313Packages.kserve
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openai-agents
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.outlines
- python313Packages.pylitterbot
- python313Packages.semgrep
- python313Packages.smolagents
- python313Packages.txtai
- python313Packages.vllm
- python313Packages.whispers
- python314Packages.atopile
- python314Packages.claude-agent-sdk
- python314Packages.crewai
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.fastmcp
- python314Packages.gradio
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openai-agents
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pylitterbot
- python314Packages.semgrep
- python314Packages.smolagents
- python314Packages.txtai
- python314Packages.whispers
- rembg
- route-detect
- seagoat
- semgrep
- swaggerhole
- tests.home-assistant-components.litterrobot
- tests.home-assistant-components.mcp
- tests.home-assistant-components.mcp_server
- vectorcode
- vimPlugins.vectorcode-nvim
- vllm
- whispers

---

mistral-vibe
<pre>10.12s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
9.99s call     tests/cli/test_ui_theme_picker.py::test_theme_picker_persists_auto_and_applies_resolved_theme
=========================== short test summary info ============================
FAILED tests/cli/test_ui_skill_dispatch.py::test_skill_without_args_displays_literal_command - TimeoutError: UserMessage containing &#x27;/my-skill&#x27; did not appear within 1.0s
FAILED tests/cli/test_ui_session_incremental_renderer.py::test_chat_scroll_does_not_reanchor_during_text_selection[vibe_config_schema] - AssertionError: Condition was not met within the timeout
FAILED tests/cli/test_ui_skill_dispatch.py::test_queued_head_skill_injects_skill_tool_message - textual.css.query.NoMatches: No nodes match &#x27;ChatInputContainer&#x27; on WordSelectScreen(id=&#x27;_default&#x27;)
FAILED tests/cli/test_ui_session_incremental_renderer.py::test_ui_session_incremental_loader_pages_before_initial_snapshot[vibe_config_schema] - AssertionError: Condition was not met within the timeout
FAILED tests/cli/test_ui_skill_dispatch.py::test_skill_prompt_flushed_before_bash_injects_skill_tool_message - textual.css.query.NoMatches: No nodes match &#x27;ChatInputContainer&#x27; on WordSelectScreen(id=&#x27;_default&#x27;)
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_bash_submitted_during_running_bash_is_queued - AssertionError: assert 0 == 1
 +  where 0 = len(MessageQueue(_items=[], _paused=False))
 +    where MessageQueue(_items=[], _paused=False) = VibeApp(title=&#x27;VibeApp&#x27;, classes={&#x27;-dark-mode&#x27;, &#x27;-theme-ansi-dark&#x27;}, pseudo_classes={&#x27;dark&#x27;, &#x27;ansi&#x27;, &#x27;focus&#x27;})._input_queue
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_escape_pauses_queue_when_job_running - AssertionError: assert 0 == 1
 +  where 0 = len(MessageQueue(_items=[], _paused=False))
 +    where MessageQueue(_items=[], _paused=False) = VibeApp(title=&#x27;VibeApp&#x27;, classes={&#x27;-dark-mode&#x27;, &#x27;-theme-ansi-dark&#x27;}, pseudo_classes={&#x27;dark&#x27;, &#x27;ansi&#x27;, &#x27;focus&#x27;})._input_queue
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_slash_command_rejected_with_warning_when_busy - assert False
 +  where False = any(&lt;generator object test_slash_command_rejected_with_warning_when_busy.&lt;locals&gt;.&lt;genexpr&gt; at 0x7fffc7f5f9f0&gt;)
FAILED tests/cli/textual_ui/test_message_queue_ui.py::test_ctrl_c_pops_last_queued_item_lifo - AssertionError: assert 0 == 2
 +  where 0 = len(MessageQueue(_items=[], _paused=False))
 +    where MessageQueue(_items=[], _paused=False) = VibeApp(title=&#x27;VibeApp&#x27;, classes={&#x27;-dark-mode&#x27;, &#x27;-theme-ansi-dark&#x27;}, pseudo_classes={&#x27;dark&#x27;, &#x27;ansi&#x27;, &#x27;focus&#x27;})._input_queue
===== 9 failed, 8164 passed, 15 skipped, 48 warnings in 293.91s (0:04:53) ======</pre>

python313Packages.torchrl
<pre>SKIPPED [1] test/transforms/test_normalization.py:617: CUDA not available
SKIPPED [1] test/transforms/test_normalization.py:617: MPS not available
SKIPPED [1] test/transforms/test_normalization.py:678: CUDA not available
SKIPPED [1] test/transforms/test_normalization.py:678: MPS not available
SKIPPED [1] test/transforms/test_normalization.py:913: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/transforms/test_timer_video.py:151: matplotlib not installed
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_specs_and_rollout - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_sparse_coordinate_reward - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_construction_time_positions - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_reset_position_overrides - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_macro_helper_api - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_menagerie_ur5e_when_available - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_urscript_macro_smoke - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiAsyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiAsyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiSyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiSyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiAsyncCollector--1] - RuntimeError: RB is empty
= 5 failed, 22858 passed, 3316 skipped, 2560 deselected, 7 xfailed, 43119 warnings, 15 rerun in 5421.14s (1:30:21) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
