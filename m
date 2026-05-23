From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.10.2 -> 1.11.0
Date: Sat, 23 May 2026 11:30:01 +0000
Message-ID: <505000.c4525175428@nixpkgs.nixlore.dev>
In-Reply-To: <505000@nixpkgs.nixlore.dev>
References: <505000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505000#issuecomment-4525175428
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example
```
Running compile:
Working directory:  /build/source/b 6d528196fb/meson-private/tmpeciyio23
Code:

        #include <stdio.h>
-----------
Command line: `gcc '/build/source/b 6d528196fb/meson-private/tmpeciyio23/testfile.c' -o '/build/source/b 6d528196fb/meson-private/tmpeciyio23/output.obj' -c -D_FORTIFY_SOURCE=2 -D_FILE_OFFSET_BITS=64 -O0 -U_FORTIFY_SOURCE -Werror` -> 1
stderr:
HARDENING: disabled flags: pacret shadowstack strictflexarrays3 libcxxhardeningextensive glibcxxassertions nostrictaliasing fortify trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling stackclashprotection
HARDENING: enabling fortify3
HARDENING: enabling libcxxhardeningfast
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling strictflexarrays1
HARDENING: enabling stackprotector
HARDENING: enabling strictoverflow
extra flags before to /nix/store/zy0rq077nxcxkjx8gadflhyfdjshjyhr-gcc-15.2.0/bin/gcc:
  -fPIC
  -fstack-clash-protection
  -O2
  -U_FORTIFY_SOURCE
  -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fzero-call-used-regs=used-gpr
  -fstrict-flex-arrays=1
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -fno-strict-overflow
  -fno-omit-frame-pointer
  -mno-omit-leaf-frame-pointer
original flags to /nix/store/zy0rq077nxcxkjx8gadflhyfdjshjyhr-gcc-15.2.0/bin/gcc:
  /build/source/b\ 6d528196fb/meson-private/tmpeciyio23/testfile.c
  -o
  /build/source/b\ 6d528196fb/meson-private/tmpeciyio23/output.obj
  -c
  -D_FORTIFY_SOURCE=2
  -D_FILE_OFFSET_BITS=64
  -O0
  -U_FORTIFY_SOURCE
  -Werror
extra flags after to /nix/store/zy0rq077nxcxkjx8gadflhyfdjshjyhr-gcc-15.2.0/bin/gcc:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=3
  -B/nix/store/bbq3kjl756wa8jnsypwm7kv3hra6lk7k-glibc-2.42-58/lib/
  -idirafter
  /nix/store/qicgcaic10sdf0xfx322xdjsgbw2b7wv-glibc-2.42-58-dev/include
  -idirafter
  /nix/store/zy0rq077nxcxkjx8gadflhyfdjshjyhr-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed
  -B/nix/store/j46xk21mp8b52pjrsch77j9j7if7vmn4-gcc-15.2.0-lib/lib
  -frandom-seed=296walcljk
  -isystem
  /nix/store/67ckay7cdzhf5h8qhvvjqm9fqmblrxnh-zlib-1.3.2-dev/include
  -isystem
  /nix/store/19d9w6gnx648z77af6jca0vicjcp3bf8-python3-3.13.12/include
In file included from /nix/store/qicgcaic10sdf0xfx322xdjsgbw2b7wv-glibc-2.42-58-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/qicgcaic10sdf0xfx322xdjsgbw2b7wv-glibc-2.42-58-dev/include/stdio.h:28,
                 from /build/source/b 6d528196fb/meson-private/tmpeciyio23/testfile.c:2:
/nix/store/qicgcaic10sdf0xfx322xdjsgbw2b7wv-glibc-2.42-58-dev/include/features.h:435:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
  435 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: all warnings being treated as errors
-----------
Check usable header "stdio.h" : NO 
```
