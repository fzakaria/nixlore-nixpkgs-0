From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-connector-python: 4.2.0 -> 4.3.0, fix build
Date: Tue, 24 Mar 2026 14:47:19 +0000
Message-ID: <501900.c4118892993@nixpkgs.nixlore.dev>
In-Reply-To: <501900@nixpkgs.nixlore.dev>
References: <501900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501900#issuecomment-4118892993
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snowflake-cli has been broken [for a long time](https://hydra.nixos.org/job/nixpkgs/unstable/snowflake-cli.x86_64-linux).

## `nixpkgs-review` result for [#501900](https://github.com/NixOS/nixpkgs/pull/501900)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501900`
Commit: [`23be6e35ffe28956f8198bd36acabbbfbdc7dbaf`](https://github.com/NixOS/nixpkgs/commit/23be6e35ffe28956f8198bd36acabbbfbdc7dbaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23be6e35ffe28956f8198bd36acabbbfbdc7dbaf..pull/501900/head))
Merge: [`a8644c67df7557088e6d46ecfeec7d50e930f2cc`](https://github.com/NixOS/nixpkgs/commit/a8644c67df7557088e6d46ecfeec7d50e930f2cc)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23495066619

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- snowflake-cli
- snowflake-cli.dist

  :white_check_mark: 8 packages built:

- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-connector-python.dist
- python313Packages.snowflake-core
- python313Packages.snowflake-core.dist
- python313Packages.snowflake-sqlalchemy
- python313Packages.snowflake-sqlalchemy.dist

---

Error logs: `x86_64-linux`

snowflake-cli
<pre>    +- Error ----------------------------------------------------------------------+
    ...
    &#x27;&#x27;&#x27;
FAILED tests/test_init.py::test_variables_flags - AssertionError: Testing prompt of a string [default value for string]:Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
FAILED tests/auth/test_auth.py::test_rotate_with_password - AssertionError: assert [+ received] == [- snapshot]
    &#x27;&#x27;&#x27;
    Enter key length [2048]: 4096
  - Enter private key passphrase []:
  + Enter private key passphrase:
    Set the `PRIVATE_KEY_PASSPHRASE` environment variable before using the connection.
    ...
    &#x27;&#x27;&#x27;
ERROR tests/test_project_definition_generate_json_schema.py::test_generated_json_contains_properties_generated_from_references - TypeError: ProjectDefinitionGenerateJsonSchema.__init__() got an unexpected keyword argument &#x27;union_format&#x27;
ERROR tests/test_project_definition_generate_json_schema.py::test_generated_json_correspond_to_project_definition_model - TypeError: ProjectDefinitionGenerateJsonSchema.__init__() got an unexpected keyword argument &#x27;union_format&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 26 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
= 24 failed, 1535 passed, 2 skipped, 69007 warnings, 2 errors in 189.29s (0:03:09) =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- snowflake-cli
- snowflake-cli.dist

  :white_check_mark: 8 packages built:

- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-connector-python.dist
- python313Packages.snowflake-core
- python313Packages.snowflake-core.dist
- python313Packages.snowflake-sqlalchemy
- python313Packages.snowflake-sqlalchemy.dist

---

Error logs: `aarch64-linux`

snowflake-cli
<pre>assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
FAILED tests/test_connection.py::test_second_connection_not_update_default_connection - AssertionError: WARNING! Using --password via the CLI is insecure. Use environment variables instead.
  Enter role:Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
FAILED tests/test_connection.py::test_new_connection_is_added_to_connections_toml - AssertionError: WARNING! Using --password via the CLI is insecure. Use environment variables instead.
  Enter role:Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
FAILED tests/test_connection.py::test_connection_remove_some[False-False] - AssertionError: WARNING! Using --password via the CLI is insecure. Use environment variables instead.
  Enter role:Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 23 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
==== 23 failed, 2156 passed, 1 skipped, 61565 warnings in 80.69s (0:01:20) =====</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- snowflake-cli
- snowflake-cli.dist

  :white_check_mark: 8 packages built:

- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-connector-python.dist
- python313Packages.snowflake-core
- python313Packages.snowflake-core.dist
- python313Packages.snowflake-sqlalchemy
- python313Packages.snowflake-sqlalchemy.dist

---

Error logs: `aarch64-darwin`

snowflake-cli
<pre>
  Aborted.

assert 1 == 2
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
FAILED tests/test_init.py::test_init_default_values - AssertionError: required_project_name: required
  optional_int [4]:
  Testing prompt of a string [default value for string]:
  optional_float [1.5]:
  An optional value with no type checking [5]:Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
FAILED tests/test_init.py::test_rename_project - AssertionError: optional_int [4]:Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 14 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
==== 14 failed, 1655 passed, 5 skipped, 78948 warnings in 133.90s (0:02:13) ====</pre>
