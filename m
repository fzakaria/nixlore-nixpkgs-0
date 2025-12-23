From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddle2onnx: hardcore pyShortVersion to fix 404
Date: Tue, 23 Dec 2025 03:56:31 +0000
Message-ID: <473486.c3684995614@nixpkgs.nixlore.dev>
In-Reply-To: <473486@nixpkgs.nixlore.dev>
References: <473486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473486#issuecomment-3684995614
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473486
- Attribute: `python312Packages.paddle2onnx`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python312Packages.paddle2onnx.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/nsmrm46ggg3jcydzk0gg6cz8a2ckz80y-paddle2onnx-2.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl.drv
building '/nix/store/nsmrm46ggg3jcydzk0gg6cz8a2ckz80y-paddle2onnx-2.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl.drv'...
paddle2onnx> structuredAttrs is enabled
paddle2onnx> 
paddle2onnx> trying https://files.pythonhosted.org/packages/cp312/p/paddle2onnx/paddle2onnx-2.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl
paddle2onnx>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
paddle2onnx>                                  Dload  Upload   Total   Spent    Left  Speed
paddle2onnx>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
paddle2onnx> 100  3577k 100  3577k   0     0 14854k     0  --:--:-- --:--:-- --:--:-- 14854k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python312Packages.paddle2onnx'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/2nwl73caj2lwkagb9z9jp5fdanch7zc4-python3.12-paddle2onnx-2.0.1.drv'...
python3.12-paddle2onnx> Sourcing python-remove-tests-dir-hook
python3.12-paddle2onnx> Sourcing python-catch-conflicts-hook.sh
python3.12-paddle2onnx> Sourcing python-remove-bin-bytecode-hook.sh
python3.12-paddle2onnx> Sourcing wheel setup hook
python3.12-paddle2onnx> Using wheelUnpackPhase
python3.12-paddle2onnx> Sourcing pypa-install-hook
python3.12-paddle2onnx> Using pypaInstallPhase
python3.12-paddle2onnx> Sourcing python-imports-check-hook.sh
python3.12-paddle2onnx> Using pythonImportsCheckPhase
python3.12-paddle2onnx> Sourcing python-namespaces-hook
python3.12-paddle2onnx> Sourcing python-catch-conflicts-hook.sh
python3.12-paddle2onnx> Running phase: unpackPhase
python3.12-paddle2onnx> Executing wheelUnpackPhase
python3.12-paddle2onnx> Finished executing wheelUnpackPhase
python3.12-paddle2onnx> Running phase: patchPhase
python3.12-paddle2onnx> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.12-paddle2onnx> Running phase: configurePhase
python3.12-paddle2onnx> no configure script, doing nothing
python3.12-paddle2onnx> Running phase: buildPhase
python3.12-paddle2onnx> no Makefile or custom buildPhase, doing nothing
python3.12-paddle2onnx> Running phase: installPhase
python3.12-paddle2onnx> Executing pypaInstallPhase
python3.12-paddle2onnx> Successfully installed paddle2onnx-2.0.1-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl
python3.12-paddle2onnx> Finished executing pypaInstallPhase
python3.12-paddle2onnx> Running phase: pythonOutputDistPhase
python3.12-paddle2onnx> Executing pythonOutputDistPhase
python3.12-paddle2onnx> Finished executing pythonOutputDistPhase
python3.12-paddle2onnx> Running phase: fixupPhase
python3.12-paddle2onnx> shrinking RPATHs of ELF executables and libraries in /nix/store/d1kzdqk50ky0qiqyh3817gz815wp6zk8-python3.12-paddle2onnx-2.0.1
python3.12-paddle2onnx> shrinking /nix/store/d1kzdqk50ky0qiqyh3817gz815wp6zk8-python3.12-paddle2onnx-2.0.1/lib/python3.12/site-packages/paddle2onnx/paddle2onnx_cpp2py_export.cpython-312-x86_64-linux-gnu.so
python3.12-paddle2onnx> checking for references to /build/ in /nix/store/d1kzdqk50ky0qiqyh3817gz815wp6zk8-python3.12-paddle2onnx-2.0.1...
python3.12-paddle2onnx> patching script interpreter paths in /nix/store/d1kzdqk50ky0qiqyh3817gz815wp6zk8-python3.12-paddle2onnx-2.0.1
python3.12-paddle2onnx> stripping (with command strip and flags -S -p) in  /nix/store/d1kzdqk50ky0qiqyh3817gz815wp6zk8-python3.12-paddle2onnx-2.0.1/lib /nix/store/d1kzdqk50ky0qiqyh3817gz815wp6zk8-python3.12-paddle2onnx-2.0.1/bin
python3.12-paddle2onnx> shrinking RPATHs of ELF executables and libraries in /nix/store/jj34ndnrbrr8bk9yijaxapf56fhrws0a-python3.12-paddle2onnx-2.0.1-dist
python3.12-paddle2onnx> checking for references to /build/ in /nix/store/jj34ndnrbrr8bk9yijaxapf56fhrws0a-python3.12-paddle2onnx-2.0.1-dist...
python3.12-paddle2onnx> patching script interpreter paths in /nix/store/jj34ndnrbrr8bk9yijaxapf56fhrws0a-python3.12-paddle2onnx-2.0.1-dist
python3.12-paddle2onnx> Rewriting #!/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/bin/python3.12 to #!/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12
python3.12-paddle2onnx> wrapping `/nix/store/d1kzdqk50ky0qiqyh3817gz815wp6zk8-python3.12-paddle2onnx-2.0.1/bin/paddle2onnx'...
python3.12-paddle2onnx> Executing pythonRemoveTestsDir
python3.12-paddle2onnx> Finished executing pythonRemoveTestsDir
python3.12-paddle2onnx> Running phase: installCheckPhase
python3.12-paddle2onnx> no Makefile or custom installCheckPhase, doing nothing
python3.12-paddle2onnx> Running phase: pythonCatchConflictsPhase
python3.12-paddle2onnx> Running phase: pythonRemoveBinBytecodePhase
python3.12-paddle2onnx> Running phase: pythonImportsCheckPhase
python3.12-paddle2onnx> Executing pythonImportsCheckPhase

```
