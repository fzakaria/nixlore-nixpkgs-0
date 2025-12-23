From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandoc-xnos: fix src.repo
Date: Tue, 23 Dec 2025 02:44:08 +0000
Message-ID: <473334.c3684848265@nixpkgs.nixlore.dev>
In-Reply-To: <473334@nixpkgs.nixlore.dev>
References: <473334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473334#issuecomment-3684848265
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473334
- Attribute: `python3Packages.pandoc-xnos`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pandoc-xnos.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/k320j40dysq54gmcc73avlvqding60vc-source.drv
building '/nix/store/k320j40dysq54gmcc73avlvqding60vc-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/tomduck/pandoc-xnos/archive/refs/tags/2.5.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 39395   0 39395   0     0 59805     0  --:--:-- --:--:-- --:--:--  1000k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pandoc-xnos'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pandoc-xnos> writing manifest file 'pandoc_xnos.egg-info/SOURCES.txt'
python3.13-pandoc-xnos> reading manifest file 'pandoc_xnos.egg-info/SOURCES.txt'
python3.13-pandoc-xnos> reading manifest template 'MANIFEST.in'
python3.13-pandoc-xnos> adding license file 'LICENSE'
python3.13-pandoc-xnos> adding license file 'AUTHORS'
python3.13-pandoc-xnos> writing manifest file 'pandoc_xnos.egg-info/SOURCES.txt'
python3.13-pandoc-xnos> * Building wheel...
python3.13-pandoc-xnos> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
python3.13-pandoc-xnos> !!
python3.13-pandoc-xnos> 
python3.13-pandoc-xnos>         ********************************************************************************
python3.13-pandoc-xnos>         Please consider removing the following classifiers in favor of a SPDX license expression:
python3.13-pandoc-xnos> 
python3.13-pandoc-xnos>         License :: OSI Approved :: GNU General Public License v3 (GPLv3)
python3.13-pandoc-xnos> 
python3.13-pandoc-xnos>         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
python3.13-pandoc-xnos>         ********************************************************************************
python3.13-pandoc-xnos> 
python3.13-pandoc-xnos> !!
python3.13-pandoc-xnos>   self._finalize_license_expression()
python3.13-pandoc-xnos> running bdist_wheel
python3.13-pandoc-xnos> running build
python3.13-pandoc-xnos> running build_py
python3.13-pandoc-xnos> creating build/lib/pandocxnos
python3.13-pandoc-xnos> copying pandocxnos/__init__.py -> build/lib/pandocxnos
python3.13-pandoc-xnos> copying pandocxnos/main.py -> build/lib/pandocxnos
python3.13-pandoc-xnos> copying pandocxnos/pandocattributes.py -> build/lib/pandocxnos
python3.13-pandoc-xnos> copying pandocxnos/core.py -> build/lib/pandocxnos
python3.13-pandoc-xnos> installing to build/bdist.linux-x86_64/wheel
python3.13-pandoc-xnos> running install
python3.13-pandoc-xnos> running install_lib
python3.13-pandoc-xnos> creating build/bdist.linux-x86_64/wheel
python3.13-pandoc-xnos> creating build/bdist.linux-x86_64/wheel/pandocxnos
python3.13-pandoc-xnos> copying build/lib/pandocxnos/__init__.py -> build/bdist.linux-x86_64/wheel/./pandocxnos
python3.13-pandoc-xnos> copying build/lib/pandocxnos/main.py -> build/bdist.linux-x86_64/wheel/./pandocxnos
python3.13-pandoc-xnos> copying build/lib/pandocxnos/pandocattributes.py -> build/bdist.linux-x86_64/wheel/./pandocxnos
python3.13-pandoc-xnos> copying build/lib/pandocxnos/core.py -> build/bdist.linux-x86_64/wheel/./pandocxnos
python3.13-pandoc-xnos> running install_egg_info
python3.13-pandoc-xnos> running egg_info
python3.13-pandoc-xnos> writing pandoc_xnos.egg-info/PKG-INFO
python3.13-pandoc-xnos> writing dependency_links to pandoc_xnos.egg-info/dependency_links.txt
python3.13-pandoc-xnos> writing entry points to pandoc_xnos.egg-info/entry_points.txt
python3.13-pandoc-xnos> writing requirements to pandoc_xnos.egg-info/requires.txt
python3.13-pandoc-xnos> writing top-level names to pandoc_xnos.egg-info/top_level.txt
python3.13-pandoc-xnos> reading manifest file 'pandoc_xnos.egg-info/SOURCES.txt'
python3.13-pandoc-xnos> reading manifest template 'MANIFEST.in'
python3.13-pandoc-xnos> adding license file 'LICENSE'
python3.13-pandoc-xnos> adding license file 'AUTHORS'
python3.13-pandoc-xnos> writing manifest file 'pandoc_xnos.egg-info/SOURCES.txt'
python3.13-pandoc-xnos> Copying pandoc_xnos.egg-info to build/bdist.linux-x86_64/wheel/./pandoc_xnos-2.5.0-py3.13.egg-info
python3.13-pandoc-xnos> running install_scripts
python3.13-pandoc-xnos> creating build/bdist.linux-x86_64/wheel/pandoc_xnos-2.5.0.dist-info/WHEEL
python3.13-pandoc-xnos> creating '/build/source/dist/.tmp-kofjrc_m/pandoc_xnos-2.5.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-pandoc-xnos> adding 'pandoc_xnos-2.5.0.dist-info/licenses/AUTHORS'
python3.13-pandoc-xnos> adding 'pandoc_xnos-2.5.0.dist-info/licenses/LICENSE'
python3.13-pandoc-xnos> adding 'pandocxnos/__init__.py'
python3.13-pandoc-xnos> adding 'pandocxnos/core.py'
python3.13-pandoc-xnos> adding 'pandocxnos/main.py'
python3.13-pandoc-xnos> adding 'pandocxnos/pandocattributes.py'
python3.13-pandoc-xnos> adding 'pandoc_xnos-2.5.0.dist-info/METADATA'
python3.13-pandoc-xnos> adding 'pandoc_xnos-2.5.0.dist-info/WHEEL'
python3.13-pandoc-xnos> adding 'pandoc_xnos-2.5.0.dist-info/entry_points.txt'
python3.13-pandoc-xnos> adding 'pandoc_xnos-2.5.0.dist-info/top_level.txt'
python3.13-pandoc-xnos> adding 'pandoc_xnos-2.5.0.dist-info/RECORD'
python3.13-pandoc-xnos> removing build/bdist.linux-x86_64/wheel
python3.13-pandoc-xnos> Successfully built pandoc_xnos-2.5.0-py3-none-any.whl
python3.13-pandoc-xnos> Finished creating a wheel...
python3.13-pandoc-xnos> /build/source/dist /build/source
python3.13-pandoc-xnos> Unpacking to: unpacked/pandoc_xnos-2.5.0...OK
python3.13-pandoc-xnos> Repacking wheel as ./pandoc_xnos-2.5.0-py3-none-any.whl...OK
python3.13-pandoc-xnos> /build/source
python3.13-pandoc-xnos> Finished executing pypaBuildPhase
python3.13-pandoc-xnos> Running phase: pythonRuntimeDepsCheckHook
python3.13-pandoc-xnos> Executing pythonRuntimeDepsCheck
python3.13-pandoc-xnos> Checking runtime dependencies for pandoc_xnos-2.5.0-py3-none-any.whl
python3.13-pandoc-xnos> Finished executing pythonRuntimeDepsCheck
python3.13-pandoc-xnos> Running phase: installPhase
python3.13-pandoc-xnos> Executing pypaInstallPhase
python3.13-pandoc-xnos> Successfully installed pandoc_xnos-2.5.0-py3-none-any.whl
python3.13-pandoc-xnos> Finished executing pypaInstallPhase
python3.13-pandoc-xnos> Running phase: pythonOutputDistPhase
python3.13-pandoc-xnos> Executing pythonOutputDistPhase
python3.13-pandoc-xnos> Finished executing pythonOutputDistPhase
python3.13-pandoc-xnos> Running phase: fixupPhase
python3.13-pandoc-xnos> shrinking RPATHs of ELF executables and libraries in /nix/store/p23cpkp0jqmfxkdqg6iqfnkz6djrvfwn-python3.13-pandoc-xnos-2.5.0
python3.13-pandoc-xnos> checking for references to /build/ in /nix/store/p23cpkp0jqmfxkdqg6iqfnkz6djrvfwn-python3.13-pandoc-xnos-2.5.0...
python3.13-pandoc-xnos> patching script interpreter paths in /nix/store/p23cpkp0jqmfxkdqg6iqfnkz6djrvfwn-python3.13-pandoc-xnos-2.5.0
python3.13-pandoc-xnos> stripping (with command strip and flags -S -p) in  /nix/store/p23cpkp0jqmfxkdqg6iqfnkz6djrvfwn-python3.13-pandoc-xnos-2.5.0/lib /nix/store/p23cpkp0jqmfxkdqg6iqfnkz6djrvfwn-python3.13-pandoc-xnos-2.5.0/bin
python3.13-pandoc-xnos> shrinking RPATHs of ELF executables and libraries in /nix/store/5w7xg6spnl24wl9xl071w3fa3s6rdckh-python3.13-pandoc-xnos-2.5.0-dist
python3.13-pandoc-xnos> checking for references to /build/ in /nix/store/5w7xg6spnl24wl9xl071w3fa3s6rdckh-python3.13-pandoc-xnos-2.5.0-dist...
python3.13-pandoc-xnos> patching script interpreter paths in /nix/store/5w7xg6spnl24wl9xl071w3fa3s6rdckh-python3.13-pandoc-xnos-2.5.0-dist
python3.13-pandoc-xnos> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pandoc-xnos> wrapping `/nix/store/p23cpkp0jqmfxkdqg6iqfnkz6djrvfwn-python3.13-pandoc-xnos-2.5.0/bin/pandoc-xnos'...
python3.13-pandoc-xnos> Executing pythonRemoveTestsDir
python3.13-pandoc-xnos> Finished executing pythonRemoveTestsDir
python3.13-pandoc-xnos> Running phase: pythonCatchConflictsPhase
python3.13-pandoc-xnos> Running phase: pythonRemoveBinBytecodePhase
python3.13-pandoc-xnos> Running phase: pythonImportsCheckPhase
python3.13-pandoc-xnos> Executing pythonImportsCheckPhase
python3.13-pandoc-xnos> Check whether the following modules can be imported: pandocxnos
```
