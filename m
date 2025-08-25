From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp: 1.13.0 -> 1.14.0
Date: Mon, 25 Aug 2025 23:38:28 +0000
Message-ID: <436921.c3222054166@nixpkgs.nixlore.dev>
In-Reply-To: <436921@nixpkgs.nixlore.dev>
References: <436921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436921#issuecomment-3222054166
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436921`
Commit: `69636776971bac7369a9c2c395459400c822ecfd`

---
### `x86_64-linux`

  :x: 25 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.atopile
- python313Packages.atopile.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 28 packages built:

- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- rembg
- rembg.dist

---
### `aarch64-linux`

  :x: 26 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.atopile
- python313Packages.atopile.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 22 packages built:

- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist

---
### `aarch64-darwin`

  :x: 19 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 24 packages built:

- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist

---

Error logs: `x86_64-linux`

python312Packages.fastapi-mcp
<pre>ERROR tests/test_http_real_transport.py::test_http_error_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
================= 91 passed, 30 warnings, 28 errors in 13.89s ==================</pre>

python312Packages.fastmcp
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fastmcp-2.11.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-2.11.1-py3-none-any.whl
  - openapi-core not installed</pre>

python313Packages.fastapi-mcp
<pre>ERROR tests/test_http_real_transport.py::test_http_error_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
================= 91 passed, 30 warnings, 28 errors in 14.18s ==================</pre>

---

Error logs: `aarch64-linux`

python312Packages.fastapi-mcp
<pre>ERROR tests/test_http_real_transport.py::test_http_error_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
================= 91 passed, 30 warnings, 28 errors in 12.49s ==================</pre>

python312Packages.fastmcp
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fastmcp-2.11.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-2.11.1-py3-none-any.whl
  - openapi-core not installed</pre>

python312Packages.gradio
<pre>  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 979 in genitems
  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 813 in perform_collect
  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 353 in pytest_collection
  File "/nix/store/w6nl8wgrjwrk36giz8f65ml4vp1y4d81-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/w6nl8wgrjwrk36giz8f65ml4vp1y4d81-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/w6nl8wgrjwrk36giz8f65ml4vp1y4d81-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 342 in _main
  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 289 in wrap_session
  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
  File "/nix/store/w6nl8wgrjwrk36giz8f65ml4vp1y4d81-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/w6nl8wgrjwrk36giz8f65ml4vp1y4d81-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/w6nl8wgrjwrk36giz8f65ml4vp1y4d81-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/hqsrkwskfh8q9zc6l9bggy7zahfa9y6w-python3.12-pytest-8.4.1/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, yaml._yaml, websockets.speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, markupsafe._speedups, PIL._avif, PIL._imagingmath, PIL._webp, psutil._psutil_linux, psutil._psutil_posix, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing (total: 64)
/nix/store/jfl5sh76hvg5xh64vfs7gj5f7xgfizag-pytest-check-hook/nix-support/setup-hook: line 23: 13006 Aborted                    (core dumped) /nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.fastapi-mcp
<pre>ERROR tests/test_http_real_transport.py::test_http_error_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
================= 91 passed, 30 warnings, 28 errors in 12.61s ==================</pre>

python313Packages.gradio
<pre>  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 979 in genitems
  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 813 in perform_collect
  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 353 in pytest_collection
  File "/nix/store/spziq1gaz7a9lsz8bbhsp95pkzn2b6bq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/spziq1gaz7a9lsz8bbhsp95pkzn2b6bq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/spziq1gaz7a9lsz8bbhsp95pkzn2b6bq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 342 in _main
  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 289 in wrap_session
  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
  File "/nix/store/spziq1gaz7a9lsz8bbhsp95pkzn2b6bq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/spziq1gaz7a9lsz8bbhsp95pkzn2b6bq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/spziq1gaz7a9lsz8bbhsp95pkzn2b6bq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/g39x49nc8ggacs4m4w67q0z6cw0gm1yv-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, yaml._yaml, websockets.speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, audioop._audioop, markupsafe._speedups, PIL._avif, PIL._imagingmath, PIL._webp, psutil._psutil_linux, psutil._psutil_posix, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing (total: 65)
/nix/store/lnianla4d0bbx5c4nnkx7dzqhxxl9wma-pytest-check-hook/nix-support/setup-hook: line 23: 12996 Aborted                    (core dumped) /nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/bin/python3.13 "${flagsArray[@]}"</pre>

---

Error logs: `aarch64-darwin`

python312Packages.fastapi-mcp
<pre>ERROR tests/test_http_real_transport.py::test_http_error_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
================= 91 passed, 57 warnings, 28 errors in 20.82s ==================</pre>

python312Packages.fastmcp
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fastmcp-2.11.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fastmcp-2.11.1-py3-none-any.whl
  - openapi-core not installed</pre>

python313Packages.fastapi-mcp
<pre>ERROR tests/test_http_real_transport.py::test_http_error_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_invalid_method[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_notification_handling[asyncio-simple_fastapi_app_with_root_path] - RuntimeError: Event loop is closed
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_initialize_request[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_list_tools[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_call_tool[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_ping[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_error_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_invalid_method[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app] - ModuleNotFoundError: No module named 'trio'
ERROR tests/test_http_real_transport.py::test_http_notification_handling[trio-simple_fastapi_app_with_root_path] - ModuleNotFoundError: No module named 'trio'
================= 91 passed, 57 warnings, 28 errors in 23.70s ==================</pre>
