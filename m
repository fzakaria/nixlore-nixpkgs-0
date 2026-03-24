From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-connector-python: 4.2.0 -> 4.3.0, fix build
Date: Tue, 24 Mar 2026 20:01:23 +0000
Message-ID: <501900.c4121005700@nixpkgs.nixlore.dev>
In-Reply-To: <501900@nixpkgs.nixlore.dev>
References: <501900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501900#issuecomment-4121005700
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501900`
Commit: `23be6e35ffe28956f8198bd36acabbbfbdc7dbaf`

---
### `aarch64-darwin`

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
<pre>  Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
FAILED tests/test_connection.py::test_new_connection_can_be_added - AssertionError: WARNING! Using --password via the CLI is insecure. Use environment variables instead.
  Enter role:Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
FAILED tests/test_connection.py::test_new_connection_with_jwt_auth - AssertionError: Enter password:

  Aborted.

assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
ERROR tests/test_project_definition_generate_json_schema.py::test_generated_json_correspond_to_project_definition_model - TypeError: ProjectDefinitionGenerateJsonSchema.__init__() got an unexpected keyword argument &#x27;union_format&#x27;
ERROR tests/test_project_definition_generate_json_schema.py::test_generated_json_contains_properties_generated_from_references - TypeError: ProjectDefinitionGenerateJsonSchema.__init__() got an unexpected keyword argument &#x27;union_format&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 49 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
==== 47 failed, 1564 passed, 3 skipped, 84931 warnings, 2 errors in 33.85s =====</pre>
