From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp: 1.15.0 -> 1.19.0
Date: Tue, 28 Oct 2025 03:56:20 +0000
Message-ID: <449696.c3454418131@nixpkgs.nixlore.dev>
In-Reply-To: <449696@nixpkgs.nixlore.dev>
References: <449696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449696#issuecomment-3454418131
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449696`
Commit: `f203ff677af599bddbb8dde8a1165315c55c734a`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- home-assistant-component-tests.mcp
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 60 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- open-webui
- open-webui.dist
- powerview
- powerview.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.semgrep
- python312Packages.semgrep.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.whispers
- python312Packages.whispers.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- rembg
- rembg.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

home-assistant-component-tests.mcp
<pre>ERROR tests/components/mcp/test_config_flow.py::test_form_mcp_client_error[side_effect2-cannot_connect] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_form_mcp_client_error[Exception-unknown] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_input_form_validation_error[user_input0] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_input_form_validation_error[user_input1] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_unique_url - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_server_missing_capbilities - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_oauth_discovery_flow_without_credentials - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_authentication_flow[discovery] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_authentication_flow[relative_paths] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_authentication_flow[no_discovery_metadata] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_oauth_discovery_failure[side_effect0-timeout_connect] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_oauth_discovery_failure[side_effect1-cannot_connect] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_oauth_discovery_failure[side_effect2-cannot_connect] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_oauth_discovery_failure[Exception-unknown] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_authentication_flow_server_failure_abort[side_effect0-timeout_connect] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_authentication_flow_server_failure_abort[side_effect1-cannot_connect] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_authentication_flow_server_failure_abort[side_effect2-cannot_connect] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_authentication_flow_server_failure_abort[Exception-unknown] - Failed: Description not found for placeholder `example_url` in component.mc...
ERROR tests/components/mcp/test_config_flow.py::test_authentication_flow_server_missing_tool_capabilities - Failed: Description not found for placeholder `example_url` in component.mc...
=================== 34 passed, 1 warning, 22 errors in 5.54s ===================</pre>

python312Packages.fastmcp
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting UV_DYNAMIC_VERSIONING_BYPASS to 2.12.5
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fastmcp-2.12.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-2.12.5-py3-none-any.whl
  - mcp&lt;1.17.0,&gt;=1.12.4 not satisfied by version 1.19.0</pre>
