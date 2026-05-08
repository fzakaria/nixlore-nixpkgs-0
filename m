From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa: fix build with gcc 15
Date: Fri, 08 May 2026 10:12:23 +0000
Message-ID: <518001.c4405593316@nixpkgs.nixlore.dev>
In-Reply-To: <518001@nixpkgs.nixlore.dev>
References: <518001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518001#issuecomment-4405593316
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518001`
Commit: [`1b7e2bf6b290ceb8ecdffcd97fbc9b5e66d31416`](https://github.com/NixOS/nixpkgs/commit/1b7e2bf6b290ceb8ecdffcd97fbc9b5e66d31416) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b7e2bf6b290ceb8ecdffcd97fbc9b5e66d31416..pull/518001/head))
Merge: [`7a93174be288176f5c3124e2dd28b945bc67b6a7`](https://github.com/NixOS/nixpkgs/commit/7a93174be288176f5c3124e2dd28b945bc67b6a7)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25549642853

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- raspa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- raspa

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- raspa

---

Error logs: `x86_64-darwin`

raspa
<pre>checking for -force_load linker flag... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin24.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... /lib/cpp
configure: error: in &#x27;/nix/build/nix-5416-587919219/source&#x27;:
configure: error: C++ preprocessor &quot;/lib/cpp&quot; fails sanity check
See &#x27;config.log&#x27; for more details</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- raspa

---

Error logs: `aarch64-darwin`

raspa
<pre>checking for -force_load linker flag... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin24.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... /lib/cpp
configure: error: in &#x27;/nix/build/nix-8588-658960382/source&#x27;:
configure: error: C++ preprocessor &quot;/lib/cpp&quot; fails sanity check
See &#x27;config.log&#x27; for more details</pre>
