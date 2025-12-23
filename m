From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exdown: set src.extension to zip, update src.hash
Date: Tue, 23 Dec 2025 02:45:05 +0000
Message-ID: <473323.c3684850065@nixpkgs.nixlore.dev>
In-Reply-To: <473323@nixpkgs.nixlore.dev>
References: <473323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473323#issuecomment-3684850065
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473323
- Attribute: `python3Packages.exdown`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.exdown.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/1xf85fflx8wm5zayb7p079g1sdrg8yfp-exdown-0.9.0.zip.drv
building '/nix/store/1xf85fflx8wm5zayb7p079g1sdrg8yfp-exdown-0.9.0.zip.drv'...
exdown> structuredAttrs is enabled
exdown> 
exdown> trying https://files.pythonhosted.org/packages/source/e/exdown/exdown-0.9.0.zip
exdown>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
exdown>                                  Dload  Upload   Total   Spent    Left  Speed
exdown>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
exdown> 100 13244 100 13244   0     0 74732     0  --:--:-- --:--:-- --:--:-- 74732

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.exdown'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-exdown> 
python3.13-exdown>         ********************************************************************************
python3.13-exdown>         Please consider removing the following classifiers in favor of a SPDX license expression:
python3.13-exdown> 
python3.13-exdown>         License :: OSI Approved :: MIT License
python3.13-exdown> 
python3.13-exdown>         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
python3.13-exdown>         ********************************************************************************
python3.13-exdown> 
python3.13-exdown> !!
python3.13-exdown>   self._finalize_license_expression()
python3.13-exdown> running bdist_wheel
python3.13-exdown> running build
python3.13-exdown> running build_py
python3.13-exdown> creating build/lib/exdown
python3.13-exdown> copying src/exdown/__about__.py -> build/lib/exdown
python3.13-exdown> copying src/exdown/__init__.py -> build/lib/exdown
python3.13-exdown> copying src/exdown/main.py -> build/lib/exdown
python3.13-exdown> installing to build/bdist.linux-x86_64/wheel
python3.13-exdown> running install
python3.13-exdown> running install_lib
python3.13-exdown> creating build/bdist.linux-x86_64/wheel
python3.13-exdown> creating build/bdist.linux-x86_64/wheel/exdown
python3.13-exdown> copying build/lib/exdown/__about__.py -> build/bdist.linux-x86_64/wheel/./exdown
python3.13-exdown> copying build/lib/exdown/__init__.py -> build/bdist.linux-x86_64/wheel/./exdown
python3.13-exdown> copying build/lib/exdown/main.py -> build/bdist.linux-x86_64/wheel/./exdown
python3.13-exdown> running install_egg_info
python3.13-exdown> running egg_info
python3.13-exdown> writing src/exdown.egg-info/PKG-INFO
python3.13-exdown> writing dependency_links to src/exdown.egg-info/dependency_links.txt
python3.13-exdown> writing requirements to src/exdown.egg-info/requires.txt
python3.13-exdown> writing top-level names to src/exdown.egg-info/top_level.txt
python3.13-exdown> reading manifest file 'src/exdown.egg-info/SOURCES.txt'
python3.13-exdown> reading manifest template 'MANIFEST.in'
python3.13-exdown> adding license file 'LICENSE.txt'
python3.13-exdown> writing manifest file 'src/exdown.egg-info/SOURCES.txt'
python3.13-exdown> Copying src/exdown.egg-info to build/bdist.linux-x86_64/wheel/./exdown-0.9.0-py3.13.egg-info
python3.13-exdown> running install_scripts
python3.13-exdown> creating build/bdist.linux-x86_64/wheel/exdown-0.9.0.dist-info/WHEEL
python3.13-exdown> creating '/build/exdown-0.9.0/dist/.tmp-ss1_f879/exdown-0.9.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-exdown> adding 'exdown/__about__.py'
python3.13-exdown> adding 'exdown/__init__.py'
python3.13-exdown> adding 'exdown/main.py'
python3.13-exdown> adding 'exdown-0.9.0.dist-info/licenses/LICENSE.txt'
python3.13-exdown> adding 'exdown-0.9.0.dist-info/METADATA'
python3.13-exdown> adding 'exdown-0.9.0.dist-info/WHEEL'
python3.13-exdown> adding 'exdown-0.9.0.dist-info/top_level.txt'
python3.13-exdown> adding 'exdown-0.9.0.dist-info/RECORD'
python3.13-exdown> removing build/bdist.linux-x86_64/wheel
python3.13-exdown> Successfully built exdown-0.9.0-py3-none-any.whl
python3.13-exdown> Finished creating a wheel...
python3.13-exdown> Finished executing pypaBuildPhase
python3.13-exdown> Running phase: pythonRuntimeDepsCheckHook
python3.13-exdown> Executing pythonRuntimeDepsCheck
python3.13-exdown> Checking runtime dependencies for exdown-0.9.0-py3-none-any.whl
python3.13-exdown> Finished executing pythonRuntimeDepsCheck
python3.13-exdown> Running phase: installPhase
python3.13-exdown> Executing pypaInstallPhase
python3.13-exdown> Successfully installed exdown-0.9.0-py3-none-any.whl
python3.13-exdown> Finished executing pypaInstallPhase
python3.13-exdown> Running phase: pythonOutputDistPhase
python3.13-exdown> Executing pythonOutputDistPhase
python3.13-exdown> Finished executing pythonOutputDistPhase
python3.13-exdown> Running phase: fixupPhase
python3.13-exdown> shrinking RPATHs of ELF executables and libraries in /nix/store/00v9paj78mhlhw6dggh238x8azdp8cpc-python3.13-exdown-0.9.0
python3.13-exdown> checking for references to /build/ in /nix/store/00v9paj78mhlhw6dggh238x8azdp8cpc-python3.13-exdown-0.9.0...
python3.13-exdown> patching script interpreter paths in /nix/store/00v9paj78mhlhw6dggh238x8azdp8cpc-python3.13-exdown-0.9.0
python3.13-exdown> stripping (with command strip and flags -S -p) in  /nix/store/00v9paj78mhlhw6dggh238x8azdp8cpc-python3.13-exdown-0.9.0/lib
python3.13-exdown> shrinking RPATHs of ELF executables and libraries in /nix/store/y4zbp00c70pffnp2ghrfz6azmvrd49n2-python3.13-exdown-0.9.0-dist
python3.13-exdown> checking for references to /build/ in /nix/store/y4zbp00c70pffnp2ghrfz6azmvrd49n2-python3.13-exdown-0.9.0-dist...
python3.13-exdown> patching script interpreter paths in /nix/store/y4zbp00c70pffnp2ghrfz6azmvrd49n2-python3.13-exdown-0.9.0-dist
python3.13-exdown> Executing pythonRemoveTestsDir
python3.13-exdown> Finished executing pythonRemoveTestsDir
python3.13-exdown> Running phase: installCheckPhase
python3.13-exdown> no Makefile or custom installCheckPhase, doing nothing
python3.13-exdown> Running phase: pythonCatchConflictsPhase
python3.13-exdown> Running phase: pythonRemoveBinBytecodePhase
python3.13-exdown> Running phase: pythonImportsCheckPhase
python3.13-exdown> Executing pythonImportsCheckPhase
python3.13-exdown> Check whether the following modules can be imported: exdown
python3.13-exdown> Running phase: pytestCheckPhase
python3.13-exdown> Executing pytestCheckPhase
python3.13-exdown> pytest flags: -m pytest
python3.13-exdown> ============================= test session starts ==============================
python3.13-exdown> platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
python3.13-exdown> rootdir: /build/exdown-0.9.0
python3.13-exdown> configfile: pyproject.toml
python3.13-exdown> collected 16 items                                                             
python3.13-exdown> 
python3.13-exdown> tests/test_cont.py ...                                                   [ 18%]
python3.13-exdown> tests/test_errors.py ..                                                  [ 31%]
python3.13-exdown> tests/test_exdown.py ..                                                  [ 43%]
python3.13-exdown> tests/test_expect_error.py .                                             [ 50%]
python3.13-exdown> tests/test_expected_output.py ..                                         [ 62%]
python3.13-exdown> tests/test_markdown.py ......                                            [100%]
python3.13-exdown> 
python3.13-exdown> ============================== 16 passed in 0.03s ==============================
python3.13-exdown> Finished executing pytestCheckPhase
python3.13-exdown> Running phase: pytestcachePhase
python3.13-exdown> Running phase: pytestRemoveBytecodePhase
```
