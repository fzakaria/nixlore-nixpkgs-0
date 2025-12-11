From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symengine: add llvm as dependency
Date: Thu, 11 Dec 2025 03:14:53 +0000
Message-ID: <468709.c3639881334@nixpkgs.nixlore.dev>
In-Reply-To: <468709@nixpkgs.nixlore.dev>
References: <468709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468709#issuecomment-3639881334
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--------- Report for 'x86_64-linux' ---------
12 packages failed to build:
python312Packages.firedrake python312Packages.firedrake-fiat python312Packages.firedrake-fiat.dist python312Packages.firedrake.dist python312Packages.symengine python312Packages.symengine.dist python313Packages.firedrake python313Packages.firedrake-fiat python313Packages.firedrake-fiat.dist python313Packages.firedrake.dist python313Packages.symengine python313Packages.symengine.dist
```

```
┃        Last 25 log lines:
┃        > SYMENGINE_COPY_EXTENSION            :
┃        > Copying source of python wrappers into: /build/source/build/lib.linux-x86_64-cpython-313
┃        > -- Configuring done (1.9s)
┃        > CMake Error at /nix/store/v9cr3iv7wnrkjy1s3z1fi7wpkl7sy4hx-llvm-21.1.2-dev/lib/cmake/llvm/LLVMExports.c…
┃        >   The link interface of target "LLVMSupport" contains:
┃        >
┃        >     ZLIB::ZLIB
┃        >
┃        >   but the target was not found.  Possible reasons include:
┃        >
┃        >     * There is a typo in the target name.
┃        >     * A find_package call is missing for an IMPORTED target.
┃        >     * An ALIAS target is missing.
┃        >
┃        > Call Stack (most recent call first):
┃        >   /nix/store/v9cr3iv7wnrkjy1s3z1fi7wpkl7sy4hx-llvm-21.1.2-dev/lib/cmake/llvm/LLVMConfig.cmake:357 (incl…
┃        >   /nix/store/0nwqki5gkxg9rgfz1vi1nc944m3jpgxl-symengine-0.14.0-dev/lib/cmake/symengine/SymEngineConfig.…
┃        >   CMakeLists.txt:16 (find_package)
┃        >
┃        >
┃        > -- Generating done (0.0s)
┃        > CMake Generate step failed.  Build files cannot be regenerated correctly.
┃        > error: error calling cmake
┃        >
┃        > ERROR Backend subprocess exited when trying to invoke build_wheel
┃        For full logs, run:
┃          nix log /nix/store/vr3dq8hcwlfhms78x9il7ya6kcgqzlqq-python3.13-symengine-0.14.1.drv
```
