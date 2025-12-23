From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nad-reciever: replace src.rev with src.tag
Date: Tue, 23 Dec 2025 03:20:06 +0000
Message-ID: <473328.c3684931657@nixpkgs.nixlore.dev>
In-Reply-To: <473328@nixpkgs.nixlore.dev>
References: <473328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473328#issuecomment-3684931657
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473328
- Attribute: `python3Packages.nad-receiver`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.nad-receiver.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/78vn1ahqxcvmwf5a0l359r1nakl2azyw-source.drv
building '/nix/store/78vn1ahqxcvmwf5a0l359r1nakl2azyw-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/joopert/nad_receiver/archive/refs/tags/0.3.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  9223   0  9223   0     0 21302     0  --:--:-- --:--:-- --:--:-- 21302
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.nad-receiver'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-nad-receiver>         By 2026-Mar-03, you need to update your project and remove deprecated calls
python3.13-nad-receiver>         or your builds will no longer be supported.
python3.13-nad-receiver> 
python3.13-nad-receiver>         See https://setuptools.pypa.io/en/latest/userguide/declarative_config.html for details.
python3.13-nad-receiver>         ********************************************************************************
python3.13-nad-receiver> 
python3.13-nad-receiver> !!
python3.13-nad-receiver>   opt = self._enforce_underscore(opt, section)
python3.13-nad-receiver> running bdist_wheel
python3.13-nad-receiver> running build
python3.13-nad-receiver> running build_py
python3.13-nad-receiver> creating build/lib/nad_receiver
python3.13-nad-receiver> copying nad_receiver/__init__.py -> build/lib/nad_receiver
python3.13-nad-receiver> copying nad_receiver/nad_commands.py -> build/lib/nad_receiver
python3.13-nad-receiver> copying nad_receiver/nad_fake_transport.py -> build/lib/nad_receiver
python3.13-nad-receiver> copying nad_receiver/nad_transport.py -> build/lib/nad_receiver
python3.13-nad-receiver> installing to build/bdist.linux-x86_64/wheel
python3.13-nad-receiver> running install
python3.13-nad-receiver> running install_lib
python3.13-nad-receiver> creating build/bdist.linux-x86_64/wheel
python3.13-nad-receiver> creating build/bdist.linux-x86_64/wheel/nad_receiver
python3.13-nad-receiver> copying build/lib/nad_receiver/__init__.py -> build/bdist.linux-x86_64/wheel/./nad_receiver
python3.13-nad-receiver> copying build/lib/nad_receiver/nad_commands.py -> build/bdist.linux-x86_64/wheel/./nad_receiver
python3.13-nad-receiver> copying build/lib/nad_receiver/nad_fake_transport.py -> build/bdist.linux-x86_64/wheel/./nad_receiver
python3.13-nad-receiver> copying build/lib/nad_receiver/nad_transport.py -> build/bdist.linux-x86_64/wheel/./nad_receiver
python3.13-nad-receiver> running install_egg_info
python3.13-nad-receiver> running egg_info
python3.13-nad-receiver> writing nad_receiver.egg-info/PKG-INFO
python3.13-nad-receiver> writing dependency_links to nad_receiver.egg-info/dependency_links.txt
python3.13-nad-receiver> writing requirements to nad_receiver.egg-info/requires.txt
python3.13-nad-receiver> writing top-level names to nad_receiver.egg-info/top_level.txt
python3.13-nad-receiver> reading manifest file 'nad_receiver.egg-info/SOURCES.txt'
python3.13-nad-receiver> adding license file 'LICENSE'
python3.13-nad-receiver> writing manifest file 'nad_receiver.egg-info/SOURCES.txt'
python3.13-nad-receiver> Copying nad_receiver.egg-info to build/bdist.linux-x86_64/wheel/./nad_receiver-0.3.0-py3.13.egg-info
python3.13-nad-receiver> running install_scripts
python3.13-nad-receiver> creating build/bdist.linux-x86_64/wheel/nad_receiver-0.3.0.dist-info/WHEEL
python3.13-nad-receiver> creating '/build/source/dist/.tmp-o3py8d9u/nad_receiver-0.3.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-nad-receiver> adding 'nad_receiver/__init__.py'
python3.13-nad-receiver> adding 'nad_receiver/nad_commands.py'
python3.13-nad-receiver> adding 'nad_receiver/nad_fake_transport.py'
python3.13-nad-receiver> adding 'nad_receiver/nad_transport.py'
python3.13-nad-receiver> adding 'nad_receiver-0.3.0.dist-info/licenses/LICENSE'
python3.13-nad-receiver> adding 'nad_receiver-0.3.0.dist-info/METADATA'
python3.13-nad-receiver> adding 'nad_receiver-0.3.0.dist-info/WHEEL'
python3.13-nad-receiver> adding 'nad_receiver-0.3.0.dist-info/top_level.txt'
python3.13-nad-receiver> adding 'nad_receiver-0.3.0.dist-info/zip-safe'
python3.13-nad-receiver> adding 'nad_receiver-0.3.0.dist-info/RECORD'
python3.13-nad-receiver> removing build/bdist.linux-x86_64/wheel
python3.13-nad-receiver> Successfully built nad_receiver-0.3.0-py3-none-any.whl
python3.13-nad-receiver> Finished creating a wheel...
python3.13-nad-receiver> Finished executing pypaBuildPhase
python3.13-nad-receiver> Running phase: pythonRuntimeDepsCheckHook
python3.13-nad-receiver> Executing pythonRuntimeDepsCheck
python3.13-nad-receiver> Checking runtime dependencies for nad_receiver-0.3.0-py3-none-any.whl
python3.13-nad-receiver> Finished executing pythonRuntimeDepsCheck
python3.13-nad-receiver> Running phase: installPhase
python3.13-nad-receiver> Executing pypaInstallPhase
python3.13-nad-receiver> Successfully installed nad_receiver-0.3.0-py3-none-any.whl
python3.13-nad-receiver> Finished executing pypaInstallPhase
python3.13-nad-receiver> Running phase: pythonOutputDistPhase
python3.13-nad-receiver> Executing pythonOutputDistPhase
python3.13-nad-receiver> Finished executing pythonOutputDistPhase
python3.13-nad-receiver> Running phase: fixupPhase
python3.13-nad-receiver> shrinking RPATHs of ELF executables and libraries in /nix/store/49lil7y09jx8h06mv4z6a1pb39biy1mq-python3.13-nad-receiver-0.3.0
python3.13-nad-receiver> checking for references to /build/ in /nix/store/49lil7y09jx8h06mv4z6a1pb39biy1mq-python3.13-nad-receiver-0.3.0...
python3.13-nad-receiver> patching script interpreter paths in /nix/store/49lil7y09jx8h06mv4z6a1pb39biy1mq-python3.13-nad-receiver-0.3.0
python3.13-nad-receiver> stripping (with command strip and flags -S -p) in  /nix/store/49lil7y09jx8h06mv4z6a1pb39biy1mq-python3.13-nad-receiver-0.3.0/lib
python3.13-nad-receiver> shrinking RPATHs of ELF executables and libraries in /nix/store/xqh30x8wsi42rx1dm6hrc828n44mjiz8-python3.13-nad-receiver-0.3.0-dist
python3.13-nad-receiver> checking for references to /build/ in /nix/store/xqh30x8wsi42rx1dm6hrc828n44mjiz8-python3.13-nad-receiver-0.3.0-dist...
python3.13-nad-receiver> patching script interpreter paths in /nix/store/xqh30x8wsi42rx1dm6hrc828n44mjiz8-python3.13-nad-receiver-0.3.0-dist
python3.13-nad-receiver> Executing pythonRemoveTestsDir
python3.13-nad-receiver> Finished executing pythonRemoveTestsDir
python3.13-nad-receiver> Running phase: installCheckPhase
python3.13-nad-receiver> no Makefile or custom installCheckPhase, doing nothing
python3.13-nad-receiver> Running phase: pythonCatchConflictsPhase
python3.13-nad-receiver> Running phase: pythonRemoveBinBytecodePhase
python3.13-nad-receiver> Running phase: pythonImportsCheckPhase
python3.13-nad-receiver> Executing pythonImportsCheckPhase
python3.13-nad-receiver> Check whether the following modules can be imported: nad_receiver
python3.13-nad-receiver> Running phase: pytestCheckPhase
python3.13-nad-receiver> Executing pytestCheckPhase
python3.13-nad-receiver> pytest flags: -m pytest
python3.13-nad-receiver> ============================= test session starts ==============================
python3.13-nad-receiver> platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
python3.13-nad-receiver> rootdir: /build/source
python3.13-nad-receiver> collected 1 item                                                               
python3.13-nad-receiver> 
python3.13-nad-receiver> tests/test_nad_protocol.py .                                             [100%]
python3.13-nad-receiver> 
python3.13-nad-receiver> =============================== warnings summary ===============================
python3.13-nad-receiver> nad_receiver/nad_transport.py:3
python3.13-nad-receiver>   /build/source/nad_receiver/nad_transport.py:3: DeprecationWarning: telnetlib was removed in Python 3.13. Please be aware that you are currently NOT using standard 'telnetlib', but instead a separately installed 'standard-telnetlib'.
python3.13-nad-receiver>     import telnetlib
python3.13-nad-receiver> 
python3.13-nad-receiver> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.13-nad-receiver> ========================= 1 passed, 1 warning in 0.04s =========================
python3.13-nad-receiver> Finished executing pytestCheckPhase
python3.13-nad-receiver> Running phase: pytestcachePhase
python3.13-nad-receiver> Running phase: pytestRemoveBytecodePhase
```
