From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.22 -> 0.9.24
Date: Sat, 10 Jan 2026 08:07:35 +0000
Message-ID: <478635.c3732133027@nixpkgs.nixlore.dev>
In-Reply-To: <478635@nixpkgs.nixlore.dev>
References: <478635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478635#issuecomment-3732133027
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478635`
Commit: [`0876c7d0ca778946db5c3aa49f6942d530e7ee2d`](https://github.com/NixOS/nixpkgs/commit/0876c7d0ca778946db5c3aa49f6942d530e7ee2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0876c7d0ca778946db5c3aa49f6942d530e7ee2d..pull/478635/head))
Merge: [`64002aa5be92cf804c4bd1bc986b4d2fd172f5f9`](https://github.com/NixOS/nixpkgs/commit/64002aa5be92cf804c4bd1bc986b4d2fd172f5f9)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20873517888

---
### `x86_64-linux`

  :white_check_mark: 34 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mistral-vibe
- mistral-vibe.dist
- mnemosyne
- mnemosyne.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- prek
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- python314Packages.nox
- python314Packages.nox.dist
- python314Packages.uv
- python314Packages.uv.dist
- servo
- uv
- windmill

---
### `aarch64-linux`

  :white_check_mark: 34 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mistral-vibe
- mistral-vibe.dist
- mnemosyne
- mnemosyne.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- prek
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- python314Packages.nox
- python314Packages.nox.dist
- python314Packages.uv
- python314Packages.uv.dist
- servo
- uv
- windmill

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 19 packages failed to build:

- anki
- anki.doc
- anki.lib
- anki.man
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- prek
- python313Packages.nox
- python313Packages.nox.dist
- python314Packages.nox
- python314Packages.nox.dist

  :white_check_mark: 11 packages built:

- mistral-vibe
- mistral-vibe.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.uv
- python313Packages.uv.dist
- python314Packages.uv
- python314Packages.uv.dist
- uv

---

Error logs: `x86_64-darwin`

anki
<pre>   1: reqwest::async_impl::client::ClientBuilder::build
   2: uv_client::base_client::BaseClientBuilder::create_client
   3: uv_client::base_client::BaseClientBuilder::build
   4: uv_python::installation::PythonInstallation::find_or_download::{{closure}}.66022
   5: uv::commands::project::export::export::{{closure}}
   6: uv::run_project::{{closure}}
   7: uv::run::{{closure}}::{{closure}}
   8: &lt;core::pin::Pin&lt;P&gt; as core::future::future::Future&gt;::poll
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
DEBUG Released lock at `/nix/build/nix-7673-1686421832/tmp.i0x4BCxu7S/.cache/uv/.lock`

thread &#x27;main&#x27; (314911) panicked at /nix/build/nix-7673-1686421830/source/crates/uv/src/lib.rs:2617:10:
Tokio executor failed, was there a panic?: Any { .. }
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: uv::main
   4: uv::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.</pre>

fromager
<pre>DEBUG    fromager.packagesettings:packagesettings.py:913 test-pkg: max_num_job_cores=1, cpu_cores_per_job=4, cpu_count=3
DEBUG    fromager.packagesettings:packagesettings.py:921 test-pkg: max_num_jobs_memory=1, memory_per_job_gb=4.0, free_memory=0.9 GiB
DEBUG    fromager.packagesettings:packagesettings.py:929 test-pkg: parallel builds parallel_builds=1 (free_memory=0.9 GiB, cpu_count=3, max_jobs=1)
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-7673-1686421837/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/bin/python3.13 --no-project /nix/build/nix-7673-1686421837/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-7673-1686421837/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11&#x27;] failed with DEBUG uv 0.9.24
DEBUG Acquired shared lock for `/nix/build/nix-7673-1686421837/.home/.cache/uv`
DEBUG Using Python request `/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (324832) panicked at /nix/build/nix-7673-1686421830/uv-0.9.24-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-7673-1686421837/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (324830) panicked at /nix/build/nix-7673-1686421830/source/crates/uv/src/lib.rs:2617:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
=========== 1 failed, 288 passed, 1 skipped, 4 deselected in 10.29s ============</pre>

