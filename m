From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ossapi: update src.owner
Date: Tue, 23 Dec 2025 02:44:40 +0000
Message-ID: <473330.c3684849165@nixpkgs.nixlore.dev>
In-Reply-To: <473330@nixpkgs.nixlore.dev>
References: <473330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473330#issuecomment-3684849165
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473330
- Attribute: `python3Packages.ossapi`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.ossapi.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/2jxhgkcncd0iyf6ddmx403srp0axqp4y-source.drv
building '/nix/store/2jxhgkcncd0iyf6ddmx403srp0axqp4y-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/Liam-DeVoe/ossapi/archive/refs/tags/v5.3.2.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 119183   0 119183   0     0 140624     0  --:--:-- --:--:-- --:--:-- 140624
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.ossapi'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-ossapi>         Please consider removing the following classifiers in favor of a SPDX license expression:
python3.13-ossapi> 
python3.13-ossapi>         License :: OSI Approved :: GNU Affero General Public License v3
python3.13-ossapi> 
python3.13-ossapi>         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
python3.13-ossapi>         ********************************************************************************
python3.13-ossapi> 
python3.13-ossapi> !!
python3.13-ossapi>   self._finalize_license_expression()
python3.13-ossapi> running bdist_wheel
python3.13-ossapi> running build
python3.13-ossapi> running build_py
python3.13-ossapi> creating build/lib/ossapi
python3.13-ossapi> copying ossapi/__init__.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/encoder.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/enums.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/mod.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/models.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/ossapi.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/ossapiv2.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/ossapiv2_async.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/replay.py -> build/lib/ossapi
python3.13-ossapi> copying ossapi/utils.py -> build/lib/ossapi
python3.13-ossapi> running egg_info
python3.13-ossapi> writing ossapi.egg-info/PKG-INFO
python3.13-ossapi> writing dependency_links to ossapi.egg-info/dependency_links.txt
python3.13-ossapi> writing requirements to ossapi.egg-info/requires.txt
python3.13-ossapi> writing top-level names to ossapi.egg-info/top_level.txt
python3.13-ossapi> reading manifest file 'ossapi.egg-info/SOURCES.txt'
python3.13-ossapi> adding license file 'LICENSE'
python3.13-ossapi> writing manifest file 'ossapi.egg-info/SOURCES.txt'
python3.13-ossapi> installing to build/bdist.linux-x86_64/wheel
python3.13-ossapi> running install
python3.13-ossapi> running install_lib
python3.13-ossapi> creating build/bdist.linux-x86_64/wheel
python3.13-ossapi> creating build/bdist.linux-x86_64/wheel/ossapi
python3.13-ossapi> copying build/lib/ossapi/__init__.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/encoder.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/enums.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/mod.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/models.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/ossapi.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/ossapiv2.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/ossapiv2_async.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/replay.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> copying build/lib/ossapi/utils.py -> build/bdist.linux-x86_64/wheel/./ossapi
python3.13-ossapi> running install_egg_info
python3.13-ossapi> Copying ossapi.egg-info to build/bdist.linux-x86_64/wheel/./ossapi-5.3.2-py3.13.egg-info
python3.13-ossapi> running install_scripts
python3.13-ossapi> creating build/bdist.linux-x86_64/wheel/ossapi-5.3.2.dist-info/WHEEL
python3.13-ossapi> creating '/build/source/dist/.tmp-lsgmbxz0/ossapi-5.3.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-ossapi> adding 'ossapi/__init__.py'
python3.13-ossapi> adding 'ossapi/encoder.py'
python3.13-ossapi> adding 'ossapi/enums.py'
python3.13-ossapi> adding 'ossapi/mod.py'
python3.13-ossapi> adding 'ossapi/models.py'
python3.13-ossapi> adding 'ossapi/ossapi.py'
python3.13-ossapi> adding 'ossapi/ossapiv2.py'
python3.13-ossapi> adding 'ossapi/ossapiv2_async.py'
python3.13-ossapi> adding 'ossapi/replay.py'
python3.13-ossapi> adding 'ossapi/utils.py'
python3.13-ossapi> adding 'ossapi-5.3.2.dist-info/licenses/LICENSE'
python3.13-ossapi> adding 'ossapi-5.3.2.dist-info/METADATA'
python3.13-ossapi> adding 'ossapi-5.3.2.dist-info/WHEEL'
python3.13-ossapi> adding 'ossapi-5.3.2.dist-info/top_level.txt'
python3.13-ossapi> adding 'ossapi-5.3.2.dist-info/RECORD'
python3.13-ossapi> removing build/bdist.linux-x86_64/wheel
python3.13-ossapi> Successfully built ossapi-5.3.2-py3-none-any.whl
python3.13-ossapi> Finished creating a wheel...
python3.13-ossapi> /build/source/dist /build/source
python3.13-ossapi> Unpacking to: unpacked/ossapi-5.3.2...OK
python3.13-ossapi> Repacking wheel as ./ossapi-5.3.2-py3-none-any.whl...OK
python3.13-ossapi> /build/source
python3.13-ossapi> Finished executing pypaBuildPhase
python3.13-ossapi> Running phase: pythonRuntimeDepsCheckHook
python3.13-ossapi> Executing pythonRuntimeDepsCheck
python3.13-ossapi> Checking runtime dependencies for ossapi-5.3.2-py3-none-any.whl
python3.13-ossapi> Finished executing pythonRuntimeDepsCheck
python3.13-ossapi> Running phase: installPhase
python3.13-ossapi> Executing pypaInstallPhase
python3.13-ossapi> Successfully installed ossapi-5.3.2-py3-none-any.whl
python3.13-ossapi> Finished executing pypaInstallPhase
python3.13-ossapi> Running phase: pythonOutputDistPhase
python3.13-ossapi> Executing pythonOutputDistPhase
python3.13-ossapi> Finished executing pythonOutputDistPhase
python3.13-ossapi> Running phase: fixupPhase
python3.13-ossapi> shrinking RPATHs of ELF executables and libraries in /nix/store/rmpnbxs0a890iznyx5myqzxmpy4ix4ij-python3.13-ossapi-5.3.2
python3.13-ossapi> checking for references to /build/ in /nix/store/rmpnbxs0a890iznyx5myqzxmpy4ix4ij-python3.13-ossapi-5.3.2...
python3.13-ossapi> patching script interpreter paths in /nix/store/rmpnbxs0a890iznyx5myqzxmpy4ix4ij-python3.13-ossapi-5.3.2
python3.13-ossapi> stripping (with command strip and flags -S -p) in  /nix/store/rmpnbxs0a890iznyx5myqzxmpy4ix4ij-python3.13-ossapi-5.3.2/lib
python3.13-ossapi> shrinking RPATHs of ELF executables and libraries in /nix/store/zb00jm7kzp97fq6y2javi4qib2xf2gpc-python3.13-ossapi-5.3.2-dist
python3.13-ossapi> checking for references to /build/ in /nix/store/zb00jm7kzp97fq6y2javi4qib2xf2gpc-python3.13-ossapi-5.3.2-dist...
python3.13-ossapi> patching script interpreter paths in /nix/store/zb00jm7kzp97fq6y2javi4qib2xf2gpc-python3.13-ossapi-5.3.2-dist
python3.13-ossapi> Executing pythonRemoveTestsDir
python3.13-ossapi> Finished executing pythonRemoveTestsDir
python3.13-ossapi> Running phase: pythonCatchConflictsPhase
python3.13-ossapi> Running phase: pythonRemoveBinBytecodePhase
python3.13-ossapi> Running phase: pythonImportsCheckPhase
python3.13-ossapi> Executing pythonImportsCheckPhase
python3.13-ossapi> Check whether the following modules can be imported: ossapi
```
