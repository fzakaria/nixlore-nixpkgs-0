From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sqlmodel: 0.0.24 -> 0.0.31
Date: Wed, 31 Dec 2025 12:34:49 +0000
Message-ID: <475566.c3702125921@nixpkgs.nixlore.dev>
In-Reply-To: <475566@nixpkgs.nixlore.dev>
References: <475566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475566#issuecomment-3702125921
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the packages that fail to build also fail to build on `master` and/or for unrelated reasons.

Notable exceptions:

- `python314Packages.langchain` and most of its reverse dependencies seem to fail only in GHA. The remaining reverse dependencies and `python313Packages.langchain-*` already fail on `master` for unrelated reasons.
- `python313Packages.reflex`: Redirects imports from `pydantic` to `pydantic.v1`, which seems to break imports from pydantic 2.12.4 in various ways.
  - See https://github.com/reflex-dev/reflex/blob/v0.8.14/reflex/utils/compat.py#L33

## `nixpkgs-review` result for [#475566](https://github.com/NixOS/nixpkgs/pull/475566)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475566`
Commit: [`684e7bc4c7efee864b842588f5ac260d04a5b9a9`](https://github.com/NixOS/nixpkgs/commit/684e7bc4c7efee864b842588f5ac260d04a5b9a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/684e7bc4c7efee864b842588f5ac260d04a5b9a9..pull/475566/head))
Merge: [`8b9636188436a6f571f5807fef674fb49c4e4b4f`](https://github.com/NixOS/nixpkgs/commit/8b9636188436a6f571f5807fef674fb49c4e4b4f)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/20617874130

---
### `x86_64-linux`

  :x: 56 packages failed to build:

- open-webui
- open-webui.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 64 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.sqlalchemy-file
- python313Packages.sqlalchemy-file.dist
- python313Packages.sqlmodel
- python313Packages.sqlmodel.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph.dist
- python314Packages.pgvector
- python314Packages.pgvector.dist
- python314Packages.sqlalchemy-file
- python314Packages.sqlalchemy-file.dist
- python314Packages.sqlmodel
- python314Packages.sqlmodel.dist

---

Error logs: `x86_64-linux`

python313Packages.reflex
<pre>    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2xdkq1cb8ig4igii1bpnaaacx50mcvnw-python3.13-hatchling-1.28.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py&quot;, line 161, in build
    build_hook.finalize(version, build_data, artifact)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/scripts/hatch_build.py&quot;, line 63, in finalize
    subprocess.run(
    ~~~~~~~~~~~~~~^
        [sys.executable, &quot;-m&quot;, &quot;reflex.utils.pyi_generator&quot;],
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        check=True,
        ^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;reflex.utils.pyi_generator&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.langchain
<pre>tests/unit_tests/agents/middleware/implementations/test_tool_retry.py: 4 warnings
tests/unit_tests/agents/middleware/implementations/test_tool_selection.py: 1 warning
tests/unit_tests/agents/test_agent_name.py: 2 warnings
tests/unit_tests/agents/test_injected_runtime_create_agent.py: 3 warnings
tests/unit_tests/agents/test_state_schema.py: 1 warning
  /nix/store/a3p8sq3p8j1cdfw2jvl76b5hw13lkn2n-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:978: DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    policy = asyncio.get_event_loop_policy()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
22 snapshots passed.
============================= slowest 5 durations ==============================
1.02s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_startup_command_failure
1.01s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_shutdown_command_failure_logged
0.75s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_async_backoff_timing
0.75s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_backoff_timing
0.72s call     tests/unit_tests/agents/middleware/implementations/test_model_retry.py::test_model_retry_backoff_timing
=========================== short test summary info ============================
FAILED tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_stderr_output_labeling - AssertionError: assert &#x27;[stderr] error&#x27; in &#x27;&lt;no output&gt;&#x27;
==== 1 failed, 605 passed, 20 skipped, 4 deselected, 577 warnings in 23.42s ====</pre>

python314Packages.starlette-admin
<pre>    utc = dt_datetime.utcnow().replace(tzinfo=dateutil_tz.tzutc())

tests/sqla/test_sqlmodel.py::test_create
tests/sqla/test_sqlmodel.py::test_create_validation_error
tests/sqla/test_sqlmodel.py::test_edit
tests/sqla/test_sqlmodel.py::test_edit_validation_error
tests/sqla/test_sqlmodel.py::test_create_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_edit_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_create_with_has_many_relationships
  /build/source/starlette_admin/contrib/sqlmodel/view.py:31: PydanticDeprecatedSince20: The `validate` method is deprecated; use `model_validate` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    self.model.validate(

tests/sqla/test_sync_engine.py: 71 warnings
  /nix/store/qh6scrk7p1z9xpsl7nc2d8z2vrkvw2bb-python3.14-sqlalchemy-file-0.6.0/lib/python3.14/site-packages/sqlalchemy_file/file.py:124: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self[&quot;uploaded_at&quot;] = datetime.utcnow().isoformat()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_converters.py::test_not_supported_annotation - AssertionError: Regex pattern did not match.
=========== 1 failed, 186 passed, 3 skipped, 122 warnings in 20.32s ============</pre>

---
### `aarch64-linux`

  :x: 36 packages failed to build:

- open-webui
- open-webui.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 82 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.sqlalchemy-file
- python313Packages.sqlalchemy-file.dist
- python313Packages.sqlmodel
- python313Packages.sqlmodel.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph.dist
- python314Packages.pgvector
- python314Packages.pgvector.dist
- python314Packages.sqlalchemy-file
- python314Packages.sqlalchemy-file.dist
- python314Packages.sqlmodel
- python314Packages.sqlmodel.dist

---

Error logs: `aarch64-linux`

python313Packages.reflex
<pre>    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4yic5jwy0f30fimid8pv8ph9ri1vif7x-python3.13-hatchling-1.28.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py&quot;, line 161, in build
    build_hook.finalize(version, build_data, artifact)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/scripts/hatch_build.py&quot;, line 63, in finalize
    subprocess.run(
    ~~~~~~~~~~~~~~^
        [sys.executable, &quot;-m&quot;, &quot;reflex.utils.pyi_generator&quot;],
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        check=True,
        ^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;reflex.utils.pyi_generator&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.starlette-admin
<pre>    utc = dt_datetime.utcnow().replace(tzinfo=dateutil_tz.tzutc())

tests/sqla/test_sqlmodel.py::test_create
tests/sqla/test_sqlmodel.py::test_create_validation_error
tests/sqla/test_sqlmodel.py::test_edit
tests/sqla/test_sqlmodel.py::test_edit_validation_error
tests/sqla/test_sqlmodel.py::test_create_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_edit_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_create_with_has_many_relationships
  /build/source/starlette_admin/contrib/sqlmodel/view.py:31: PydanticDeprecatedSince20: The `validate` method is deprecated; use `model_validate` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    self.model.validate(

tests/sqla/test_sync_engine.py: 71 warnings
  /nix/store/2dlvs2ww9pfkgxcjvximycrgsmfp40g4-python3.14-sqlalchemy-file-0.6.0/lib/python3.14/site-packages/sqlalchemy_file/file.py:124: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self[&quot;uploaded_at&quot;] = datetime.utcnow().isoformat()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_converters.py::test_not_supported_annotation - AssertionError: Regex pattern did not match.
============ 1 failed, 186 passed, 3 skipped, 122 warnings in 9.24s ============</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist

  :white_check_mark: 10 packages built:

- python313Packages.sqlalchemy-file
- python313Packages.sqlalchemy-file.dist
- python313Packages.sqlmodel
- python313Packages.sqlmodel.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python314Packages.sqlalchemy-file
- python314Packages.sqlalchemy-file.dist
- python314Packages.sqlmodel
- python314Packages.sqlmodel.dist

---

Error logs: `x86_64-darwin`

python314Packages.starlette-admin
<pre>tests/sqla/test_sqla_utils.py::test_create
tests/test_i18n.py::test_date_formats
tests/test_i18n.py::test_date_formats
  /nix/store/bbaij0w7f03iqyixfry7lhi431zmsr5a-python3.14-arrow-1.3.0/lib/python3.14/site-packages/arrow/arrow.py:1150: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    utc = dt_datetime.utcnow().replace(tzinfo=dateutil_tz.tzutc())

tests/sqla/test_sqlmodel.py::test_create
tests/sqla/test_sqlmodel.py::test_create_validation_error
tests/sqla/test_sqlmodel.py::test_edit
tests/sqla/test_sqlmodel.py::test_edit_validation_error
tests/sqla/test_sqlmodel.py::test_create_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_edit_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_create_with_has_many_relationships
  /nix/build/nix-22195-3093664076/source/starlette_admin/contrib/sqlmodel/view.py:31: PydanticDeprecatedSince20: The `validate` method is deprecated; use `model_validate` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    self.model.validate(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_converters.py::test_not_supported_annotation - AssertionError: Regex pattern did not match.
===== 1 failed, 149 passed, 2 skipped, 1 deselected, 51 warnings in 19.85s =====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist

  :white_check_mark: 10 packages built:

- python313Packages.sqlalchemy-file
- python313Packages.sqlalchemy-file.dist
- python313Packages.sqlmodel
- python313Packages.sqlmodel.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python314Packages.sqlalchemy-file
- python314Packages.sqlalchemy-file.dist
- python314Packages.sqlmodel
- python314Packages.sqlmodel.dist

---

Error logs: `aarch64-darwin`

python314Packages.starlette-admin
<pre>tests/sqla/test_sqla_utils.py::test_create
tests/test_i18n.py::test_date_formats
tests/test_i18n.py::test_date_formats
  /nix/store/27h9irvz6h0syrr1drnwdnfiz6s19nli-python3.14-arrow-1.3.0/lib/python3.14/site-packages/arrow/arrow.py:1150: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    utc = dt_datetime.utcnow().replace(tzinfo=dateutil_tz.tzutc())

tests/sqla/test_sqlmodel.py::test_create
tests/sqla/test_sqlmodel.py::test_create_validation_error
tests/sqla/test_sqlmodel.py::test_edit
tests/sqla/test_sqlmodel.py::test_edit_validation_error
tests/sqla/test_sqlmodel.py::test_create_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_edit_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_create_with_has_many_relationships
  /nix/build/nix-8267-3468116692/source/starlette_admin/contrib/sqlmodel/view.py:31: PydanticDeprecatedSince20: The `validate` method is deprecated; use `model_validate` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    self.model.validate(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_converters.py::test_not_supported_annotation - AssertionError: Regex pattern did not match.
===== 1 failed, 149 passed, 2 skipped, 1 deselected, 51 warnings in 9.42s ======</pre>