hatch
<pre>FAILED tests/cli/env/test_create.py::test_pre_install_commands_error - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::test_incompatible_missing_python - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/env/test_create.py::test_no_project_file - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::test_env_detection - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::test_env_detection_override - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_met - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_met_as_app - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/env/test_create.py::test_no_compatible_python_ok_if_not_installed - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_exclusion - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/env/test_find.py::test_single - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion_multiple_variables - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/env/test_find.py::test_matrix - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::test_context_formatting_recursion - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint_from_tool_config - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/dep/test_sync.py::test_no_dependencies - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
FAILED tests/dep/test_sync.py::test_marker_met - OSError: Unable to locate executables directory within: /nix/build/nix-7673...
=========== 54 failed, 1437 passed, 113 skipped in 94.87s (0:01:34) ============</pre>

prek
<pre>  Cancelling [ 00:00:20] =&gt;          24/239: 1 running, 0 passed, 0 skipped
             [ 00:00:01] prek::install workspace_install

        PASS [   1.434s] prek::install workspace_install
------------
     Summary [  20.874s] 25/239 tests run: 24 passed, 1 failed, 114 skipped
        FAIL [   0.761s] prek::install workspace_install_hooks
warning: 214/239 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:20] =&gt;          25/239: 1 running, 0 passed, 0 skipped
             [ 00:00:01] prek::install workspace_install

error: test run failed</pre>

python313Packages.nox
<pre>SKIPPED [1] tests/test_virtualenv.py:154: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:163: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:172: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:200: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:213: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:228: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:246: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:259: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:264: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:551: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:566: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:582: Missing conda command.
SKIPPED [4] tests/test_virtualenv.py:603: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:631: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:1039: Python 2.7 unsupported for virtualenv&gt;=20.22.0
SKIPPED [1] tests/test_virtualenv.py:1609: could not import &#x27;pbs_installer&#x27;: No module named &#x27;pbs_installer&#x27;
XPASS tests/test_logger.py::test_no_color_timestamp[color]
FAILED tests/test_virtualenv.py::test_stale_environment[uv-virtualenv-False] - nox.command.CommandFailed: Returned code 101
FAILED tests/test_virtualenv.py::test_create_reuse_uv_environment - nox.command.CommandFailed: Returned code 101
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 70.63s (0:01:10) =</pre>

python314Packages.nox
<pre>SKIPPED [1] tests/test_virtualenv.py:154: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:163: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:172: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:200: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:213: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:228: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:246: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:259: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:264: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:551: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:566: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:582: Missing conda command.
SKIPPED [4] tests/test_virtualenv.py:603: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:631: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:1039: Python 2.7 unsupported for virtualenv&gt;=20.22.0
SKIPPED [1] tests/test_virtualenv.py:1609: could not import &#x27;pbs_installer&#x27;: No module named &#x27;pbs_installer&#x27;
XPASS tests/test_logger.py::test_no_color_timestamp[color]
FAILED tests/test_virtualenv.py::test_stale_environment[uv-virtualenv-False] - nox.command.CommandFailed: Returned code 101
FAILED tests/test_virtualenv.py::test_create_reuse_uv_environment - nox.command.CommandFailed: Returned code 101
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 75.17s (0:01:15) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 19 packages failed to build:

- anki
- anki.doc
- anki.lib
- anki.man
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- prek
- python313Packages.nox
- python313Packages.nox.dist
- python314Packages.nox
- python314Packages.nox.dist

  :white_check_mark: 11 packages built:

- mistral-vibe
- mistral-vibe.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.uv
- python313Packages.uv.dist
- python314Packages.uv
- python314Packages.uv.dist
- uv

---

Error logs: `aarch64-darwin`

anki
<pre>   0: std::panicking::begin_panic
   1: reqwest::async_impl::client::ClientBuilder::build
   2: uv_client::base_client::BaseClientBuilder::create_client
   3: uv_client::base_client::BaseClientBuilder::build
   4: uv_python::installation::PythonInstallation::find_or_download::{{closure}}.63988
   5: uv::commands::project::export::export::{{closure}}
   6: uv::run_project::{{closure}}
   7: uv::run::{{closure}}::{{closure}}
   8: &lt;core::pin::Pin&lt;P&gt; as core::future::future::Future&gt;::poll
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
DEBUG Released lock at `/nix/build/nix-66182-968062467/tmp.dwyz4F7HLj/.cache/uv/.lock`

thread &#x27;main&#x27; (401310) panicked at /nix/build/nix-66182-968062466/source/crates/uv/src/lib.rs:2617:10:
Tokio executor failed, was there a panic?: Any { .. }
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: uv::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.</pre>

