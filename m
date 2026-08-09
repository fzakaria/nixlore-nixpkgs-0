From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Sun, 09 Aug 2026 16:41:34 +0000
Message-ID: <550844.c5232599440@nixpkgs.nixlore.dev>
In-Reply-To: <550844@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#issuecomment-5232599440
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550844`
Commit: `a5e4879364d3d7aaa9f7eaa485c5d26ddf0b5898`

---
### `aarch64-darwin`

  :x: 9 packages failed to build:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.pylitterbot
- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- python313Packages.fastmcp-slim
- python314Packages.fastmcp-slim

---

Error logs: `aarch64-darwin`

python313Packages.fastmcp
<pre>  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x10b6ef7e0&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

tests/server/auth/providers/test_auth0.py::TestAuth0Provider::test_init_with_explicit_params
tests/server/auth/providers/test_auth0.py::TestAuth0Provider::test_init_defaults
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_init_with_explicit_params
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_init_defaults
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_oidc_discovery_integration
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_token_verifier_checks_client_id_not_aud
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_token_verifier_supports_audience_override
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x10748f7e0&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_with_host[0.0.0.0-0.0.0.0] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_with_host[127.0.0.1-127.0.0.1] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_log_panel_propagation[True-True] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_log_panel_propagation[False-False] - SystemExit: 1
FAILED tests/client/test_streamable_http.py::TestTimeout::test_timeout - httpx.ReadTimeout
ERROR tests/server/auth/providers/test_supabase.py::TestSupabaseProviderIntegration::test_unauthorized_access - RuntimeError: Server failed to start after 30 attempts
= 5 failed, 5823 passed, 8 skipped, 14 xfailed, 72 warnings, 1 error in 132.42s (0:02:12) =</pre>

python314Packages.fastmcp
<pre>  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x10c45b270&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

tests/server/auth/providers/test_auth0.py::TestAuth0Provider::test_init_with_explicit_params
tests/server/auth/providers/test_auth0.py::TestAuth0Provider::test_init_defaults
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_init_with_explicit_params
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_init_defaults
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_oidc_discovery_integration
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_token_verifier_checks_client_id_not_aud
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_token_verifier_supports_audience_override
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x1099a7270&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_with_host[0.0.0.0-0.0.0.0] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_with_host[127.0.0.1-127.0.0.1] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_log_panel_propagation[True-True] - SystemExit: 1
FAILED tests/cli/test_run.py::TestRunDevApps::test_run_dev_apps_log_panel_propagation[False-False] - SystemExit: 1
FAILED tests/server/tasks/test_task_tools.py::test_resolve_param_hints_handles_partials - KeyError: &#x27;items&#x27;
ERROR tests/server/auth/providers/test_supabase.py::TestSupabaseProviderIntegration::test_unauthorized_access - RuntimeError: Server failed to start after 30 attempts
= 5 failed, 5823 passed, 8 skipped, 14 xfailed, 82 warnings, 1 error in 141.35s (0:02:21) =</pre>

tests.config-nix-unit
<pre>          108|           args&#x27;

       … in the right operand of the update (//) operator
         at /nix/store/kb1xl5g5mbrbgfhmfrvdryj0633815i5-source/pkgs/stdenv/booter.nix:90:48:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                                ^
           91|   ) (lib.lists.reverseList stageFuns);

       … while evaluating the option `allowUnfree&#x27;:

       … while evaluating definitions from `nixpkgs.config&#x27;:

       (stack trace truncated; use &#x27;--show-trace&#x27; to show the full, detailed trace)

       error: infinite recursion encountered

😢 7/8 successful
error: Tests failed</pre>
