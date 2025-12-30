From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awslambdaric: fix src hash
Date: Tue, 30 Dec 2025 21:29:56 +0000
Message-ID: <475420.c3700605575@nixpkgs.nixlore.dev>
In-Reply-To: <475420@nixpkgs.nixlore.dev>
References: <475420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475420#issuecomment-3700605575
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475420
- Attribute: `python3Packages.awslambdaric`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; python3Packages.awslambdaric.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/xdjc30d40w0x6s2ha3aqy2kvc4fa20q8-source.drv
building '/nix/store/xdjc30d40w0x6s2ha3aqy2kvc4fa20q8-source.drv'...
structuredAttrs is enabled

trying https://github.com/aws/aws-lambda-python-runtime-interface-client/archive/refs/tags/3.1.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100  9577k   0  9577k   0     0  8351k     0  --:--:--  0:00:01 --:--:--  8351k
unpacking source archive /build/download.tar.gz
/nix/store/27f5k4yinm675zqdyxwh46kvwigpdxak-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.awslambdaric'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-awslambdaric> running install_lib
python3.13-awslambdaric> creating build/bdist.linux-x86_64/wheel
python3.13-awslambdaric> creating build/bdist.linux-x86_64/wheel/awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/__init__.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/__main__.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/bootstrap.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/lambda_context.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/lambda_literals.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/lambda_runtime_client.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/lambda_runtime_exception.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/lambda_runtime_hooks_runner.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/lambda_runtime_log_utils.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/awslambdaric/lambda_runtime_marshaller.py -> build/bdist.linux-x86_64/wheel/./awslambdaric
python3.13-awslambdaric> copying build/lib.linux-x86_64-cpython-313/runtime_client.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/.
python3.13-awslambdaric> running install_egg_info
python3.13-awslambdaric> running egg_info
python3.13-awslambdaric> writing awslambdaric.egg-info/PKG-INFO
python3.13-awslambdaric> writing dependency_links to awslambdaric.egg-info/dependency_links.txt
python3.13-awslambdaric> writing requirements to awslambdaric.egg-info/requires.txt
python3.13-awslambdaric> writing top-level names to awslambdaric.egg-info/top_level.txt
python3.13-awslambdaric> reading manifest file 'awslambdaric.egg-info/SOURCES.txt'
python3.13-awslambdaric> reading manifest template 'MANIFEST.in'
python3.13-awslambdaric> adding license file 'LICENSE'
python3.13-awslambdaric> adding license file 'NOTICE'
python3.13-awslambdaric> writing manifest file 'awslambdaric.egg-info/SOURCES.txt'
python3.13-awslambdaric> Copying awslambdaric.egg-info to build/bdist.linux-x86_64/wheel/./awslambdaric-3.1.1-py3.13.egg-info
python3.13-awslambdaric> running install_scripts
python3.13-awslambdaric> creating build/bdist.linux-x86_64/wheel/awslambdaric-3.1.1.dist-info/WHEEL
python3.13-awslambdaric> creating '/build/source/dist/.tmp-r5r6_lwo/awslambdaric-3.1.1-cp313-cp313-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-awslambdaric> adding 'runtime_client.cpython-313-x86_64-linux-gnu.so'
python3.13-awslambdaric> adding 'awslambdaric/__init__.py'
python3.13-awslambdaric> adding 'awslambdaric/__main__.py'
python3.13-awslambdaric> adding 'awslambdaric/bootstrap.py'
python3.13-awslambdaric> adding 'awslambdaric/lambda_context.py'
python3.13-awslambdaric> adding 'awslambdaric/lambda_literals.py'
python3.13-awslambdaric> adding 'awslambdaric/lambda_runtime_client.py'
python3.13-awslambdaric> adding 'awslambdaric/lambda_runtime_exception.py'
python3.13-awslambdaric> adding 'awslambdaric/lambda_runtime_hooks_runner.py'
python3.13-awslambdaric> adding 'awslambdaric/lambda_runtime_log_utils.py'
python3.13-awslambdaric> adding 'awslambdaric/lambda_runtime_marshaller.py'
python3.13-awslambdaric> adding 'awslambdaric-3.1.1.dist-info/licenses/LICENSE'
python3.13-awslambdaric> adding 'awslambdaric-3.1.1.dist-info/licenses/NOTICE'
python3.13-awslambdaric> adding 'awslambdaric-3.1.1.dist-info/METADATA'
python3.13-awslambdaric> adding 'awslambdaric-3.1.1.dist-info/WHEEL'
python3.13-awslambdaric> adding 'awslambdaric-3.1.1.dist-info/top_level.txt'
python3.13-awslambdaric> adding 'awslambdaric-3.1.1.dist-info/RECORD'
python3.13-awslambdaric> removing build/bdist.linux-x86_64/wheel
python3.13-awslambdaric> Successfully built awslambdaric-3.1.1-cp313-cp313-linux_x86_64.whl
python3.13-awslambdaric> Finished creating a wheel...
python3.13-awslambdaric> Finished executing pypaBuildPhase
python3.13-awslambdaric> buildPhase completed in 2 minutes 16 seconds
python3.13-awslambdaric> Running phase: pythonRuntimeDepsCheckHook
python3.13-awslambdaric> Executing pythonRuntimeDepsCheck
python3.13-awslambdaric> Checking runtime dependencies for awslambdaric-3.1.1-cp313-cp313-linux_x86_64.whl
python3.13-awslambdaric> Finished executing pythonRuntimeDepsCheck
python3.13-awslambdaric> Running phase: installPhase
python3.13-awslambdaric> Executing pypaInstallPhase
python3.13-awslambdaric> Successfully installed awslambdaric-3.1.1-cp313-cp313-linux_x86_64.whl
python3.13-awslambdaric> Finished executing pypaInstallPhase
python3.13-awslambdaric> Running phase: pythonOutputDistPhase
python3.13-awslambdaric> Executing pythonOutputDistPhase
python3.13-awslambdaric> Finished executing pythonOutputDistPhase
python3.13-awslambdaric> Running phase: fixupPhase
python3.13-awslambdaric> shrinking RPATHs of ELF executables and libraries in /nix/store/2g1pqmqbfvpslp3x10c4haapl8b3xwwc-python3.13-awslambdaric-3.1.1
python3.13-awslambdaric> shrinking /nix/store/2g1pqmqbfvpslp3x10c4haapl8b3xwwc-python3.13-awslambdaric-3.1.1/lib/python3.13/site-packages/runtime_client.cpython-313-x86_64-linux-gnu.so
python3.13-awslambdaric> checking for references to /build/ in /nix/store/2g1pqmqbfvpslp3x10c4haapl8b3xwwc-python3.13-awslambdaric-3.1.1...
python3.13-awslambdaric> patching script interpreter paths in /nix/store/2g1pqmqbfvpslp3x10c4haapl8b3xwwc-python3.13-awslambdaric-3.1.1
python3.13-awslambdaric> stripping (with command strip and flags -S -p) in  /nix/store/2g1pqmqbfvpslp3x10c4haapl8b3xwwc-python3.13-awslambdaric-3.1.1/lib
python3.13-awslambdaric> shrinking RPATHs of ELF executables and libraries in /nix/store/7q34d7pz2nb4n9149ja59fiwh1w7ix77-python3.13-awslambdaric-3.1.1-dist
python3.13-awslambdaric> checking for references to /build/ in /nix/store/7q34d7pz2nb4n9149ja59fiwh1w7ix77-python3.13-awslambdaric-3.1.1-dist...
python3.13-awslambdaric> patching script interpreter paths in /nix/store/7q34d7pz2nb4n9149ja59fiwh1w7ix77-python3.13-awslambdaric-3.1.1-dist
python3.13-awslambdaric> Executing pythonRemoveTestsDir
python3.13-awslambdaric> Finished executing pythonRemoveTestsDir
python3.13-awslambdaric> Running phase: installCheckPhase
python3.13-awslambdaric> no Makefile or custom installCheckPhase, doing nothing
python3.13-awslambdaric> Running phase: pythonCatchConflictsPhase
python3.13-awslambdaric> Running phase: pythonRemoveBinBytecodePhase
python3.13-awslambdaric> Running phase: pythonImportsCheckPhase
python3.13-awslambdaric> Executing pythonImportsCheckPhase
python3.13-awslambdaric> Check whether the following modules can be imported: awslambdaric runtime_client
python3.13-awslambdaric> Running phase: pytestCheckPhase
python3.13-awslambdaric> Executing pytestCheckPhase
python3.13-awslambdaric> pytest flags: -m pytest
python3.13-awslambdaric> ============================= test session starts ==============================
python3.13-awslambdaric> platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
python3.13-awslambdaric> rootdir: /build/source
python3.13-awslambdaric> collected 99 items                                                             
python3.13-awslambdaric> 
python3.13-awslambdaric> tests/test_bootstrap.py ................................................ [ 48%]
python3.13-awslambdaric> ..........                                                               [ 58%]
python3.13-awslambdaric> tests/test_lambda_context.py .........                                   [ 67%]
python3.13-awslambdaric> tests/test_lambda_runtime_client.py ....................                 [ 87%]
python3.13-awslambdaric> tests/test_lambda_runtime_marshaller.py .........                        [ 96%]
python3.13-awslambdaric> tests/test_main.py .                                                     [ 97%]
python3.13-awslambdaric> tests/test_runtime_hooks.py ..                                           [100%]
python3.13-awslambdaric> 
python3.13-awslambdaric> ============================== 99 passed in 0.60s ==============================
python3.13-awslambdaric> Finished executing pytestCheckPhase
python3.13-awslambdaric> Running phase: pytestcachePhase
python3.13-awslambdaric> Running phase: pytestRemoveBytecodePhase
```
