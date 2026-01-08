From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.altair: 5.5.0 -> 6.0.0
Date: Thu, 08 Jan 2026 05:22:06 +0000
Message-ID: <477968.c3721958882@nixpkgs.nixlore.dev>
In-Reply-To: <477968@nixpkgs.nixlore.dev>
References: <477968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477968#issuecomment-3721958882
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477968`
Commit: `46c8e57ed64bbe1cf82047a163e2aa0212719bd3`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 66 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-avatar.dist
- python313Packages.streamlit-card
- python313Packages.streamlit-card.dist
- python313Packages.streamlit-echarts
- python313Packages.streamlit-echarts.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-kpi-card.dist
- python313Packages.streamlit-notify
- python313Packages.streamlit-notify.dist
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.vega
- python314Packages.vega.dist
- rembg
- rembg.dist

---

Error logs: `x86_64-linux`

python314Packages.smolagents
<pre>0.01s call     tests/test_default_tools.py::TestPythonInterpreterTool::test_imports_work
0.01s call     tests/test_utils.py::test_agent_gradio_app_template_excludes_class_keyword
0.01s call     tests/test_agents.py::TestToolCallingAgent::test_process_tool_calls[test_case1]
0.01s call     tests/test_agents.py::test_tool_calling_agents_raises_tool_call_error_being_invoked_with_wrong_arguments[arguments0]
0.01s call     tests/test_agents.py::test_tool_calling_agents_raises_tool_call_error_being_invoked_with_wrong_arguments[arguments2]
0.01s call     tests/test_agents.py::test_tool_calling_agents_raises_tool_call_error_being_invoked_with_wrong_arguments[arguments3]
0.01s call     tests/test_agents.py::TestToolCallingAgent::test_process_tool_calls[test_case3]
0.01s call     tests/test_agents.py::test_tool_calling_agents_raises_tool_call_error_being_invoked_with_wrong_arguments[arguments1]
0.01s call     tests/test_agents.py::test_tool_calling_agents_raises_agent_execution_error_when_tool_raises
0.01s call     tests/test_agents.py::TestToolCallingAgent::test_process_tool_calls[test_case6]
0.01s call     tests/test_agents.py::TestToolCallingAgent::test_process_tool_calls[test_case4]
0.01s call     tests/test_agents.py::TestToolCallingAgent::test_process_tool_calls[test_case0]
0.01s call     tests/test_agents.py::TestToolCallingAgent::test_process_tool_calls[test_case5]
0.01s call     tests/test_agents.py::TestToolCallingAgent::test_process_tool_calls[test_case2]
0.01s call     tests/test_agents.py::TestAgent::test_setup_agent_with_empty_toolbox

(2287 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_gradio_ui.py::TestStreamToGradio::test_stream_to_gradio_memory_step - TypeError: &#x27;function&#x27; object is not subscriptable
==== 1 failed, 753 passed, 58 skipped, 40 deselected, 20 warnings in 12.04s ====</pre>
