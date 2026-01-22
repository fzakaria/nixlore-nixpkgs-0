From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 5.0.2 -> 5.1.0
Date: Thu, 22 Jan 2026 21:47:30 +0000
Message-ID: <479999.r3694741625@nixpkgs.nixlore.dev>
In-Reply-To: <479999@nixpkgs.nixlore.dev>
References: <479999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479999#pullrequestreview-3694741625
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The packages `c64-debugger` and `retdec`are also failing on Hydra, so they shouldn't be related to this PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479999`
Commit: `8c6b95d76b67c12dca1b3b1afbb08dd56a01ad31`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- local-ai

  :x: 2 packages failed to build:

- c64-debugger
- retdec

  :white_check_mark: 9 packages built:

- kega-fusion
- nixpkgs-manual
- peazip
- snell
- teensyduino
- unblob
- unblob.dist
- upx
- vlang

---

Error logs: `x86_64-linux`

c64-debugger
<pre>In file included from Games/c64/Emulators/vice/monitor/asm6502.c:38:
Games/c64/Emulators/vice/monitor/montypes.h:44:13: error: &#x27;bool&#x27; cannot be defined via &#x27;typedef&#x27;
   44 | typedef int bool;
      |             ^~~~
Games/c64/Emulators/vice/monitor/montypes.h:44:13: note: &#x27;bool&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [Makefile:56: Games/c64/Emulators/vice/monitor/asm6502.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from Games/c64/Emulators/vice/monitor/asm6502dtv.c:38:
Games/c64/Emulators/vice/monitor/montypes.h:44:13: error: &#x27;bool&#x27; cannot be defined via &#x27;typedef&#x27;
   44 | typedef int bool;
      |             ^~~~
Games/c64/Emulators/vice/monitor/montypes.h:44:13: note: &#x27;bool&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [Makefile:55: Games/c64/Emulators/vice/monitor/asm6502dtv.o] Error 1
In file included from Games/c64/Emulators/vice/monitor/asm6809.c:33:
Games/c64/Emulators/vice/monitor/montypes.h:44:13: error: &#x27;bool&#x27; cannot be defined via &#x27;typedef&#x27;
   44 | typedef int bool;
      |             ^~~~
Games/c64/Emulators/vice/monitor/montypes.h:44:13: note: &#x27;bool&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make: *** [Makefile:55: Games/c64/Emulators/vice/monitor/asm6809.o] Error 1
make: Leaving directory &#x27;/build/code-f97772e/MTEngine&#x27;</pre>

retdec
<pre>-- Installing: /build/source/build/deps/install/capstone/include/capstone/systemz.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/xcore.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/m68k.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/tms320c64x.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/m680x.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/mos65xx.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/bpf.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/riscv.h
-- Installing: /build/source/build/deps/install/capstone/include/capstone/platform.h
-- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-config.cmake
-- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-config-version.cmake
-- Installing: /build/source/build/deps/install/capstone/lib64/libcapstone.a
-- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-targets.cmake
-- Installing: /build/source/build/deps/install/capstone/lib64/cmake/capstone/capstone-targets-release.cmake
-- Installing: /build/source/build/deps/install/capstone/bin/cstool
-- Installing: /build/source/build/deps/install/capstone/lib64/pkgconfig/capstone.pc
[  9%] Performing movelib64 step for &#x27;capstone-project&#x27;
[  9%] Completed &#x27;capstone-project&#x27;
[  9%] Built target capstone-project
make: *** [Makefile:136: all] Error 2</pre>

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
