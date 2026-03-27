From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.bitsandbytes
Date: Fri, 27 Mar 2026 15:35:07 +0000
Message-ID: <486415.c4143466628@nixpkgs.nixlore.dev>
In-Reply-To: <486415@nixpkgs.nixlore.dev>
References: <486415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486415#issuecomment-4143466628
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to work again. Tested with 8c6cf3f9abee3d8ee22c1588c8b5c32418ddce58.

Snippet of build output
```
[snip]
Successfully built bitsandbytes-0.49.2-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 2 minutes 42 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bitsandbytes-0.49.2-cp313-cp313-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed bitsandbytes-0.49.2-cp313-cp313-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9b2n8a5pd1j7j55i7wxq3j08q8ab34gj-python3.13-bitsandbytes-0.49.2
shrinking /nix/store/9b2n8a5pd1j7j55i7wxq3j08q8ab34gj-python3.13-bitsandbytes-0.49.2/lib/python3.13/site-packages/bitsandbytes/libbitsandbytes_cuda129.so
shrinking /nix/store/9b2n8a5pd1j7j55i7wxq3j08q8ab34gj-python3.13-bitsandbytes-0.49.2/lib/python3.13/site-packages/bitsandbytes/libbitsandbytes_cpu.so
checking for references to /build/ in /nix/store/9b2n8a5pd1j7j55i7wxq3j08q8ab34gj-python3.13-bitsandbytes-0.49.2...
patching script interpreter paths in /nix/store/9b2n8a5pd1j7j55i7wxq3j08q8ab34gj-python3.13-bitsandbytes-0.49.2
stripping (with command strip and flags -S -p) in  /nix/store/9b2n8a5pd1j7j55i7wxq3j08q8ab34gj-python3.13-bitsandbytes-0.49.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/v081q1qr8ma8hlpnlr4dqk0441wqg76x-python3.13-bitsandbytes-0.49.2-dist
checking for references to /build/ in /nix/store/v081q1qr8ma8hlpnlr4dqk0441wqg76x-python3.13-bitsandbytes-0.49.2-dist...
patching script interpreter paths in /nix/store/v081q1qr8ma8hlpnlr4dqk0441wqg76x-python3.13-bitsandbytes-0.49.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: bitsandbytes
/nix/store/9b2n8a5pd1j7j55i7wxq3j08q8ab34gj-python3.13-bitsandbytes-0.49.2
```
