From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyls-flake8: correct typo in src.version
Date: Tue, 23 Dec 2025 02:42:57 +0000
Message-ID: <473347.c3684846313@nixpkgs.nixlore.dev>
In-Reply-To: <473347@nixpkgs.nixlore.dev>
References: <473347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473347#issuecomment-3684846313
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473347
- Attribute: `python3Packages.pyls-flake8`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pyls-flake8.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/2fx2wn5zd55nn746bz71h608fp8q5pj8-source.drv
building '/nix/store/2fx2wn5zd55nn746bz71h608fp8q5pj8-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/emanspeaks/pyls-flake8/archive/v0.4.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  3795   0  3795   0     0  8029     0  --:--:-- --:--:-- --:--:--  8029
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pyls-flake8'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pyls-flake8> 
python3.13-pyls-flake8>         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
python3.13-pyls-flake8>         ********************************************************************************
python3.13-pyls-flake8> 
python3.13-pyls-flake8> !!
python3.13-pyls-flake8>   self._finalize_license_expression()
python3.13-pyls-flake8> running bdist_wheel
python3.13-pyls-flake8> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:135: SetuptoolsDeprecationWarning: bdist_wheel.universal is deprecated
python3.13-pyls-flake8> !!
python3.13-pyls-flake8> 
python3.13-pyls-flake8>         ********************************************************************************
python3.13-pyls-flake8>         With Python 2.7 end-of-life, support for building universal wheels
python3.13-pyls-flake8>         (i.e., wheels that support both Python 2 and Python 3)
python3.13-pyls-flake8>         is being obviated.
python3.13-pyls-flake8>         Please discontinue using this option, or if you still need it,
python3.13-pyls-flake8>         file an issue with pypa/setuptools describing your use case.
python3.13-pyls-flake8> 
python3.13-pyls-flake8>         This deprecation is overdue, please update your project and remove deprecated
python3.13-pyls-flake8>         calls to avoid build errors in the future.
python3.13-pyls-flake8>         ********************************************************************************
python3.13-pyls-flake8> 
python3.13-pyls-flake8> !!
python3.13-pyls-flake8>   self.finalize_options()
python3.13-pyls-flake8> running build
python3.13-pyls-flake8> running build_py
python3.13-pyls-flake8> creating build/lib/pyls_flake8
python3.13-pyls-flake8> copying pyls_flake8/__init__.py -> build/lib/pyls_flake8
python3.13-pyls-flake8> copying pyls_flake8/plugin.py -> build/lib/pyls_flake8
python3.13-pyls-flake8> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
python3.13-pyls-flake8> !!
python3.13-pyls-flake8> 
python3.13-pyls-flake8>         ********************************************************************************
python3.13-pyls-flake8>         Please avoid running ``setup.py`` directly.
python3.13-pyls-flake8>         Instead, use pypa/build, pypa/installer or other
python3.13-pyls-flake8>         standards-based tools.
python3.13-pyls-flake8> 
python3.13-pyls-flake8>         This deprecation is overdue, please update your project and remove deprecated
python3.13-pyls-flake8>         calls to avoid build errors in the future.
python3.13-pyls-flake8> 
python3.13-pyls-flake8>         See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
python3.13-pyls-flake8>         ********************************************************************************
python3.13-pyls-flake8> 
python3.13-pyls-flake8> !!
python3.13-pyls-flake8>   self.initialize_options()
python3.13-pyls-flake8> installing to build/bdist.linux-x86_64/wheel
python3.13-pyls-flake8> running install
python3.13-pyls-flake8> running install_lib
python3.13-pyls-flake8> creating build/bdist.linux-x86_64/wheel
python3.13-pyls-flake8> creating build/bdist.linux-x86_64/wheel/pyls_flake8
python3.13-pyls-flake8> copying build/lib/pyls_flake8/__init__.py -> build/bdist.linux-x86_64/wheel/./pyls_flake8
python3.13-pyls-flake8> copying build/lib/pyls_flake8/plugin.py -> build/bdist.linux-x86_64/wheel/./pyls_flake8
python3.13-pyls-flake8> running install_egg_info
python3.13-pyls-flake8> running egg_info
python3.13-pyls-flake8> creating pyls_flake8.egg-info
python3.13-pyls-flake8> writing pyls_flake8.egg-info/PKG-INFO
python3.13-pyls-flake8> writing dependency_links to pyls_flake8.egg-info/dependency_links.txt
python3.13-pyls-flake8> writing entry points to pyls_flake8.egg-info/entry_points.txt
python3.13-pyls-flake8> writing requirements to pyls_flake8.egg-info/requires.txt
python3.13-pyls-flake8> writing top-level names to pyls_flake8.egg-info/top_level.txt
python3.13-pyls-flake8> writing manifest file 'pyls_flake8.egg-info/SOURCES.txt'
python3.13-pyls-flake8> reading manifest file 'pyls_flake8.egg-info/SOURCES.txt'
python3.13-pyls-flake8> adding license file 'LICENSE'
python3.13-pyls-flake8> writing manifest file 'pyls_flake8.egg-info/SOURCES.txt'
python3.13-pyls-flake8> Copying pyls_flake8.egg-info to build/bdist.linux-x86_64/wheel/./pyls_flake8-0.4.0-py3.13.egg-info
python3.13-pyls-flake8> running install_scripts
python3.13-pyls-flake8> creating build/bdist.linux-x86_64/wheel/pyls_flake8-0.4.0.dist-info/WHEEL
python3.13-pyls-flake8> creating 'dist/pyls_flake8-0.4.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-pyls-flake8> adding 'pyls_flake8/__init__.py'
python3.13-pyls-flake8> adding 'pyls_flake8/plugin.py'
python3.13-pyls-flake8> adding 'pyls_flake8-0.4.0.dist-info/licenses/LICENSE'
python3.13-pyls-flake8> adding 'pyls_flake8-0.4.0.dist-info/METADATA'
python3.13-pyls-flake8> adding 'pyls_flake8-0.4.0.dist-info/WHEEL'
python3.13-pyls-flake8> adding 'pyls_flake8-0.4.0.dist-info/entry_points.txt'
python3.13-pyls-flake8> adding 'pyls_flake8-0.4.0.dist-info/top_level.txt'
python3.13-pyls-flake8> adding 'pyls_flake8-0.4.0.dist-info/RECORD'
python3.13-pyls-flake8> removing build/bdist.linux-x86_64/wheel
python3.13-pyls-flake8> Finished executing setuptoolsBuildPhase
python3.13-pyls-flake8> Running phase: installPhase
python3.13-pyls-flake8> Executing pypaInstallPhase
python3.13-pyls-flake8> Successfully installed pyls_flake8-0.4.0-py2.py3-none-any.whl
python3.13-pyls-flake8> Finished executing pypaInstallPhase
python3.13-pyls-flake8> Running phase: pythonOutputDistPhase
python3.13-pyls-flake8> Executing pythonOutputDistPhase
python3.13-pyls-flake8> Finished executing pythonOutputDistPhase
python3.13-pyls-flake8> Running phase: fixupPhase
python3.13-pyls-flake8> shrinking RPATHs of ELF executables and libraries in /nix/store/5anwzspryh27d6qkacqc2hi84ny473kz-python3.13-pyls-flake8-0.4.0
python3.13-pyls-flake8> checking for references to /build/ in /nix/store/5anwzspryh27d6qkacqc2hi84ny473kz-python3.13-pyls-flake8-0.4.0...
python3.13-pyls-flake8> patching script interpreter paths in /nix/store/5anwzspryh27d6qkacqc2hi84ny473kz-python3.13-pyls-flake8-0.4.0
python3.13-pyls-flake8> stripping (with command strip and flags -S -p) in  /nix/store/5anwzspryh27d6qkacqc2hi84ny473kz-python3.13-pyls-flake8-0.4.0/lib
python3.13-pyls-flake8> shrinking RPATHs of ELF executables and libraries in /nix/store/v00scy3m1mqfbpdlsgg8njas0kmsa57y-python3.13-pyls-flake8-0.4.0-dist
python3.13-pyls-flake8> checking for references to /build/ in /nix/store/v00scy3m1mqfbpdlsgg8njas0kmsa57y-python3.13-pyls-flake8-0.4.0-dist...
python3.13-pyls-flake8> patching script interpreter paths in /nix/store/v00scy3m1mqfbpdlsgg8njas0kmsa57y-python3.13-pyls-flake8-0.4.0-dist
python3.13-pyls-flake8> Executing pythonRemoveTestsDir
python3.13-pyls-flake8> Finished executing pythonRemoveTestsDir
python3.13-pyls-flake8> Running phase: installCheckPhase
python3.13-pyls-flake8> no Makefile or custom installCheckPhase, doing nothing
python3.13-pyls-flake8> Running phase: pythonCatchConflictsPhase
python3.13-pyls-flake8> Running phase: pythonRemoveBinBytecodePhase
python3.13-pyls-flake8> Running phase: pythonImportsCheckPhase
python3.13-pyls-flake8> Executing pythonImportsCheckPhase
```
