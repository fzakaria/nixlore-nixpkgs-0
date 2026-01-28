From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mcp: 1.25.0 -> 1.26.0
Date: Wed, 28 Jan 2026 12:28:28 +0000
Message-ID: <483941.c3811034634@nixpkgs.nixlore.dev>
In-Reply-To: <483941@nixpkgs.nixlore.dev>
References: <483941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483941#issuecomment-3811034634
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483941`
Commit: `642ed6e41f2a5e2f8ae382a4105df9b2a8601cb9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)

  :white_check_mark: 85 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- litellm
- litellm.dist
- mcp-nixos
- mcp-nixos.dist
- mcp-proxy
- mcp-proxy.dist
- mistral-vibe
- mistral-vibe.dist
- open-webui
- open-webui.dist
- oterm
- oterm.dist
- pentestgpt
- pentestgpt.dist
- powerview
- powerview.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.kserve
- python313Packages.kserve.dist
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
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist
- python314Packages.django-mcp-server
- python314Packages.django-mcp-server.dist
- python314Packages.fastapi-mcp
- python314Packages.fastapi-mcp.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.mcp
- python314Packages.mcp.dist
- python314Packages.mcpadapt
- python314Packages.mcpadapt.dist
- python314Packages.openai-agents
- python314Packages.openai-agents.dist
- python314Packages.semgrep
- python314Packages.semgrep.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.whispers
- python314Packages.whispers.dist
- rembg
- rembg.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- tests.home-assistant-component-tests.mcp
- tests.home-assistant-component-tests.mcp_server
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vllm
- vllm.dist

---

Error logs: `x86_64-linux`

crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_with_import_error
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:41: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some_module&quot;, purpose=&quot;testing error handling&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_with_attr
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:52: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    loads = require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;loads&quot;)

../../../../nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-350t_zoy&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-jffbz3po&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_crew_thread_safety.py::TestCrewThreadSafety::test_parallel_crews_thread_safety - crewai.utilities.errors.DatabaseOperationError: Database initialization err...
========== 1 failed, 1118 passed, 7 skipped, 1617 warnings in 47.58s ===========</pre>
