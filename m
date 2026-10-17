From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Sat, 17 Oct 2026 02:16:56 +0000
Message-ID: <575004.c6228400240@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#issuecomment-6228400240
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575004`
Commit: `40c01c82acb16702ba333ac842cc5e7320261600`

---
### `x86_64-linux`

  ⏩ 16 packages marked as broken and skipped:

- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- mcp-nixos
- oterm
- pdf-mcp
- powerview
- music-assistant
- python313Packages.fastmcp-slim
- python313Packages.fastmcp
- python313Packages.pylitterbot
- python313Packages.ha-mcp
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.ha-mcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.mcp_2
- python314Packages.mcp_2

  ❌ 77 packages failed to build:

- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat
- aider-chat-with-browser
- atopile
- adscan
- aider-chat-with-help
- cai
- gnome-frog
- docling-serve
- crewai
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- aider-chat-full
- mistral-vibe
- lasuite-docs
- lasuite-drive
- lasuite-meet
- obliteratus
- newelle
- pqc-scanner
- open-webui
- python313Packages.django-mcp-server
- python313Packages.chromadb
- python313Packages.fastapi-mcp
- mobsf
- python313Packages.atopile
- python313Packages.docling-serve
- python313Packages.gradio
- python313Packages.jupysql-plugin
- python313Packages.langchain-chroma
- python313Packages.jupysql
- python313Packages.libsast
- python313Packages.openai-agents
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.pqc-audit
- python313Packages.semgrep
- python313Packages.smolagents
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.txtai
- python313Packages.whispers
- python314Packages.chromadb
- python313Packages.crewai
- python314Packages.django-mcp-server
- python314Packages.docling-serve
- python314Packages.atopile
- python314Packages.fastapi-mcp
- python314Packages.gradio
- python314Packages.langchain-chroma
- python314Packages.jupysql-plugin
- python314Packages.libsast
- python314Packages.openai-agents
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.pqc-audit
- python314Packages.semgrep
- python314Packages.crewai
- python314Packages.smolagents
- python314Packages.jupysql
- python314Packages.whispers
- route-detect
- python314Packages.llama-index-vector-stores-chroma
- seagoat
- semgrep
- python314Packages.txtai
- swaggerhole
- tftui
- rembg
- tests.home-assistant-components.mcp
- python313Packages.torchrl
- whispers
- tests.home-assistant-components.mcp_server
- vectorcode
- vimPlugins.vectorcode-nvim

  ✅ 25 packages built:

- agentsploit
- glitchtip
- mcp-reva
- litellm
- pentestgpt
- python313Packages.claude-agent-sdk
- python313Packages.docling-mcp
- python313Packages.dspy
- python313Packages.mcpadapt
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.mistralai
- python313Packages.pywiim
- python313Packages.outlines
- python313Packages.vllm
- python314Packages.claude-agent-sdk
- python313Packages.kserve
- python314Packages.dspy
- python313Packages.vllm-tt-plugin
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pywiim
- python314Packages.docling-mcp
- user-scanner
- vllm

---

Error logs: `x86_64-linux`

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:2259: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __init__(self, name, parent):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 15.12s ==================

Total CAI Session Cost: $0.000000</pre>

docling-serve
<pre>adding &#x27;docling_serve/tools/__init__.py&#x27;
adding &#x27;docling_serve/tools/debug_ray_state.py&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/METADATA&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/WHEEL&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/top_level.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.29.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.29.0...OK
Repacking wheel as ./docling_serve-1.29.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.29.0-py3-none-any.whl
  - websockets&lt;17.0,&gt;=14.0 not satisfied by version 17.0.1</pre>

mcp-proxy
<pre>stripping (with command strip and flags -S -p) in /nix/store/6ig9px1hmdhqk1nrgna4x9zl601szd3n-mcp-proxy-0.12.0/lib /nix/store/6ig9px1hmdhqk1nrgna4x9zl601szd3n-mcp-proxy-0.12.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/6ig9px1hmdhqk1nrgna4x9zl601szd3n-mcp-proxy-0.12.0/bin/mcp-proxy&#x27;...
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/6ig9px1hmdhqk1nrgna4x9zl601szd3n-mcp-proxy-0.12.0/bin/mcp-reverse-proxy&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 0.12.0 in the output of the command /nix/store/6ig9px1hmdhqk1nrgna4x9zl601szd3n-mcp-proxy-0.12.0/bin/mcp-proxy --version
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.mcp-proxy-wrapped&quot;, line 6, in &lt;module&gt;
    from mcp_proxy.__main__ import main
  File &quot;{{storeDir}}/lib/python3.14/site-packages/mcp_proxy/__main__.py&quot;, line 23, in &lt;module&gt;
    from .mcp_server import DEFAULT_EXPOSE_HEADERS, MCPServerSettings, run_mcp_server
  File &quot;{{storeDir}}/lib/python3.14/site-packages/mcp_proxy/mcp_server.py&quot;, line 24, in &lt;module&gt;
    from .proxy_server import create_proxy_server
  File &quot;{{storeDir}}/lib/python3.14/site-packages/mcp_proxy/proxy_server.py&quot;, line 11, in &lt;module&gt;
    from mcp.server.lowlevel.server import request_ctx
ImportError: cannot import name &#x27;request_ctx&#x27; from &#x27;mcp.server.lowlevel.server&#x27; ({{storeDir}}/lib/python3.14/site-packages/mcp/server/lowlevel/server.py)</pre>

mcp-server-fetch
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/d1cvfdf9lbv3hb1zdkvs0s2w28npib4n-mcp-server-fetch-2026.8.31/lib/python3.14/site-packages/mcp_server_fetch/__init__.py&quot;, line 1, in &lt;module&gt;
    from .server import serve
  File &quot;/nix/store/d1cvfdf9lbv3hb1zdkvs0s2w28npib4n-mcp-server-fetch-2026.8.31/lib/python3.14/site-packages/mcp_server_fetch/server.py&quot;, line 6, in &lt;module&gt;
    from mcp.shared.exceptions import McpError
ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp.shared.exceptions&#x27; (/nix/store/v2mw6s9xs6zqham224i4js52qv035m3x-python3.14-mcp-2.2.0/lib/python3.14/site-packages/mcp/shared/exceptions.py). Did you mean: &#x27;MCPError&#x27;?</pre>

mcp-server-git
<pre>unpacking source archive /nix/store/xhzkyf6hcwn7va4gpc18i2y6fgjg0m6l-source
source root is source/src/git/
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/src/git/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mcp_server_git-0.6.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mcp_server_git-0.6.2-py3-none-any.whl
  - mcp&lt;2,&gt;=1.29.0 not satisfied by version 2.2.0</pre>

mcp-server-time
<pre>unpacking source archive /nix/store/xhzkyf6hcwn7va4gpc18i2y6fgjg0m6l-source
source root is source/src/time/
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/src/time/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mcp_server_time-0.6.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mcp_server_time-0.6.2-py3-none-any.whl
  - mcp&lt;2,&gt;=1.29.0 not satisfied by version 2.2.0</pre>

mistral-vibe
<pre>    from tests.stubs.app_server import create_test_app_server_session
tests/stubs/app_server.py:8: in &lt;module&gt;
    from vibe.app_server._legacy_composition import create_legacy_app_server
vibe/app_server/_legacy_composition.py:6: in &lt;module&gt;
    from vibe.app_server._legacy_session_runtime import (
vibe/app_server/_legacy_session_runtime.py:25: in &lt;module&gt;
    from vibe.app_server._legacy_session_backend import (
vibe/app_server/_legacy_session_backend.py:13: in &lt;module&gt;
    from vibe.app_server._mcp_authorization_bridge import RegistryAuthorizationProvider
vibe/app_server/_mcp_authorization_bridge.py:15: in &lt;module&gt;
    from vibe.core.tools.mcp.authorization import (
vibe/core/tools/mcp/__init__.py:3: in &lt;module&gt;
    from vibe.core.tools.mcp.pool import MCPConnectionPool
vibe/core/tools/mcp/pool.py:12: in &lt;module&gt;
    from vibe.core.tools.mcp.tools import (
vibe/core/tools/mcp/tools.py:35: in &lt;module&gt;
    from vibe.core.tools.mcp_sampling import MCPSamplingHandler
vibe/core/tools/mcp_sampling.py:8: in &lt;module&gt;
    from mcp.shared.context import RequestContext
E   ImportError: cannot import name &#x27;RequestContext&#x27; from &#x27;mcp.shared.context&#x27; (/nix/store/v2mw6s9xs6zqham224i4js52qv035m3x-python3.14-mcp-2.2.0/lib/python3.14/site-packages/mcp/shared/context.py)</pre>

newelle
<pre>Installing /build/source/src/handlers/image_generator/openrouter_image_handler.py to /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0/share/newelle/newelle/handlers/image_generator
Running custom install script &#x27;/nix/store/sdywqhfily8324mqijjs03hhqrz5vjkz-glib-2.88.3-dev/bin/glib-compile-schemas /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0/share/glib-2.0/schemas&#x27;
Running custom install script &#x27;/nix/store/98zpq1mj2hrmh6ymd044i7y9whzxll5a-gtk4-4.22.4/bin/gtk4-update-icon-cache -q -t -f /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0/share/icons/hicolor&#x27;
Running custom install script &#x27;/nix/store/2yk15wvidbavx4317k5rvnpgzfklxqlx-desktop-file-utils-0.28/bin/update-desktop-database -q /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0/share/applications&#x27;
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Removing /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0
checking for references to /build/ in /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0...
patching script interpreter paths in /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/63l28ixpas548nv7ynziz6bj7h0ms0mb-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/9qh7i54hk78czcdvxwd78q4i1idc9mc3-ffmpeg-9.0.2-bin/bin</pre>

pqc-scanner
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_mcp.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_mcp.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_mcp.py:16: in &lt;module&gt;
    from pqc_scanner.interfaces import mcp_server  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3vqxzp7qghw35zmac7vz905jnqj095cd-python3.14-pqc-audit-0.4.1/lib/python3.14/site-packages/pqc_scanner/interfaces/mcp_server.py:14: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/v2mw6s9xs6zqham224i4js52qv035m3x-python3.14-mcp-2.2.0/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
=========================== short test summary info ============================
ERROR tests/test_mcp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.25s ===============================</pre>

python313Packages.django-mcp-server
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/cfff23nqc3ynzc92bn5s7cg9kn06y802-python3.13-django-mcp-server-0.5.6/lib/python3.13/site-packages/mcp_server/__init__.py&quot;, line 1, in &lt;module&gt;
    from .djangomcp import global_mcp_server as mcp_server
  File &quot;/nix/store/cfff23nqc3ynzc92bn5s7cg9kn06y802-python3.13-django-mcp-server-0.5.6/lib/python3.13/site-packages/mcp_server/djangomcp.py&quot;, line 16, in &lt;module&gt;
    from mcp.server import FastMCP
ImportError: cannot import name &#x27;FastMCP&#x27; from &#x27;mcp.server&#x27; (/nix/store/ac9yilrwfikrfpjsf4kplgj91fsmcgyj-python3.13-mcp-2.2.0/lib/python3.13/site-packages/mcp/server/__init__.py)</pre>

python313Packages.fastapi-mcp
<pre>&lt;frozen importlib._bootstrap&gt;:1340: in _find_and_load_unlocked
    ???
&lt;frozen importlib._bootstrap&gt;:935: in _load_unlocked
    ???
/nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:188: in exec_module
    exec(co, module.__dict__)
tests/test_mcp_simple_app.py:6: in &lt;module&gt;
    from mcp.shared.memory import create_connected_server_and_client_session
E   ImportError: cannot import name &#x27;create_connected_server_and_client_session&#x27; from &#x27;mcp.shared.memory&#x27; (/nix/store/ac9yilrwfikrfpjsf4kplgj91fsmcgyj-python3.13-mcp-2.2.0/lib/python3.13/site-packages/mcp/shared/memory.py)
=============================== warnings summary ===============================
../../nix/store/ca9nczcc671k449pjwv8bq6i64shbyqd-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2423
  /nix/store/ca9nczcc671k449pjwv8bq6i64shbyqd-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2423: PydanticDeprecatedSince211: The `__get_pydantic_core_schema__` method of the `BaseModel` class is deprecated. If you are calling `super().__get_pydantic_core_schema__` when overriding the method on a Pydantic model, consider using `handler(source)` instead. However, note that overriding this method on models can lead to unexpected side effects. Deprecated in Pydantic V2.11 to be removed in V3.0.
    schema = annotation_get_schema(source, get_inner_schema)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_mcp_complex_app.py
ERROR tests/test_mcp_simple_app.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 2 errors in 2.37s =========================</pre>

python313Packages.gradio
<pre>E   ImportError: cannot import name &#x27;streamablehttp_client&#x27; from &#x27;mcp.client.streamable_http&#x27; (/nix/store/ac9yilrwfikrfpjsf4kplgj91fsmcgyj-python3.13-mcp-2.2.0/lib/python3.13/site-packages/mcp/client/streamable_http.py)
=============================== warnings summary ===============================
../../nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464
  /nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: GRADIO_ANALYTICS_ENABLED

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
========================= 3 warnings, 1 error in 6.47s =========================</pre>

python313Packages.openai-agents
<pre>source root is openai_agents-0.22.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;openai_agents-0.22.0/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.22.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.22.0-py3-none-any.whl
  - openai&lt;4,&gt;=3.0.0 not satisfied by version 2.53.0
  - websockets not installed</pre>

python313Packages.posthog
<pre>posthog/test/test_utils_acceptance.py: 15 warnings
  /nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/fixtures.py:1986: PytestRemovedIn10Warning: Passing baseid to FixtureDef is deprecated. Pass node instead for fixture scoping.
    fixture_def = FixtureDef(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED posthog/test/mcp/test_posthog_mcp.py::test_prepare_tool_result_delivers_into_call_tool_result_models[bare] - AttributeError: &#x27;CallToolResult&#x27; object has no attribute &#x27;structuredContent...
= 1 failed, 3745 passed, 132 skipped, 107 deselected, 168 warnings in 183.23s (0:03:03) =
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
[PostHog] [FEATURE FLAGS] Fetching feature flags failed with following error. We will retry in 30 seconds.
[PostHog] HTTPSConnectionPool(host=&#x27;us.i.posthog.com&#x27;, port=443): Max retries exceeded with url: /flags/definitions?token=random_key&amp;send_cohorts (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;us.i.posthog.com&#x27;, port=443): Failed to resolve &#x27;us.i.posthog.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
[PostHog] [FEATURE FLAGS] Fetching feature flags failed with following error. We will retry in 30 seconds.
Fatal Python error: _enter_buffered_busy: could not acquire lock for &lt;_io.BufferedWriter name=&#x27;&lt;stderr&gt;&#x27;&gt; at interpreter shutdown, possibly due to daemon threads
Python runtime state: finalizing (tstate=0x00007ffff7f42de8)

Current thread 0x00007ffff7563780 (most recent call first):
  &lt;no Python frame&gt;

Extension modules: markupsafe._speedups, zstandard.backend_c, _brotli, backports.zstd._zstd, multidict._multidict, yarl._quoting_c, propcache._helpers_c, aiohttp._http_writer, aiohttp._http_parser, aiohttp._websocket.mask, aiohttp._websocket.reader_c, _cffi_backend, frozenlist._frozenlist, websockets.speedups, google._upb._message (total: 15)
/nix/store/x77namq42k6i4yys017z0i7byh6zrwmf-pytest-check-hook/nix-support/setup-hook: line 23:   907 Aborted                    (core dumped) /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.pqc-audit
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_mcp.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_mcp.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_mcp.py:16: in &lt;module&gt;
    from pqc_scanner.interfaces import mcp_server  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/4kskh2hznsrag0n059zav0ifgwkb26jh-python3.13-pqc-audit-0.4.1/lib/python3.13/site-packages/pqc_scanner/interfaces/mcp_server.py:14: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/ac9yilrwfikrfpjsf4kplgj91fsmcgyj-python3.13-mcp-2.2.0/lib/python3.13/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
=========================== short test summary info ============================
ERROR tests/test_mcp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.23s ===============================</pre>

python314Packages.django-mcp-server
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/rf62b61w4ndv3k1zfd1pi0dy7bkp02gd-python3.14-django-mcp-server-0.5.6/lib/python3.14/site-packages/mcp_server/__init__.py&quot;, line 1, in &lt;module&gt;
    from .djangomcp import global_mcp_server as mcp_server
  File &quot;/nix/store/rf62b61w4ndv3k1zfd1pi0dy7bkp02gd-python3.14-django-mcp-server-0.5.6/lib/python3.14/site-packages/mcp_server/djangomcp.py&quot;, line 16, in &lt;module&gt;
    from mcp.server import FastMCP
ImportError: cannot import name &#x27;FastMCP&#x27; from &#x27;mcp.server&#x27; (/nix/store/v2mw6s9xs6zqham224i4js52qv035m3x-python3.14-mcp-2.2.0/lib/python3.14/site-packages/mcp/server/__init__.py)</pre>

python314Packages.fastapi-mcp
<pre>&lt;frozen importlib._bootstrap&gt;:1342: in _find_and_load_unlocked
    ???
&lt;frozen importlib._bootstrap&gt;:938: in _load_unlocked
    ???
/nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/assertion/rewrite.py:188: in exec_module
    exec(co, module.__dict__)
tests/test_mcp_simple_app.py:6: in &lt;module&gt;
    from mcp.shared.memory import create_connected_server_and_client_session
E   ImportError: cannot import name &#x27;create_connected_server_and_client_session&#x27; from &#x27;mcp.shared.memory&#x27; (/nix/store/v2mw6s9xs6zqham224i4js52qv035m3x-python3.14-mcp-2.2.0/lib/python3.14/site-packages/mcp/shared/memory.py)
=============================== warnings summary ===============================
../../nix/store/z3lp8xlc8iby3pd3sxlyzssx4hm2fdyp-python3.14-pydantic-2.13.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2423
  /nix/store/z3lp8xlc8iby3pd3sxlyzssx4hm2fdyp-python3.14-pydantic-2.13.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2423: PydanticDeprecatedSince211: The `__get_pydantic_core_schema__` method of the `BaseModel` class is deprecated. If you are calling `super().__get_pydantic_core_schema__` when overriding the method on a Pydantic model, consider using `handler(source)` instead. However, note that overriding this method on models can lead to unexpected side effects. Deprecated in Pydantic V2.11 to be removed in V3.0.
    schema = annotation_get_schema(source, get_inner_schema)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_mcp_complex_app.py
ERROR tests/test_mcp_simple_app.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 2 errors in 1.48s =========================</pre>

python314Packages.gradio
<pre>E   ImportError: cannot import name &#x27;streamablehttp_client&#x27; from &#x27;mcp.client.streamable_http&#x27; (/nix/store/v2mw6s9xs6zqham224i4js52qv035m3x-python3.14-mcp-2.2.0/lib/python3.14/site-packages/mcp/client/streamable_http.py)
=============================== warnings summary ===============================
../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: GRADIO_ANALYTICS_ENABLED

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
========================= 3 warnings, 1 error in 7.62s =========================</pre>

python314Packages.posthog
<pre>    payload = client.get_feature_flag_payload(

posthog/test/test_utils_acceptance.py: 15 warnings
  /nix/store/ndxy68hgysnaq899bckkck946g58crir-python3.14-pytest-bdd-7.1.2/lib/python3.14/site-packages/pytest_bdd/compat.py:28: PytestRemovedIn10Warning: Passing nodeid to _register_fixture is deprecated. Pass node instead for fixture scoping.
    request._fixturemanager._register_fixture(

posthog/test/test_utils_acceptance.py: 15 warnings
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/fixtures.py:1986: PytestRemovedIn10Warning: Passing baseid to FixtureDef is deprecated. Pass node instead for fixture scoping.
    fixture_def = FixtureDef(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED posthog/test/mcp/test_posthog_mcp.py::test_prepare_tool_result_delivers_into_call_tool_result_models[bare] - AttributeError: &#x27;CallToolResult&#x27; object has no attribute &#x27;structuredContent...
FAILED posthog/test/test_client.py::TestClient::test_atexit_subprocess_does_not_drain_queued_backlog - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/xahxrjs30p3mw0a42bqg9ikgki...
FAILED posthog/test/test_property_matching_version.py::test_lazy_loading_caches_first_local_result_for_outage_fallback[AsyncMockCacheProvider-None-True] - AssertionError: Expected &#x27;get&#x27; to not have been called. Called 1 times.
= 3 failed, 3743 passed, 132 skipped, 107 deselected, 176 warnings in 178.97s (0:02:58) =
[PostHog] [FEATURE FLAGS] Fetching feature flags failed with following error. We will retry in 30 seconds.
[PostHog] HTTPSConnectionPool(host=&#x27;us.i.posthog.com&#x27;, port=443): Max retries exceeded with url: /flags/definitions?token=random_key&amp;send_cohorts (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;us.i.posthog.com&#x27;, port=443): Failed to resolve &#x27;us.i.posthog.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
[PostHog] [FEATURE FLAGS] Fetching feature flags failed with following error. We will retry in 30 seconds.
[PostHog] HTTPSConnectionPool(host=&#x27;us.i.posthog.com&#x27;, port=443): Max retries exceeded with url: /flags/definitions?token=random_key&amp;send_cohorts (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;us.i.posthog.com&#x27;, port=443): Failed to resolve &#x27;us.i.posthog.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))</pre>

python314Packages.pqc-audit
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_mcp.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_mcp.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_mcp.py:16: in &lt;module&gt;
    from pqc_scanner.interfaces import mcp_server  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/x5s7db6hbjanzfm0ma3b8ybcdpibhd1i-python3.14-pqc-audit-0.4.1/lib/python3.14/site-packages/pqc_scanner/interfaces/mcp_server.py:14: in &lt;module&gt;
    from mcp.server.fastmcp import FastMCP
/nix/store/v2mw6s9xs6zqham224i4js52qv035m3x-python3.14-mcp-2.2.0/lib/python3.14/site-packages/mcp/server/fastmcp.py:16: in &lt;module&gt;
    raise ModuleNotFoundError(_MESSAGE, name=__name__)
E   ModuleNotFoundError: No module named &#x27;mcp.server.fastmcp&#x27;. This is mcp 2.x, where FastMCP was renamed to MCPServer (from mcp.server.mcpserver import MCPServer) and other APIs changed; see the migration guide at https://py.sdk.modelcontextprotocol.io/v2/migration/#fastmcp-renamed-to-mcpserver or pin &#x27;mcp&lt;2&#x27; to keep running v1 code.
=========================== short test summary info ============================
ERROR tests/test_mcp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.36s ===============================</pre>

tests.home-assistant-components.mcp
<pre>setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/mcp --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/mcp/conftest.py&#x27;.
tests/components/mcp/conftest.py:15: in &lt;module&gt;
    from homeassistant.components.mcp.const import (
homeassistant/components/mcp/__init__.py:13: in &lt;module&gt;
    from .coordinator import ModelContextProtocolCoordinator, TokenManager
homeassistant/components/mcp/coordinator.py:11: in &lt;module&gt;
    from mcp import McpError
E   ImportError: cannot import name &#x27;McpError&#x27; from &#x27;mcp&#x27; (/nix/store/v2mw6s9xs6zqham224i4js52qv035m3x-python3.14-mcp-2.2.0/lib/python3.14/site-packages/mcp/__init__.py). Did you mean: &#x27;MCPError&#x27;?</pre>

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SliceSamplerWithoutReplacementConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SqueezeTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[StackConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[StorageConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictModuleConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictPrimerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TimeMaxPoolConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TokenizerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnaryTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[UnityMLAgentsEnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/collectors/test_evaluator.py::TestEvaluatorProcess::test_async_trigger_and_wait - assert None is not None
FAILED test/collectors/test_evaluator.py::TestEvaluatorProcess::test_async_trigger_and_poll - assert None is not None
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_basic - assert None is not None
FAILED test/libs/test_misc.py::TestRayEvalWorker::test_ray_eval_worker_from_name - assert None is not None
FAILED test/test_collectors.py::TestCollectorGeneric::test_multiprocess_shutdown_is_bounded_and_idempotent - assert False
FAILED test/test_inference_server.py::TestAsyncBatchedCollector::test_cpu_affinity[1-True] - TimeoutError: Timed out while waiting for environment workers to pause.
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiAsyncCollector-1000000000] - RuntimeError: RB is empty
= 9 failed, 24846 passed, 3406 skipped, 69 xfailed, 43376 warnings, 38 rerun in 3644.17s (1:00:44) =</pre>

tests.home-assistant-components.mcp_server
<pre> OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/mcp_server --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/mcp_server/conftest.py&#x27;.
tests/components/mcp_server/conftest.py:9: in &lt;module&gt;
    from homeassistant.components.mcp_server.const import (
homeassistant/components/mcp_server/__init__.py:7: in &lt;module&gt;
    from . import http
homeassistant/components/mcp_server/http.py:67: in &lt;module&gt;
    for req_cls in get_args(types.ClientRequestType)
                            ^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: module &#x27;mcp.types&#x27; has no attribute &#x27;ClientRequestType&#x27;. Did you mean: &#x27;ClientRequest&#x27;?</pre>
