From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.18 -> 0.9.20
Date: Tue, 30 Dec 2025 08:10:50 +0000
Message-ID: <475227.c3698612234@nixpkgs.nixlore.dev>
In-Reply-To: <475227@nixpkgs.nixlore.dev>
References: <475227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475227#issuecomment-3698612234
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475227`
Commit: [`3895a1a84c85db176d3bbd7b30fa763b7b7a571b`](https://github.com/NixOS/nixpkgs/commit/3895a1a84c85db176d3bbd7b30fa763b7b7a571b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3895a1a84c85db176d3bbd7b30fa763b7b7a571b..pull/475227/head))
Merge: [`e019247ab14a90453c375dd0636a0d2bfda79983`](https://github.com/NixOS/nixpkgs/commit/e019247ab14a90453c375dd0636a0d2bfda79983)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20589613663

---
### `x86_64-linux`

  :white_check_mark: 42 packages built:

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
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- prek
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.clarifai
- python312Packages.clarifai.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.nox
- python312Packages.nox.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.clarifai
- python313Packages.clarifai.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- servo
- uv
- windmill

---
### `aarch64-linux`

  :white_check_mark: 42 packages built:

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
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- prek
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.clarifai
- python312Packages.clarifai.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.nox
- python312Packages.nox.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.clarifai
- python313Packages.clarifai.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- servo
- uv
- windmill

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 21 packages failed to build:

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
- mistral-vibe
- mistral-vibe.dist
- mnemosyne
- mnemosyne.dist
- prek
- python312Packages.nox
- python312Packages.nox.dist
- python313Packages.nox
- python313Packages.nox.dist

  :white_check_mark: 11 packages built:

- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.uv
- python313Packages.uv.dist
- uv

---

Error logs: `x86_64-darwin`

anki
<pre>   0: std::panicking::begin_panic
   1: reqwest::async_impl::client::ClientBuilder::build
   2: uv_client::base_client::BaseClientBuilder::create_client
   3: uv_client::base_client::BaseClientBuilder::build
   4: uv_python::installation::PythonInstallation::find_or_download::{{closure}}.56374
   5: uv::commands::project::export::export::{{closure}}
   6: uv::run_project::{{closure}}
   7: uv::run::{{closure}}::{{closure}}
   8: &lt;core::pin::Pin&lt;P&gt; as core::future::future::Future&gt;::poll
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
DEBUG Released lock at `/nix/build/nix-8381-1198369882/tmp.nm55ShN7YS/.cache/uv/.lock`

thread &#x27;main&#x27; (291524) panicked at /nix/build/nix-8381-1198369881/source/crates/uv/src/lib.rs:2543:10:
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
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-8381-1198369887/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13 --no-project /nix/build/nix-8381-1198369887/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-8381-1198369887/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9&#x27;] failed with DEBUG uv 0.9.20
DEBUG Acquired shared lock for `/nix/build/nix-8381-1198369887/.home/.cache/uv`
DEBUG Using Python request `/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (310017) panicked at /nix/build/nix-8381-1198369881/uv-0.9.20-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-8381-1198369887/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (310010) panicked at /nix/build/nix-8381-1198369881/source/crates/uv/src/lib.rs:2543:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
=========== 1 failed, 288 passed, 1 skipped, 4 deselected in 15.35s ============</pre>

hatch
<pre>FAILED tests/cli/run/test_run.py::test_incompatible_matrix_partial - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/env/test_create.py::test_no_project_file - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::test_incompatible_missing_python - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::test_env_detection - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_met - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::test_env_detection_override - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/env/test_create.py::test_plugin_dependencies_met_as_app - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/env/test_create.py::test_no_compatible_python_ok_if_not_installed - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/env/test_find.py::test_single - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_exclusion - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/env/test_find.py::test_matrix - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion_multiple_variables - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::test_context_formatting_recursion - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint_from_tool_config - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/dep/test_sync.py::test_no_dependencies - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
FAILED tests/dep/test_sync.py::test_marker_met - OSError: Unable to locate executables directory within: /nix/build/nix-8381...
=========== 54 failed, 1437 passed, 113 skipped in 109.72s (0:01:49) ===========</pre>