fromager
<pre>DEBUG    fromager.packagesettings:packagesettings.py:913 test-pkg: max_num_job_cores=1, cpu_cores_per_job=4, cpu_count=3
DEBUG    fromager.packagesettings:packagesettings.py:921 test-pkg: max_num_jobs_memory=1, memory_per_job_gb=4.0, free_memory=4.8 GiB
DEBUG    fromager.packagesettings:packagesettings.py:929 test-pkg: parallel builds parallel_builds=1 (free_memory=4.8 GiB, cpu_count=3, max_jobs=1)
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-66182-968062472/pytest-of-_nixbld2/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13 --no-project /nix/build/nix-66182-968062472/pytest-of-_nixbld2/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-66182-968062472/pytest-of-_nixbld2/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11&#x27;] failed with DEBUG uv 0.9.24
DEBUG Acquired shared lock for `/nix/build/nix-66182-968062472/.home/.cache/uv`
DEBUG Using Python request `/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (403217) panicked at /nix/build/nix-66182-968062466/uv-0.9.24-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-66182-968062472/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (403214) panicked at /nix/build/nix-66182-968062466/source/crates/uv/src/lib.rs:2617:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
=========== 1 failed, 288 passed, 1 skipped, 4 deselected in 19.41s ============</pre>

hatch
<pre>FAILED tests/cli/env/test_find.py::test_matrix - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/run/test_run.py::test_env_detection_override - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_find.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_prune.py::test_all - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_exclusion - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_remove.py::test_single - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion_multiple_variables - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_remove.py::test_all - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/run/test_run.py::test_context_formatting_recursion - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_remove.py::test_matrix_all - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_remove.py::test_matrix_all_local_directory - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/run/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_remove.py::test_active_override - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint_from_tool_config - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_remove.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_run.py::test_filter - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_run.py::test_force_continue - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
FAILED tests/cli/env/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-6618...
=========== 54 failed, 1425 passed, 107 skipped in 65.61s (0:01:05) ============</pre>

prek
<pre>  Cancelling [ 00:00:08] =&gt;          28/239: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::languages fail::fail

        PASS [   0.354s] prek::languages fail::fail
------------
     Summary [   8.296s] 29/239 tests run: 28 passed, 1 failed, 114 skipped
        FAIL [   0.576s] prek::install workspace_install_hooks
warning: 210/239 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:08] =&gt;          29/239: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::languages fail::fail

error: test run failed</pre>

python313Packages.nox
<pre>SKIPPED [1] tests/test_virtualenv.py:154: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:163: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:172: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:200: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:213: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:228: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:246: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:259: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:264: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:551: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:566: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:582: Missing conda command.
SKIPPED [4] tests/test_virtualenv.py:603: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:631: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:1039: Python 2.7 unsupported for virtualenv&gt;=20.22.0
SKIPPED [1] tests/test_virtualenv.py:1609: could not import &#x27;pbs_installer&#x27;: No module named &#x27;pbs_installer&#x27;
XPASS tests/test_logger.py::test_no_color_timestamp[color]
FAILED tests/test_virtualenv.py::test_stale_environment[uv-virtualenv-False] - nox.command.CommandFailed: Returned code 101
FAILED tests/test_virtualenv.py::test_create_reuse_uv_environment - nox.command.CommandFailed: Returned code 101
===== 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 57.34s =====</pre>

python314Packages.nox
<pre>SKIPPED [1] tests/test_virtualenv.py:154: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:163: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:172: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:200: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:213: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:228: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:246: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:259: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:264: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:551: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:566: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:582: Missing conda command.
SKIPPED [4] tests/test_virtualenv.py:603: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:631: Missing conda command.
SKIPPED [1] tests/test_virtualenv.py:1039: Python 2.7 unsupported for virtualenv&gt;=20.22.0
SKIPPED [1] tests/test_virtualenv.py:1609: could not import &#x27;pbs_installer&#x27;: No module named &#x27;pbs_installer&#x27;
XPASS tests/test_logger.py::test_no_color_timestamp[color]
FAILED tests/test_virtualenv.py::test_stale_environment[uv-virtualenv-False] - nox.command.CommandFailed: Returned code 101
FAILED tests/test_virtualenv.py::test_create_reuse_uv_environment - nox.command.CommandFailed: Returned code 101
===== 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 48.55s =====</pre>
