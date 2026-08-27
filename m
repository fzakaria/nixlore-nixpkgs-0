From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcp: 1.29.0 -> 2.1.1
Date: Thu, 27 Aug 2026 05:37:09 +0000
Message-ID: <556839.c5434844284@nixpkgs.nixlore.dev>
In-Reply-To: <556839@nixpkgs.nixlore.dev>
References: <556839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556839#issuecomment-5434844284
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556839`
Commit: `7d879a5ce0335b9bfa837693e8363b454a59b3be`

---
### `x86_64-linux`

  :x: 87 packages failed to build:

- adscan
- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- atopile
- cai
- crewai
- docling-serve
- gnome-frog
- ha-mcp
- lasuite-docs
- lasuite-drive
- lasuite-meet
- lean-lsp-mcp
- mcp-nixos
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- mistral-vibe
- music-assistant
- open-webui
- oterm
- pdf-mcp
- pqc-scanner
- python313Packages.atopile
- python313Packages.chromadb
- python313Packages.crewai
- python313Packages.django-mcp-server
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.gradio
- python313Packages.ha-mcp
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.langchain-chroma
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.openai-agents
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.pqc-audit
- python313Packages.pylitterbot
- python313Packages.semgrep
- python313Packages.smolagents
- python313Packages.txtai
- python313Packages.whispers
- python314Packages.atopile
- python314Packages.chromadb
- python314Packages.crewai
- python314Packages.django-mcp-server
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.fastapi-mcp
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.gradio
- python314Packages.ha-mcp
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.langchain-chroma
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.openai-agents
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.pqc-audit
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
- tftui
- vectorcode
- vimPlugins.vectorcode-nvim
- whispers

  :white_check_mark: 28 packages built:

- agentsploit
- glitchtip
- litellm
- markitdown-mcp
- minimax-coding-plan-mcp
- minimax-mcp
- newelle
- pentestgpt
- powerview
- python313Packages.claude-agent-sdk
- python313Packages.kserve
- python313Packages.mcp
- python313Packages.mcp-types
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.outlines
- python313Packages.torchrl
- python313Packages.vllm
- python313Packages.zensical
- python314Packages.claude-agent-sdk
- python314Packages.mcp
- python314Packages.mcp-types
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.zensical
- vllm

---

Error logs: `x86_64-linux`

cai
<pre>
tests/voice/test_pipeline.py::test_voicepipeline_run_multi_turn_split_words
  /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/asyncio/tasks.py:771: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def gather(*coros_or_futures, return_exceptions=False):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_pipeline.py::test_voicepipeline_run_multi_turn_split_words
  /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/asyncio/tasks.py:771: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def gather(*coros_or_futures, return_exceptions=False):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 10.81s ==================

Total CAI Session Cost: $0.000000</pre>

lean-lsp-mcp
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/bmkq1ajvfb5n7qblf1dn1fpg5hy3y2c0-lean-lsp-mcp-0.28.1/lib/python3.14/site-packages/lean_lsp_mcp/__init__.py&quot;, line 9, in &lt;module&gt;
    from lean_lsp_mcp.client_utils import close_shared_client, infer_project_path
  File &quot;/nix/store/bmkq1ajvfb5n7qblf1dn1fpg5hy3y2c0-lean-lsp-mcp-0.28.1/lib/python3.14/site-packages/lean_lsp_mcp/client_utils.py&quot;, line 5, in &lt;module&gt;
    from mcp.server.fastmcp import Context
  File &quot;/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/server/fastmcp.py&quot;, line 16, in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.</pre>

mcp-proxy
<pre>__________________ ERROR collecting tests/test_mcp_server.py ___________________
ImportError while importing test module &#x27;/build/source/tests/test_mcp_server.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
tests/test_mcp_server.py:15: in &lt;module&gt;
    from mcp.client.streamable_http import streamablehttp_client
E   ImportError: cannot import name &#x27;streamablehttp_client&#x27; from &#x27;mcp.client.streamable_http&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/client/streamable_http.py)
_________________ ERROR collecting tests/test_proxy_server.py __________________
ImportError while importing test module &#x27;/build/source/tests/test_proxy_server.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
tests/test_proxy_server.py:21: in &lt;module&gt;
    from mcp.shared.exceptions import McpError
E   ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp.shared.exceptions&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/shared/exceptions.py). Did you mean: &#x27;MCPError&#x27;?
=========================== short test summary info ============================
ERROR tests/test_cli_arguments.py
ERROR tests/test_mcp_server.py
ERROR tests/test_proxy_server.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 3 errors in 2.84s ===============================</pre>

mcp-server-fetch
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/q9zy87wdpr4mvmnd5zwj2xz0m4k3l4m1-mcp-server-fetch-2026.8.18/lib/python3.14/site-packages/mcp_server_fetch/__init__.py&quot;, line 1, in &lt;module&gt;
    from .server import serve
  File &quot;/nix/store/q9zy87wdpr4mvmnd5zwj2xz0m4k3l4m1-mcp-server-fetch-2026.8.18/lib/python3.14/site-packages/mcp_server_fetch/server.py&quot;, line 6, in &lt;module&gt;
    from mcp.shared.exceptions import McpError
ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp.shared.exceptions&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/shared/exceptions.py). Did you mean: &#x27;MCPError&#x27;?</pre>

mcp-server-git
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mcp_server_git-2026.8.18-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mcp_server_git-2026.8.18-py3-none-any.whl
  - mcp&lt;2,&gt;=1.29.0 not satisfied by version 2.1.1</pre>

mcp-server-time
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mcp_server_time-2026.8.18-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mcp_server_time-2026.8.18-py3-none-any.whl
  - mcp&lt;2,&gt;=1.29.0 not satisfied by version 2.1.1</pre>

mistral-vibe
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest --ignore-glob=tests/test_install_script.py --ignore-glob=tests/snapshots/ --ignore-glob=tests/e2e/agent_loop_characterization/test_resume.py --ignore-glob=tests/e2e/agent_loop_characterization/test_subagents.py --ignore-glob=tests/e2e/agent_loop_characterization/test_tool_execution.py --ignore-glob=tests/e2e/agent_loop_characterization/test_tool_permissions.py --ignore-glob=tests/e2e/agent_loop_characterization/test_user_interaction.py --ignore-glob=tests/e2e/test_cli_tui_fresh_install.py --ignore-glob=tests/e2e/test_cli_tui_hooks.py --ignore-glob=tests/e2e/test_cli_tui_onboarding.py --ignore-glob=tests/e2e/test_cli_tui_session_exit.py --ignore-glob=tests/e2e/test_cli_tui_streaming.py --ignore-glob=tests/e2e/test_cli_tui_tool_approval.py --ignore-glob=tests/acp/test_acp_entrypoint_smoke.py -k not\ \(test_aclose_terminates_real_subprocess\)\ and\ not\ \(test_persists_real_subprocess_state_across_calls\)\ and\ not\ \(test_changes_when_file_changes\)\ and\ not\ \(test_generic_backend_streaming_uses_ssl_cert_file\)\ and\ not\ \(test_preserves_accents_when_matching_latin1_encoded_file\)\ and\ not\ \(test_orchestrator_deepcopies_and_stays_functional\) --numprocesses=8
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:20: in &lt;module&gt;
    from tests.stubs.fake_mcp_registry import FakeMCPRegistry
tests/stubs/fake_mcp_registry.py:5: in &lt;module&gt;
    from vibe.core.tools.mcp import MCPRegistry
vibe/core/tools/mcp/__init__.py:3: in &lt;module&gt;
    from vibe.core.tools.mcp.pool import MCPConnectionPool
vibe/core/tools/mcp/pool.py:12: in &lt;module&gt;
    from vibe.core.tools.mcp.tools import (
vibe/core/tools/mcp/tools.py:33: in &lt;module&gt;
    from vibe.core.tools.mcp_sampling import MCPSamplingHandler
vibe/core/tools/mcp_sampling.py:8: in &lt;module&gt;
    from mcp.shared.context import RequestContext
E   ImportError: cannot import name &#x27;RequestContext&#x27; from &#x27;mcp.shared.context&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/shared/context.py)</pre>

pqc-scanner
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_mcp.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_mcp.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_mcp.py:16: in &lt;module&gt;
    from pqc_scanner.interfaces import mcp_server  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/fini8p54jyh4al2yd4mfizcmar95ng9i-python3.14-pqc-audit-0.4.1/lib/python3.14/site-packages/pqc_scanner/interfaces/mcp_server.py:14: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
=========================== short test summary info ============================
ERROR tests/test_mcp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.63s ===============================</pre>

python313Packages.django-mcp-server
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/6lb1jgf1yk0k4ixmgbzznxcrk3sjc8xd-python3.13-django-mcp-server-0.5.6/lib/python3.13/site-packages/mcp_server/__init__.py&quot;, line 1, in &lt;module&gt;
    from .djangomcp import global_mcp_server as mcp_server
  File &quot;/nix/store/6lb1jgf1yk0k4ixmgbzznxcrk3sjc8xd-python3.13-django-mcp-server-0.5.6/lib/python3.13/site-packages/mcp_server/djangomcp.py&quot;, line 16, in &lt;module&gt;
    from mcp.server import FastMCP
ImportError: cannot import name &#x27;FastMCP&#x27; from &#x27;mcp.server&#x27; (/nix/store/6r57w897piblhg2kqddwdxj2bc30yvwz-python3.13-mcp-2.1.1/lib/python3.13/site-packages/mcp/server/__init__.py)</pre>

python313Packages.docling-mcp
<pre>E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
_______________ ERROR collecting tests/test_generation_tools.py ________________
ImportError while importing test module &#x27;/build/source/tests/test_generation_tools.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_generation_tools.py:8: in &lt;module&gt;
    from docling_mcp.shared import local_document_cache
docling_mcp/shared.py:3: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/6r57w897piblhg2kqddwdxj2bc30yvwz-python3.13-mcp-2.1.1/lib/python3.13/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
=========================== short test summary info ============================
ERROR tests/test_document_manipulation.py
ERROR tests/test_generation_tools.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 8.08s ===============================</pre>

python313Packages.fastapi-mcp
<pre>&lt;frozen importlib._bootstrap&gt;:1331: in _find_and_load_unlocked
    ???
&lt;frozen importlib._bootstrap&gt;:935: in _load_unlocked
    ???
/nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:188: in exec_module
    exec(co, module.__dict__)
tests/test_mcp_simple_app.py:6: in &lt;module&gt;
    from mcp.shared.memory import create_connected_server_and_client_session
E   ImportError: cannot import name &#x27;create_connected_server_and_client_session&#x27; from &#x27;mcp.shared.memory&#x27; (/nix/store/6r57w897piblhg2kqddwdxj2bc30yvwz-python3.13-mcp-2.1.1/lib/python3.13/site-packages/mcp/shared/memory.py)
=============================== warnings summary ===============================
../../nix/store/j9bz9hw6fkw8bbv3yzq6hlyk15x1anzv-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2423
  /nix/store/j9bz9hw6fkw8bbv3yzq6hlyk15x1anzv-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2423: PydanticDeprecatedSince211: The `__get_pydantic_core_schema__` method of the `BaseModel` class is deprecated. If you are calling `super().__get_pydantic_core_schema__` when overriding the method on a Pydantic model, consider using `handler(source)` instead. However, note that overriding this method on models can lead to unexpected side effects. Deprecated in Pydantic V2.11 to be removed in V3.0.
    schema = annotation_get_schema(source, get_inner_schema)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_mcp_complex_app.py
ERROR tests/test_mcp_simple_app.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 2 errors in 1.11s =========================</pre>

python313Packages.fastmcp
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastmcp
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/apps --ignore-glob=tests/test_apps_prefab.py --ignore-glob=tests/test_fastmcp_app.py --ignore-glob=tests/client/test_stdio.py -k not\ \(test_github_api_schema_performance\)\ and\ not\ \(test_single_server_config_include_tags_filtering\)\ and\ not\ \(test_run_mcp_config\)\ and\ not\ \(test_uv_transport\)\ and\ not\ \(test_uv_transport_module\)\ and\ not\ \(test_nested_streamable_http_server_resolves_correctly\)\ and\ not\ \(TestPrefabAppConfig\)\ and\ not\ \(test_doc_examples_quality\)\ and\ not\ \(test_run_dev_apps_with_host\)\ and\ not\ \(test_run_dev_apps_log_panel_propagation\)\ and\ not\ \(test_temporary_settings\)\ and\ not\ \(test_multi_client\)\ and\ not\ \(test_multi_server\)\ and\ not\ \(test_server_starts_without_auth\)\ and\ not\ \(test_canonical_multi_client_with_transforms\)\ and\ not\ \(test_unauthorized_access\)\ and\ not\ \(test_rate_limiting_recovery_over_time\)\ and\ not\ \(test_rate_limiting_with_different_operations\)\ and\ not\ \(test_timeout\)\ and\ not\ \(test_stateful_proxy\)\ and\ not\ \(test_concurrent_log_requests_no_mixing\)\ and\ not\ \(test_multi_proxies_no_mixing\) --numprocesses=8
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:17: in &lt;module&gt;
    from fastmcp.utilities.tests import temporary_settings
fastmcp_slim/fastmcp/utilities/tests.py:16: in &lt;module&gt;
    from fastmcp.client.auth.oauth import OAuth
fastmcp_slim/fastmcp/client/__init__.py:19: in &lt;module&gt;
    raise ImportError(_install_hints.CLIENT_SUPPORT) from exc
E   ImportError: FastMCP client support is not installed. Install `fastmcp` or `fastmcp-slim[client]`.</pre>

python313Packages.gradio
<pre>E   ImportError: cannot import name &#x27;streamablehttp_client&#x27; from &#x27;mcp.client.streamable_http&#x27; (/nix/store/6r57w897piblhg2kqddwdxj2bc30yvwz-python3.13-mcp-2.1.1/lib/python3.13/site-packages/mcp/client/streamable_http.py)
=============================== warnings summary ===============================
../../nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: GRADIO_ANALYTICS_ENABLED

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

client/python/test/test_utils.py:26
  /build/source/client/python/test/test_utils.py:26: PytestCollectionWarning: cannot collect test class &#x27;TestEnum&#x27; because it has a __init__ constructor (from: client/python/test/test_utils.py)
    class TestEnum(Enum):

test/components/test_state.py:8
  /build/source/test/components/test_state.py:8: PytestCollectionWarning: cannot collect test class &#x27;TestModel&#x27; because it has a __init__ constructor (from: test/components/test_state.py)
    class TestModel(BaseModel):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_mcp.py
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========================= 3 warnings, 1 error in 6.55s =========================</pre>

python313Packages.openai-agents
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.18.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.18.1-py3-none-any.whl
  - mcp&lt;2,&gt;=1.19.0 not satisfied by version 2.1.1
  - websockets not installed</pre>

python313Packages.posthog
<pre>=============================== warnings summary ===============================
../../nix/store/pjzqkrs09mxm35q8v0557p272by1jwbr-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py:267
  ../../nix/store/pjzqkrs09mxm35q8v0557p272by1jwbr-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py:267: PytestWarning: usefixtures() in posthog/test/test_utils_acceptance.py::test_clean_sdk_payload_values_before_capture without arguments has no effect
    @pytest.mark.usefixtures(*func_args)

../../nix/store/pjzqkrs09mxm35q8v0557p272by1jwbr-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py:267
  ../../nix/store/pjzqkrs09mxm35q8v0557p272by1jwbr-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py:267: PytestWarning: usefixtures() in posthog/test/test_utils_acceptance.py::test_reuse_cached_feature_flag_evaluations_safely without arguments has no effect
    @pytest.mark.usefixtures(*func_args)

../../nix/store/pjzqkrs09mxm35q8v0557p272by1jwbr-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py:267
  ../../nix/store/pjzqkrs09mxm35q8v0557p272by1jwbr-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/scenario.py:267: PytestWarning: usefixtures() in posthog/test/test_utils_acceptance.py::test_build_runtime_system_context without arguments has no effect
    @pytest.mark.usefixtures(*func_args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR posthog/test/mcp/test_fastmcp.py
ERROR posthog/test/mcp/test_features_m4.py
ERROR posthog/test/mcp/test_review_fixes.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
=========== 2 skipped, 84 deselected, 3 warnings, 3 errors in 38.43s ===========</pre>

python313Packages.pqc-audit
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_mcp.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_mcp.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_mcp.py:16: in &lt;module&gt;
    from pqc_scanner.interfaces import mcp_server  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/g4h5clv1hq2bakv2ai18q7zw8llizcin-python3.13-pqc-audit-0.4.1/lib/python3.13/site-packages/pqc_scanner/interfaces/mcp_server.py:14: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/6r57w897piblhg2kqddwdxj2bc30yvwz-python3.13-mcp-2.1.1/lib/python3.13/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
=========================== short test summary info ============================
ERROR tests/test_mcp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 5.65s ===============================</pre>

python313Packages.semgrep
<pre>Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/default/e2e --ignore-glob=tests/default/e2e-other --ignore-glob=tests/default/e2e-pysemgrep --ignore-glob=tests/default/mcp -k not\ \(clean_project_url\)\ and\ not\ \(test_debug_performance\)\ and\ not\ \(test_parse_exclude_rules_auto\)\ and\ not\ \(test_send\)\ and\ not\ \(TestConfigLoaderForProducts\)\ and\ not\ \(test_install_command_download_error_records_download_reason\)\ and\ not\ \(test_install_command_metrics_off\)\ and\ not\ \(test_install_command_sends_failure_metrics\)\ and\ not\ \(test_install_command_sends_metrics_when_logged_in\)\ and\ not\ \(test_run_install_success_records_outcome\)\ and\ not\ \(test_run_install_version_check_failure_records_error\)
ImportError while loading conftest &#x27;/build/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/3r4hilyarzkylkhc99yblmvm8fnn1j9l-python3.13-semgrep-1.172.0/lib/python3.13/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/3r4hilyarzkylkhc99yblmvm8fnn1j9l-python3.13-semgrep-1.172.0/lib/python3.13/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/6r57w897piblhg2kqddwdxj2bc30yvwz-python3.13-mcp-2.1.1/lib/python3.13/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.</pre>

python314Packages.django-mcp-server
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/63spcmhnc4bz2aw2wlf063pa059rn3p5-python3.14-django-mcp-server-0.5.6/lib/python3.14/site-packages/mcp_server/__init__.py&quot;, line 1, in &lt;module&gt;
    from .djangomcp import global_mcp_server as mcp_server
  File &quot;/nix/store/63spcmhnc4bz2aw2wlf063pa059rn3p5-python3.14-django-mcp-server-0.5.6/lib/python3.14/site-packages/mcp_server/djangomcp.py&quot;, line 16, in &lt;module&gt;
    from mcp.server import FastMCP
ImportError: cannot import name &#x27;FastMCP&#x27; from &#x27;mcp.server&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/server/__init__.py)</pre>

python314Packages.docling-mcp
<pre>E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
_______________ ERROR collecting tests/test_generation_tools.py ________________
ImportError while importing test module &#x27;/build/source/tests/test_generation_tools.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_generation_tools.py:8: in &lt;module&gt;
    from docling_mcp.shared import local_document_cache
docling_mcp/shared.py:3: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
=========================== short test summary info ============================
ERROR tests/test_document_manipulation.py
ERROR tests/test_generation_tools.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 7.51s ===============================</pre>

python314Packages.fastapi-mcp
<pre>&lt;frozen importlib._bootstrap&gt;:1342: in _find_and_load_unlocked
    ???
&lt;frozen importlib._bootstrap&gt;:938: in _load_unlocked
    ???
/nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/assertion/rewrite.py:188: in exec_module
    exec(co, module.__dict__)
tests/test_mcp_simple_app.py:6: in &lt;module&gt;
    from mcp.shared.memory import create_connected_server_and_client_session
E   ImportError: cannot import name &#x27;create_connected_server_and_client_session&#x27; from &#x27;mcp.shared.memory&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/shared/memory.py)
=============================== warnings summary ===============================
../../nix/store/81yh0r3i66ff6na45axsbxw0ds9slyhm-python3.14-pydantic-2.13.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2423
  /nix/store/81yh0r3i66ff6na45axsbxw0ds9slyhm-python3.14-pydantic-2.13.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2423: PydanticDeprecatedSince211: The `__get_pydantic_core_schema__` method of the `BaseModel` class is deprecated. If you are calling `super().__get_pydantic_core_schema__` when overriding the method on a Pydantic model, consider using `handler(source)` instead. However, note that overriding this method on models can lead to unexpected side effects. Deprecated in Pydantic V2.11 to be removed in V3.0.
    schema = annotation_get_schema(source, get_inner_schema)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_mcp_complex_app.py
ERROR tests/test_mcp_simple_app.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 2 errors in 1.70s =========================</pre>

python314Packages.fastmcp-slim
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/pnafbcb6wvxivwv4hjf6dj71ivp4xphq-python3.14-fastmcp-slim-3.4.7
checking for references to /build/ in /nix/store/pnafbcb6wvxivwv4hjf6dj71ivp4xphq-python3.14-fastmcp-slim-3.4.7...
patching script interpreter paths in /nix/store/pnafbcb6wvxivwv4hjf6dj71ivp4xphq-python3.14-fastmcp-slim-3.4.7
stripping (with command strip and flags -S -p) in /nix/store/pnafbcb6wvxivwv4hjf6dj71ivp4xphq-python3.14-fastmcp-slim-3.4.7/lib /nix/store/pnafbcb6wvxivwv4hjf6dj71ivp4xphq-python3.14-fastmcp-slim-3.4.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/d7w9n6k5752ijbn3vxlf05cxk2prwr2a-python3.14-fastmcp-slim-3.4.7-dist
checking for references to /build/ in /nix/store/d7w9n6k5752ijbn3vxlf05cxk2prwr2a-python3.14-fastmcp-slim-3.4.7-dist...
patching script interpreter paths in /nix/store/d7w9n6k5752ijbn3vxlf05cxk2prwr2a-python3.14-fastmcp-slim-3.4.7-dist
Rewriting #!/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14 to #!/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7
wrapping `/nix/store/pnafbcb6wvxivwv4hjf6dj71ivp4xphq-python3.14-fastmcp-slim-3.4.7/bin/fastmcp&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
Traceback (most recent call last):
  File &quot;&lt;stdin&gt;&quot;, line 3, in &lt;module&gt;
  File &quot;/nix/store/pnafbcb6wvxivwv4hjf6dj71ivp4xphq-python3.14-fastmcp-slim-3.4.7/lib/python3.14/site-packages/fastmcp/tools/__init__.py&quot;, line 3, in &lt;module&gt;
    from .function_tool import FunctionTool, tool
  File &quot;/nix/store/pnafbcb6wvxivwv4hjf6dj71ivp4xphq-python3.14-fastmcp-slim-3.4.7/lib/python3.14/site-packages/fastmcp/tools/function_tool.py&quot;, line 27, in &lt;module&gt;
    from mcp.shared.exceptions import McpError
ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp.shared.exceptions&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/shared/exceptions.py). Did you mean: &#x27;MCPError&#x27;?</pre>

