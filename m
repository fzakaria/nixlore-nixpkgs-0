From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mcp: 1.26.0 -> 1.27.0; python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Wed, 17 Jun 2026 18:27:55 +0000
Message-ID: <532679.c4733944436@nixpkgs.nixlore.dev>
In-Reply-To: <532679@nixpkgs.nixlore.dev>
References: <532679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532679#issuecomment-4733944436
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532679`
Commit: `9c733567f67817e16a7e6f23693dada626c460cc`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- mistral-vibe
- python313Packages.fastapi-mcp

  :white_check_mark: 40 packages built:

- ha-mcp
- lean-lsp-mcp
- litellm
- markitdown-mcp
- mcp-nixos
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- minimax-coding-plan-mcp
- minimax-mcp
- oterm
- pentestgpt
- powerview
- python313Packages.claude-agent-sdk
- python313Packages.django-mcp-server
- python313Packages.fastmcp
- python313Packages.gradio
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.openai-agents
- python313Packages.outlines
- semgrep (python313Packages.semgrep)
- python313Packages.smolagents
- whispers (python313Packages.whispers)
- python314Packages.claude-agent-sdk
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.gradio
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.openai-agents
- python314Packages.semgrep
- python314Packages.smolagents
- python314Packages.whispers
- rembg
- route-detect
- swaggerhole

---

mistral-vibe
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
9.08s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
8.46s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
7.55s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
6.71s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.29s call     tests/onboarding/test_ui_onboarding.py::test_ui_retry_hides_old_sign_in_url_and_uses_fresh_attempt_url
6.28s call     tests/onboarding/test_ui_onboarding.py::test_ui_does_not_show_browser_opened_before_attempt_starts
6.13s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
6.09s call     tests/onboarding/test_ui_onboarding.py::test_ui_copies_browser_sign_in_url_when_help_text_is_clicked
6.02s call     tests/onboarding/test_ui_onboarding.py::test_ui_copies_browser_sign_in_url
5.85s call     tests/onboarding/test_ui_onboarding.py::test_ui_delays_browser_sign_in_url_help
=========================== short test summary info ============================
FAILED tests/onboarding/test_ui_onboarding.py::test_ui_delays_browser_sign_in_url_help - AssertionError: assert &#x27;If your browser did not open, copy this URL (press C).&#x27; == &#x27;&#x27;

  + If your browser did not open, copy this URL (press C).
====== 1 failed, 3973 passed, 4 skipped, 16 warnings in 134.79s (0:02:14) ======</pre>

python313Packages.fastapi-mcp
<pre>
tests/test_mcp_simple_app.py: 14 warnings
  /nix/var/nix/builds/nix-80792-246459650/source/tests/test_mcp_simple_app.py:21: DeprecationWarning: mount() is deprecated and will be removed in a future version. Use mount_http() for HTTP transport (recommended) or mount_sse() for SSE transport instead.
    mcp.mount()

tests/test_mcp_simple_app.py::test_custom_header_passthrough_to_tool_handler
  /nix/var/nix/builds/nix-80792-246459650/source/tests/test_mcp_simple_app.py:33: DeprecationWarning: mount() is deprecated and will be removed in a future version. Use mount_http() for HTTP transport (recommended) or mount_sse() for SSE transport instead.
    mcp.mount()

tests/test_types_validation.py::TestOAuthMetadata::test_model_dump_excludes_none
  /nix/store/0csr2xxka427h5ir6375h54biqlnpilg-python3.13-pydantic-2.12.5/lib/python3.13/site-packages/pydantic/main.py:464: UserWarning: Pydantic serializer warnings:
    PydanticSerializationUnexpectedValue(Expected `&lt;class &#x27;pydantic.networks.HttpUrl&#x27;&gt;` but got `&lt;class &#x27;str&#x27;&gt;` with value `&#x27;https://example.com&#x27;` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `&lt;class &#x27;pydantic.networks.HttpUrl&#x27;&gt;` but got `&lt;class &#x27;str&#x27;&gt;` with value `&#x27;https://example.com/auth&#x27;` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `&lt;class &#x27;pydantic.networks.HttpUrl&#x27;&gt;` but got `&lt;class &#x27;str&#x27;&gt;` with value `&#x27;https://example.com/token&#x27;` - serialized value may not be as expected.)
    return self.__pydantic_serializer__.to_python(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http_real_transport.py::test_http_call_tool[asyncio-simple_fastapi_app_with_root_path] - httpx.ReadTimeout
================== 1 failed, 82 passed, 43 warnings in 22.93s ==================</pre>
