From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Wed, 12 Aug 2026 07:21:05 +0000
Message-ID: <550844.c5263603931@nixpkgs.nixlore.dev>
In-Reply-To: <550844@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#issuecomment-5263603931
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550844`
Commit: `3668a6781145d31528ff65a263694ff0c18d617e`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.pylitterbot

  :white_check_mark: 3 packages built:

- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python314Packages.fastmcp-slim

---

python313Packages.pylitterbot
<pre>=============================== warnings summary ===============================
../../../../../store/lbgihj2bcw9dpk2skp79qn3882pzxacf-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124
  /nix/store/lbgihj2bcw9dpk2skp79qn3882pzxacf-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/test_litterrobot.py::test_property_type_pairwise, argvalues type: combinations
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

../../../../../store/c71wdhyjp3xkwbhk6svcqk61kphrpp5j-python3.13-pyjwt-2.13.0/lib/python3.13/site-packages/jwt/api_jwt.py:147: 1 warning
tests/test_account.py: 2 warnings
tests/test_litterrobot3.py: 14 warnings
tests/test_pet.py: 12 warnings
tests/test_session.py: 2 warnings
  /nix/store/c71wdhyjp3xkwbhk6svcqk61kphrpp5j-python3.13-pyjwt-2.13.0/lib/python3.13/site-packages/jwt/api_jwt.py:147: InsecureKeyLengthWarning: The HMAC key is 6 bytes long, which is below the minimum recommended length of 32 bytes for SHA256. See RFC 7518 Section 3.2.
    return self._jws.encode(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_account.py::test_account - Failed: Timeout (&gt;10.0s) from pytest-timeout.
================= 1 failed, 668 passed, 32 warnings in 45.45s ==================</pre>

python314Packages.fastmcp
<pre>tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_init_with_explicit_params
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_init_defaults
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_oidc_discovery_integration
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_token_verifier_checks_client_id_not_aud
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_token_verifier_supports_audience_override
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x1099cb3d0&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

tests/server/auth/providers/test_azure_scopes.py::TestAzureOBOIntegration::test_get_obo_credential_returns_configured_credential
tests/server/auth/providers/test_azure_scopes.py::TestAzureOBOIntegration::test_get_obo_credential_caches_by_assertion
tests/server/auth/providers/test_azure_scopes.py::TestAzureOBOIntegration::test_get_obo_credential_different_assertions_get_different_credentials
tests/server/auth/providers/test_azure_scopes.py::TestAzureOBOIntegration::test_get_obo_credential_evicts_oldest_when_over_capacity
tests/server/auth/providers/test_azure_scopes.py::TestAzureOBOIntegration::test_close_obo_credentials
tests/server/auth/providers/test_azure_scopes.py::TestAzureOBOIntegration::test_get_obo_credential_with_custom_authority
tests/server/auth/providers/test_azure_scopes.py::TestAzureOBOIntegration::test_tenant_and_authority_stored_as_attributes
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x10bc4f3d0&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/server/middleware/test_rate_limiting.py::TestRateLimitingMiddlewareIntegration::test_rate_limiting_recovery_over_time - Failed: DID NOT RAISE ToolError
= 1 failed, 5787 passed, 8 skipped, 14 xfailed, 81 warnings in 185.74s (0:03:05) =</pre>