python314Packages.gradio
<pre>E   ImportError: cannot import name &#x27;streamablehttp_client&#x27; from &#x27;mcp.client.streamable_http&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/client/streamable_http.py)
=============================== warnings summary ===============================
../../nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: GRADIO_ANALYTICS_ENABLED

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

client/python/test/test_utils.py:26
  /build/source/client/python/test/test_utils.py:26: PytestCollectionWarning: cannot collect test class &#x27;TestEnum&#x27; because it has a __new__ constructor (from: client/python/test/test_utils.py)
    class TestEnum(Enum):

test/components/test_state.py:8
  /build/source/test/components/test_state.py:8: PytestCollectionWarning: cannot collect test class &#x27;TestModel&#x27; because it has a __init__ constructor (from: test/components/test_state.py)
    class TestModel(BaseModel):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_mcp.py
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========================= 3 warnings, 1 error in 9.86s =========================</pre>

python314Packages.openai-agents
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.18.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.18.1-py3-none-any.whl
  - mcp&lt;2,&gt;=1.19.0 not satisfied by version 2.1.1
  - websockets not installed</pre>

python314Packages.posthog
<pre>
../../nix/store/qrk322hd3imffx0bbfcdxkjnbw8qkskf-python3.14-pytest-bdd-7.1.2/lib/python3.14/site-packages/pytest_bdd/scenario.py:267
  ../../nix/store/qrk322hd3imffx0bbfcdxkjnbw8qkskf-python3.14-pytest-bdd-7.1.2/lib/python3.14/site-packages/pytest_bdd/scenario.py:267: PytestWarning: usefixtures() in posthog/test/test_utils_acceptance.py::test_clean_sdk_payload_values_before_capture without arguments has no effect
    @pytest.mark.usefixtures(*func_args)

