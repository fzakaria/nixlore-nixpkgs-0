From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rank-bm25: fix src.repo, replace src.rev with src.tag
Date: Tue, 23 Dec 2025 03:14:53 +0000
Message-ID: <470475.c3684918506@nixpkgs.nixlore.dev>
In-Reply-To: <470475@nixpkgs.nixlore.dev>
References: <470475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470475#issuecomment-3684918506
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #470475
- Attribute: `python3Packages.rank-bm25`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.rank-bm25.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/smsvn6idkf8pkscmzk7a41mmcn0x7kpk-source.drv
building '/nix/store/smsvn6idkf8pkscmzk7a41mmcn0x7kpk-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/dorianbrown/rank_bm25/archive/refs/tags/0.2.2.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 10159   0 10159   0     0 24325     0  --:--:-- --:--:-- --:--:--  9104k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.rank-bm25'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/8ci9wp9s16if78klm4zack88072g7anz-python3.13-rank-bm25-0.2.2.drv'...
python3.13-rank-bm25> Sourcing python-remove-tests-dir-hook
python3.13-rank-bm25> Sourcing python-catch-conflicts-hook.sh
python3.13-rank-bm25> Sourcing python-remove-bin-bytecode-hook.sh
python3.13-rank-bm25> Sourcing setuptools-build-hook
python3.13-rank-bm25> Using setuptoolsBuildPhase
python3.13-rank-bm25> Sourcing pypa-install-hook
python3.13-rank-bm25> Using pypaInstallPhase
python3.13-rank-bm25> Sourcing python-imports-check-hook.sh
python3.13-rank-bm25> Using pythonImportsCheckPhase
python3.13-rank-bm25> Sourcing python-namespaces-hook
python3.13-rank-bm25> Sourcing python-catch-conflicts-hook.sh
python3.13-rank-bm25> Running phase: unpackPhase
python3.13-rank-bm25> unpacking source archive /nix/store/lalgqzx5c21qg3dli3c2qwzmp7k5xjdn-source
python3.13-rank-bm25> source root is source
python3.13-rank-bm25> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/version.py"
python3.13-rank-bm25> Running phase: patchPhase
python3.13-rank-bm25> substituteStream() in derivation python3.13-rank-bm25-0.2.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'setup.py')
python3.13-rank-bm25> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.13-rank-bm25> Running phase: configurePhase
python3.13-rank-bm25> no configure script, doing nothing
python3.13-rank-bm25> Running phase: buildPhase
python3.13-rank-bm25> Executing setuptoolsBuildPhase
python3.13-rank-bm25> setup.py build flags: ''
python3.13-rank-bm25> running bdist_wheel
python3.13-rank-bm25> running build
python3.13-rank-bm25> running build_py
python3.13-rank-bm25> creating build/lib
python3.13-rank-bm25> copying rank_bm25.py -> build/lib
python3.13-rank-bm25> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
python3.13-rank-bm25> !!
python3.13-rank-bm25> 
python3.13-rank-bm25>         ********************************************************************************
python3.13-rank-bm25>         Please avoid running ``setup.py`` directly.
python3.13-rank-bm25>         Instead, use pypa/build, pypa/installer or other
python3.13-rank-bm25>         standards-based tools.
python3.13-rank-bm25> 
python3.13-rank-bm25>         This deprecation is overdue, please update your project and remove deprecated
python3.13-rank-bm25>         calls to avoid build errors in the future.
python3.13-rank-bm25> 
python3.13-rank-bm25>         See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
python3.13-rank-bm25>         ********************************************************************************
python3.13-rank-bm25> 
python3.13-rank-bm25> !!
python3.13-rank-bm25>   self.initialize_options()
python3.13-rank-bm25> installing to build/bdist.linux-x86_64/wheel
python3.13-rank-bm25> running install
python3.13-rank-bm25> running install_lib
python3.13-rank-bm25> creating build/bdist.linux-x86_64/wheel
python3.13-rank-bm25> copying build/lib/rank_bm25.py -> build/bdist.linux-x86_64/wheel/.
python3.13-rank-bm25> running install_egg_info
python3.13-rank-bm25> running egg_info
python3.13-rank-bm25> creating rank_bm25.egg-info
python3.13-rank-bm25> writing rank_bm25.egg-info/PKG-INFO
python3.13-rank-bm25> writing dependency_links to rank_bm25.egg-info/dependency_links.txt
python3.13-rank-bm25> writing requirements to rank_bm25.egg-info/requires.txt
python3.13-rank-bm25> writing top-level names to rank_bm25.egg-info/top_level.txt
python3.13-rank-bm25> writing manifest file 'rank_bm25.egg-info/SOURCES.txt'
python3.13-rank-bm25> reading manifest file 'rank_bm25.egg-info/SOURCES.txt'
python3.13-rank-bm25> adding license file 'LICENSE'
python3.13-rank-bm25> writing manifest file 'rank_bm25.egg-info/SOURCES.txt'
python3.13-rank-bm25> Copying rank_bm25.egg-info to build/bdist.linux-x86_64/wheel/./rank_bm25-0.2.2-py3.13.egg-info
python3.13-rank-bm25> running install_scripts
python3.13-rank-bm25> creating build/bdist.linux-x86_64/wheel/rank_bm25-0.2.2.dist-info/WHEEL
python3.13-rank-bm25> creating 'dist/rank_bm25-0.2.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-rank-bm25> adding 'rank_bm25.py'
python3.13-rank-bm25> adding 'rank_bm25-0.2.2.dist-info/licenses/LICENSE'
python3.13-rank-bm25> adding 'rank_bm25-0.2.2.dist-info/METADATA'
python3.13-rank-bm25> adding 'rank_bm25-0.2.2.dist-info/WHEEL'
python3.13-rank-bm25> adding 'rank_bm25-0.2.2.dist-info/top_level.txt'
python3.13-rank-bm25> adding 'rank_bm25-0.2.2.dist-info/RECORD'
python3.13-rank-bm25> removing build/bdist.linux-x86_64/wheel
python3.13-rank-bm25> Finished executing setuptoolsBuildPhase
python3.13-rank-bm25> Running phase: installPhase
python3.13-rank-bm25> Executing pypaInstallPhase
python3.13-rank-bm25> Successfully installed rank_bm25-0.2.2-py3-none-any.whl
python3.13-rank-bm25> Finished executing pypaInstallPhase
python3.13-rank-bm25> Running phase: pythonOutputDistPhase
python3.13-rank-bm25> Executing pythonOutputDistPhase
python3.13-rank-bm25> Finished executing pythonOutputDistPhase
python3.13-rank-bm25> Running phase: fixupPhase
python3.13-rank-bm25> shrinking RPATHs of ELF executables and libraries in /nix/store/32hjjajs5k2rn6w0npx2cfcmnqr3aawr-python3.13-rank-bm25-0.2.2
python3.13-rank-bm25> checking for references to /build/ in /nix/store/32hjjajs5k2rn6w0npx2cfcmnqr3aawr-python3.13-rank-bm25-0.2.2...
python3.13-rank-bm25> patching script interpreter paths in /nix/store/32hjjajs5k2rn6w0npx2cfcmnqr3aawr-python3.13-rank-bm25-0.2.2
python3.13-rank-bm25> stripping (with command strip and flags -S -p) in  /nix/store/32hjjajs5k2rn6w0npx2cfcmnqr3aawr-python3.13-rank-bm25-0.2.2/lib
python3.13-rank-bm25> shrinking RPATHs of ELF executables and libraries in /nix/store/rqva687yr3rh83xw388ph089766gn3lh-python3.13-rank-bm25-0.2.2-dist
python3.13-rank-bm25> checking for references to /build/ in /nix/store/rqva687yr3rh83xw388ph089766gn3lh-python3.13-rank-bm25-0.2.2-dist...
python3.13-rank-bm25> patching script interpreter paths in /nix/store/rqva687yr3rh83xw388ph089766gn3lh-python3.13-rank-bm25-0.2.2-dist
python3.13-rank-bm25> Executing pythonRemoveTestsDir
python3.13-rank-bm25> Finished executing pythonRemoveTestsDir
python3.13-rank-bm25> Running phase: installCheckPhase
python3.13-rank-bm25> no Makefile or custom installCheckPhase, doing nothing
python3.13-rank-bm25> Running phase: pythonCatchConflictsPhase
python3.13-rank-bm25> Running phase: pythonRemoveBinBytecodePhase
python3.13-rank-bm25> Running phase: pythonImportsCheckPhase
python3.13-rank-bm25> Executing pythonImportsCheckPhase
python3.13-rank-bm25> Check whether the following modules can be imported: rank_bm25

```
