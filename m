From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Sun, 09 Aug 2026 16:38:05 +0000
Message-ID: <550844.c5232585132@nixpkgs.nixlore.dev>
In-Reply-To: <550844@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#issuecomment-5232585132
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550844`
Commit: `a5e4879364d3d7aaa9f7eaa485c5d26ddf0b5898`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- ha-mcp
- mcp-nixos
- music-assistant
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  :white_check_mark: 3 packages built:

- python313Packages.fastmcp-slim
- python314Packages.fastmcp-slim
- tests.config-nix-unit

---

python313Packages.fastmcp
<pre>tests/cli/test_run.py:12: 20 warnings
  /build/source/tests/cli/test_run.py:12: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

tests/cli/test_fastmcp_remote.py: 4 warnings
tests/server/auth/providers/test_azure_scopes.py: 7 warnings
tests/server/auth/providers/test_http_client.py: 5 warnings
tests/server/auth/test_oidc_proxy.py: 16 warnings
tests/server/auth/test_oidc_proxy_token.py: 12 warnings
tests/server/auth/providers/test_auth0.py: 2 warnings
tests/server/auth/providers/test_aws.py: 5 warnings
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7ffff4f2ee80&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_with_host[0.0.0.0-0.0.0.0] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_with_host[127.0.0.1-127.0.0.1] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_log_panel_propagation[True-True] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_log_panel_propagation[False-False] - SystemExit: 1
= 4 failed, 5825 passed, 8 skipped, 14 xfailed, 92 warnings in 68.01s (0:01:08) =</pre>

python314Packages.fastmcp
<pre>tests/cli/test_fastmcp_remote.py::test_oauth_callback_options_pass_to_fastmcp_oauth
tests/cli/test_fastmcp_remote.py::test_sse_transport_strategy
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7fffee3199b0&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

tests/server/auth/providers/test_azure_scopes.py: 7 warnings
tests/server/auth/test_oidc_proxy_token.py: 12 warnings
tests/server/auth/providers/test_http_client.py: 5 warnings
tests/server/auth/test_oidc_proxy.py: 16 warnings
tests/server/auth/providers/test_auth0.py: 2 warnings
tests/server/auth/providers/test_aws.py: 5 warnings
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7fffee31d9b0&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_with_host[0.0.0.0-0.0.0.0] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_with_host[127.0.0.1-127.0.0.1] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_log_panel_propagation[True-True] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_log_panel_propagation[False-False] - SystemExit: 1
FAILED tests/server/tasks/test_task_tools.py::test_resolve_param_hints_handles_partials - KeyError: &#x27;items&#x27;
= 5 failed, 5824 passed, 8 skipped, 14 xfailed, 112 warnings in 88.80s (0:01:28) =</pre>
