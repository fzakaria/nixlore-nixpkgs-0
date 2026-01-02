From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp: update postPatch
Date: Fri, 02 Jan 2026 21:15:20 +0000
Message-ID: <476364.c3706238147@nixpkgs.nixlore.dev>
In-Reply-To: <476364@nixpkgs.nixlore.dev>
References: <476364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476364#issuecomment-3706238147
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476364`
Commit: `fa82e35cff84e48b3fff7b58b4eae9b8f7f994fc`

---
### `aarch64-darwin`

  :x: 18 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python314Packages.fastmcp
- python314Packages.fastmcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- rembg
- rembg.dist

  :white_check_mark: 43 packages built:

- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- mistral-vibe
- mistral-vibe.dist
- powerview
- powerview.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.mcp
- python314Packages.mcp.dist
- python314Packages.mcpadapt
- python314Packages.mcpadapt.dist
- python314Packages.openai-agents
- python314Packages.openai-agents.dist
- python314Packages.semgrep
- python314Packages.semgrep.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

python313Packages.fastmcp
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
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
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-2.12.5-py3-none-any.whl
  - mcp&lt;1.17.0,&gt;=1.12.4 not satisfied by version 1.25.0</pre>

python313Packages.gradio
<pre>      raise AttributeError(attribute)
  AttributeError: __pydantic_core_schema__

  During handling of the above exception, another exception occurred:

  Traceback (most recent call last):
    File &quot;/nix/store/l9vr0z6wz4gg6npwvvs224z983q9wn8d-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/_internal/_schema_generation_shared.py&quot;, line 72, in __init__
      def __init__(

  ResourceWarning: unclosed &lt;socket.socket fd=34, family=1, type=1, proto=0&gt;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_mcp.py::test_x_gradio_user_mcp_gets_set - OSError: Cannot find empty port in range: 7860-7959. You can specify a different port by setting the GRADIO_SERVER_PORT environment variable or passing the `server_port` parameter to `launch()`.
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
==== 1 failed, 378 passed, 231 deselected, 4 xfailed, 53 warnings in 21.76s ====</pre>
