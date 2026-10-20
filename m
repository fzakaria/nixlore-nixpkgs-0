From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Tue, 20 Oct 2026 22:26:04 +0000
Message-ID: <575004.c6303153766@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#issuecomment-6303153766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575004`
Commit: `22f9d5c5cf6e6f67d8b46b01ab11f7d4c894a515`

---
### `x86_64-linux`

  ⏩ 61 packages marked as broken and skipped:

- adscan
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- atopile
- crewai
- gnome-frog
- ha-mcp
- mcp-nixos
- aider-chat
- music-assistant
- obliteratus
- open-webui
- oterm
- pdf-mcp
- powerview
- python313Packages.atopile
- python313Packages.chromadb
- python313Packages.django-mcp-server
- python313Packages.crewai
- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.ha-mcp
- python313Packages.hf-gradio
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.langchain-chroma
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.pylitterbot
- python313Packages.smolagents
- python314Packages.atopile
- python314Packages.chromadb
- python314Packages.crewai
- python314Packages.django-mcp-server
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.ha-mcp
- python314Packages.hf-gradio
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.langchain-chroma
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.pylitterbot
- python314Packages.smolagents
- rembg
- seagoat
- tftui
- vectorcode
- vimPlugins.vectorcode-nvim

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.mcp_2
- python314Packages.mcp_2

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 24 packages failed to build:

- cai
- docling-serve
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- mistral-vibe
- newelle
- mobsf
- python313Packages.libsast
- python313Packages.openai-agents
- python313Packages.docling-serve
- python313Packages.semgrep
- python313Packages.whispers
- python314Packages.libsast
- python314Packages.openai-agents
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep
- swaggerhole
- python313Packages.torchrl
- python314Packages.docling-serve
- whispers

  ✅ 31 packages built:

- agentsploit
- glitchtip
- mcp-reva
- litellm
- pentestgpt
- pqc-scanner
- nixpkgs-manual
- python313Packages.claude-agent-sdk
- python313Packages.dspy
- python313Packages.docling-mcp
- python313Packages.mcp_1
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.outlines
- python313Packages.pqc-audit
- python313Packages.pywiim
- python313Packages.kserve
- python313Packages.vllm-tt-plugin
- python314Packages.claude-agent-sdk
- python313Packages.vllm
- python314Packages.docling-mcp
- python314Packages.dspy
- python314Packages.mcp_1
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pqc-audit
- python314Packages.pywiim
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
================== 1 failed, 723 passed, 7 warnings in 15.68s ==================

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
wrapping `/nix/store/6ig9px1hmdhqk1nrgna4x9zl601szd3n-mcp-proxy-0.12.0/bin/mcp-reverse-proxy&#x27;...
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/6ig9px1hmdhqk1nrgna4x9zl601szd3n-mcp-proxy-0.12.0/bin/mcp-proxy&#x27;...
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
<pre>Installing /build/source/src/handlers/image_generator/openrouter_image_handler.py to /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0/share/newelle/newelle/handlers/image_generator
Running custom install script &#x27;/nix/store/sdywqhfily8324mqijjs03hhqrz5vjkz-glib-2.88.3-dev/bin/glib-compile-schemas /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0/share/glib-2.0/schemas&#x27;
Running custom install script &#x27;/nix/store/98zpq1mj2hrmh6ymd044i7y9whzxll5a-gtk4-4.22.4/bin/gtk4-update-icon-cache -q -t -f /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0/share/icons/hicolor&#x27;
Running custom install script &#x27;/nix/store/2yk15wvidbavx4317k5rvnpgzfklxqlx-desktop-file-utils-0.28/bin/update-desktop-database -q /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0/share/applications&#x27;
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Removing /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0
checking for references to /build/ in /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0...
patching script interpreter paths in /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/9s59628wd4ihvm44nqwwlpw3k17ss43i-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/9qh7i54hk78czcdvxwd78q4i1idc9mc3-ffmpeg-9.0.2-bin/bin</pre>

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

python313Packages.torchrl
<pre>........................................................................ [ 85%]
........................................................................ [ 86%]
........................................................................ [ 86%]
........................................................................ [ 86%]
........................................................................ [ 86%]
...ssssss............................................................... [ 87%]
........................................................................ [ 87%]
........................................................................ [ 87%]
............................s........................................... [ 87%]
.......ss...................s................ssssss......ssssss......... [ 88%]
...................s...............s.................................... [ 88%]
......................................................R......R.......... [ 88%]
.........................................................ss............. [ 88%]
........................................................................ [ 89%]
.............................R.......................................... [ 89%]
.......s................................................................ [ 89%]
.................RR..............F........ssssssssssssssssssssssssssssss [ 89%]
ssssss..s...sRR...RR.....R.........................F...................s [ 90%]
Read from remote host gottlob: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>
