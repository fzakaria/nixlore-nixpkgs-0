From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Mon, 06 Oct 2025 00:06:29 +0000
Message-ID: <445841.c3369536151@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3369536151
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445841`
Commit: [`9675011cace7234b85a5d886b5e6ee15e5c5d8a6`](https://github.com/NixOS/nixpkgs/commit/9675011cace7234b85a5d886b5e6ee15e5c5d8a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9675011cace7234b85a5d886b5e6ee15e5c5d8a6..pull/445841/head))
Merge: [`7ce96df29118c4f417ea0c2b667f512d64a4cde4`](https://github.com/NixOS/nixpkgs/commit/7ce96df29118c4f417ea0c2b667f512d64a4cde4)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18264100238

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- snowflake-cli
- snowflake-cli.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- snowflake-cli
- snowflake-cli.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- snowflake-cli
- snowflake-cli.dist

---

Error logs: `x86_64-darwin`

snowflake-cli
<pre>    warn(f&quot;Bad owner or permissions on {str(filep)}{chmod_message}&quot;)

tests/cortex/test_cortex_commands.py: 379 warnings
  /nix/store/68gkp912qcm3pysfv2nv4fjga9y4487v-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/_internal/_config.py:323: PydanticDeprecatedSince20: Support for class-based `config` is deprecated, use ConfigDict instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    warnings.warn(DEPRECATION_MESSAGE, DeprecationWarning)

tests/cortex/test_cortex_commands.py::test_if_search_raises_exception_for_312
  /nix/store/iqgpi91pcg6b2vkllxkz37fkbxy2dkjk-python3.13-snowflake-core-1.7.0/lib/python3.13/site-packages/snowflake/core/_common/models.py:119: PydanticDeprecatedSince20: The `update_forward_refs` method is deprecated; use `model_rebuild` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    Clone.update_forward_refs()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/sql/test_statement_reader.py::test_source_missing_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_mixed_recursion - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_recursion_from_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_allow_comments_at_source_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_parse_source_invalid_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_parse_source_url - SystemExit: 1
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
==== 3752 passed, 18 skipped, 69633 warnings, 6 errors in 186.41s (0:03:06) ====</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- snowflake-cli
- snowflake-cli.dist

---

Error logs: `aarch64-darwin`

snowflake-cli
<pre>    warn(f&quot;Bad owner or permissions on {str(filep)}{chmod_message}&quot;)

tests/test_config.py::test_not_found_default_connection_from_evn_variable
tests/test_config.py::test_not_found_default_connection
  /nix/store/7z17m35sara0cml9g5wjfcqsn7qjwf6a-python3.13-snowflake-connector-python-3.16.0/lib/python3.13/site-packages/snowflake/connector/config_manager.py:343: UserWarning: Bad owner or permissions on /nix/build/nix-55910-849789012/source/tests/empty_config.toml.
   * To change owner, run `chown $USER &quot;/nix/build/nix-55910-849789012/source/tests/empty_config.toml&quot;`.
   * To restrict permissions, run `chmod 0600 &quot;/nix/build/nix-55910-849789012/source/tests/empty_config.toml&quot;`.

    warn(f&quot;Bad owner or permissions on {str(filep)}{chmod_message}&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/sql/test_statement_reader.py::test_mixed_recursion - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_source_missing_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_parse_source_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_parse_source_invalid_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_recursion_from_url - SystemExit: 1
ERROR tests/sql/test_statement_reader.py::test_allow_comments_at_source_url - SystemExit: 1
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
= 5216 passed, 22 skipped, 1 xfailed, 129668 warnings, 6 errors in 212.16s (0:03:32) =</pre>