prek
<pre>  Cancelling [ 00:00:26] =&gt;          24/239: 1 running, 0 passed, 0 skipped
             [ 00:00:02] prek::install workspace_install

        PASS [   2.403s] prek::install workspace_install
------------
     Summary [  26.664s] 25/239 tests run: 24 passed, 1 failed, 114 skipped
        FAIL [   1.290s] prek::install workspace_install_hooks
warning: 214/239 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:26] =&gt;          25/239: 1 running, 0 passed, 0 skipped
             [ 00:00:02] prek::install workspace_install

error: test run failed</pre>

python312Packages.nox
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
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 277.06s (0:04:37) =</pre>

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
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 185.73s (0:03:05) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 21 packages failed to build:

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
- mistral-vibe
- mistral-vibe.dist
- mnemosyne
- mnemosyne.dist
- prek
- python312Packages.nox
- python312Packages.nox.dist
- python313Packages.nox
- python313Packages.nox.dist

  :white_check_mark: 11 packages built:

- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.uv
- python313Packages.uv.dist
- uv

---

Error logs: `aarch64-darwin`

anki
<pre>   1: reqwest::async_impl::client::ClientBuilder::build
   2: uv_client::base_client::BaseClientBuilder::create_client
   3: uv_client::base_client::BaseClientBuilder::build
   4: uv_python::installation::PythonInstallation::find_or_download::{{closure}}.49345
   5: uv::commands::project::export::export::{{closure}}
   6: uv::run_project::{{closure}}
   7: uv::run::{{closure}}::{{closure}}
   8: &lt;core::pin::Pin&lt;P&gt; as core::future::future::Future&gt;::poll
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
DEBUG Released lock at `/nix/build/nix-53665-3254810168/tmp.litExRBF4z/.cache/uv/.lock`

thread &#x27;main&#x27; (364827) panicked at /nix/build/nix-53665-3254810167/source/crates/uv/src/lib.rs:2543:10:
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
DEBUG    fromager.packagesettings:packagesettings.py:921 test-pkg: max_num_jobs_memory=1, memory_per_job_gb=4.0, free_memory=4.8 GiB
DEBUG    fromager.packagesettings:packagesettings.py:929 test-pkg: parallel builds parallel_builds=1 (free_memory=4.8 GiB, cpu_count=3, max_jobs=1)
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-53665-3254810173/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13 --no-project /nix/build/nix-53665-3254810173/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-53665-3254810173/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9&#x27;] failed with DEBUG uv 0.9.20
DEBUG Acquired shared lock for `/nix/build/nix-53665-3254810173/.home/.cache/uv`
DEBUG Using Python request `/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (370402) panicked at /nix/build/nix-53665-3254810167/uv-0.9.20-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-53665-3254810173/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (370401) panicked at /nix/build/nix-53665-3254810167/source/crates/uv/src/lib.rs:2543:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
============ 1 failed, 288 passed, 1 skipped, 4 deselected in 4.93s ============</pre>

hatch
<pre>FAILED tests/cli/run/test_run.py::test_no_compatibility_check_if_exists - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_enter_project_directory - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_scripts - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_scripts_specific_environment - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_error - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_ignore_error - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_command_expansion_error - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_verbosity - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_matrix - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_incompatible_matrix_partial - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_incompatible_missing_python - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_env_detection - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_env_detection_override - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_exclusion - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion_multiple_variables - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_context_formatting_recursion - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint_from_tool_config - OSError: Unable to locate executables directory within: /nix/build/nix-5366...
================ 54 failed, 1425 passed, 107 skipped in 58.71s =================</pre>

prek
<pre>  Cancelling [ 00:00:03] =&gt;          29/239: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::languages python::invalid_version

        PASS [   0.118s] prek::languages python::invalid_version
------------
     Summary [   3.954s] 30/239 tests run: 29 passed, 1 failed, 114 skipped
        FAIL [   0.444s] prek::install workspace_install_hooks
warning: 209/239 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:03] =&gt;          30/239: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::languages python::invalid_version

error: test run failed</pre>

python312Packages.nox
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
===== 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 59.12s =====</pre>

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
===== 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 27.78s =====</pre>
