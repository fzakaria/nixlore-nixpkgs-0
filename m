From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-compat: fix src hash
Date: Tue, 30 Dec 2025 20:56:20 +0000
Message-ID: <475398.c3700551408@nixpkgs.nixlore.dev>
In-Reply-To: <475398@nixpkgs.nixlore.dev>
References: <475398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475398#issuecomment-3700551408
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475398
- Attribute: `python3Packages.ansible-compat`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; python3Packages.ansible-compat.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/2hhgr4xds3lsapkfb9d5dc0f03g9gs8y-source.drv
building '/nix/store/2hhgr4xds3lsapkfb9d5dc0f03g9gs8y-source.drv'...
structuredAttrs is enabled

trying https://github.com/ansible/ansible-compat/archive/refs/tags/v25.12.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 191141   0 191141   0     0 166546     0  --:--:--  0:00:01 --:--:-- 585937
unpacking source archive /build/download.tar.gz
/nix/store/jpslfhfw7d4pnx99mjv58iah4r13d1d9-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.ansible-compat'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-ansible-compat> copying build/lib/ansible_compat/types.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
python3.13-ansible-compat> copying build/lib/ansible_compat/utils.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
python3.13-ansible-compat> copying build/lib/ansible_compat/_version.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
python3.13-ansible-compat> copying build/lib/ansible_compat/py.typed -> build/bdist.linux-x86_64/wheel/./ansible_compat
python3.13-ansible-compat> running install_egg_info
python3.13-ansible-compat> Copying src/ansible_compat.egg-info to build/bdist.linux-x86_64/wheel/./ansible_compat-25.12.0-py3.13.egg-info
python3.13-ansible-compat> running install_scripts
python3.13-ansible-compat> creating build/bdist.linux-x86_64/wheel/ansible_compat-25.12.0.dist-info/WHEEL
python3.13-ansible-compat> creating '/build/source/dist/.tmp-cbsnv5fo/ansible_compat-25.12.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-ansible-compat> adding 'ansible_compat/__init__.py'
python3.13-ansible-compat> adding 'ansible_compat/_version.py'
python3.13-ansible-compat> adding 'ansible_compat/compatibility.py'
python3.13-ansible-compat> adding 'ansible_compat/config.py'
python3.13-ansible-compat> adding 'ansible_compat/constants.py'
python3.13-ansible-compat> adding 'ansible_compat/errors.py'
python3.13-ansible-compat> adding 'ansible_compat/loaders.py'
python3.13-ansible-compat> adding 'ansible_compat/ports.py'
python3.13-ansible-compat> adding 'ansible_compat/prerun.py'
python3.13-ansible-compat> adding 'ansible_compat/py.typed'
python3.13-ansible-compat> adding 'ansible_compat/runtime.py'
python3.13-ansible-compat> adding 'ansible_compat/schema.py'
python3.13-ansible-compat> adding 'ansible_compat/types.py'
python3.13-ansible-compat> adding 'ansible_compat/utils.py'
python3.13-ansible-compat> adding 'ansible_compat-25.12.0.dist-info/licenses/LICENSE'
python3.13-ansible-compat> adding 'ansible_compat-25.12.0.dist-info/METADATA'
python3.13-ansible-compat> adding 'ansible_compat-25.12.0.dist-info/WHEEL'
python3.13-ansible-compat> adding 'ansible_compat-25.12.0.dist-info/top_level.txt'
python3.13-ansible-compat> adding 'ansible_compat-25.12.0.dist-info/RECORD'
python3.13-ansible-compat> removing build/bdist.linux-x86_64/wheel
python3.13-ansible-compat> Successfully built ansible_compat-25.12.0-py3-none-any.whl
python3.13-ansible-compat> Finished creating a wheel...
python3.13-ansible-compat> Finished executing pypaBuildPhase
python3.13-ansible-compat> Running phase: pythonRuntimeDepsCheckHook
python3.13-ansible-compat> Executing pythonRuntimeDepsCheck
python3.13-ansible-compat> Checking runtime dependencies for ansible_compat-25.12.0-py3-none-any.whl
python3.13-ansible-compat> Finished executing pythonRuntimeDepsCheck
python3.13-ansible-compat> Running phase: installPhase
python3.13-ansible-compat> Executing pypaInstallPhase
python3.13-ansible-compat> Successfully installed ansible_compat-25.12.0-py3-none-any.whl
python3.13-ansible-compat> Finished executing pypaInstallPhase
python3.13-ansible-compat> Running phase: pythonOutputDistPhase
python3.13-ansible-compat> Executing pythonOutputDistPhase
python3.13-ansible-compat> Finished executing pythonOutputDistPhase
python3.13-ansible-compat> Running phase: fixupPhase
python3.13-ansible-compat> shrinking RPATHs of ELF executables and libraries in /nix/store/70z6xd94750iql85smcfj2l6dlg6n7kf-python3.13-ansible-compat-25.12.0
python3.13-ansible-compat> checking for references to /build/ in /nix/store/70z6xd94750iql85smcfj2l6dlg6n7kf-python3.13-ansible-compat-25.12.0...
python3.13-ansible-compat> patching script interpreter paths in /nix/store/70z6xd94750iql85smcfj2l6dlg6n7kf-python3.13-ansible-compat-25.12.0
python3.13-ansible-compat> stripping (with command strip and flags -S -p) in  /nix/store/70z6xd94750iql85smcfj2l6dlg6n7kf-python3.13-ansible-compat-25.12.0/lib
python3.13-ansible-compat> shrinking RPATHs of ELF executables and libraries in /nix/store/5rf6hhsk1qvaw355d9524qdhmpwlcw62-python3.13-ansible-compat-25.12.0-dist
python3.13-ansible-compat> checking for references to /build/ in /nix/store/5rf6hhsk1qvaw355d9524qdhmpwlcw62-python3.13-ansible-compat-25.12.0-dist...
python3.13-ansible-compat> patching script interpreter paths in /nix/store/5rf6hhsk1qvaw355d9524qdhmpwlcw62-python3.13-ansible-compat-25.12.0-dist
python3.13-ansible-compat> Executing pythonRemoveTestsDir
python3.13-ansible-compat> Finished executing pythonRemoveTestsDir
python3.13-ansible-compat> Running phase: installCheckPhase
python3.13-ansible-compat> no Makefile or custom installCheckPhase, doing nothing
python3.13-ansible-compat> Running phase: pythonCatchConflictsPhase
python3.13-ansible-compat> Running phase: pythonRemoveBinBytecodePhase
python3.13-ansible-compat> Running phase: pythonImportsCheckPhase
python3.13-ansible-compat> Executing pythonImportsCheckPhase
python3.13-ansible-compat> Check whether the following modules can be imported: ansible_compat
python3.13-ansible-compat> Running phase: pytestCheckPhase
python3.13-ansible-compat> Executing pytestCheckPhase
python3.13-ansible-compat> pytest flags: -m pytest -k not\ \(test_install_collection\)\ and\ not\ \(test_install_collection_from_disk\)\ and\ not\ \(test_install_collection_git\)\ and\ not\ \(test_load_plugins\)\ and\ not\ \(test_prepare_environment_with_collections\)\ and\ not\ \(test_prerun_reqs_v1\)\ and\ not\ \(test_prerun_reqs_v2\)\ and\ not\ \(test_require_collection_install\)\ and\ not\ \(test_require_collection_no_cache_dir\)\ and\ not\ \(test_require_collection_preexisting_broken\)\ and\ not\ \(test_require_collection_not_isolated\)\ and\ not\ \(test_runtime_has_playbook\)\ and\ not\ \(test_runtime_plugins\)\ and\ not\ \(test_runtime_example\)\ and\ not\ \(test_scan_sys_path\)\ and\ not\ \(test_upgrade_collection\)\ and\ not\ \(test_ro_venv\)
python3.13-ansible-compat> ============================= test session starts ==============================
python3.13-ansible-compat> platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
python3.13-ansible-compat> rootdir: /build/source
python3.13-ansible-compat> configfile: pyproject.toml
python3.13-ansible-compat> testpaths: test
python3.13-ansible-compat> plugins: flaky-3.8.1, mock-3.15.1, instafail-0.5.0
python3.13-ansible-compat> collected 124 items / 21 deselected / 103 selected                             
python3.13-ansible-compat> run-last-failure: no previously failed tests, not deselecting items.
python3.13-ansible-compat> 
python3.13-ansible-compat> test/test_api.py .                                                       [  0%]
python3.13-ansible-compat> test/test_compatibility.py ...........                                   [ 11%]
python3.13-ansible-compat> test/test_config.py .......                                              [ 18%]
python3.13-ansible-compat> test/test_configuration_example.py .                                     [ 19%]
python3.13-ansible-compat> test/test_loaders.py .                                                   [ 20%]
python3.13-ansible-compat> test/test_prerun.py .....                                                [ 25%]
python3.13-ansible-compat> test/test_runtime.py ................................................... [ 74%]
python3.13-ansible-compat> .....................                                                    [ 95%]
python3.13-ansible-compat> test/test_schema.py ...                                                  [ 98%]
python3.13-ansible-compat> test/test_types.py .                                                     [ 99%]
python3.13-ansible-compat> test/test_version.py .                                                   [100%]
python3.13-ansible-compat> 
python3.13-ansible-compat> ============================= slowest 10 durations =============================
python3.13-ansible-compat> 1.54s call     test/test_runtime.py::test_runtime_install_role[4]
python3.13-ansible-compat> 1.49s call     test/test_runtime.py::test_runtime_install_role[2]
python3.13-ansible-compat> 1.45s call     test/test_runtime.py::test_prepare_environment_symlink[broken]
python3.13-ansible-compat> 1.44s call     test/test_runtime.py::test_runtime_install_role[1]
python3.13-ansible-compat> 1.40s call     test/test_runtime.py::test_runtime_install_role[3]
python3.13-ansible-compat> 1.25s call     test/test_runtime.py::test_runtime_version_outdated[module-required]
python3.13-ansible-compat> 1.17s call     test/test_runtime.py::test_require_collection_wrong_version
python3.13-ansible-compat> 1.06s call     test/test_runtime.py::test_runtime_version_in_range[5]
python3.13-ansible-compat> 
python3.13-ansible-compat> (2 durations < 1s hidden.)
python3.13-ansible-compat> ===================== 103 passed, 21 deselected in 46.32s ======================
python3.13-ansible-compat> Finished executing pytestCheckPhase
python3.13-ansible-compat> pytestCheckPhase completed in 47 seconds
python3.13-ansible-compat> Running phase: pytestcachePhase
python3.13-ansible-compat> Running phase: pytestRemoveBytecodePhase
```
