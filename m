From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.12 -> 0.9.13
Date: Thu, 27 Nov 2025 04:59:40 +0000
Message-ID: <465467.c3584209848@nixpkgs.nixlore.dev>
In-Reply-To: <465467@nixpkgs.nixlore.dev>
References: <465467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465467#issuecomment-3584209848
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465467`
Commit: [`5c5b74b03779ab191f7144ddda74a2bb0ddee9cf`](https://github.com/NixOS/nixpkgs/commit/5c5b74b03779ab191f7144ddda74a2bb0ddee9cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c5b74b03779ab191f7144ddda74a2bb0ddee9cf..pull/465467/head))
Merge: [`cfce42fcb53b34acfab5b9f98880357922833cf6`](https://github.com/NixOS/nixpkgs/commit/cfce42fcb53b34acfab5b9f98880357922833cf6)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/19723163497

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hatch
- hatch.dist

  :white_check_mark: 38 packages built:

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
- ki
- ki.dist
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

Error logs: `x86_64-linux`

hatch
<pre>E
E         Commands:
E           report   Generate a pre-populated GitHub issue
E           restore  Restore the installation
E           update   Install the latest version
E
E       assert 2 == 0
E        +  where 2 = &lt;Result SystemExit(2)&gt;.exit_code

/build/source/tests/cli/self/test_self.py:7: AssertionError
=========================== short test summary info ============================
FAILED tests/cli/build/test_build.py::test_explicit_directory - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_explicit_directory_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_hooks_after - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_hooks_after_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_plugin_dependencies_unmet - AssertionError: assert &#x27;Syncing envi...one-any.whl\n&#x27; == &#x27;Syncing envi...on...
FAILED tests/cli/self/test_self.py::test - AssertionError: Usage: hatch fad4a65f [OPTIONS] COMMAND [ARGS]...
============ 8 failed, 1471 passed, 116 skipped in 67.92s (0:01:07) ============</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- hatch
- hatch.dist

  :white_check_mark: 38 packages built:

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
- ki
- ki.dist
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

Error logs: `aarch64-linux`

hatch
<pre>E
E         Commands:
E           report   Generate a pre-populated GitHub issue
E           restore  Restore the installation
E           update   Install the latest version
E
E       assert 2 == 0
E        +  where 2 = &lt;Result SystemExit(2)&gt;.exit_code

/build/source/tests/cli/self/test_self.py:7: AssertionError
=========================== short test summary info ============================
FAILED tests/cli/build/test_build.py::test_explicit_directory - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_explicit_directory_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_hooks_after - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_hooks_after_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_plugin_dependencies_unmet - AssertionError: assert &#x27;Syncing envi...one-any.whl\n&#x27; == &#x27;Syncing envi...on...
FAILED tests/cli/self/test_self.py::test - AssertionError: Usage: hatch eec914e2 [OPTIONS] COMMAND [ARGS]...
================= 8 failed, 1453 passed, 116 skipped in 33.65s =================</pre>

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
   4: uv_python::installation::PythonInstallation::find_or_download::{{closure}}.54147
   5: uv::commands::project::export::export::{{closure}}
   6: uv::run_project::{{closure}}
   7: uv::run::{{closure}}::{{closure}}
   8: &lt;core::pin::Pin&lt;P&gt; as core::future::future::Future&gt;::poll
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
DEBUG Released lock at `/nix/build/nix-6541-862558078/tmp.W0TWHBVgOF/.cache/uv/.lock`

thread &#x27;main&#x27; (270081) panicked at /nix/build/nix-6541-862558077/source/crates/uv/src/lib.rs:2483:10:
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
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-6541-862558083/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13 --no-project /nix/build/nix-6541-862558083/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-6541-862558083/pytest-of-_nixbld1/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9&#x27;] failed with DEBUG uv 0.9.13
DEBUG Acquired shared lock for `/nix/build/nix-6541-862558083/.home/.cache/uv`
DEBUG Using Python request `/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (288796) panicked at /nix/build/nix-6541-862558077/uv-0.9.13-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-6541-862558083/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (288794) panicked at /nix/build/nix-6541-862558077/source/crates/uv/src/lib.rs:2483:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
=========== 1 failed, 288 passed, 1 skipped, 4 deselected in 14.40s ============</pre>

hatch
<pre>FAILED tests/cli/run/test_run.py::test_scripts - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_scripts_specific_environment - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint_from_tool_config - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_error - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/self/test_self.py::test - AssertionError: Usage: hatch 433bb088 [OPTIONS] COMMAND [ARGS]...
FAILED tests/cli/run/test_run.py::test_ignore_error - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_command_expansion_error - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_verbosity - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_matrix - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_incompatible_matrix_partial - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_incompatible_missing_python - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_env_detection - AssertionError: assert False
FAILED tests/cli/run/test_run.py::test_env_detection_override - AssertionError: assert False
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_exclusion - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion_multiple_variables - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_context_formatting_recursion - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint - OSError: Unable to locate executables directory within: /nix/build/nix-6541...
=========== 60 failed, 1361 passed, 102 skipped in 120.32s (0:02:00) ===========</pre>

