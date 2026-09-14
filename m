From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: globus-cli
Date: Mon, 14 Sep 2026 10:15:27 +0000
Message-ID: <563159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563159
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A globus-cli

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345091794

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/yjr096pnmvk25i14kpid4h9j0pgfmrp1-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/toxfile.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4mglobus_cli-3.41.0-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/globus_cli-3.41.0...OK
Repacking wheel as ./globus_cli-3.41.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for globus_cli-3.41.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed globus_cli-3.41.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/0vclkczpmy04gfm3ww2z01zxhbrq2g36-globus-cli-3.41.0
checking for references to /build/ in /nix/store/0vclkczpmy04gfm3ww2z01zxhbrq2g36-globus-cli-3.41.0...
patching script interpreter paths in /nix/store/0vclkczpmy04gfm3ww2z01zxhbrq2g36-globus-cli-3.41.0
stripping (with command strip and flags -S -p) in /nix/store/0vclkczpmy04gfm3ww2z01zxhbrq2g36-globus-cli-3.41.0/lib /nix/store/0vclkczpmy04gfm3ww2z01zxhbrq2g36-globus-cli-3.41.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/w8gral9vkmdz6jxjyynfkrwywnr8xdij-globus-cli-3.41.0-dist
checking for references to /build/ in /nix/store/w8gral9vkmdz6jxjyynfkrwywnr8xdij-globus-cli-3.41.0-dist...
patching script interpreter paths in /nix/store/w8gral9vkmdz6jxjyynfkrwywnr8xdij-globus-cli-3.41.0-dist
Rewriting #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14 to #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7
wrapping `/nix/store/0vclkczpmy04gfm3ww2z01zxhbrq2g36-globus-cli-3.41.0/bin/globus'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 3.41.0 in the output of the command /nix/store/0vclkczpmy04gfm3ww2z01zxhbrq2g36-globus-cli-3.41.0/bin/globus version
Installed Version: 3.41.0
Failed to lookup latest version.
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --numprocesses=2
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: xdist-3.8.0, timeout-2.4.0
timeout: 3.0s
timeout method: signal
timeout func_only: False
2 workers [1093 items] [0m
[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [  6%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 13%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 19%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 26%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 32%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 39%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 46%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 52%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 59%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 65%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 72%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 79%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 85%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 92%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 98%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                            [100%][0m
=================================== FAILURES ===================================
[31m[1m_______________________ test_list_runs_filter_by_flow_id _______________________[0m
[gw0] linux -- Python 3.14.7 /nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14

run_line = <function run_line.<locals>.func at 0x7fffee889a60>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_list_runs_filter_by_flow_id[39;49;00m(run_line):[90m[39;49;00m
        meta = load_response([33m"[39;49;00m[33mflows.list_runs[39;49;00m[33m"[39;49;00m, case=[33m"[39;49;00m[33mfilter_flow_id[39;49;00m[33m"[39;49;00m).metadata[90m[39;49;00m
        flow_ids_to_use = meta[[33m"[39;49;00m[33mby_flow_id[39;49;00m[33m"[39;49;00m].keys()[90m[39;49;00m
    [90m[39;49;00m
        [90m# first test on each flow_id individually[39;49;00m[90m[39;49;00m
        [94mfor[39;49;00m flow_id [95min[39;49;00m flow_ids_to_use:[90m[39;49;00m
            expect_num_results = meta[[33m"[39;49;00m[33mby_flow_id[39;49;00m[33m"[39;49;00m][flow_id][[33m"[39;49;00m[33mnum[39;49;00m[33m"[39;49;00m][90m[39;49;00m
>           result = run_line([90m[39;49;00m
                [[33m"[39;49;00m[33mglobus[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mflows[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mrun[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mlist[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33m--filter-flow-id[39;49;00m[33m"[39;49;00m, flow_id][90m[39;49;00m
            )[90m[39;49;00m

[1m[31mtests/functional/flows/test_list_runs.py[0m:33: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

line = ['globus', 'flows', 'run', 'list', '--filter-flow-id', '56cd0724-ae78-11f1-bf3a-93d7b758e84e']
assert_exit_code = 0, stdin = None, search_stdout = None, search_stderr = None

    [0m    [94mdef[39;49;00m[90m [39;49;00m[92mfunc[39;49;00m([90m[39;49;00m
            line,[90m[39;49;00m
            assert_exit_code=[94m0[39;49;00m,[90m[39;49;00m
            stdin=[94mNone[39;49;00m,[90m[39;49;00m
            search_stdout=[94mNone[39;49;00m,[90m[39;49;00m
            search_stderr=[94mNone[39;49;00m,[90m[39;49;00m
        ):[90m[39;49;00m
            [94mfrom[39;49;00m[90m [39;49;00m[04m[96mglobus_cli[39;49;00m[90m [39;49;00m[94mimport[39;49;00m main[90m[39;49;00m
    [90m[39;49;00m
            [90m# split line into args and confirm line starts with "globus"[39;49;00m[90m[39;49;00m
            args = shlex.split(line) [94mif[39;49;00m [96misinstance[39;49;00m(line, [96mstr[39;49;00m) [94melse[39;49;00m line[90m[39;49;00m
            [94massert[39;49;00m args[[94m0[39;49;00m] == [33m"[39;49;00m[33mglobus[39;49;00m[33m"[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
            [90m# run the line. globus_cli.main is the "globus" part of the line[39;49;00m[90m[39;49;00m
            [90m# if we are expecting success (0), don't catch any exceptions.[39;49;00m[90m[39;49;00m
            result = cli_runner.invoke([90m[39;49;00m
                main, args[[94m1[39;49;00m:], [96minput[39;49;00m=stdin, catch_exceptions=[96mbool[39;49;00m(assert_exit_code)[90m[39;49;00m
            )[90m[39;49;00m
            [94mif[39;49;00m result.exit_code != assert_exit_code:[90m[39;49;00m
                formatted_network_calls = textwrap.indent([90m[39;49;00m
                    [33m"[39;49;00m[33m\n[39;49;00m[33m"[39;49;00m.join([90m[39;49;00m
                        [33mf[39;49;00m[33m"[39;49;00m[33m{[39;49;00mr.request.method[33m}[39;49;00m[33m [39;49;00m[33m{[39;49;00mr.request.url[33m}[39;49;00m[33m"[39;49;00m [94mfor[39;49;00m r [95min[39;49;00m responses.calls[90m[39;49;00m
                    )[90m[39;49;00m
                    [95mor[39;49;00m [33m"[39;49;00m[33m<none>[39;49;00m[33m"[39;49;00m,[90m[39;49;00m
                    [33m"[39;49;00m[33m  [39;49;00m[33m"[39;49;00m,[90m[39;49;00m
                )[90m[39;49;00m
                message = [33mf[39;49;00m[33m"""[39;49;00m[33m[39;49;00m
    [33mCliTest run_line exit_code assertion failed![39;49;00m[33m[39;49;00m
    [33mLine:[39;49;00m[33m[39;49;00m
    [33m  [39;49;00m[33m{[39;49;00mline[33m}[39;49;00m[33m[39;49;00m
    [33mexited with [39;49;00m[33m{[39;49;00mresult.exit_code[33m}[39;49;00m[33m when expecting [39;49;00m[33m{[39;49;00massert_exit_code[33m}[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33mstdout:[39;49;00m[33m[39;49;00m
    [33m{[39;49;00mtextwrap.indent(result.stdout,[90m [39;49;00m[33m"[39;49;00m[33m  [39;49;00m[33m"[39;49;00m)[33m}[39;49;00m[33m[39;49;00m
    [33mstderr:[39;49;00m[33m[39;49;00m
    [33m{[39;49;00mtextwrap.indent(result.stderr,[90m [39;49;00m[33m"[39;49;00m[33m  [39;49;00m[33m"[39;49;00m)[33m}[39;49;00m[33m[39;49;00m
    [33mnetwork calls recorded:[39;49;00m[33m[39;49;00m
    [33m{[39;49;00mformatted_network_calls[33m}[39;49;00m[33m"""[39;49;00m[90m[39;49;00m
>               [94mraise[39;49;00m [96mException[39;49;00m(message)[90m[39;49;00m
[1m[31mE               Exception: [0m
[1m[31mE               CliTest run_line exit_code assertion failed![0m
[1m[31mE               Line:[0m
[1m[31mE                 ['globus', 'flows', 'run', 'list', '--filter-flow-id', '56cd0724-ae78-11f1-bf3a-93d7b758e84e'][0m
[1m[31mE               exited with 1 when expecting 0[0m
[1m[31mE               [0m
[1m[31mE               stdout:[0m
[1m[31mE               [0m
[1m[31mE               stderr:[0m
[1m[31mE                 Globus CLI Error: A Globus Error Occurred.[0m
[1m[31mE                 error_type:       GlobusConnectionError[0m
[1m[31mE                 message:          ConnectionError on request[0m
[1m[31mE               [0m
[1m[31mE               network calls recorded:[0m
[1m[31mE                 GET https://flows.automate.globus.org/runs?filter_flow_id=56cd0724-ae78-11f1-bf3a-93d7b758e84e&filter_roles=[0m
[1m[31mE                 GET https://flows.automate.globus.org/runs?filter_flow_id=56cd0724-ae78-11f1-bf3a-93d7b758e84e&filter_roles=[0m
[1m[31mE                 GET https://flows.automate.globus.org/runs?filter_flow_id=56cd0724-ae78-11f1-bf3a-93d7b758e84e&filter_roles=[0m
[1m[31mE                 GET https://flows.automate.globus.org/runs?filter_flow_id=56cd0724-ae78-11f1-bf3a-93d7b758e84e&filter_roles=[0m
[1m[31mE                 GET https://flows.automate.globus.org/runs?filter_flow_id=56cd0724-ae78-11f1-bf3a-93d7b758e84e&filter_roles=[0m
[1m[31mE                 GET https://flows.automate.globus.org/runs?filter_flow_id=56cd0724-ae78-11f1-bf3a-93d7b758e84e&filter_roles=[0m

[1m[31mtests/conftest.py[0m:289: Exception
[31m[1m_____________________ test_list_runs_paginated_response[5] _____________________[0m
[gw0] linux -- Python 3.14.7 /nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14

run_line = <function run_line.<locals>.func at 0x7fffee6d90c0>, limit_delta = 5

    [0m[37m@pytest[39;49;00m.mark.parametrize([33m"[39;49;00m[33mlimit_delta[39;49;00m[33m"[39;49;00m, [-[94m5[39;49;00m, [94m0[39;49;00m, [94m5[39;49;00m])[90m[39;49;00m
    [94mdef[39;49;00m[90m [39;49;00m[92mtest_list_runs_paginated_response[39;49;00m(run_line, limit_delta):[90m[39;49;00m
        meta = load_response([33m"[39;49;00m[33mflows.list_runs[39;49;00m[33m"[39;49;00m, case=[33m"[39;49;00m[33mpaginated[39;49;00m[33m"[39;49;00m).metadata[90m[39;49;00m
    [90m[39;49;00m
        [90m# limit results to a number with a potential delta from the number of items[39;49;00m[90m[39;49;00m
        [90m# this helps exercise the CLI's limiting behavior[39;49;00m[90m[39;49;00m
        limit = meta[[33m"[39;49;00m[33mtotal_items[39;49;00m[33m"[39;49;00m] + limit_delta[90m[39;49;00m
        result = run_line([[33m"[39;49;00m[33mglobus[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mflows[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mrun[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mlist[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33m--limit[39;49;00m[33m"[39;49;00m, [96mstr[39;49;00m(limit)])[90m[39;49;00m
        output_lines = result.output.split([33m"[39;49;00m[33m\n[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
        [90m# two header lines + final newline[39;49;00m[90m[39;49;00m
>       [94massert[39;49;00m [96mlen[39;49;00m(output_lines) == [96mmin[39;49;00m(limit, meta[[33m"[39;49;00m[33mtotal_items[39;49;00m[33m"[39;49;00m]) + [94m3[39;49;00m[90m[39;49;00m
[1m[31mE       AssertionError: assert 68 == (60 + 3)[0m
[1m[31mE        +  where 68 = len(['Run ID                               | Flow Title   | Run Label | Status   ', '------------------------------------ ...Cool Flow | Run 2     | SUCCEEDED', '00000000-0000-0000-0000-000000000003 | My Cool Flow | Run 3     | SUCCEEDED', ...])[0m
[1m[31mE        +  and   60 = min(65, 60)[0m

[1m[31mtests/functional/flows/test_list_runs.py[0m:67: AssertionError
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/functional/flows/test_list_runs.py::[1mtest_list_runs_filter_by_flow_id[0m - Exception: 
[31mFAILED[0m tests/functional/flows/test_list_runs.py::[1mtest_list_runs_paginated_response[5][0m - AssertionError: assert 68 == (60 + 3)
[31m================== [31m[1m2 failed[0m, [32m1091 passed[0m, [33m1 skipped[0m[31m in 9.56s[0m[31m ===================[0m
```
### Additional context

3.43.0 is available, but it seems we need click>=8.4 https://github.com/globus/globus-cli/releases/tag/3.43.0

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

@richardjacton

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563159
