From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Tue, 29 Jul 2025 13:12:09 +0000
Message-ID: <428306.c3132483205@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3132483205
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failed to build it:

```
-r--r--r-- 1 nobody nogroup 21848 Jan  1  1970 /nix/store/lzhxirpdw516w5ixmyjr8q5izapxqi5c-llvm-20.1.6-dev/lib/cmake/llvm/LLVMConfig.cmake
-r--r--r-- 1 nobody nogroup 3100 Jan  1  1970 /nix/store/bbrcbzdmxqczkbhz71cirf4gjcz2nk7y-clang-20.1.6-dev/lib/cmake/clang/ClangConfig.cmake
ls: cannot access '/nix/store/lws7ap489alhqa8bddj7md6f8ylbd5mg-mlir-20.1.6-dev/lib/cmake/mlir/MlirConfig.cmake': No such file or directory
error: builder for '/nix/store/bhn6qn31m4279zyakl90bkj63573w3sy-flang-20.1.6.drv' failed with exit code 2;
```
