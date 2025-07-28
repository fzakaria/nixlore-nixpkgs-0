From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 08:54:54 +0000
Message-ID: <428733.c3126222776@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3126222776
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428733`
Commit: `f46dda8630bc55a1556c8cd2557fc1b221446bb5`

---
### `aarch64-darwin`

  :x: 47 packages failed to build:

- litellm
- litellm.dist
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
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

python312Packages.mcp
<pre>ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_json_response - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_session_termination - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_session_termination_204 - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_resumption - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_request_context_isolation - RuntimeError: Context-aware server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_request_context_propagation - RuntimeError: Context-aware server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_server_sampling - RuntimeError: Server failed to start after 20 attempts
ERROR tests/server/fastmcp/test_integration.py::test_tool_progress[server_transport1] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/server/fastmcp/test_integration.py::test_completion[server_transport1] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_server_validates_protocol_version_header - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_client_includes_protocol_version_header_after_init - RuntimeError: Context-aware server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_server_backwards_compatibility_no_protocol_version - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_basic_connection - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_client_crash_handled - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_exception_handling - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_happy_request_and_response - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_timeout - RuntimeError: Server failed to start after 20 attempts
ERROR tests/server/fastmcp/test_integration.py::test_fastmcp_quickstart[server_transport0] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/server/fastmcp/test_integration.py::test_fastmcp_quickstart[server_transport1] - RuntimeError: Server failed to start after 20 attempts
== 17 failed, 440 passed, 2 skipped, 1 xfailed, 59 errors in 88.34s (0:01:28) ==</pre>

python313Packages.mcp
<pre>ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_resource_read - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_error_handling - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_session_persistence - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_get_stream - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_session_termination - RuntimeError: Server failed to start after 20 attempts
ERROR tests/server/fastmcp/test_integration.py::test_completion[server_transport0] - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_resumption - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_request_context_propagation - RuntimeError: Context-aware server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_server_sampling - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_client_session_termination_204 - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_streamablehttp_request_context_isolation - RuntimeError: Context-aware server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_client_includes_protocol_version_header_after_init - RuntimeError: Context-aware server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_server_validates_protocol_version_header - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_client_crash_handled - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_exception_handling - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_basic_connection - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_streamable_http.py::test_server_backwards_compatibility_no_protocol_version - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_happy_request_and_response - RuntimeError: Server failed to start after 20 attempts
ERROR tests/shared/test_ws.py::test_ws_client_timeout - RuntimeError: Server failed to start after 20 attempts
== 17 failed, 440 passed, 2 skipped, 1 xfailed, 59 errors in 91.52s (0:01:31) ==</pre>
