From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.24 -> 0.9.25
Date: Wed, 14 Jan 2026 10:49:46 +0000
Message-ID: <479965.c3748935736@nixpkgs.nixlore.dev>
In-Reply-To: <479965@nixpkgs.nixlore.dev>
References: <479965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479965#issuecomment-3748935736
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479965`
Commit: [`cadda13afe838615fb74b0a9720905920559c535`](https://github.com/NixOS/nixpkgs/commit/cadda13afe838615fb74b0a9720905920559c535) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cadda13afe838615fb74b0a9720905920559c535..pull/479965/head))
Merge: [`567e3d4d0f77b863bb7a03a8a19d79b957e508ab`](https://github.com/NixOS/nixpkgs/commit/567e3d4d0f77b863bb7a03a8a19d79b957e508ab)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20986914941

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
<pre>   0: std::panicking::begin_panic
   1: reqwest::async_impl::client::ClientBuilder::build
   2: uv_client::base_client::BaseClientBuilder::create_client
   3: uv_client::base_client::BaseClientBuilder::build
   4: uv_python::installation::PythonInstallation::find_or_download::{{closure}}.46499
   5: uv::commands::project::export::export::{{closure}}
   6: uv::run_project::{{closure}}
   7: uv::run::{{closure}}::{{closure}}
   8: &lt;core::pin::Pin&lt;P&gt; as core::future::future::Future&gt;::poll
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
DEBUG Released lock at `/nix/build/nix-16789-4094292828/tmp.YtEbyaicvn/.cache/uv/.lock`

thread &#x27;main&#x27; (408949) panicked at /nix/build/nix-16789-4094292825/source/crates/uv/src/lib.rs:2629:10:
Tokio executor failed, was there a panic?: Any { .. }
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: uv::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.</pre>

fromager
<pre>DEBUG    fromager.packagesettings:packagesettings.py:913 test-pkg: max_num_job_cores=1, cpu_cores_per_job=4, cpu_count=3
DEBUG    fromager.packagesettings:packagesettings.py:921 test-pkg: max_num_jobs_memory=1, memory_per_job_gb=4.0, free_memory=1.0 GiB
DEBUG    fromager.packagesettings:packagesettings.py:929 test-pkg: parallel builds parallel_builds=1 (free_memory=1.0 GiB, cpu_count=3, max_jobs=1)
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-16789-4094292833/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/bin/python3.13 --no-project /nix/build/nix-16789-4094292833/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-16789-4094292833/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11&#x27;] failed with DEBUG uv 0.9.25
DEBUG Acquired shared lock for `/nix/build/nix-16789-4094292833/.home/.cache/uv`
DEBUG Using Python request `/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (419012) panicked at /nix/build/nix-16789-4094292825/uv-0.9.25-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-16789-4094292833/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (419001) panicked at /nix/build/nix-16789-4094292825/source/crates/uv/src/lib.rs:2629:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
=========== 1 failed, 288 passed, 1 skipped, 4 deselected in 19.57s ============</pre>

hatch
<pre>FAILED tests/cli/run/test_run.py::test_incompatible_matrix_partial - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/env/test_create.py::test_no_project_file - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::test_incompatible_missing_python - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::test_env_detection - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_met - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::test_env_detection_override - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_met_as_app - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/env/test_create.py::test_no_compatible_python_ok_if_not_installed - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_exclusion - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/env/test_find.py::test_single - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/env/test_find.py::test_matrix - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion_multiple_variables - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::test_context_formatting_recursion - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint_from_tool_config - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/dep/test_sync.py::test_no_dependencies - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
FAILED tests/dep/test_sync.py::test_marker_met - OSError: Unable to locate executables directory within: /nix/build/nix-1678...
=========== 54 failed, 1437 passed, 113 skipped in 112.13s (0:01:52) ===========</pre>

