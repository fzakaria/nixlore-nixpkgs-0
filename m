From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 03:36:50 +0000
Message-ID: <428733.c3125252567@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3125252567
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428733`
Commit: `599fc2edc85f390f3d980efb32eee94df2350e33`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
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

  :white_check_mark: 31 packages built:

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

  :x: 28 packages failed to build:

- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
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

  :white_check_mark: 22 packages built:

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

  :x: 14 packages failed to build:

- mcp-proxy
- mcp-proxy.dist
- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

  :white_check_mark: 33 packages built:

- litellm
- litellm.dist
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
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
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
<pre>  |     teardown.throw(exception)
  |     ~~~~~~~~~~~~~~^^^^^^^^^^^
  |   File "/nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/logging.py", line 846, in pytest_runtest_call
  |     yield from self._runtest_for(item, "call")
  |   File "/nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/logging.py", line 829, in _runtest_for
  |     yield
  |   File "/nix/store/bgd6cgm9qqdazia11grzzlavdwwfqfmr-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
  |     teardown.throw(exception)
  |     ~~~~~~~~~~~~~~^^^^^^^^^^^
  |   File "/nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/capture.py", line 898, in pytest_runtest_call
  |     return (yield)
  |             ^^^^^
  |   File "/nix/store/bgd6cgm9qqdazia11grzzlavdwwfqfmr-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
  |     teardown.throw(exception)
  |     ~~~~~~~~~~~~~~^^^^^^^^^^^
  |   File "/nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/skipping.py", line 257, in pytest_runtest_call
  |     return (yield)
  |             ^^^^^
  |   File "/nix/store/bgd6cgm9qqdazia11grzzlavdwwfqfmr-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121, in _multicall
  |     item.runtest()</pre>

python312Packages.fastmcp
<pre>                },
                "test_server_2": {
                    "command": "python",
                    "args": [str(script_path)],
                },
            }
        }

        MESSAGES = []

        async def log_handler(message: LogMessage):
            MESSAGES.append(message)

        async with Client(config, log_handler=log_handler) as client:
>           result = await client.call_tool("test_server_log_test", {"message": "test 42"})

tests/utilities/test_mcp_config.py:241:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <fastmcp.client.client.Client object at 0x7ffff08d6810></pre>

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
================== 40 deselected, 1 warning, 1 error in 6.44s ==================</pre>

python313Packages.fastmcp
<pre>  /nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: env

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

../../nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py:1441
  /nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_false_starts_new_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_starts_new_session_if_manually_closed - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_if_reentered - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_close_session_and_try_to_use_client_raises_error - RuntimeError: Client failed to connect: Connection closed
FAILED tests/utilities/test_mcp_config.py::test_multi_client - assert 0 == 2
FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_logging - fastmcp.exceptions.ToolError: Unknown tool: test_server_log_test
FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_elicitation - fastmcp.exceptions.ToolError: Unknown tool: test_server_elicit_test
===== 8 failed, 2027 passed, 1 deselected, 8 xfailed, 2 warnings in 55.70s =====</pre>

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
================== 40 deselected, 1 warning, 1 error in 6.92s ==================</pre>

---

Error logs: `aarch64-linux`

mcp-proxy
<pre>  |   File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512, in __call__
  |     return self._hookexec(self.name, self._hookimpls.copy(), kwargs, firstresult)
  |            ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120, in _hookexec
  |     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
  |            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 167, in _multicall
  |     raise exception
  |   File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 139, in _multicall
  |     teardown.throw(exception)
  |     ~~~~~~~~~~~~~~^^^^^^^^^^^
  |   File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 53, in run_old_style_hookwrapper
  |     return result.get_result()
  |            ~~~~~~~~~~~~~~~~~^^
  |   File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_result.py", line 103, in get_result
  |     raise exc.with_traceback(tb)
  |   File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 38, in run_old_style_hookwrapper
  |     res = yield
  |           ^^^^^
  |   File "/nix/store/63xwihji3yxhl7mnail9kqv12hhnrcip-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121, in _multicall</pre>

python312Packages.fastmcp
<pre>  /nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: env

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

../../nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441
  /nix/store/9vpvnbxjb65bnakkkvb5r97gbbsbqlzk-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_false_starts_new_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_starts_new_session_if_manually_closed - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_if_reentered - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_close_session_and_try_to_use_client_raises_error - RuntimeError: Client failed to connect: Connection closed
FAILED tests/utilities/test_mcp_config.py::test_multi_client - assert 0 == 2
FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_logging - fastmcp.exceptions.ToolError: Unknown tool: test_server_log_test
FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_elicitation - fastmcp.exceptions.ToolError: Unknown tool: test_server_elicit_test
===== 8 failed, 2027 passed, 1 deselected, 8 xfailed, 2 warnings in 31.35s =====</pre>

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
/nix/store/4ga83x05amks5a16fs3wjpdy5c1gfxya-pytest-check-hook/nix-support/setup-hook: line 23: 12885 Aborted                    (core dumped) /nix/store/4k1n9qx7di8k7p2fq14phwhw9bzdfzki-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.fastmcp
<pre>  /nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: env

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

../../nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py:1441
  /nix/store/kmyxbspnal8zpwvq2l2njhrv7l5ypk4b-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_false_starts_new_session_across_multiple_calls - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_starts_new_session_if_manually_closed - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_keep_alive_maintains_session_if_reentered - RuntimeError: Client failed to connect: Connection closed
FAILED tests/client/test_stdio.py::TestKeepAlive::test_close_session_and_try_to_use_client_raises_error - RuntimeError: Client failed to connect: Connection closed
FAILED tests/utilities/test_mcp_config.py::test_multi_client - assert 0 == 2
FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_logging - fastmcp.exceptions.ToolError: Unknown tool: test_server_log_test
FAILED tests/utilities/test_mcp_config.py::test_multi_client_with_elicitation - fastmcp.exceptions.ToolError: Unknown tool: test_server_elicit_test
===== 8 failed, 2027 passed, 1 deselected, 8 xfailed, 2 warnings in 31.09s =====</pre>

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
/nix/store/qn5497xhhrdpb6nj14c3r55g7vamp9hw-pytest-check-hook/nix-support/setup-hook: line 23: 12905 Aborted                    (core dumped) /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/bin/python3.13 "${flagsArray[@]}"</pre>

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
=================== 4 failed, 61 passed, 1 skipped in 1.32s ====================</pre>

oterm
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built oterm-0.14.1-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-oterm-0.14.1.drv-0/source/dist /private/tmp/nix-build-oterm-0.14.1.drv-0/source
Unpacking to: unpacked/oterm-0.14.1...OK
Repacking wheel as ./oterm-0.14.1-py3-none-any.whl...OK
/private/tmp/nix-build-oterm-0.14.1.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for oterm-0.14.1-py3-none-any.whl
  - fastmcp<2.9,>=2.8.0 not satisfied by version 2.10.6</pre>

python312Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/private/tmp/nix-build-python3.12-smolagents-1.20.0.drv-0/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/4354idkp7aj7snl9gc7lg2av2xc6556y-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /private/tmp/nix-build-python3.12-smolagents-1.20.0.drv-0/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 48 deselected, 1 warning, 1 error in 40.97s ==================</pre>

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
================= 48 deselected, 1 warning, 1 error in 37.37s ==================</pre>
