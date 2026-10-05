From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 13:16:05 +0000
Message-ID: <569784.c5995223529@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-5995223529
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569784`
Commit: `4f09731e6642c532f3f981639cb2e6fc84b063fd`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- headroom
- python314Packages.headroom-ai
- python313Packages.headroom-ai

---

Error logs: `x86_64-linux`

headroom
<pre>tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/qpmqrwzrasqqlah4q898j1v0hid9hkhw-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_responses_subpath_backend_api_responses__sub_path__get for function backend_api_responses_subpath at /nix/store/2v1x2fzb2z853nzgnjanm0sqw36zshg8-python3.14-headroom-ai-0.39.1/lib/python3.14/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/qpmqrwzrasqqlah4q898j1v0hid9hkhw-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_codex_responses_subpath_backend_api_codex_responses__sub_path__get for function backend_api_codex_responses_subpath at /nix/store/2v1x2fzb2z853nzgnjanm0sqw36zshg8-python3.14-headroom-ai-0.39.1/lib/python3.14/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/qpmqrwzrasqqlah4q898j1v0hid9hkhw-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID passthrough__path__get for function passthrough at /nix/store/2v1x2fzb2z853nzgnjanm0sqw36zshg8-python3.14-headroom-ai-0.39.1/lib/python3.14/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cli/test_init_cli.py::test_marketplace_source_prefers_repo_checkout - AssertionError: assert &#x27;headroomlabs-ai/headroom&#x27; == &#x27;/nix/store/2...site-p...
FAILED tests/test_mcp_registry/test_server_json.py::test_build_server_json_uses_project_metadata - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/2v1x2fz...
FAILED tests/test_mcp_registry/test_server_json.py::test_build_server_json_matches_runtime_contract - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/2v1x2fz...
FAILED tests/test_mcp_registry/test_server_json.py::test_root_server_json_matches_builder - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/2v1x2fz...
= 4 failed, 13464 passed, 564 skipped, 44 deselected, 5627 warnings in 1566.17s (0:26:06) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.headroom-ai
<pre>tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/qpmqrwzrasqqlah4q898j1v0hid9hkhw-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_responses_subpath_backend_api_responses__sub_path__get for function backend_api_responses_subpath at /nix/store/sbyzjk9hqbhiq7b453xm8dldki22dgsc-python3.14-headroom-ai-0.39.1/lib/python3.14/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/qpmqrwzrasqqlah4q898j1v0hid9hkhw-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_codex_responses_subpath_backend_api_codex_responses__sub_path__get for function backend_api_codex_responses_subpath at /nix/store/sbyzjk9hqbhiq7b453xm8dldki22dgsc-python3.14-headroom-ai-0.39.1/lib/python3.14/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/qpmqrwzrasqqlah4q898j1v0hid9hkhw-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID passthrough__path__get for function passthrough at /nix/store/sbyzjk9hqbhiq7b453xm8dldki22dgsc-python3.14-headroom-ai-0.39.1/lib/python3.14/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cli/test_init_cli.py::test_marketplace_source_prefers_repo_checkout - AssertionError: assert &#x27;headroomlabs-ai/headroom&#x27; == &#x27;/nix/store/s...site-p...
FAILED tests/test_mcp_registry/test_server_json.py::test_build_server_json_uses_project_metadata - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/sbyzjk9...
FAILED tests/test_mcp_registry/test_server_json.py::test_build_server_json_matches_runtime_contract - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/sbyzjk9...
FAILED tests/test_mcp_registry/test_server_json.py::test_root_server_json_matches_builder - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/sbyzjk9...
= 4 failed, 13464 passed, 564 skipped, 44 deselected, 5627 warnings in 1570.78s (0:26:10) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.headroom-ai
<pre>tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/cx35llv4k3h2yv037vsjfl9ikgkh2v2g-python3.13-fastapi-0.141.1/lib/python3.13/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_responses_subpath_backend_api_responses__sub_path__get for function backend_api_responses_subpath at /nix/store/jmw233xvbfxy1pvm4vsqy5dv43rv484p-python3.13-headroom-ai-0.39.1/lib/python3.13/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/cx35llv4k3h2yv037vsjfl9ikgkh2v2g-python3.13-fastapi-0.141.1/lib/python3.13/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_codex_responses_subpath_backend_api_codex_responses__sub_path__get for function backend_api_codex_responses_subpath at /nix/store/jmw233xvbfxy1pvm4vsqy5dv43rv484p-python3.13-headroom-ai-0.39.1/lib/python3.13/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/cx35llv4k3h2yv037vsjfl9ikgkh2v2g-python3.13-fastapi-0.141.1/lib/python3.13/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID passthrough__path__get for function passthrough at /nix/store/jmw233xvbfxy1pvm4vsqy5dv43rv484p-python3.13-headroom-ai-0.39.1/lib/python3.13/site-packages/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_cli/test_init_cli.py::test_marketplace_source_prefers_repo_checkout - AssertionError: assert &#x27;headroomlabs-ai/headroom&#x27; == &#x27;/nix/store/j...site-p...
FAILED tests/test_mcp_registry/test_server_json.py::test_build_server_json_uses_project_metadata - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/jmw233x...
FAILED tests/test_mcp_registry/test_server_json.py::test_build_server_json_matches_runtime_contract - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/jmw233x...
FAILED tests/test_mcp_registry/test_server_json.py::test_root_server_json_matches_builder - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/nix/store/jmw233x...
= 4 failed, 13464 passed, 564 skipped, 44 deselected, 5627 warnings in 1580.89s (0:26:20) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
