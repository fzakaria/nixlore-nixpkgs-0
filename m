From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylxd: correct typo in src.owner
Date: Tue, 23 Dec 2025 03:39:27 +0000
Message-ID: <473482.c3684967322@nixpkgs.nixlore.dev>
In-Reply-To: <473482@nixpkgs.nixlore.dev>
References: <473482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473482#issuecomment-3684967322
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473482
- Attribute: `python3Packages.pylxd`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pylxd.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/ppkybndlh3ivril3awr3w2mbwc734s0b-source.drv
building '/nix/store/ppkybndlh3ivril3awr3w2mbwc734s0b-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/canonical/pylxd/archive/refs/tags/2.3.2.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 84563   0 84563   0     0 170068     0  --:--:-- --:--:-- --:--:-- 170068
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pylxd'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pylxd> adding 'pylxd/models/tests/test_image.py'
python3.13-pylxd> adding 'pylxd/models/tests/test_instance.py'
python3.13-pylxd> adding 'pylxd/models/tests/test_model.py'
python3.13-pylxd> adding 'pylxd/models/tests/test_network.py'
python3.13-pylxd> adding 'pylxd/models/tests/test_operation.py'
python3.13-pylxd> adding 'pylxd/models/tests/test_profile.py'
python3.13-pylxd> adding 'pylxd/models/tests/test_project.py'
python3.13-pylxd> adding 'pylxd/models/tests/test_storage.py'
python3.13-pylxd> adding 'pylxd/tests/__init__.py'
python3.13-pylxd> adding 'pylxd/tests/mock_lxd.py'
python3.13-pylxd> adding 'pylxd/tests/test_client.py'
python3.13-pylxd> adding 'pylxd/tests/testing.py'
python3.13-pylxd> adding 'pylxd-2.3.2.dist-info/licenses/LICENSE'
python3.13-pylxd> adding 'pylxd-2.3.2.dist-info/METADATA'
python3.13-pylxd> adding 'pylxd-2.3.2.dist-info/WHEEL'
python3.13-pylxd> adding 'pylxd-2.3.2.dist-info/top_level.txt'
python3.13-pylxd> adding 'pylxd-2.3.2.dist-info/RECORD'
python3.13-pylxd> removing build/bdist.linux-x86_64/wheel
python3.13-pylxd> Successfully built pylxd-2.3.2-py3-none-any.whl
python3.13-pylxd> Finished creating a wheel...
python3.13-pylxd> /build/source/dist /build/source
python3.13-pylxd> Unpacking to: unpacked/pylxd-2.3.2...OK
python3.13-pylxd> Repacking wheel as ./pylxd-2.3.2-py3-none-any.whl...OK
python3.13-pylxd> /build/source
python3.13-pylxd> Finished executing pypaBuildPhase
python3.13-pylxd> Running phase: pythonRuntimeDepsCheckHook
python3.13-pylxd> Executing pythonRuntimeDepsCheck
python3.13-pylxd> Checking runtime dependencies for pylxd-2.3.2-py3-none-any.whl
python3.13-pylxd> Finished executing pythonRuntimeDepsCheck
python3.13-pylxd> Running phase: installPhase
python3.13-pylxd> Executing pypaInstallPhase
python3.13-pylxd> Successfully installed pylxd-2.3.2-py3-none-any.whl
python3.13-pylxd> Finished executing pypaInstallPhase
python3.13-pylxd> Running phase: pythonOutputDistPhase
python3.13-pylxd> Executing pythonOutputDistPhase
python3.13-pylxd> Finished executing pythonOutputDistPhase
python3.13-pylxd> Running phase: fixupPhase
python3.13-pylxd> shrinking RPATHs of ELF executables and libraries in /nix/store/6wy16vz4ym9lxm9b5krnxp51gr1yz7z5-python3.13-pylxd-2.3.2
python3.13-pylxd> checking for references to /build/ in /nix/store/6wy16vz4ym9lxm9b5krnxp51gr1yz7z5-python3.13-pylxd-2.3.2...
python3.13-pylxd> patching script interpreter paths in /nix/store/6wy16vz4ym9lxm9b5krnxp51gr1yz7z5-python3.13-pylxd-2.3.2
python3.13-pylxd> stripping (with command strip and flags -S -p) in  /nix/store/6wy16vz4ym9lxm9b5krnxp51gr1yz7z5-python3.13-pylxd-2.3.2/lib
python3.13-pylxd> shrinking RPATHs of ELF executables and libraries in /nix/store/qwj803h9j6gh28lycj3nnpdapsml5dmv-python3.13-pylxd-2.3.2-dist
python3.13-pylxd> checking for references to /build/ in /nix/store/qwj803h9j6gh28lycj3nnpdapsml5dmv-python3.13-pylxd-2.3.2-dist...
python3.13-pylxd> patching script interpreter paths in /nix/store/qwj803h9j6gh28lycj3nnpdapsml5dmv-python3.13-pylxd-2.3.2-dist
python3.13-pylxd> Executing pythonRemoveTestsDir
python3.13-pylxd> Finished executing pythonRemoveTestsDir
python3.13-pylxd> Running phase: installCheckPhase
python3.13-pylxd> no Makefile or custom installCheckPhase, doing nothing
python3.13-pylxd> Running phase: pythonCatchConflictsPhase
python3.13-pylxd> Running phase: pythonRemoveBinBytecodePhase
python3.13-pylxd> Running phase: pythonImportsCheckPhase
python3.13-pylxd> Executing pythonImportsCheckPhase
python3.13-pylxd> Check whether the following modules can be imported: pylxd
python3.13-pylxd> Running phase: pytestCheckPhase
python3.13-pylxd> Executing pytestCheckPhase
python3.13-pylxd> pytest flags: -m pytest --ignore-glob=integration --ignore-glob=migration
python3.13-pylxd> ============================= test session starts ==============================
python3.13-pylxd> platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
python3.13-pylxd> rootdir: /build/source
python3.13-pylxd> plugins: requests-mock-1.12.1, typeguard-4.4.4
python3.13-pylxd> collected 248 items                                                            
python3.13-pylxd> 
python3.13-pylxd> pylxd/models/tests/test_certificate.py ......                            [  2%]
python3.13-pylxd> pylxd/models/tests/test_cluster.py ..                                    [  3%]
python3.13-pylxd> pylxd/models/tests/test_cluster_certificate.py .                         [  3%]
python3.13-pylxd> pylxd/models/tests/test_cluster_member.py ..                             [  4%]
python3.13-pylxd> pylxd/models/tests/test_image.py .............................           [ 16%]
python3.13-pylxd> pylxd/models/tests/test_instance.py .................................... [ 30%]
python3.13-pylxd> .................                                                        [ 37%]
python3.13-pylxd> pylxd/models/tests/test_model.py ...........................             [ 48%]
python3.13-pylxd> pylxd/models/tests/test_network.py .........................             [ 58%]
python3.13-pylxd> pylxd/models/tests/test_operation.py ........                            [ 61%]
python3.13-pylxd> pylxd/models/tests/test_profile.py .............                         [ 66%]
python3.13-pylxd> pylxd/models/tests/test_project.py ............                          [ 71%]
python3.13-pylxd> pylxd/models/tests/test_storage.py .....................                 [ 80%]
python3.13-pylxd> pylxd/tests/test_client.py ............................................. [ 98%]
python3.13-pylxd> ....                                                                     [100%]
python3.13-pylxd> 
python3.13-pylxd> =============================== warnings summary ===============================
python3.13-pylxd> ../../nix/store/srdfyzwv2vsvkjhdb4hb3vqqmyj7xwsi-python3.13-mock-services-0.3.1/lib/python3.13/site-packages/mock_services/__init__.py:2
python3.13-pylxd>   /nix/store/srdfyzwv2vsvkjhdb4hb3vqqmyj7xwsi-python3.13-mock-services-0.3.1/lib/python3.13/site-packages/mock_services/__init__.py:2: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
python3.13-pylxd>     import pkg_resources
python3.13-pylxd> 
python3.13-pylxd> pylxd/models/tests/test_instance.py::TestInstance::test_exists
python3.13-pylxd>   /build/source/pylxd/models/_model.py:146: UserWarning: Attempted to set unknown attribute "unsupportedbypylxd" on instance of "Instance"
python3.13-pylxd>     warnings.warn(
python3.13-pylxd> 
python3.13-pylxd> pylxd/models/tests/test_model.py::TestModel::test_patch_raw_async
python3.13-pylxd>   /build/source/pylxd/models/operation.py:86: UserWarning: Attempted to set unknown attribute "secret" on instance of "Operation"
python3.13-pylxd>     warnings.warn(
python3.13-pylxd> 
python3.13-pylxd> pylxd/models/tests/test_operation.py::TestOperation::test_unknown_attribute
python3.13-pylxd>   /build/source/pylxd/models/operation.py:86: UserWarning: Attempted to set unknown attribute "unknown" on instance of "Operation"
python3.13-pylxd>     warnings.warn(
python3.13-pylxd> 
python3.13-pylxd> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.13-pylxd> ======================= 248 passed, 4 warnings in 1.09s ========================
python3.13-pylxd> Finished executing pytestCheckPhase
python3.13-pylxd> Running phase: pytestcachePhase
python3.13-pylxd> Running phase: pytestRemoveBytecodePhase
```
