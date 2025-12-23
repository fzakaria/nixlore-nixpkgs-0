From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytm: update src.owner
Date: Tue, 23 Dec 2025 03:40:45 +0000
Message-ID: <473483.c3684969440@nixpkgs.nixlore.dev>
In-Reply-To: <473483@nixpkgs.nixlore.dev>
References: <473483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473483#issuecomment-3684969440
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473483
- Attribute: `python3Packages.pytm`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pytm.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/kra3bi3p88i8s203ppb3rz6q7nx3vbhf-source.drv
building '/nix/store/kra3bi3p88i8s203ppb3rz6q7nx3vbhf-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/OWASP/pytm/archive/refs/tags/v1.3.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 452028   0 452028   0     0 773644     0  --:--:-- --:--:-- --:--:-- 773644
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pytm'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pytm> 
python3.13-pytm>         If you don't want 'pytm.threatlib' to be distributed and are
python3.13-pytm>         already explicitly excluding 'pytm.threatlib' via
python3.13-pytm>         `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
python3.13-pytm>         you can try to use `exclude_package_data`, or `include-package-data=False` in
python3.13-pytm>         combination with a more fine grained `package-data` configuration.
python3.13-pytm> 
python3.13-pytm>         You can read more about "package data files" on setuptools documentation page:
python3.13-pytm> 
python3.13-pytm>         - https://setuptools.pypa.io/en/latest/userguide/datafiles.html
python3.13-pytm> 
python3.13-pytm> 
python3.13-pytm>         [^1]: For Python, any directory (with suitable naming) can be imported,
python3.13-pytm>               even if it does not contain any `.py` files.
python3.13-pytm>               On the other hand, currently there is no concept of package data
python3.13-pytm>               directory, all directories are treated like packages.
python3.13-pytm>         ********************************************************************************
python3.13-pytm> 
python3.13-pytm> !!
python3.13-pytm>   check.warn(importable)
python3.13-pytm> creating build/lib/pytm/images
python3.13-pytm> copying pytm/images/datastore.png -> build/lib/pytm/images
python3.13-pytm> copying pytm/images/lambda.png -> build/lib/pytm/images
python3.13-pytm> creating build/lib/pytm/threatlib
python3.13-pytm> copying pytm/threatlib/threats.json -> build/lib/pytm/threatlib
python3.13-pytm> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
python3.13-pytm> !!
python3.13-pytm> 
python3.13-pytm>         ********************************************************************************
python3.13-pytm>         Please avoid running ``setup.py`` directly.
python3.13-pytm>         Instead, use pypa/build, pypa/installer or other
python3.13-pytm>         standards-based tools.
python3.13-pytm> 
python3.13-pytm>         This deprecation is overdue, please update your project and remove deprecated
python3.13-pytm>         calls to avoid build errors in the future.
python3.13-pytm> 
python3.13-pytm>         See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
python3.13-pytm>         ********************************************************************************
python3.13-pytm> 
python3.13-pytm> !!
python3.13-pytm>   self.initialize_options()
python3.13-pytm> installing to build/bdist.linux-x86_64/wheel
python3.13-pytm> running install
python3.13-pytm> running install_lib
python3.13-pytm> creating build/bdist.linux-x86_64/wheel
python3.13-pytm> creating build/bdist.linux-x86_64/wheel/pytm
python3.13-pytm> copying build/lib/pytm/__init__.py -> build/bdist.linux-x86_64/wheel/./pytm
python3.13-pytm> copying build/lib/pytm/json.py -> build/bdist.linux-x86_64/wheel/./pytm
python3.13-pytm> copying build/lib/pytm/pytm.py -> build/bdist.linux-x86_64/wheel/./pytm
python3.13-pytm> copying build/lib/pytm/report_util.py -> build/bdist.linux-x86_64/wheel/./pytm
python3.13-pytm> copying build/lib/pytm/template_engine.py -> build/bdist.linux-x86_64/wheel/./pytm
python3.13-pytm> creating build/bdist.linux-x86_64/wheel/pytm/images
python3.13-pytm> copying build/lib/pytm/images/datastore.png -> build/bdist.linux-x86_64/wheel/./pytm/images
python3.13-pytm> copying build/lib/pytm/images/lambda.png -> build/bdist.linux-x86_64/wheel/./pytm/images
python3.13-pytm> creating build/bdist.linux-x86_64/wheel/pytm/threatlib
python3.13-pytm> copying build/lib/pytm/threatlib/threats.json -> build/bdist.linux-x86_64/wheel/./pytm/threatlib
python3.13-pytm> running install_egg_info
python3.13-pytm> Copying pytm.egg-info to build/bdist.linux-x86_64/wheel/./pytm-1.2.0-py3.13.egg-info
python3.13-pytm> running install_scripts
python3.13-pytm> creating build/bdist.linux-x86_64/wheel/pytm-1.2.0.dist-info/WHEEL
python3.13-pytm> creating 'dist/pytm-1.2.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-pytm> adding 'pytm/__init__.py'
python3.13-pytm> adding 'pytm/json.py'
python3.13-pytm> adding 'pytm/pytm.py'
python3.13-pytm> adding 'pytm/report_util.py'
python3.13-pytm> adding 'pytm/template_engine.py'
python3.13-pytm> adding 'pytm/images/datastore.png'
python3.13-pytm> adding 'pytm/images/lambda.png'
python3.13-pytm> adding 'pytm/threatlib/threats.json'
python3.13-pytm> adding 'pytm-1.2.0.dist-info/licenses/LICENSE'
python3.13-pytm> adding 'pytm-1.2.0.dist-info/METADATA'
python3.13-pytm> adding 'pytm-1.2.0.dist-info/WHEEL'
python3.13-pytm> adding 'pytm-1.2.0.dist-info/top_level.txt'
python3.13-pytm> adding 'pytm-1.2.0.dist-info/RECORD'
python3.13-pytm> removing build/bdist.linux-x86_64/wheel
python3.13-pytm> Finished executing setuptoolsBuildPhase
python3.13-pytm> Running phase: installPhase
python3.13-pytm> Executing pypaInstallPhase
python3.13-pytm> Successfully installed pytm-1.2.0-py3-none-any.whl
python3.13-pytm> Finished executing pypaInstallPhase
python3.13-pytm> Running phase: pythonOutputDistPhase
python3.13-pytm> Executing pythonOutputDistPhase
python3.13-pytm> Finished executing pythonOutputDistPhase
python3.13-pytm> Running phase: fixupPhase
python3.13-pytm> shrinking RPATHs of ELF executables and libraries in /nix/store/5qzgjysl8spc6nm626536bxqyrfwv9zk-python3.13-pytm-1.3.1
python3.13-pytm> checking for references to /build/ in /nix/store/5qzgjysl8spc6nm626536bxqyrfwv9zk-python3.13-pytm-1.3.1...
python3.13-pytm> patching script interpreter paths in /nix/store/5qzgjysl8spc6nm626536bxqyrfwv9zk-python3.13-pytm-1.3.1
python3.13-pytm> stripping (with command strip and flags -S -p) in  /nix/store/5qzgjysl8spc6nm626536bxqyrfwv9zk-python3.13-pytm-1.3.1/lib
python3.13-pytm> shrinking RPATHs of ELF executables and libraries in /nix/store/4b7dkk08f9g1czxcbknpr5v8z9xbapl3-python3.13-pytm-1.3.1-dist
python3.13-pytm> checking for references to /build/ in /nix/store/4b7dkk08f9g1czxcbknpr5v8z9xbapl3-python3.13-pytm-1.3.1-dist...
python3.13-pytm> patching script interpreter paths in /nix/store/4b7dkk08f9g1czxcbknpr5v8z9xbapl3-python3.13-pytm-1.3.1-dist
python3.13-pytm> Executing pythonRemoveTestsDir
python3.13-pytm> Finished executing pythonRemoveTestsDir
python3.13-pytm> Running phase: installCheckPhase
python3.13-pytm> no Makefile or custom installCheckPhase, doing nothing
python3.13-pytm> Running phase: pythonCatchConflictsPhase
python3.13-pytm> Running phase: pythonRemoveBinBytecodePhase
python3.13-pytm> Running phase: pythonImportsCheckPhase
python3.13-pytm> Executing pythonImportsCheckPhase
python3.13-pytm> Check whether the following modules can be imported: pytm
```
