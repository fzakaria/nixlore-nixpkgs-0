From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pushbullet-py: correct src.pname
Date: Tue, 23 Dec 2025 02:43:14 +0000
Message-ID: <473337.c3684846799@nixpkgs.nixlore.dev>
In-Reply-To: <473337@nixpkgs.nixlore.dev>
References: <473337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473337#issuecomment-3684846799
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473337
- Attribute: `python3Packages.pushbullet-py`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pushbullet-py.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/rac1szad69xxdi2fk4jvnmbdrhycwylz-pushbullet.py-0.12.0.tar.gz.drv
building '/nix/store/rac1szad69xxdi2fk4jvnmbdrhycwylz-pushbullet.py-0.12.0.tar.gz.drv'...
pushbullet.py> structuredAttrs is enabled
pushbullet.py> 
pushbullet.py> trying https://files.pythonhosted.org/packages/source/p/pushbullet.py/pushbullet.py-0.12.0.tar.gz
pushbullet.py>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
pushbullet.py>                                  Dload  Upload   Total   Spent    Left  Speed
pushbullet.py>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
pushbullet.py> 100 23769 100 23769   0     0 53638     0  --:--:-- --:--:-- --:--:-- 53638

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pushbullet-py'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pushbullet-py> creating build/bdist.linux-x86_64/wheel/pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/__init__.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/__version__.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/_compat.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/channel.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/chat.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/device.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/errors.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/filetype.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/helpers.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/listener.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> copying build/lib/pushbullet/pushbullet.py -> build/bdist.linux-x86_64/wheel/./pushbullet
python3.13-pushbullet-py> running install_egg_info
python3.13-pushbullet-py> running egg_info
python3.13-pushbullet-py> writing pushbullet.py.egg-info/PKG-INFO
python3.13-pushbullet-py> writing dependency_links to pushbullet.py.egg-info/dependency_links.txt
python3.13-pushbullet-py> writing requirements to pushbullet.py.egg-info/requires.txt
python3.13-pushbullet-py> writing top-level names to pushbullet.py.egg-info/top_level.txt
python3.13-pushbullet-py> reading manifest file 'pushbullet.py.egg-info/SOURCES.txt'
python3.13-pushbullet-py> reading manifest template 'MANIFEST.in'
python3.13-pushbullet-py> warning: no files found matching 'readme.rst'
python3.13-pushbullet-py> warning: no previously-included files matching '__pycache__' found anywhere in distribution
python3.13-pushbullet-py> warning: no previously-included files matching '*.py[co]' found anywhere in distribution
python3.13-pushbullet-py> adding license file 'LICENSE'
python3.13-pushbullet-py> writing manifest file 'pushbullet.py.egg-info/SOURCES.txt'
python3.13-pushbullet-py> Copying pushbullet.py.egg-info to build/bdist.linux-x86_64/wheel/./pushbullet.py-0.12.0-py3.13.egg-info
python3.13-pushbullet-py> running install_scripts
python3.13-pushbullet-py> creating build/bdist.linux-x86_64/wheel/pushbullet_py-0.12.0.dist-info/WHEEL
python3.13-pushbullet-py> creating '/build/pushbullet.py-0.12.0/dist/.tmp-j9lgiwfc/pushbullet_py-0.12.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-pushbullet-py> adding 'pushbullet/__init__.py'
python3.13-pushbullet-py> adding 'pushbullet/__version__.py'
python3.13-pushbullet-py> adding 'pushbullet/_compat.py'
python3.13-pushbullet-py> adding 'pushbullet/channel.py'
python3.13-pushbullet-py> adding 'pushbullet/chat.py'
python3.13-pushbullet-py> adding 'pushbullet/device.py'
python3.13-pushbullet-py> adding 'pushbullet/errors.py'
python3.13-pushbullet-py> adding 'pushbullet/filetype.py'
python3.13-pushbullet-py> adding 'pushbullet/helpers.py'
python3.13-pushbullet-py> adding 'pushbullet/listener.py'
python3.13-pushbullet-py> adding 'pushbullet/pushbullet.py'
python3.13-pushbullet-py> adding 'pushbullet_py-0.12.0.dist-info/licenses/LICENSE'
python3.13-pushbullet-py> adding 'pushbullet_py-0.12.0.dist-info/METADATA'
python3.13-pushbullet-py> adding 'pushbullet_py-0.12.0.dist-info/WHEEL'
python3.13-pushbullet-py> adding 'pushbullet_py-0.12.0.dist-info/top_level.txt'
python3.13-pushbullet-py> adding 'pushbullet_py-0.12.0.dist-info/RECORD'
python3.13-pushbullet-py> removing build/bdist.linux-x86_64/wheel
python3.13-pushbullet-py> Successfully built pushbullet_py-0.12.0-py2.py3-none-any.whl
python3.13-pushbullet-py> Finished creating a wheel...
python3.13-pushbullet-py> Finished executing pypaBuildPhase
python3.13-pushbullet-py> Running phase: pythonRuntimeDepsCheckHook
python3.13-pushbullet-py> Executing pythonRuntimeDepsCheck
python3.13-pushbullet-py> Checking runtime dependencies for pushbullet_py-0.12.0-py2.py3-none-any.whl
python3.13-pushbullet-py> Finished executing pythonRuntimeDepsCheck
python3.13-pushbullet-py> Running phase: installPhase
python3.13-pushbullet-py> Executing pypaInstallPhase
python3.13-pushbullet-py> Successfully installed pushbullet_py-0.12.0-py2.py3-none-any.whl
python3.13-pushbullet-py> Finished executing pypaInstallPhase
python3.13-pushbullet-py> Running phase: pythonOutputDistPhase
python3.13-pushbullet-py> Executing pythonOutputDistPhase
python3.13-pushbullet-py> Finished executing pythonOutputDistPhase
python3.13-pushbullet-py> Running phase: fixupPhase
python3.13-pushbullet-py> shrinking RPATHs of ELF executables and libraries in /nix/store/9ma2ngzfpp732n2pnm9xk1gxjw6v5q5c-python3.13-pushbullet-py-0.12.0
python3.13-pushbullet-py> checking for references to /build/ in /nix/store/9ma2ngzfpp732n2pnm9xk1gxjw6v5q5c-python3.13-pushbullet-py-0.12.0...
python3.13-pushbullet-py> patching script interpreter paths in /nix/store/9ma2ngzfpp732n2pnm9xk1gxjw6v5q5c-python3.13-pushbullet-py-0.12.0
python3.13-pushbullet-py> stripping (with command strip and flags -S -p) in  /nix/store/9ma2ngzfpp732n2pnm9xk1gxjw6v5q5c-python3.13-pushbullet-py-0.12.0/lib
python3.13-pushbullet-py> shrinking RPATHs of ELF executables and libraries in /nix/store/5fch3gdmby493611pr1ppdis61fv6c6y-python3.13-pushbullet-py-0.12.0-dist
python3.13-pushbullet-py> checking for references to /build/ in /nix/store/5fch3gdmby493611pr1ppdis61fv6c6y-python3.13-pushbullet-py-0.12.0-dist...
python3.13-pushbullet-py> patching script interpreter paths in /nix/store/5fch3gdmby493611pr1ppdis61fv6c6y-python3.13-pushbullet-py-0.12.0-dist
python3.13-pushbullet-py> Executing pythonRemoveTestsDir
python3.13-pushbullet-py> Finished executing pythonRemoveTestsDir
python3.13-pushbullet-py> Running phase: installCheckPhase
python3.13-pushbullet-py> no Makefile or custom installCheckPhase, doing nothing
python3.13-pushbullet-py> Running phase: pythonCatchConflictsPhase
python3.13-pushbullet-py> Running phase: pythonRemoveBinBytecodePhase
python3.13-pushbullet-py> Running phase: pythonImportsCheckPhase
python3.13-pushbullet-py> Executing pythonImportsCheckPhase
python3.13-pushbullet-py> Running phase: pytestCheckPhase
python3.13-pushbullet-py> Executing pytestCheckPhase
python3.13-pushbullet-py> pytest flags: -m pytest -k not\ \(test_auth_fail\)\ and\ not\ \(test_auth_success\)\ and\ not\ \(test_decryption\)\ and\ not\ \(test_new_device_ok\)\ and\ not\ \(test_new_chat_ok\)
python3.13-pushbullet-py> ============================= test session starts ==============================
python3.13-pushbullet-py> platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
python3.13-pushbullet-py> rootdir: /build/pushbullet.py-0.12.0
python3.13-pushbullet-py> configfile: pyproject.toml
python3.13-pushbullet-py> collected 69 items / 5 deselected / 64 selected                                
python3.13-pushbullet-py> 
python3.13-pushbullet-py> tests/test_channels.py ......                                            [  9%]
python3.13-pushbullet-py> tests/test_chats.py ..                                                   [ 12%]
python3.13-pushbullet-py> tests/test_client.py ....                                                [ 18%]
python3.13-pushbullet-py> tests/test_client_init.py .......                                        [ 29%]
python3.13-pushbullet-py> tests/test_client_operations.py ....................                     [ 60%]
python3.13-pushbullet-py> tests/test_client_push.py .............                                  [ 81%]
python3.13-pushbullet-py> tests/test_devices.py .......                                            [ 92%]
python3.13-pushbullet-py> tests/test_e2e.py ..                                                     [ 95%]
python3.13-pushbullet-py> tests/test_filetypes.py ..                                               [ 98%]
python3.13-pushbullet-py> tests/test_listener.py .                                                 [100%]
python3.13-pushbullet-py> 
python3.13-pushbullet-py> ======================= 64 passed, 5 deselected in 0.25s =======================
python3.13-pushbullet-py> Finished executing pytestCheckPhase
python3.13-pushbullet-py> Running phase: pytestcachePhase
python3.13-pushbullet-py> Running phase: pytestRemoveBytecodePhase
```
