From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colanderalchemy: fix incorrect pname
Date: Tue, 23 Dec 2025 00:30:15 +0000
Message-ID: <473320.c3684637658@nixpkgs.nixlore.dev>
In-Reply-To: <473320@nixpkgs.nixlore.dev>
References: <473320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473320#issuecomment-3684637658
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473320
- Attribute: `python3Packages.colanderalchemy`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.colanderalchemy.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/3cbfkzy6fda5hr4mnrnm1407v0is5sk3-ColanderAlchemy-0.3.4.tar.gz.drv
building '/nix/store/3cbfkzy6fda5hr4mnrnm1407v0is5sk3-ColanderAlchemy-0.3.4.tar.gz.drv'...
ColanderAlchemy> structuredAttrs is enabled
ColanderAlchemy> 
ColanderAlchemy> trying https://files.pythonhosted.org/packages/source/C/ColanderAlchemy/ColanderAlchemy-0.3.4.tar.gz
ColanderAlchemy>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
ColanderAlchemy>                                  Dload  Upload   Total   Spent    Left  Speed
ColanderAlchemy>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
ColanderAlchemy> 100 12580 100 12580   0     0 99287     0  --:--:-- --:--:-- --:--:-- 99287

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.colanderalchemy'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-colanderalchemy>         ********************************************************************************
python3.13-colanderalchemy>         With Python 2.7 end-of-life, support for building universal wheels
python3.13-colanderalchemy>         (i.e., wheels that support both Python 2 and Python 3)
python3.13-colanderalchemy>         is being obviated.
python3.13-colanderalchemy>         Please discontinue using this option, or if you still need it,
python3.13-colanderalchemy>         file an issue with pypa/setuptools describing your use case.
python3.13-colanderalchemy> 
python3.13-colanderalchemy>         This deprecation is overdue, please update your project and remove deprecated
python3.13-colanderalchemy>         calls to avoid build errors in the future.
python3.13-colanderalchemy>         ********************************************************************************
python3.13-colanderalchemy> 
python3.13-colanderalchemy> !!
python3.13-colanderalchemy>   self.finalize_options()
python3.13-colanderalchemy> running build
python3.13-colanderalchemy> running build_py
python3.13-colanderalchemy> creating build/lib/colanderalchemy
python3.13-colanderalchemy> copying colanderalchemy/__init__.py -> build/lib/colanderalchemy
python3.13-colanderalchemy> copying colanderalchemy/schema.py -> build/lib/colanderalchemy
python3.13-colanderalchemy> running egg_info
python3.13-colanderalchemy> writing ColanderAlchemy.egg-info/PKG-INFO
python3.13-colanderalchemy> writing dependency_links to ColanderAlchemy.egg-info/dependency_links.txt
python3.13-colanderalchemy> writing requirements to ColanderAlchemy.egg-info/requires.txt
python3.13-colanderalchemy> writing top-level names to ColanderAlchemy.egg-info/top_level.txt
python3.13-colanderalchemy> reading manifest file 'ColanderAlchemy.egg-info/SOURCES.txt'
python3.13-colanderalchemy> reading manifest template 'MANIFEST.in'
python3.13-colanderalchemy> adding license file 'LICENSE.txt'
python3.13-colanderalchemy> adding license file 'AUTHORS.txt'
python3.13-colanderalchemy> writing manifest file 'ColanderAlchemy.egg-info/SOURCES.txt'
python3.13-colanderalchemy> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
python3.13-colanderalchemy> !!
python3.13-colanderalchemy> 
python3.13-colanderalchemy>         ********************************************************************************
python3.13-colanderalchemy>         Please avoid running ``setup.py`` directly.
python3.13-colanderalchemy>         Instead, use pypa/build, pypa/installer or other
python3.13-colanderalchemy>         standards-based tools.
python3.13-colanderalchemy> 
python3.13-colanderalchemy>         This deprecation is overdue, please update your project and remove deprecated
python3.13-colanderalchemy>         calls to avoid build errors in the future.
python3.13-colanderalchemy> 
python3.13-colanderalchemy>         See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
python3.13-colanderalchemy>         ********************************************************************************
python3.13-colanderalchemy> 
python3.13-colanderalchemy> !!
python3.13-colanderalchemy>   self.initialize_options()
python3.13-colanderalchemy> installing to build/bdist.linux-x86_64/wheel
python3.13-colanderalchemy> running install
python3.13-colanderalchemy> running install_lib
python3.13-colanderalchemy> creating build/bdist.linux-x86_64/wheel
python3.13-colanderalchemy> creating build/bdist.linux-x86_64/wheel/colanderalchemy
python3.13-colanderalchemy> copying build/lib/colanderalchemy/__init__.py -> build/bdist.linux-x86_64/wheel/./colanderalchemy
python3.13-colanderalchemy> copying build/lib/colanderalchemy/schema.py -> build/bdist.linux-x86_64/wheel/./colanderalchemy
python3.13-colanderalchemy> running install_egg_info
python3.13-colanderalchemy> Copying ColanderAlchemy.egg-info to build/bdist.linux-x86_64/wheel/./ColanderAlchemy-0.3.4-py3.13.egg-info
python3.13-colanderalchemy> running install_scripts
python3.13-colanderalchemy> creating build/bdist.linux-x86_64/wheel/colanderalchemy-0.3.4.dist-info/WHEEL
python3.13-colanderalchemy> creating 'dist/colanderalchemy-0.3.4-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-colanderalchemy> adding 'colanderalchemy/__init__.py'
python3.13-colanderalchemy> adding 'colanderalchemy/schema.py'
python3.13-colanderalchemy> adding 'colanderalchemy-0.3.4.dist-info/licenses/AUTHORS.txt'
python3.13-colanderalchemy> adding 'colanderalchemy-0.3.4.dist-info/licenses/LICENSE.txt'
python3.13-colanderalchemy> adding 'colanderalchemy-0.3.4.dist-info/METADATA'
python3.13-colanderalchemy> adding 'colanderalchemy-0.3.4.dist-info/WHEEL'
python3.13-colanderalchemy> adding 'colanderalchemy-0.3.4.dist-info/top_level.txt'
python3.13-colanderalchemy> adding 'colanderalchemy-0.3.4.dist-info/zip-safe'
python3.13-colanderalchemy> adding 'colanderalchemy-0.3.4.dist-info/RECORD'
python3.13-colanderalchemy> removing build/bdist.linux-x86_64/wheel
python3.13-colanderalchemy> Finished executing setuptoolsBuildPhase
python3.13-colanderalchemy> Running phase: installPhase
python3.13-colanderalchemy> Executing pypaInstallPhase
python3.13-colanderalchemy> /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4/lib/python3.13/site-packages/colanderalchemy/__init__.py:32: SyntaxWarning: invalid escape sequence '\_'
python3.13-colanderalchemy>   class\_
python3.13-colanderalchemy> /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4/lib/python3.13/site-packages/colanderalchemy/__init__.py:32: SyntaxWarning: invalid escape sequence '\_'
python3.13-colanderalchemy>   class\_
python3.13-colanderalchemy> /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4/lib/python3.13/site-packages/colanderalchemy/schema.py:60: SyntaxWarning: invalid escape sequence '\_'
python3.13-colanderalchemy>   class\_
python3.13-colanderalchemy> /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4/lib/python3.13/site-packages/colanderalchemy/schema.py:660: SyntaxWarning: invalid escape sequence '\_'
python3.13-colanderalchemy>   dict\_
python3.13-colanderalchemy> /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4/lib/python3.13/site-packages/colanderalchemy/schema.py:60: SyntaxWarning: invalid escape sequence '\_'
python3.13-colanderalchemy>   class\_
python3.13-colanderalchemy> /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4/lib/python3.13/site-packages/colanderalchemy/schema.py:660: SyntaxWarning: invalid escape sequence '\_'
python3.13-colanderalchemy>   dict\_
python3.13-colanderalchemy> Successfully installed colanderalchemy-0.3.4-py2.py3-none-any.whl
python3.13-colanderalchemy> Finished executing pypaInstallPhase
python3.13-colanderalchemy> Running phase: pythonOutputDistPhase
python3.13-colanderalchemy> Executing pythonOutputDistPhase
python3.13-colanderalchemy> Finished executing pythonOutputDistPhase
python3.13-colanderalchemy> Running phase: fixupPhase
python3.13-colanderalchemy> shrinking RPATHs of ELF executables and libraries in /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4
python3.13-colanderalchemy> checking for references to /build/ in /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4...
python3.13-colanderalchemy> patching script interpreter paths in /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4
python3.13-colanderalchemy> stripping (with command strip and flags -S -p) in  /nix/store/ik7rv40y4d6m23payjxzp40r7gz9d1rm-python3.13-colanderalchemy-0.3.4/lib
python3.13-colanderalchemy> shrinking RPATHs of ELF executables and libraries in /nix/store/5nwyy7irq86b8frffvcsvd8c2wk41i02-python3.13-colanderalchemy-0.3.4-dist
python3.13-colanderalchemy> checking for references to /build/ in /nix/store/5nwyy7irq86b8frffvcsvd8c2wk41i02-python3.13-colanderalchemy-0.3.4-dist...
python3.13-colanderalchemy> patching script interpreter paths in /nix/store/5nwyy7irq86b8frffvcsvd8c2wk41i02-python3.13-colanderalchemy-0.3.4-dist
python3.13-colanderalchemy> Executing pythonRemoveTestsDir
python3.13-colanderalchemy> Finished executing pythonRemoveTestsDir
python3.13-colanderalchemy> Running phase: pythonCatchConflictsPhase
python3.13-colanderalchemy> Running phase: pythonRemoveBinBytecodePhase
python3.13-colanderalchemy> Running phase: pythonImportsCheckPhase
python3.13-colanderalchemy> Executing pythonImportsCheckPhase
```
