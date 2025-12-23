From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyasn: correct datasrc hash
Date: Tue, 23 Dec 2025 00:16:47 +0000
Message-ID: <470174.c3684616960@nixpkgs.nixlore.dev>
In-Reply-To: <470174@nixpkgs.nixlore.dev>
References: <470174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470174#issuecomment-3684616960
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #470174
- Attribute: `python3Packages.pyasn`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; }).python3Packages.pyasn.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/hws0zdbn6bsqcq9b632rw70d0494qagc-pyasn-1.6.2.tar.gz.drv
building '/nix/store/hws0zdbn6bsqcq9b632rw70d0494qagc-pyasn-1.6.2.tar.gz.drv'...
pyasn> structuredAttrs is enabled
pyasn> 
pyasn> trying https://files.pythonhosted.org/packages/source/p/pyasn/pyasn-1.6.2.tar.gz
pyasn>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
pyasn>                                  Dload  Upload   Total   Spent    Left  Speed
pyasn>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
pyasn> 100 49132 100 49132   0     0 330274     0  --:--:-- --:--:-- --:--:-- 330274

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; }).python3Packages.pyasn'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pyasn> creating build/scripts-3.13
python3.13-pyasn> copying and adjusting pyasn-utils/pyasn_util_asnames.py -> build/scripts-3.13
python3.13-pyasn> copying and adjusting pyasn-utils/pyasn_util_convert.py -> build/scripts-3.13
python3.13-pyasn> copying and adjusting pyasn-utils/pyasn_util_download.py -> build/scripts-3.13
python3.13-pyasn> changing mode of build/scripts-3.13/pyasn_util_asnames.py from 644 to 755
python3.13-pyasn> changing mode of build/scripts-3.13/pyasn_util_convert.py from 644 to 755
python3.13-pyasn> changing mode of build/scripts-3.13/pyasn_util_download.py from 644 to 755
python3.13-pyasn> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
python3.13-pyasn> !!
python3.13-pyasn> 
python3.13-pyasn>         ********************************************************************************
python3.13-pyasn>         Please avoid running ``setup.py`` directly.
python3.13-pyasn>         Instead, use pypa/build, pypa/installer or other
python3.13-pyasn>         standards-based tools.
python3.13-pyasn> 
python3.13-pyasn>         This deprecation is overdue, please update your project and remove deprecated
python3.13-pyasn>         calls to avoid build errors in the future.
python3.13-pyasn> 
python3.13-pyasn>         See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
python3.13-pyasn>         ********************************************************************************
python3.13-pyasn> 
python3.13-pyasn> !!
python3.13-pyasn>   self.initialize_options()
python3.13-pyasn> installing to build/bdist.linux-x86_64/wheel
python3.13-pyasn> running install
python3.13-pyasn> running install_lib
python3.13-pyasn> creating build/bdist.linux-x86_64/wheel
python3.13-pyasn> creating build/bdist.linux-x86_64/wheel/pyasn
python3.13-pyasn> copying build/lib.linux-x86_64-cpython-313/pyasn/__init__.py -> build/bdist.linux-x86_64/wheel/./pyasn
python3.13-pyasn> copying build/lib.linux-x86_64-cpython-313/pyasn/_version.py -> build/bdist.linux-x86_64/wheel/./pyasn
python3.13-pyasn> copying build/lib.linux-x86_64-cpython-313/pyasn/mrtx.py -> build/bdist.linux-x86_64/wheel/./pyasn
python3.13-pyasn> copying build/lib.linux-x86_64-cpython-313/pyasn/pyasn_radix.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/./pyasn
python3.13-pyasn> running install_egg_info
python3.13-pyasn> running egg_info
python3.13-pyasn> writing pyasn.egg-info/PKG-INFO
python3.13-pyasn> writing dependency_links to pyasn.egg-info/dependency_links.txt
python3.13-pyasn> writing requirements to pyasn.egg-info/requires.txt
python3.13-pyasn> writing top-level names to pyasn.egg-info/top_level.txt
python3.13-pyasn> reading manifest file 'pyasn.egg-info/SOURCES.txt'
python3.13-pyasn> reading manifest template 'MANIFEST.in'
python3.13-pyasn> adding license file 'LICENSE'
python3.13-pyasn> writing manifest file 'pyasn.egg-info/SOURCES.txt'
python3.13-pyasn> Copying pyasn.egg-info to build/bdist.linux-x86_64/wheel/./pyasn-1.6.2-py3.13.egg-info
python3.13-pyasn> running install_scripts
python3.13-pyasn> creating build/bdist.linux-x86_64/wheel/pyasn-1.6.2.data/scripts
python3.13-pyasn> copying build/scripts-3.13/pyasn_util_asnames.py -> build/bdist.linux-x86_64/wheel/pyasn-1.6.2.data/scripts
python3.13-pyasn> copying build/scripts-3.13/pyasn_util_convert.py -> build/bdist.linux-x86_64/wheel/pyasn-1.6.2.data/scripts
python3.13-pyasn> copying build/scripts-3.13/pyasn_util_download.py -> build/bdist.linux-x86_64/wheel/pyasn-1.6.2.data/scripts
python3.13-pyasn> changing mode of build/bdist.linux-x86_64/wheel/pyasn-1.6.2.data/scripts/pyasn_util_asnames.py to 755
python3.13-pyasn> changing mode of build/bdist.linux-x86_64/wheel/pyasn-1.6.2.data/scripts/pyasn_util_convert.py to 755
python3.13-pyasn> changing mode of build/bdist.linux-x86_64/wheel/pyasn-1.6.2.data/scripts/pyasn_util_download.py to 755
python3.13-pyasn> creating build/bdist.linux-x86_64/wheel/pyasn-1.6.2.dist-info/WHEEL
python3.13-pyasn> creating 'dist/pyasn-1.6.2-cp313-cp313-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-pyasn> adding 'pyasn/__init__.py'
python3.13-pyasn> adding 'pyasn/_version.py'
python3.13-pyasn> adding 'pyasn/mrtx.py'
python3.13-pyasn> adding 'pyasn/pyasn_radix.cpython-313-x86_64-linux-gnu.so'
python3.13-pyasn> adding 'pyasn-1.6.2.data/scripts/pyasn_util_asnames.py'
python3.13-pyasn> adding 'pyasn-1.6.2.data/scripts/pyasn_util_convert.py'
python3.13-pyasn> adding 'pyasn-1.6.2.data/scripts/pyasn_util_download.py'
python3.13-pyasn> adding 'pyasn-1.6.2.dist-info/licenses/LICENSE'
python3.13-pyasn> adding 'pyasn-1.6.2.dist-info/METADATA'
python3.13-pyasn> adding 'pyasn-1.6.2.dist-info/WHEEL'
python3.13-pyasn> adding 'pyasn-1.6.2.dist-info/top_level.txt'
python3.13-pyasn> adding 'pyasn-1.6.2.dist-info/RECORD'
python3.13-pyasn> removing build/bdist.linux-x86_64/wheel
python3.13-pyasn> Finished executing setuptoolsBuildPhase
python3.13-pyasn> Running phase: installPhase
python3.13-pyasn> Executing pypaInstallPhase
python3.13-pyasn> /nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2/lib/python3.13/site-packages/pyasn/__init__.py:231: SyntaxWarning: invalid escape sequence '\.'
python3.13-pyasn>   pattern = re.compile("^[AS]|[as]|[aS]|[As]][0-9]*(\.)?[0-9]+")
python3.13-pyasn> /nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2/lib/python3.13/site-packages/pyasn/__init__.py:231: SyntaxWarning: invalid escape sequence '\.'
python3.13-pyasn>   pattern = re.compile("^[AS]|[as]|[aS]|[As]][0-9]*(\.)?[0-9]+")
python3.13-pyasn> Successfully installed pyasn-1.6.2-cp313-cp313-linux_x86_64.whl
python3.13-pyasn> Finished executing pypaInstallPhase
python3.13-pyasn> Running phase: pythonOutputDistPhase
python3.13-pyasn> Executing pythonOutputDistPhase
python3.13-pyasn> Finished executing pythonOutputDistPhase
python3.13-pyasn> Running phase: fixupPhase
python3.13-pyasn> shrinking RPATHs of ELF executables and libraries in /nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2
python3.13-pyasn> shrinking /nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2/lib/python3.13/site-packages/pyasn/pyasn_radix.cpython-313-x86_64-linux-gnu.so
python3.13-pyasn> checking for references to /build/ in /nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2...
python3.13-pyasn> patching script interpreter paths in /nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2
python3.13-pyasn> stripping (with command strip and flags -S -p) in  /nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2/lib /nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2/bin
python3.13-pyasn> shrinking RPATHs of ELF executables and libraries in /nix/store/967kpg79nzidyvgn60qip9rilqdbnzvr-python3.13-pyasn-1.6.2-dist
python3.13-pyasn> checking for references to /build/ in /nix/store/967kpg79nzidyvgn60qip9rilqdbnzvr-python3.13-pyasn-1.6.2-dist...
python3.13-pyasn> patching script interpreter paths in /nix/store/967kpg79nzidyvgn60qip9rilqdbnzvr-python3.13-pyasn-1.6.2-dist
python3.13-pyasn> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pyasn> wrapping `/nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2/bin/pyasn_util_asnames.py'...
python3.13-pyasn> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pyasn> wrapping `/nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2/bin/pyasn_util_convert.py'...
python3.13-pyasn> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pyasn> wrapping `/nix/store/vb4pflhvmyc1z5xghm2bcwmx34dmlyqf-python3.13-pyasn-1.6.2/bin/pyasn_util_download.py'...
python3.13-pyasn> Executing pythonRemoveTestsDir
python3.13-pyasn> Finished executing pythonRemoveTestsDir
python3.13-pyasn> Running phase: pythonCatchConflictsPhase
python3.13-pyasn> Running phase: pythonRemoveBinBytecodePhase
python3.13-pyasn> Running phase: pythonImportsCheckPhase
python3.13-pyasn> Executing pythonImportsCheckPhase
python3.13-pyasn> Check whether the following modules can be imported: pyasn
```
