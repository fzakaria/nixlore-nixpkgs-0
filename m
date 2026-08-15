From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitarray: 3.8.0 -> 3.10.1
Date: Sat, 15 Aug 2026 20:20:33 +0000
Message-ID: <437941.c5304062656@nixpkgs.nixlore.dev>
In-Reply-To: <437941@nixpkgs.nixlore.dev>
References: <437941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437941#issuecomment-5304062656
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437941`
Commit: `d008d828a30eed783d4f27378073e31f56187c96`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.fairseq
- python314Packages.fairseq

  :x: 13 packages failed to build:

- angr-management
- echidna
- ki
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.sourmash
- python313Packages.spsdk
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.sourmash
- python314Packages.spsdk

  :white_check_mark: 74 packages built:

- babeldoc
- blockstream-electrs
- btcli
- cantoolz
- electrum
- esphome
- esphome-device-builder
- esptool
- greaseweazle
- lookup-license
- lxmf
- nomadnet
- python313Packages.ailment
- python313Packages.aiolifx
- python313Packages.aiolifx-connection
- python313Packages.aiolifx-effects
- python313Packages.aiolifx-themes
- python313Packages.airtouch5py
- python313Packages.bitarray
- python313Packages.bitstring
- python313Packages.bittensor
- python313Packages.cle
- python313Packages.colbert-ai
- python313Packages.eth-account
- python313Packages.eth-tester
- python313Packages.lookup-license
- python313Packages.lxmf
- python313Packages.lxst
- python313Packages.nomadnet
- python313Packages.pyais
- python313Packages.pybloom-live
- python313Packages.pysml
- python313Packages.pyvex
- python313Packages.rns
- python313Packages.scancode-toolkit
- python313Packages.slither-analyzer
- python313Packages.web3
- python314Packages.ailment
- python314Packages.aiolifx
- python314Packages.aiolifx-connection
- python314Packages.aiolifx-effects
- python314Packages.aiolifx-themes
- python314Packages.airtouch5py
- python314Packages.bitarray
- python314Packages.bitstring
- python314Packages.bittensor
- python314Packages.cle
- python314Packages.colbert-ai
- python314Packages.eth-account
- python314Packages.eth-tester
- python314Packages.lookup-license
- python314Packages.lxmf
- python314Packages.lxst
- python314Packages.nomadnet
- python314Packages.pyais
- python314Packages.pybloom-live
- python314Packages.pysml
- python314Packages.pyvex
- python314Packages.rns
- python314Packages.scancode-toolkit
- python314Packages.slither-analyzer
- python314Packages.web3
- reticulated
- rnmon
- rns
- rnsapi
- sacad
- sbom-compliance-tool
- sideband
- slither-analyzer
- tests.home-assistant-components.airtouch5
- tests.home-assistant-components.edl21
- tests.home-assistant-components.lifx
- trezorctl

---

Error logs: `x86_64-linux`

ki
<pre>&gt;           url = url.replace(&quot;\\\\&quot;, &quot;\\&quot;).replace(&quot;\\&quot;, &quot;/&quot;)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
E           TypeError: Path.replace() takes 2 positional arguments but 3 were given

/nix/store/y471hqir066y911a3hk3qpm1gl4vrij9-python3.14-gitpython-3.1.58/lib/python3.14/site-packages/git/cmd.py:940: TypeError
=========================== short test summary info ============================
FAILED tests/test_integration.py::test_computes_and_stores_md5sum - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_output - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_writes_changes_correctly - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_avoids_unnecessary_merge_conflicts - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_still_works_from_subdirectories - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_handles_unexpectedly_changed_checksums - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_removes_files_deleted_in_remote - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_does_not_duplicate_decks_converted_to_subdecks_of_new_top_level_decks - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_dsl_pull_leaves_no_working_tree_changes - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_pull_doesnt_update_collection_hash_unless_merge_succeeds - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_push_doesnt_fail_after_pull - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_push_is_nontrivial_when_pulled_changes_are_reverted - TypeError: Path.replace() takes 2 positional arguments but 3 were given
FAILED tests/test_integration.py::test_push_doesnt_unnecessarily_deduplicate_notetypes - TypeError: Path.replace() takes 2 positional arguments but 3 were given
===== 13 failed, 136 passed, 1 skipped, 2 deselected, 1 xfailed in 30.25s ======</pre>

python313Packages.angr
<pre>    ~~~~^^
  File &quot;/nix/store/4z3wdimil1xpgsd9qf43n261xplkkzl1-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4z3wdimil1xpgsd9qf43n261xplkkzl1-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/1439f0mq88zx8zffi2lfncs5nm1kjb2b-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1439f0mq88zx8zffi2lfncs5nm1kjb2b-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/1439f0mq88zx8zffi2lfncs5nm1kjb2b-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.sourmash
<pre>    |                       ^^^ help: if this is intentional, prefix it with an underscore: `_idx`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: `sourmash` (lib) generated 1 warning (run `cargo fix --lib -p sourmash` to apply 1 suggestion)
    Finished `release` profile [optimized] target(s) in 1m 18s
warning: the following packages contain code that will be rejected by a future version of Rust: proc-macro-error2 v2.0.1
note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Including files matching &quot;include/sourmash.h&quot;
📦 Including files matching &quot;CITATION.cff&quot;
💼 Using the existing header at /build/sourmash-4.9.4/target/header.h
📦 Built wheel to /build/sourmash-4.9.4/dist/sourmash-4.9.4-py3-none-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 1 minutes 19 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sourmash-4.9.4-py3-none-linux_x86_64.whl
  - cachetools&lt;7,&gt;=4 not satisfied by version 7.1.4</pre>

python313Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/7nsmi3d74pcfkziag2kla36iiqnfj9qx-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[08/15/26 13:05:59] ERROR    listing git files failed - pretending    8;id=14540012;file:///nix/store/7nsmi3d74pcfkziag2kla36iiqnfj9qx-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/_file_finders/_git.py_git.py8;;:8;id=14540013;file:///nix/store/7nsmi3d74pcfkziag2kla36iiqnfj9qx-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/_file_finders/_git.py#37378;;
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13):
	setuptools_scm&lt;10
		wanted: &lt;10
		found: 10.0.5</pre>

python314Packages.angr
<pre>    ~~~~^^
  File &quot;/nix/store/ph010v2j8jnd1gsdhppqvnn25l5zb2js-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ph010v2j8jnd1gsdhppqvnn25l5zb2js-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/58c366zzhg1mpah9zm8khpqy0cl3c4k8-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/58c366zzhg1mpah9zm8khpqy0cl3c4k8-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/58c366zzhg1mpah9zm8khpqy0cl3c4k8-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.sourmash
<pre>    |                       ^^^ help: if this is intentional, prefix it with an underscore: `_idx`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: `sourmash` (lib) generated 1 warning (run `cargo fix --lib -p sourmash` to apply 1 suggestion)
    Finished `release` profile [optimized] target(s) in 1m 47s
warning: the following packages contain code that will be rejected by a future version of Rust: proc-macro-error2 v2.0.1
note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Including files matching &quot;include/sourmash.h&quot;
📦 Including files matching &quot;CITATION.cff&quot;
💼 Using the existing header at /build/sourmash-4.9.4/target/header.h
📦 Built wheel to /build/sourmash-4.9.4/dist/sourmash-4.9.4-py3-none-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 1 minutes 48 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sourmash-4.9.4-py3-none-linux_x86_64.whl
  - cachetools&lt;7,&gt;=4 not satisfied by version 7.1.4</pre>

python314Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/lvwfjvbfs9zcdfqgj5prr3f5m9v15jhf-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[08/15/26 13:19:58] ERROR    listing git files failed - pretending    8;id=12374849;file:///nix/store/lvwfjvbfs9zcdfqgj5prr3f5m9v15jhf-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/_file_finders/_git.py_git.py8;;:8;id=12374850;file:///nix/store/lvwfjvbfs9zcdfqgj5prr3f5m9v15jhf-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/_file_finders/_git.py#37378;;
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14):
	setuptools_scm&lt;10
		wanted: &lt;10
		found: 10.0.5</pre>
