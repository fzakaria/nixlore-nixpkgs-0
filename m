From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastapi-mcp: 0.3.7 -> 0.4.0
Date: Thu, 07 Aug 2025 20:47:51 +0000
Message-ID: <431824.c3165662210@nixpkgs.nixlore.dev>
In-Reply-To: <431824@nixpkgs.nixlore.dev>
References: <431824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431824#issuecomment-3165662210
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431824`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16815362256

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.txtai
- python313Packages.txtai.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist

  :white_check_mark: 2 packages built:

- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist

---

Error logs: `aarch64-darwin`

python312Packages.fastapi-mcp
<pre>
tests/test_mcp_simple_app.py: 14 warnings
  /nix/build/nix-build-python3.12-fastapi-mcp-0.4.0.drv-3582-4150331410/source/tests/test_mcp_simple_app.py:21: DeprecationWarning: mount() is deprecated and will be removed in a future version. Use mount_http() for HTTP transport (recommended) or mount_sse() for SSE transport instead.
    mcp.mount()

tests/test_mcp_simple_app.py::test_custom_header_passthrough_to_tool_handler
  /nix/build/nix-build-python3.12-fastapi-mcp-0.4.0.drv-3582-4150331410/source/tests/test_mcp_simple_app.py:33: DeprecationWarning: mount() is deprecated and will be removed in a future version. Use mount_http() for HTTP transport (recommended) or mount_sse() for SSE transport instead.
    mcp.mount()

tests/test_types_validation.py::TestOAuthMetadata::test_model_dump_excludes_none
  /nix/store/ccpm2qq6igsyq0yyb0h8w1v0z7bdcajs-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/main.py:463: UserWarning: Pydantic serializer warnings:
    PydanticSerializationUnexpectedValue(Expected `<class 'pydantic.networks.HttpUrl'>` but got `<class 'str'>` with value `'https://example.com'` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `<class 'pydantic.networks.HttpUrl'>` but got `<class 'str'>` with value `'https://example.com/auth'` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `<class 'pydantic.networks.HttpUrl'>` but got `<class 'str'>` with value `'https://example.com/token'` - serialized value may not be as expected.)
    return self.__pydantic_serializer__.to_python(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_http_real_transport.py::test_http_error_handling[asyncio-simple_fastapi_app_with_root_path] - PermissionError: [Errno 1] Operation not permitted
================== 104 passed, 30 warnings, 1 error in 15.28s ==================</pre>
