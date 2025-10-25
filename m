From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp: 1.15.0 -> 1.19.0
Date: Sat, 25 Oct 2025 05:46:15 +0000
Message-ID: <449696.c3445924811@nixpkgs.nixlore.dev>
In-Reply-To: <449696@nixpkgs.nixlore.dev>
References: <449696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449696#issuecomment-3445924811
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449696`
Commit: `63af54e75a742eba020ace69f61c11ace70d721d`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- docling-serve
- docling-serve.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-serve
- python313Packages.docling-serve.dist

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

  :white_check_mark: 48 packages built:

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
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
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
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist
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
=================== 34 passed, 1 warning, 22 errors in 8.49s ===================</pre>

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
  - mcp&lt;1.17.0,&gt;=1.12.4 not satisfied by version 1.18.0</pre>
