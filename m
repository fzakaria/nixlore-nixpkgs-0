From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.37 -> 0.0.38, unvendor some dependencies
Date: Sat, 04 Oct 2025 23:48:21 +0000
Message-ID: <448077.c3368609130@nixpkgs.nixlore.dev>
In-Reply-To: <448077@nixpkgs.nixlore.dev>
References: <448077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448077#issuecomment-3368609130
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448077`
Commit: [`4a0c1b4d5eb65ecde4a360dfb047815561c71dcc`](https://github.com/NixOS/nixpkgs/commit/4a0c1b4d5eb65ecde4a360dfb047815561c71dcc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a0c1b4d5eb65ecde4a360dfb047815561c71dcc..pull/448077/head))
Merge: [`88925e0ec9295171a6b352f3fbbc06f62950d7e7`](https://github.com/NixOS/nixpkgs/commit/88925e0ec9295171a6b352f3fbbc06f62950d7e7)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18250730662

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rpcs3

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rpcs3

---

Error logs: `aarch64-linux`

rpcs3
<pre>  388 | static ASMJIT_INLINE_NODEBUG constexpr Mem ptr(uint64_t base) noexcept { return Mem(base); }
      |                                                ~~~~~~~~~^~~~
[ 13%] Building CXX object rpcs3/Emu/CMakeFiles/rpcs3_emu.dir/__/__/Utilities/Thread.cpp.o
[ 13%] Building CXX object rpcs3/Emu/CMakeFiles/rpcs3_emu.dir/__/__/Utilities/version.cpp.o
[ 13%] Building CXX object rpcs3/Emu/CMakeFiles/rpcs3_emu.dir/__/Crypto/aes.cpp.o
In file included from /build/source/Utilities/JITLLVM.cpp:50:
/build/source/rpcs3/Emu/../Emu/CPU/Backends/AArch64/AArch64Common.h: At global scope:
/build/source/rpcs3/Emu/../Emu/CPU/Backends/AArch64/AArch64Common.h:35:24: warning: &#x27;aarch64::spr_asm_names&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
   35 |     static const char* spr_asm_names[] =
      |                        ^~~~~~~~~~~~~
/build/source/rpcs3/Emu/../Emu/CPU/Backends/AArch64/AArch64Common.h:30:24: warning: &#x27;aarch64::spr_names&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
   30 |     static const char* spr_names[] =
      |                        ^~~~~~~~~
/build/source/rpcs3/Emu/../Emu/CPU/Backends/AArch64/AArch64Common.h:23:24: warning: &#x27;aarch64::gpr_names&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
   23 |     static const char* gpr_names[] =
      |                        ^~~~~~~~~
make[2]: *** [rpcs3/Emu/CMakeFiles/rpcs3_emu.dir/build.make:625: rpcs3/Emu/CMakeFiles/rpcs3_emu.dir/__/__/Utilities/JITLLVM.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1125: rpcs3/Emu/CMakeFiles/rpcs3_emu.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