../../nix/store/qrk322hd3imffx0bbfcdxkjnbw8qkskf-python3.14-pytest-bdd-7.1.2/lib/python3.14/site-packages/pytest_bdd/scenario.py:267
  ../../nix/store/qrk322hd3imffx0bbfcdxkjnbw8qkskf-python3.14-pytest-bdd-7.1.2/lib/python3.14/site-packages/pytest_bdd/scenario.py:267: PytestWarning: usefixtures() in posthog/test/test_utils_acceptance.py::test_reuse_cached_feature_flag_evaluations_safely without arguments has no effect
    @pytest.mark.usefixtures(*func_args)

../../nix/store/qrk322hd3imffx0bbfcdxkjnbw8qkskf-python3.14-pytest-bdd-7.1.2/lib/python3.14/site-packages/pytest_bdd/scenario.py:267
  ../../nix/store/qrk322hd3imffx0bbfcdxkjnbw8qkskf-python3.14-pytest-bdd-7.1.2/lib/python3.14/site-packages/pytest_bdd/scenario.py:267: PytestWarning: usefixtures() in posthog/test/test_utils_acceptance.py::test_build_runtime_system_context without arguments has no effect
    @pytest.mark.usefixtures(*func_args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR posthog/test/mcp/test_fastmcp.py
ERROR posthog/test/mcp/test_features_m4.py
ERROR posthog/test/mcp/test_review_fixes.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
=========== 2 skipped, 84 deselected, 4 warnings, 3 errors in 4.90s ============</pre>

python314Packages.pqc-audit
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_mcp.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_mcp.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_mcp.py:16: in &lt;module&gt;
    from pqc_scanner.interfaces import mcp_server  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/zfw4w3jwc5bfr6prb5z6ivpgdc0502fz-python3.14-pqc-audit-0.4.1/lib/python3.14/site-packages/pqc_scanner/interfaces/mcp_server.py:14: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
=========================== short test summary info ============================
ERROR tests/test_mcp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.63s ===============================</pre>

python314Packages.semgrep
<pre>Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/default/e2e --ignore-glob=tests/default/e2e-other --ignore-glob=tests/default/e2e-pysemgrep --ignore-glob=tests/default/mcp -k not\ \(clean_project_url\)\ and\ not\ \(test_debug_performance\)\ and\ not\ \(test_parse_exclude_rules_auto\)\ and\ not\ \(test_send\)\ and\ not\ \(TestConfigLoaderForProducts\)\ and\ not\ \(test_install_command_download_error_records_download_reason\)\ and\ not\ \(test_install_command_metrics_off\)\ and\ not\ \(test_install_command_sends_failure_metrics\)\ and\ not\ \(test_install_command_sends_metrics_when_logged_in\)\ and\ not\ \(test_run_install_success_records_outcome\)\ and\ not\ \(test_run_install_version_check_failure_records_error\)
ImportError while loading conftest &#x27;/build/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/p9ahr12lf0b6ab28kxdnp61iw1dfz1vx-python3.14-semgrep-1.172.0/lib/python3.14/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/p9ahr12lf0b6ab28kxdnp61iw1dfz1vx-python3.14-semgrep-1.172.0/lib/python3.14/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.</pre>

semgrep
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/default/e2e --ignore-glob=tests/default/e2e-other --ignore-glob=tests/default/e2e-pysemgrep --ignore-glob=tests/default/mcp -k not\ \(clean_project_url\)\ and\ not\ \(test_debug_performance\)\ and\ not\ \(test_parse_exclude_rules_auto\)\ and\ not\ \(test_send\)\ and\ not\ \(TestConfigLoaderForProducts\)\ and\ not\ \(test_install_command_download_error_records_download_reason\)\ and\ not\ \(test_install_command_metrics_off\)\ and\ not\ \(test_install_command_sends_failure_metrics\)\ and\ not\ \(test_install_command_sends_metrics_when_logged_in\)\ and\ not\ \(test_run_install_success_records_outcome\)\ and\ not\ \(test_run_install_version_check_failure_records_error\)
ImportError while loading conftest &#x27;/build/source/cli/tests/conftest.py&#x27;.
tests/conftest.py:64: in &lt;module&gt;
    from semgrep.cli import cli
/nix/store/357xavhipz9pgjgjsgy5qfnhszp1fq18-python3.14-semgrep-1.172.0/lib/python3.14/site-packages/semgrep/cli.py:25: in &lt;module&gt;
    from semgrep.commands.mcp import semgrep_mcp
/nix/store/357xavhipz9pgjgjsgy5qfnhszp1fq18-python3.14-semgrep-1.172.0/lib/python3.14/site-packages/semgrep/commands/mcp.py:19: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.</pre>

tests.home-assistant-components.mcp
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/mcp -vvv
ImportError while loading conftest &#x27;/build/source/tests/components/mcp/conftest.py&#x27;.
tests/components/mcp/conftest.py:15: in &lt;module&gt;
    from homeassistant.components.mcp.const import (
homeassistant/components/mcp/__init__.py:14: in &lt;module&gt;
    from .coordinator import ModelContextProtocolCoordinator, TokenManager
homeassistant/components/mcp/coordinator.py:11: in &lt;module&gt;
    from mcp import McpError
E   ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/__init__.py). Did you mean: &#x27;MCPError&#x27;?</pre>

tests.home-assistant-components.mcp_server
<pre>    ???
/nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/assertion/rewrite.py:188: in exec_module
    exec(co, module.__dict__)
tests/components/mcp_server/test_http.py:16: in &lt;module&gt;
    from mcp.shared.exceptions import McpError
E   ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp.shared.exceptions&#x27; (/nix/store/g66w0wbzbv471s7k5z3p0clh90bn3zc9-python3.14-mcp-2.1.1/lib/python3.14/site-packages/mcp/shared/exceptions.py). Did you mean: &#x27;MCPError&#x27;?
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):

tests/conftest.py:153
  /build/source/tests/conftest.py:153: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/mcp_server/test_http.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 1 error in 13.21s =========================</pre>
