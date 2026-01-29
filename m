From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.*: Drop unneeded NIX_CFLAGS_COMPILE usage
Date: Thu, 29 Jan 2026 09:20:07 +0000
Message-ID: <484933.c3816452466@nixpkgs.nixlore.dev>
In-Reply-To: <484933@nixpkgs.nixlore.dev>
References: <484933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484933#issuecomment-3816452466
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484933`
Commit: `4cf099174b260fe73d02b16f456e2bd14334f293`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- linuxPackages_latest.digimend (linuxKernel.packages.linux_6_18.digimend)
- linuxPackages_lqx.digimend (linuxKernel.packages.linux_lqx.digimend)
- linuxPackages_lqx.lttng-modules (linuxKernel.packages.linux_lqx.lttng-modules)
- linuxPackages_xanmod_latest.digimend (linuxKernel.packages.linux_xanmod_latest.digimend, linuxPackages_xanmod_stable.digimend)
- linuxPackages_zen.digimend (linuxKernel.packages.linux_zen.digimend)

  :white_check_mark: 23 packages built:

- linuxKernel.packages.linux_5_10.digimend
- linuxKernel.packages.linux_5_10.rtl8814au
- linuxKernel.packages.linux_5_15.digimend
- linuxKernel.packages.linux_5_15.lttng-modules
- linuxKernel.packages.linux_5_15.rtl8814au
- linuxKernel.packages.linux_6_1.digimend
- linuxKernel.packages.linux_6_1.lttng-modules
- linuxKernel.packages.linux_6_1.rtl8814au
- linuxPackages.digimend (linuxKernel.packages.linux_6_12.digimend)
- linuxPackages.lttng-modules (linuxKernel.packages.linux_6_12.lttng-modules)
- linuxPackages.rtl8814au (linuxKernel.packages.linux_6_12.rtl8814au)
- linuxKernel.packages.linux_hardened.digimend (linuxKernel.packages.linux_6_12_hardened.digimend)
- linuxKernel.packages.linux_hardened.lttng-modules (linuxKernel.packages.linux_6_12_hardened.lttng-modules)
- linuxKernel.packages.linux_hardened.rtl8814au (linuxKernel.packages.linux_6_12_hardened.rtl8814au)
- linuxPackages_latest.lttng-modules (linuxKernel.packages.linux_6_18.lttng-modules)
- linuxKernel.packages.linux_6_6.digimend
- linuxKernel.packages.linux_6_6.lttng-modules
- linuxKernel.packages.linux_6_6.rtl8814au
- linuxPackages_xanmod.digimend (linuxKernel.packages.linux_xanmod.digimend)
- linuxPackages_xanmod.lttng-modules (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod.rtl8814au (linuxKernel.packages.linux_xanmod.rtl8814au)
- linuxPackages_xanmod_latest.lttng-modules (linuxKernel.packages.linux_xanmod_latest.lttng-modules, linuxPackages_xanmod_stable.lttng-modules)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)

---

Error logs: `x86_64-linux`

linuxPackages_latest.digimend
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash CC=/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/bin/gcc LD=/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld AR=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/strip OBJCOPY=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/build KVERSION=6.18.7 KDIR=/nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/build DESTDIR=/nix/store/qzhfc5pd1kj4zb0hsvhk93sk5i9b8289-digimend-13-unstable-2025-01-02 INSTALL_MOD_PATH=/nix/store/qzhfc5pd1kj4zb0hsvhk93sk5i9b8289-digimend-13-unstable-2025-01-02
make -C /nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  hid-kye.o
  CC [M]  hid-uclogic-core.o
hid-uclogic-core.c: In function &#x27;uclogic_remove&#x27;:
hid-uclogic-core.c:494:9: error: implicit declaration of function &#x27;del_timer_sync&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  494 |         del_timer_sync(&amp;drvdata-&gt;inrange_timer);
      |         ^~~~~~~~~~~~~~
make[4]: *** [/nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/source/scripts/Makefile.build:287: hid-uclogic-core.o] Error 1
make[3]: *** [/nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/source/Makefile:2010: .] Error 2
make[2]: *** [/nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/a1q0mjl4ak8qpxdcn7ka24s714vw3xim-linux-6.18.7-dev/lib/modules/6.18.7/build&#x27;
make: *** [Makefile:26: modules] Error 2</pre>

linuxPackages_lqx.digimend
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash CC=/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/bin/gcc LD=/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld AR=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/strip OBJCOPY=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/build KVERSION=6.18.6-lqx1 KDIR=/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/build DESTDIR=/nix/store/9zyp5jbq3yws101wcsiw4851mld92gc4-digimend-13-unstable-2025-01-02 INSTALL_MOD_PATH=/nix/store/9zyp5jbq3yws101wcsiw4851mld92gc4-digimend-13-unstable-2025-01-02
make -C /nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  hid-kye.o
  CC [M]  hid-uclogic-core.o
hid-uclogic-core.c: In function &#x27;uclogic_remove&#x27;:
hid-uclogic-core.c:494:9: error: implicit declaration of function &#x27;del_timer_sync&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  494 |         del_timer_sync(&amp;drvdata-&gt;inrange_timer);
      |         ^~~~~~~~~~~~~~
make[4]: *** [/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/source/scripts/Makefile.build:287: hid-uclogic-core.o] Error 1
make[3]: *** [/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/build&#x27;
make: *** [Makefile:26: modules] Error 2</pre>

linuxPackages_lqx.lttng-modules
<pre>  CC [M]  probes/lttng-probe-btrfs.o
  CC [M]  probes/lttng-probe-compaction.o
  LD [M]  tests/lttng-test.o
  CC [M]  probes/lttng-probe-ext4.o
  CC [M]  probes/lttng-probe-printk.o
  CC [M]  probes/lttng-probe-rcu.o
  CC [M]  probes/lttng-probe-sunrpc.o
  CC [M]  probes/lttng-probe-workqueue.o
  CC [M]  probes/lttng-probe-writeback.o
  CC [M]  probes/lttng-kprobes.o
  CC [M]  probes/lttng-uprobes.o
  CC [M]  probes/lttng-kretprobes.o
  LD [M]  lib/lttng-counter.o
  LD [M]  lib/lttng-lib-ring-buffer.o
make[3]: *** [/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/2gwy8y3ks5va1mnms7ypgm0w5j04x1gx-linux-lqx-6.18.6-dev/lib/modules/6.18.6-lqx1/build&#x27;
make: *** [Makefile:31: modules] Error 2</pre>

linuxPackages_xanmod_latest.digimend
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash CC=/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/bin/gcc LD=/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld AR=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/strip OBJCOPY=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/build KVERSION=6.18.7-xanmod1 KDIR=/nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/build DESTDIR=/nix/store/y0x1j7g7p2fdb614jq34szbsf86s7ziy-digimend-13-unstable-2025-01-02 INSTALL_MOD_PATH=/nix/store/y0x1j7g7p2fdb614jq34szbsf86s7ziy-digimend-13-unstable-2025-01-02
make -C /nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  hid-kye.o
  CC [M]  hid-uclogic-core.o
hid-uclogic-core.c: In function &#x27;uclogic_remove&#x27;:
hid-uclogic-core.c:494:9: error: implicit declaration of function &#x27;del_timer_sync&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  494 |         del_timer_sync(&amp;drvdata-&gt;inrange_timer);
      |         ^~~~~~~~~~~~~~
make[4]: *** [/nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/source/scripts/Makefile.build:287: hid-uclogic-core.o] Error 1
make[3]: *** [/nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/source/Makefile:2015: .] Error 2
make[2]: *** [/nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/m4nz15ihadn7d5vlzy2lrqaadh3hq3y3-linux-xanmod-6.18.7-dev/lib/modules/6.18.7-xanmod1/build&#x27;
make: *** [Makefile:26: modules] Error 2</pre>

linuxPackages_zen.digimend
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash CC=/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/bin/gcc LD=/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld AR=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/strip OBJCOPY=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/build KVERSION=6.18.6-zen1 KDIR=/nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/build DESTDIR=/nix/store/kyz982163m20fk0my5f5y7izymm85s0k-digimend-13-unstable-2025-01-02 INSTALL_MOD_PATH=/nix/store/kyz982163m20fk0my5f5y7izymm85s0k-digimend-13-unstable-2025-01-02
make -C /nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  hid-kye.o
  CC [M]  hid-uclogic-core.o
hid-uclogic-core.c: In function &#x27;uclogic_remove&#x27;:
hid-uclogic-core.c:494:9: error: implicit declaration of function &#x27;del_timer_sync&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  494 |         del_timer_sync(&amp;drvdata-&gt;inrange_timer);
      |         ^~~~~~~~~~~~~~
make[4]: *** [/nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/source/scripts/Makefile.build:287: hid-uclogic-core.o] Error 1
make[3]: *** [/nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/f02m90s3dm11y6k4qj28ld74biddhgj5-linux-zen-6.18.6-dev/lib/modules/6.18.6-zen1/build&#x27;
make: *** [Makefile:26: modules] Error 2</pre>