prek
<pre>  Cancelling [ 00:00:29] =&gt;          23/218: 1 running, 0 passed, 0 skipped
             [ 00:00:01] prek::install workspace_install

        PASS [   1.612s] prek::install workspace_install
------------
     Summary [  29.003s] 24/218 tests run: 23 passed, 1 failed, 108 skipped
        FAIL [   0.918s] prek::install workspace_install_hooks
warning: 194/218 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:29] =&gt;          24/218: 1 running, 0 passed, 0 skipped
             [ 00:00:01] prek::install workspace_install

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
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 270.37s (0:04:30) =</pre>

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
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 146.70s (0:02:26) =</pre>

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
<pre>   0: std::panicking::begin_panic
   1: reqwest::async_impl::client::ClientBuilder::build
   2: uv_client::base_client::BaseClientBuilder::create_client
   3: uv_client::base_client::BaseClientBuilder::build
   4: uv_python::installation::PythonInstallation::find_or_download::{{closure}}.58795
   5: uv::commands::project::export::export::{{closure}}
   6: uv::run_project::{{closure}}
   7: uv::run::{{closure}}::{{closure}}
   8: &lt;core::pin::Pin&lt;P&gt; as core::future::future::Future&gt;::poll
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
DEBUG Released lock at `/nix/build/nix-5676-714769607/tmp.kd36rZINbl/.cache/uv/.lock`

thread &#x27;main&#x27; (164723) panicked at /nix/build/nix-5676-714769606/source/crates/uv/src/lib.rs:2483:10:
Tokio executor failed, was there a panic?: Any { .. }
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: uv::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.</pre>

fromager
<pre>DEBUG    fromager.packagesettings:packagesettings.py:913 test-pkg: max_num_job_cores=1, cpu_cores_per_job=4, cpu_count=3
DEBUG    fromager.packagesettings:packagesettings.py:921 test-pkg: max_num_jobs_memory=1, memory_per_job_gb=4.0, free_memory=4.7 GiB
DEBUG    fromager.packagesettings:packagesettings.py:929 test-pkg: parallel builds parallel_builds=1 (free_memory=4.7 GiB, cpu_count=3, max_jobs=1)
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-5676-714769612/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13 --no-project /nix/build/nix-5676-714769612/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-5676-714769612/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.9&#x27;] failed with DEBUG uv 0.9.13
DEBUG Acquired shared lock for `/nix/build/nix-5676-714769612/.home/.cache/uv`
DEBUG Using Python request `/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (166738) panicked at /nix/build/nix-5676-714769606/uv-0.9.13-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-5676-714769612/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (166734) panicked at /nix/build/nix-5676-714769606/source/crates/uv/src/lib.rs:2483:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
=========== 1 failed, 288 passed, 1 skipped, 4 deselected in 26.37s ============</pre>

hatch
<pre>FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_scripts - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_python_version_constraint_from_tool_config - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/self/test_self.py::test - AssertionError: Usage: hatch 6f2761ae [OPTIONS] COMMAND [ARGS]...
FAILED tests/cli/run/test_run.py::test_scripts_specific_environment - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_error - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_ignore_error - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_command_expansion_error - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_verbosity - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_matrix - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_incompatible_matrix_partial - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_incompatible_missing_python - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_env_detection - AssertionError: assert False
FAILED tests/cli/run/test_run.py::test_env_detection_override - AssertionError: assert False
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_exclusion - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_matrix_variable_selection_inclusion_multiple_variables - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_context_formatting_recursion - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
FAILED tests/cli/run/test_run.py::test_plugin_dependencies_unmet - OSError: Unable to locate executables directory within: /nix/build/nix-5676...
============ 60 failed, 1349 passed, 96 skipped in 71.94s (0:01:11) ============</pre>

prek
<pre>  Cancelling [ 00:00:10] =&gt;          26/218: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::languages fail::fail

        PASS [   0.518s] prek::languages fail::fail
------------
     Summary [  10.587s] 27/218 tests run: 26 passed, 1 failed, 108 skipped
        FAIL [   0.749s] prek::install workspace_install_hooks
warning: 191/218 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:10] =&gt;          27/218: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::languages fail::fail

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
= 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 112.09s (0:01:52) =</pre>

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
===== 2 failed, 633 passed, 27 skipped, 15 deselected, 1 xpassed in 49.86s =====</pre>
