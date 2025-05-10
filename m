From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: arrayfire with CUDA support
Date: Sat, 10 May 2025 15:12:37 +0000
Message-ID: <288621.c2868957927@nixpkgs.nixlore.dev>
In-Reply-To: <288621@nixpkgs.nixlore.dev>
References: <288621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288621#issuecomment-2868957927
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build on current unstable (b3582c75c7f21ce0b429898980eddbbf05c68e55), but due to not finding a CUDA compiler:

```
-- Looking for a CUDA compiler
-- Looking for a CUDA compiler - NOTFOUND
-- Using the FindCUDA script to search for the CUDA compiler
CMake Error at /nix/store/w5ccvkai5qqrla7k10zd718drb44m2km-cmake-3.30.5/share/cmake-3.30/Modules/CMakeDetermineCompilerId.cmake:838 (message):
  Compiling the CUDA compiler identification source file
  "CMakeCUDACompilerId.cu" failed.

  Compiler:
  /nix/store/ywa1kfmgmdim20zk9nmsv9shgq746wkm-cuda-merged-12.4/bin/nvcc

  Build flags:

  Id flags: --keep;--keep-dir;tmp -v
```

I no longer depend on arrayfire, so I probably wont come back to this issue.
