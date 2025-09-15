From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: 2.2 -> 4.0.2
Date: Mon, 15 Sep 2025 16:42:46 +0000
Message-ID: <443198.c3293051525@nixpkgs.nixlore.dev>
In-Reply-To: <443198@nixpkgs.nixlore.dev>
References: <443198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443198#issuecomment-3293051525
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443198`
Commit: `3b0edb738258cb3f44a2c0fb99042d04258b8fcc`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- cosmocc
- cosmopolitan
- cosmopolitan.dist
- python-cosmopolitan

---

Error logs: `x86_64-linux`

cosmopolitan
<pre> 9,915,484⏰  7,162,355⏳   300,300k  18,456iop .cosmocc/3.9.2/bin/x86_64-linux-cosmo-g++ -Wall -Werror -frecord-gcc-switches -O2 -fno-code-hoisting -fno-schedule-insns2 -fno-optimize-sibling-calls -mno-omit-leaf-frame-pointer -fpatchable-function-entry=18,16 -g -ggdb -Wa,-W -Wa,-I. -Wa,--noexecstack -std=gnu++23 -fuse-cxa-atexit -Wno-int-in-bool-context -Wno-narrowing -Wno-literal-suffix -isystem third_party/libcxx -ffunction-sections -fdata-sections -fexceptions -frtti -D_LIBCXXABI_BUILDING_LIBRARY -D_LIBCPP_BUILDING_LIBRARY -fno-inline-functions-called-once -D_COSMO_SOURCE -DMODE=&quot;&quot; -Wno-prio-ctor-dtor -Wno-unknown-pragmas -nostdinc -iquote. -isystem libc/isystem -DSYSDEBUG -DFTRACE -include libc/integral/normalize.inc -fno-ident -fno-common -fno-gnu-unique -fstrict-aliasing -fstrict-overflow -fno-semantic-interposition -mno-tls-direct-seg-refs -c -o o//third_party/libcxxabi/cxa_demangle.o third_party/libcxxabi/cxa_demangle.cc -fdiagnostics-color=always -mno-red-zone -D__MNO_RED_ZONE__ -fno-omit-frame-pointer -D__FNO_OMIT_FRAME_POINTER__
     8,234⏰      4,652⏳     1,536k   4,952iop .cosmocc/3.9.2/bin/fixupobj o//third_party/libcxxabi/cxa_demangle.o
     5,890⏰      2,778⏳     1,652k     456iop .cosmocc/3.9.2/bin/package.ape -o o//third_party/libcxxabi/libcxxabi.a.pkg -do//libc/calls/syscalls.a.pkg -do//libc/intrin/intrin.a.pkg -do//libc/mem/mem.a.pkg -do//libc/nexgen32e/nexgen32e.a.pkg -do//libc/runtime/runtime.a.pkg -do//libc/stdio/stdio.a.pkg -do//libc/str/str.a.pkg -do//libc/thread/thread.a.pkg -do//third_party/libunwind/libunwind.a.pkg @o/tmp/o__third_party_libcxxabi_libcxxabi.a.pkg.tmp.args
     7,081⏰      1,376⏳       852k     120iop .cosmocc/3.9.2/bin/package.ape -o o//third_party/double-conversion/libdouble-conversion.a.pkg -do//libc/intrin/intrin.a.pkg -do//libc/mem/mem.a.pkg -do//libc/str/str.a.pkg -do//libc/tinymath/tinymath.a.pkg -do//third_party/libcxxabi/libcxxabi.a.pkg -do//third_party/libunwind/libunwind.a.pkg @o/tmp/o__third_party_double-conversion_libdouble-conversion.a.pkg.tmp.args
     3,437⏰      1,472⏳       860k     104iop .cosmocc/3.9.2/bin/package.ape -o o//ctl/ctl.a.pkg -do//libc/intrin/intrin.a.pkg -do//libc/mem/mem.a.pkg -do//libc/nexgen32e/nexgen32e.a.pkg -do//libc/stdio/stdio.a.pkg -do//libc/str/str.a.pkg -do//third_party/double-conversion/libdouble-conversion.a.pkg -do//third_party/gdtoa/gdtoa.a.pkg -do//third_party/libcxxabi/libcxxabi.a.pkg -do//third_party/libunwind/libunwind.a.pkg @o/tmp/o__ctl_ctl.a.pkg.tmp.args
    24,496⏰      2,722⏳       316k   1,640iop .cosmocc/3.9.2/bin/ar.ape rcsD o//third_party/double-conversion/libdouble-conversion.a @o/tmp/o__third_party_double-conversion_libdouble-conversion.a
    32,751⏰      2,463⏳       316k   1,128iop .cosmocc/3.9.2/bin/ar.ape rcsD o//ctl/ctl.a @o/tmp/o__ctl_ctl.a
    64,588⏰      6,055⏳       544k   5,128iop .cosmocc/3.9.2/bin/ar.ape rcsD o//third_party/libcxxabi/libcxxabi.a @o/tmp/o__third_party_libcxxabi_libcxxabi.a
    90,800⏰     23,176⏳     3,544k  31,736iop .cosmocc/3.9.2/bin/package.ape -o o//third_party/libcxx/libcxx.a.pkg -do//libc/calls/syscalls.a.pkg -do//libc/fmt/fmt.a.pkg -do//libc/intrin/intrin.a.pkg -do//libc/mem/mem.a.pkg -do//libc/nexgen32e/nexgen32e.a.pkg -do//libc/runtime/runtime.a.pkg -do//libc/stdio/stdio.a.pkg -do//libc/sock/sock.a.pkg -do//libc/str/str.a.pkg -do//libc/sysv/sysv.a.pkg -do//libc/thread/thread.a.pkg -do//libc/tinymath/tinymath.a.pkg -do//third_party/compiler_rt/compiler_rt.a.pkg -do//third_party/gdtoa/gdtoa.a.pkg -do//third_party/libcxxabi/libcxxabi.a.pkg -do//third_party/libunwind/libunwind.a.pkg -do//third_party/musl/musl.a.pkg -do//third_party/tz/tz.a.pkg @o/tmp/o__third_party_libcxx_libcxx.a.pkg.tmp.args
    30,254⏰     12,485⏳     4,428k  12,392iop .cosmocc/3.9.2/bin/package.ape -o o//third_party/openmp/openmp.a.pkg -do//libc/calls/syscalls.a.pkg -do//libc/dlopen/dlopen.a.pkg -do//libc/fmt/fmt.a.pkg -do//libc/intrin/intrin.a.pkg -do//libc/mem/mem.a.pkg -do//libc/nexgen32e/nexgen32e.a.pkg -do//libc/proc/proc.a.pkg -do//libc/runtime/runtime.a.pkg -do//libc/stdio/stdio.a.pkg -do//libc/str/str.a.pkg -do//libc/sysv/sysv.a.pkg -do//libc/sysv/calls.a.pkg -do//libc/thread/thread.a.pkg -do//third_party/compiler_rt/compiler_rt.a.pkg -do//third_party/gdtoa/gdtoa.a.pkg -do//third_party/libcxx/libcxx.a.pkg -do//third_party/libcxxabi/libcxxabi.a.pkg -do//third_party/libunwind/libunwind.a.pkg -do//third_party/nsync/nsync.a.pkg -do//third_party/musl/musl.a.pkg @o/tmp/o__third_party_openmp_openmp.a.pkg.tmp.args
    70,796⏰     24,676⏳       728k  37,912iop .cosmocc/3.9.2/bin/ar.ape rcsD o//third_party/libcxx/libcxx.a @o/tmp/o__third_party_libcxx_libcxx.a
    29,053⏰     11,110⏳       316k  15,592iop .cosmocc/3.9.2/bin/ar.ape rcsD o//third_party/openmp/openmp.a @o/tmp/o__third_party_openmp_openmp.a
 1,392,692⏰    290,743⏳     5,572k 165,712iop .cosmocc/3.9.2/bin/ar.ape rcsD o//cosmopolitan.a @o/tmp/o__cosmopolitan.a
buildPhase completed in 1 minutes 0 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
removed &#x27;test/libc/calls/sched_setscheduler_test.c&#x27;
removed &#x27;test/libc/thread/pthread_create_test.c&#x27;
removed &#x27;test/libc/calls/getgroups_test.c&#x27;
rm: cannot remove &#x27;test/libc/stdio/posix_spawn_test.c&#x27;: No such file or directory</pre>
