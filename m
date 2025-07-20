From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages312.mcp: 1.9.4 -> 1.12.0
Date: Sun, 20 Jul 2025 21:56:34 +0000
Message-ID: <427011.c3094816434@nixpkgs.nixlore.dev>
In-Reply-To: <427011@nixpkgs.nixlore.dev>
References: <427011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427011#issuecomment-3094816434
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427011`
Commit: `b0ba84bbc1052faf31fc213b47928684e9a27921`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- mcp-proxy
- mcp-proxy.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 43 packages built:

- litellm
- litellm.dist
- private-gpt
- private-gpt.dist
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
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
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
### `aarch64-linux`

  :x: 16 packages failed to build:

- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- mcp-proxy
- mcp-proxy.dist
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

  :white_check_mark: 32 packages built:

- litellm
- litellm.dist
- private-gpt
- private-gpt.dist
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
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- mcp-proxy
- mcp-proxy.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

  :white_check_mark: 39 packages built:

- litellm
- litellm.dist
- private-gpt
- private-gpt.dist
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
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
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
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

mcp-proxy
<pre>          |     complete_callback.assert_called_with(
          |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
          |         types.PromptReference(type="ref/prompt", name="name"),
          |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          |         types.CompletionArgument(name="name", value="value"),
          |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          |     )
          |     ^
          |   File "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/unittest/mock.py", line 979, in assert_called_with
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
=================== 4 failed, 61 passed, 1 skipped in 1.83s ====================</pre>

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
= 1 failed, 555 passed, 740 skipped, 1 deselected, 879 warnings, 14 errors in 18.52s =</pre>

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
= 1 failed, 555 passed, 740 skipped, 1 deselected, 864 warnings, 14 errors in 17.88s =</pre>

---

Error logs: `aarch64-linux`

mcp-proxy
<pre>          |     complete_callback.assert_called_with(
          |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
          |         types.PromptReference(type="ref/prompt", name="name"),
          |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          |         types.CompletionArgument(name="name", value="value"),
          |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          |     )
          |     ^
          |   File "/nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/lib/python3.13/unittest/mock.py", line 979, in assert_called_with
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
=================== 4 failed, 61 passed, 1 skipped in 1.09s ====================</pre>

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
= 1 failed, 555 passed, 740 skipped, 1 deselected, 879 warnings, 14 errors in 5.92s =</pre>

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
= 1 failed, 555 passed, 740 skipped, 1 deselected, 864 warnings, 14 errors in 5.73s =</pre>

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
          |   File "/nix/store/riv3i1wrig5kaf89wgpx46581f71gfqb-python3-3.13.5/lib/python3.13/unittest/mock.py", line 979, in assert_called_with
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
=================== 4 failed, 61 passed, 1 skipped in 1.20s ====================</pre>

python312Packages.fastmcp
<pre>tests/server/test_auth_integration.py::TestAuthEndpoints::test_token_expired_auth_code
tests/server/test_auth_integration.py::TestAuthEndpoints::test_token_redirect_uri_mismatch[registered_client0]
tests/server/test_auth_integration.py::TestAuthEndpoints::test_token_code_verifier_mismatch
tests/server/test_auth_integration.py::TestAuthEndpoints::test_token_expired_refresh_token
tests/server/test_auth_integration.py::TestAuthEndpoints::test_token_invalid_scope
  /nix/store/2y4a54f7g49rh52dkjmp5s526pgilja1-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py:142: RuntimeWarning: coroutine 'auth_code' was never awaited
    item.funcargs = None  # type: ignore[attr-defined]
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/server/test_proxy.py: 39 warnings
  /nix/store/2y4a54f7g49rh52dkjmp5s526pgilja1-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py:142: RuntimeWarning: coroutine 'proxy_server' was never awaited
    item.funcargs = None  # type: ignore[attr-defined]
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/tools/test_tool.py::TestConvertResultToContent::test_process_as_single_item_flag - assert '[\n  1,\n  {... null\n  }\n]' == '[\n  1,\n  {... null\n  }\n]'
==== 1 failed, 547 passed, 690 skipped, 1 deselected, 829 warnings in 3.13s ====</pre>

python313Packages.fastmcp
<pre>    metadata = cast(_core_metadata.CoreMetadata, schema.get('metadata', {}))
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/server/test_server.py::TestResourceDecorator::test_resource_decorator_staticmethod_order
  /nix/store/4lqcafx6nm4zckryddn6cd2yr8gimlf2-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/threadexception.py:48: RuntimeWarning: coroutine 'proxy_server' was never awaited
    def __enter__(self) -> Self:
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/utilities/openapi/test_openapi_fastapi.py::test_request_body_status_schema
  /nix/store/xm6qlirc3nzwm1g8sjc78pin5z2xgv9g-python3.13-fastapi-0.115.12/lib/python3.13/site-packages/fastapi/encoders.py:266: RuntimeWarning: coroutine 'proxy_server' was never awaited
    allowed_keys = set(obj.keys())
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/tools/test_tool.py::TestConvertResultToContent::test_process_as_single_item_flag - assert '[\n  1,\n  {... null\n  }\n]' == '[\n  1,\n  {... null\n  }\n]'
==== 1 failed, 547 passed, 690 skipped, 1 deselected, 816 warnings in 3.12s ====</pre>