prek
<pre>  Cancelling [ 00:00:24] =&gt;          24/239: 1 running, 0 passed, 0 skipped
             [ 00:00:01] prek::install workspace_install

        PASS [   1.414s] prek::install workspace_install
------------
     Summary [  24.682s] 25/239 tests run: 24 passed, 1 failed, 114 skipped
        FAIL [   0.929s] prek::install workspace_install_hooks
warning: 214/239 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:24] =&gt;          25/239: 1 running, 0 passed, 0 skipped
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
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 109.76s (0:01:49) =</pre>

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
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 114.32s (0:01:54) =</pre>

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
   4: uv_python::installation::PythonInstallation::find_or_download::{{closure}}.46479
   5: uv::commands::project::export::export::{{closure}}
   6: uv::run_project::{{closure}}
   7: uv::run::{{closure}}::{{closure}}
   8: &lt;core::pin::Pin&lt;P&gt; as core::future::future::Future&gt;::poll
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
DEBUG Released lock at `/nix/build/nix-11803-1294221009/tmp.9UH8ly72b8/.cache/uv/.lock`

thread &#x27;main&#x27; (178103) panicked at /nix/build/nix-11803-1294221007/source/crates/uv/src/lib.rs:2629:10:
Tokio executor failed, was there a panic?: Any { .. }
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: uv::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.</pre>

fromager
<pre>DEBUG    fromager.packagesettings:packagesettings.py:913 test-pkg: max_num_job_cores=1, cpu_cores_per_job=4, cpu_count=3
DEBUG    fromager.packagesettings:packagesettings.py:921 test-pkg: max_num_jobs_memory=1, memory_per_job_gb=4.0, free_memory=4.9 GiB
DEBUG    fromager.packagesettings:packagesettings.py:929 test-pkg: parallel builds parallel_builds=1 (free_memory=4.9 GiB, cpu_count=3, max_jobs=1)
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-11803-1294221014/pytest-of-_nixbld2/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13 --no-project /nix/build/nix-11803-1294221014/pytest-of-_nixbld2/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-11803-1294221014/pytest-of-_nixbld2/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11&#x27;] failed with DEBUG uv 0.9.25
DEBUG Acquired shared lock for `/nix/build/nix-11803-1294221014/.home/.cache/uv`
DEBUG Using Python request `/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (180228) panicked at /nix/build/nix-11803-1294221007/uv-0.9.25-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-11803-1294221014/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (180222) panicked at /nix/build/nix-11803-1294221007/source/crates/uv/src/lib.rs:2629:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
=========== 1 failed, 288 passed, 1 skipped, 4 deselected in 19.43s ============</pre>

hatch
<pre>FAILED tests/cli/run/test_run.py::test_matrix - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/env/test_create.py::test_pre_install_commands_error - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_incompatible_matrix_partial - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/env/test_create.py::test_no_project_file - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_incompatible_missing_python - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_env_detection - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_env_detection_override - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_met - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_met_as_app - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/env/test_create.py::test_no_compatible_python_ok_if_not_installed - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/dep/test_sync.py::test_no_dependencies - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/dep/test_sync.py::test_marker_met - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_exclusion - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion_multiple_variables - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_context_formatting_recursion - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint_from_tool_config - OSError: Unable to locate executables directory within: /nix/build/nix-1180...
================ 54 failed, 1425 passed, 107 skipped in 52.35s =================</pre>

prek
<pre>  Cancelling [ 00:00:04] =&gt;          28/239: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::languages fail::fail

        PASS [   0.320s] prek::languages fail::fail
------------
     Summary [   4.955s] 29/239 tests run: 28 passed, 1 failed, 114 skipped
        FAIL [   0.640s] prek::install workspace_install_hooks
warning: 210/239 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:04] =&gt;          29/239: 1 running, 0 passed, 0 skipped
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
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 60.20s (0:01:00) =</pre>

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
===== 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 44.99s =====</pre>
