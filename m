From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Sun, 27 Jul 2025 02:32:06 +0000
Message-ID: <428733.c3123784806@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3123784806
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428733`
Commit: `a366575dddf27bae17c09a13ca115491555e6484`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- mcp-proxy
- mcp-proxy.dist
- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 33 packages built:

- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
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
- rembg
- rembg.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :x: 26 packages failed to build:

- mcp-proxy
- mcp-proxy.dist
- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 24 packages built:

- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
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

---
### `aarch64-darwin`

  :x: 32 packages failed to build:

- mcp-proxy
- mcp-proxy.dist
- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

  :white_check_mark: 15 packages built:

- litellm
- litellm.dist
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
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

mcp-proxy
<pre>  |     await self.gen.athrow(value)
  |   File "/nix/store/ky1cqfxij1j4sfhvc16jlzw1mzfh1365-python3.13-mcp-1.12.2/lib/python3.13/site-packages/mcp/shared/memory.py", line 74, in create_connected_server_and_client_session
  |     async with anyio.create_task_group() as tg:
  |                ~~~~~~~~~~~~~~~~~~~~~~~^^
  |   File "/nix/store/4gsypvhyybr098wspn27csw29r2csjsv-python3.13-anyio-4.9.0/lib/python3.13/site-packages/anyio/_backends/_asyncio.py", line 772, in __aexit__
  |     raise BaseExceptionGroup(
  |         "unhandled errors in a TaskGroup", self._exceptions
  |     ) from None
  | ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
  +-+---------------- 1 ----------------
    | Exception Group Traceback (most recent call last):
    |   File "/nix/store/ky1cqfxij1j4sfhvc16jlzw1mzfh1365-python3.13-mcp-1.12.2/lib/python3.13/site-packages/mcp/shared/memory.py", line 85, in create_connected_server_and_client_session
    |     async with ClientSession(
    |                ~~~~~~~~~~~~~^
    |         read_stream=client_read,
    |         ^^^^^^^^^^^^^^^^^^^^^^^^
    |     ...<7 lines>...
    |         elicitation_callback=elicitation_callback,
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     ) as client_session:</pre>

python312Packages.fastmcp
<pre>  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/tools/test_tool.py::TestConvertResultToContent::test_process_as_single_item_flag - assert '[\n  1,\n  {... null\n  }\n]' == '[\n  1,\n  {... null\n  }\n]'
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_unauthorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_authorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_invalid_token_raises_401 - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_expired_token - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_bad_signature - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_insufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_sufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_unauthorized - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_ping - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_tools - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_call_tool - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_resources - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_read_resource - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_oauth_server_metadata_discovery - RuntimeError: Server failed to start after 10 attempts
= 1 failed, 555 passed, 740 skipped, 1 deselected, 879 warnings, 14 errors in 48.00s =</pre>

python312Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/build/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/1qbmlivmw3zkgscmahsch9q6amnlvhz2-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /build/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 40 deselected, 1 warning, 1 error in 5.98s ==================</pre>

python313Packages.fastmcp
<pre>FAILED tests/tools/test_tool.py::TestConvertResultToContent::test_process_as_single_item_flag - assert '[\n  1,\n  {... null\n  }\n]' == '[\n  1,\n  {... null\n  }\n]'
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_unauthorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_authorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_invalid_token_raises_401 - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_expired_token - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_bad_signature - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_insufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_sufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_unauthorized - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_ping - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_tools - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_call_tool - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_resources - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_read_resource - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_oauth_server_metadata_discovery - RuntimeError: Server failed to start after 10 attempts
ERROR tests/client/test_openapi.py::TestClientHeaders::test_client_headers_sse_resource - RuntimeError: Server failed to start after 10 attempts
ERROR tests/client/test_openapi.py::TestClientHeaders::test_client_headers_sse_resource_template - RuntimeError: Server failed to start after 10 attempts
ERROR tests/client/test_openapi.py::TestClientHeaders::test_client_headers_sse_tool - RuntimeError: Server failed to start after 10 attempts
ERROR tests/client/test_openapi.py::TestClientHeaders::test_client_with_excluded_header_is_ignored - RuntimeError: Server failed to start after 10 attempts
= 1 failed, 555 passed, 736 skipped, 1 deselected, 859 warnings, 18 errors in 51.05s =</pre>

python313Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/build/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/l98rbcwrd9yvpvhhpgjvr7796fvb3h4c-python3.13-transformers-4.54.0/lib/python3.13/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /build/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 40 deselected, 1 warning, 1 error in 5.92s ==================</pre>

---

Error logs: `aarch64-linux`

mcp-proxy
<pre>  |         "unhandled errors in a TaskGroup", self._exceptions
  |     ) from None
  | ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
  +-+---------------- 1 ----------------
    | Exception Group Traceback (most recent call last):
    |   File "/nix/store/g81hka4f87qvl0qy4spj2i1l2nj5rk4z-python3.13-mcp-1.12.2/lib/python3.13/site-packages/mcp/shared/memory.py", line 85, in create_connected_server_and_client_session
    |     async with ClientSession(
    |                ~~~~~~~~~~~~~^
    |         read_stream=client_read,
    |         ^^^^^^^^^^^^^^^^^^^^^^^^
    |     ...<7 lines>...
    |         elicitation_callback=elicitation_callback,
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |     ) as client_session:
    |     ^
    |   File "/nix/store/g81hka4f87qvl0qy4spj2i1l2nj5rk4z-python3.13-mcp-1.12.2/lib/python3.13/site-packages/mcp/shared/session.py", line 218, in __aexit__
    |     return await self._task_group.__aexit__(exc_type, exc_val, exc_tb)
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |   File "/nix/store/yzch4fl6fgrbzw6ib0xz2jhmwz7lm8ny-python3.13-anyio-4.9.0/lib/python3.13/site-packages/anyio/_backends/_asyncio.py", line 772, in __aexit__
    |     raise BaseExceptionGroup(</pre>

python312Packages.fastmcp
<pre>        *args,
        provide_host_and_port: bool = True,
        **kwargs,
    ) -> Generator[str, None, None]:
        """
        Context manager that runs a FastMCP server in a separate process and
        returns the server URL. When the context manager is exited, the server process is killed.

        Args:
            server_fn: The function that runs a FastMCP server. FastMCP servers are
                not pickleable, so we need a function that creates and runs one.
            *args: Arguments to pass to the server function.
            provide_host_and_port: Whether to provide the host and port to the server function as kwargs.
            **kwargs: Keyword arguments to pass to the server function.

        Returns:
            The server URL.
        """
        host = "127.0.0.1"
        port = find_available_port()</pre>

python312Packages.gradio
<pre>  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 975 in genitems
  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 809 in perform_collect
  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 347 in pytest_collection
  File "/nix/store/14s6c4wcr534964m1ldq5yrqhbx9q5gv-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/14s6c4wcr534964m1ldq5yrqhbx9q5gv-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/14s6c4wcr534964m1ldq5yrqhbx9q5gv-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 336 in _main
  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/14s6c4wcr534964m1ldq5yrqhbx9q5gv-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/14s6c4wcr534964m1ldq5yrqhbx9q5gv-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/14s6c4wcr534964m1ldq5yrqhbx9q5gv-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, yaml._yaml, websockets.speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, markupsafe._speedups, PIL._avif, PIL._imagingmath, PIL._webp, psutil._psutil_linux, psutil._psutil_posix, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing (total: 64)
/nix/store/4ga83x05amks5a16fs3wjpdy5c1gfxya-pytest-check-hook/nix-support/setup-hook: line 23: 12896 Aborted                    (core dumped) /nix/store/4k1n9qx7di8k7p2fq14phwhw9bzdfzki-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.fastmcp
<pre>  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/tools/test_tool.py::TestConvertResultToContent::test_process_as_single_item_flag - assert '[\n  1,\n  {... null\n  }\n]' == '[\n  1,\n  {... null\n  }\n]'
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_unauthorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_authorized_access - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_invalid_token_raises_401 - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_expired_token - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_bad_signature - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_insufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/providers/test_bearer.py::TestFastMCPBearerAuth::test_token_with_sufficient_scopes - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_unauthorized - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_ping - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_tools - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_call_tool - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_list_resources - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_read_resource - RuntimeError: Server failed to start after 10 attempts
ERROR tests/auth/test_oauth_client.py::test_oauth_server_metadata_discovery - RuntimeError: Server failed to start after 10 attempts
= 1 failed, 555 passed, 740 skipped, 1 deselected, 863 warnings, 14 errors in 8.44s =</pre>

python313Packages.gradio
<pre>  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 975 in genitems
  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 809 in perform_collect
  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 347 in pytest_collection
  File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 336 in _main
  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: _brotli, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, yaml._yaml, websockets.speedups, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, audioop._audioop, markupsafe._speedups, PIL._avif, PIL._imagingmath, PIL._webp, psutil._psutil_linux, psutil._psutil_posix, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing (total: 65)
/nix/store/qn5497xhhrdpb6nj14c3r55g7vamp9hw-pytest-check-hook/nix-support/setup-hook: line 23: 12906 Aborted                    (core dumped) /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/bin/python3.13 "${flagsArray[@]}"</pre>

---

Error logs: `aarch64-darwin`

mcp-proxy
<pre>          |     complete_callback.assert_called_with(
          |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
          |         types.PromptReference(type="ref/prompt", name="name"),
          |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          |         types.CompletionArgument(name="name", value="value"),
          |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          |     )
          |     ^
          |   File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/unittest/mock.py", line 979, in assert_called_with
          |     raise AssertionError(_error_message()) from cause
          | AssertionError: expected call not found.
          | Expected: mock(PromptReference(type='ref/prompt', name='name'), CompletionArgument(name='name', value='value'))
          |   Actual: mock(PromptReference(type='ref/prompt', name='name'), CompletionArgument(name='name', value='value'), None)
          +------------------------------------
=========================== short test summary info ============================
FAILED tests/test_proxy_server.py::test_call_tool[server-AsyncMock] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
FAILED tests/test_proxy_server.py::test_call_tool[proxy-AsyncMock] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
FAILED tests/test_proxy_server.py::test_complete[server-AsyncMock] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
FAILED tests/test_proxy_server.py::test_complete[proxy-AsyncMock] - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
=================== 4 failed, 61 passed, 1 skipped in 1.47s ====================</pre>

python312Packages.mcp
<pre>            if mapped_exc is None:  # pragma: no cover
                raise

            message = str(exc)
>           raise mapped_exc(message) from exc
E           httpx.ConnectError: All connection attempts failed

/nix/store/cj4zg7zi8mkhjqni8zn66gl75yq9d21w-python3.12-httpx-0.28.1/lib/python3.12/site-packages/httpx/_transports/default.py:118: ConnectError
=========================== short test summary info ============================
FAILED tests/server/test_sse_security.py::test_sse_security_custom_allowed_hosts - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_sse_security.py::test_sse_security_post_invalid_content_type - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_sse_security.py::test_sse_security_disabled - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_sse_security.py::test_sse_security_invalid_host_header - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_streamable_http_security.py::test_streamable_http_security_custom_allowed_hosts - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_sse_security.py::test_sse_security_default_settings - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_sse_security.py::test_sse_security_wildcard_ports - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_sse_security.py::test_sse_security_post_valid_content_type - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_streamable_http_security.py::test_streamable_http_security_invalid_origin_header - httpx.ConnectError: All connection attempts failed
FAILED tests/server/test_streamable_http_security.py::test_streamable_http_security_get_request - httpx.ConnectError: All connection attempts failed
================== 10 failed, 499 passed, 2 skipped in 18.52s ==================</pre>

python313Packages.fastapi-mcp
<pre>../../../../nix/store/dkaqc5sfbnbdwdh1zflpiwan47yb2jd1-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2371
  /nix/store/dkaqc5sfbnbdwdh1zflpiwan47yb2jd1-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/_internal/_generate_schema.py:2371: PydanticDeprecatedSince211: The `__get_pydantic_core_schema__` method of the `BaseModel` class is deprecated. If you are calling `super().__get_pydantic_core_schema__` when overriding the method on a Pydantic model, consider using `handler(source)` instead. However, note that overriding this method on models can lead to unexpected side effects. Deprecated in Pydantic V2.11 to be removed in V3.0.
    schema = annotation_get_schema(source, get_inner_schema)

tests/test_types_validation.py::TestOAuthMetadata::test_model_dump_excludes_none
  /nix/store/dkaqc5sfbnbdwdh1zflpiwan47yb2jd1-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/main.py:463: UserWarning: Pydantic serializer warnings:
    PydanticSerializationUnexpectedValue(Expected `<class 'pydantic.networks.HttpUrl'>` but got `<class 'str'>` with value `'https://example.com'` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `<class 'pydantic.networks.HttpUrl'>` but got `<class 'str'>` with value `'https://example.com/auth'` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `<class 'pydantic.networks.HttpUrl'>` but got `<class 'str'>` with value `'https://example.com/token'` - serialized value may not be as expected.)
    return self.__pydantic_serializer__.to_python(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_sse_real_transport.py::test_raw_sse_connection[asyncio] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/test_sse_real_transport.py::test_sse_basic_connection[asyncio] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/test_sse_real_transport.py::test_sse_tool_call[asyncio] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/test_sse_real_transport.py::test_raw_sse_connection[trio] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/test_sse_real_transport.py::test_sse_basic_connection[trio] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/test_sse_real_transport.py::test_sse_tool_call[trio] - RuntimeError: Server failed to start after 20 attempts
================== 75 passed, 2 warnings, 6 errors in 21.63s ===================</pre>

python313Packages.fastmcp
<pre>    metadata = cast(_core_metadata.CoreMetadata, schema.get('metadata', {}))
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/server/test_server.py::TestResourceDecorator::test_resource_decorator_staticmethod_order
  /nix/store/s8fyrhxln9cds1fckd37vazh5xfpknhi-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/threadexception.py:48: RuntimeWarning: coroutine 'proxy_server' was never awaited
    def __enter__(self) -> Self:
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/utilities/openapi/test_openapi_fastapi.py::test_request_body_status_schema
  /nix/store/fy2lq9rnjj2vrrwx6kq5qxnmp92hhvdv-python3.13-fastapi-0.115.12/lib/python3.13/site-packages/fastapi/encoders.py:266: RuntimeWarning: coroutine 'proxy_server' was never awaited
    allowed_keys = set(obj.keys())
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/tools/test_tool.py::TestConvertResultToContent::test_process_as_single_item_flag - assert '[\n  1,\n  {... null\n  }\n]' == '[\n  1,\n  {... null\n  }\n]'
==== 1 failed, 547 passed, 690 skipped, 1 deselected, 816 warnings in 4.57s ====</pre>

python313Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/private/tmp/nix-build-python3.13-smolagents-1.20.0.drv-0/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/zjg33yhzlsmxw2cm7n4fkkhqgwww7bkn-python3.13-transformers-4.54.0/lib/python3.13/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /private/tmp/nix-build-python3.13-smolagents-1.20.0.drv-0/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 48 deselected, 1 warning, 1 error in 8.36s ==================</pre>
