From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_7_0.tsme-test: 7.0.10-unstable-2022-12-07 -> 7.0.10-unstable-2026-02-09
Date: Mon, 01 Jun 2026 18:20:26 +0000
Message-ID: <526591.c4595318024@nixpkgs.nixlore.dev>
In-Reply-To: <526591@nixpkgs.nixlore.dev>
References: <526591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526591#issuecomment-4595318024
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526591`
Commit: [`c13af4fcb5133514f4e8c18e81c3008fab2b446a`](https://github.com/NixOS/nixpkgs/commit/c13af4fcb5133514f4e8c18e81c3008fab2b446a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c13af4fcb5133514f4e8c18e81c3008fab2b446a..pull/526591/head))
Merge: [`a13516655b5e38ae5ba03b52749e3f4c7806cce7`](https://github.com/NixOS/nixpkgs/commit/a13516655b5e38ae5ba03b52749e3f4c7806cce7)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26773328886

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_5_10.tsme-test
- linuxKernel.packages.linux_5_15.tsme-test
- linuxKernel.packages.linux_6_1.tsme-test
- linuxKernel.packages.linux_6_12.tsme-test
- linuxPackages.tsme-test (linuxKernel.packages.linux_6_18.tsme-test)
- linuxKernel.packages.linux_6_6.tsme-test
- linuxPackages_latest.tsme-test (linuxKernel.packages.linux_7_0.tsme-test)
- linuxPackages_xanmod.tsme-test (linuxKernel.packages.linux_xanmod.tsme-test)
- linuxPackages_xanmod_latest.tsme-test (linuxKernel.packages.linux_xanmod_latest.tsme-test, linuxPackages_xanmod_stable.tsme-test)
- linuxPackages_zen.tsme-test (linuxKernel.packages.linux_zen.tsme-test)

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- linuxKernel.packages.linux_5_10.tsme-test
- linuxKernel.packages.linux_5_15.tsme-test
- linuxKernel.packages.linux_6_1.tsme-test
- linuxKernel.packages.linux_6_12.tsme-test
- linuxPackages.tsme-test (linuxKernel.packages.linux_6_18.tsme-test)
- linuxKernel.packages.linux_6_6.tsme-test
- linuxPackages_latest.tsme-test (linuxKernel.packages.linux_7_0.tsme-test)

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.tsme-test
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash CC=/nix/store/hy0wk8hisvsiql18i7v8qrvzkcagz1nc-gcc-15.2.0/bin/gcc LD=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld AR=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/strip OBJCOPY=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/nrw792wqy8jfkg94102la0lqxbwcq0ha-linux-5.10.257-dev/lib/modules/5.10.257/build KDIR=/nix/store/nrw792wqy8jfkg94102la0lqxbwcq0ha-linux-5.10.257-dev/lib/modules/5.10.257/build
make -C /nix/store/nrw792wqy8jfkg94102la0lqxbwcq0ha-linux-5.10.257-dev/lib/modules/5.10.257/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/nrw792wqy8jfkg94102la0lqxbwcq0ha-linux-5.10.257-dev/lib/modules/5.10.257/build&#x27;
  CC [M]  /build/source/tsme-test.o
/build/source/tsme-test.c:20:10: fatal error: asm/msr-index.h: No such file or directory
   20 | #include &lt;asm/msr-index.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [/nix/store/nrw792wqy8jfkg94102la0lqxbwcq0ha-linux-5.10.257-dev/lib/modules/5.10.257/source/scripts/Makefile.build:286: /build/source/tsme-test.o] Error 1
make[2]: *** [/nix/store/nrw792wqy8jfkg94102la0lqxbwcq0ha-linux-5.10.257-dev/lib/modules/5.10.257/source/Makefile:1853: /build/source] Error 2
make[1]: *** [/nix/store/nrw792wqy8jfkg94102la0lqxbwcq0ha-linux-5.10.257-dev/lib/modules/5.10.257/source/Makefile:192: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/nrw792wqy8jfkg94102la0lqxbwcq0ha-linux-5.10.257-dev/lib/modules/5.10.257/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxKernel.packages.linux_5_15.tsme-test
<pre>patching file tsme-test.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash CC=/nix/store/hy0wk8hisvsiql18i7v8qrvzkcagz1nc-gcc-15.2.0/bin/gcc LD=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld AR=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/strip OBJCOPY=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/lip9793y96i2vnzazf35x99fhxw7bxk7-linux-5.15.208-dev/lib/modules/5.15.208/build KDIR=/nix/store/lip9793y96i2vnzazf35x99fhxw7bxk7-linux-5.15.208-dev/lib/modules/5.15.208/build
make -C /nix/store/lip9793y96i2vnzazf35x99fhxw7bxk7-linux-5.15.208-dev/lib/modules/5.15.208/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/lip9793y96i2vnzazf35x99fhxw7bxk7-linux-5.15.208-dev/lib/modules/5.15.208/build&#x27;
  CC [M]  /build/source/tsme-test.o
/build/source/tsme-test.c:20:10: fatal error: asm/msr-index.h: No such file or directory
   20 | #include &lt;asm/msr-index.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [/nix/store/lip9793y96i2vnzazf35x99fhxw7bxk7-linux-5.15.208-dev/lib/modules/5.15.208/source/scripts/Makefile.build:289: /build/source/tsme-test.o] Error 1
make[1]: *** [/nix/store/lip9793y96i2vnzazf35x99fhxw7bxk7-linux-5.15.208-dev/lib/modules/5.15.208/source/Makefile:1924: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/lip9793y96i2vnzazf35x99fhxw7bxk7-linux-5.15.208-dev/lib/modules/5.15.208/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxKernel.packages.linux_6_1.tsme-test
<pre>patching file tsme-test.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash CC=/nix/store/hy0wk8hisvsiql18i7v8qrvzkcagz1nc-gcc-15.2.0/bin/gcc LD=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld AR=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/strip OBJCOPY=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/pgx3l0psmq79nh792gkj6fa1807dfhxs-linux-6.1.174-dev/lib/modules/6.1.174/build KDIR=/nix/store/pgx3l0psmq79nh792gkj6fa1807dfhxs-linux-6.1.174-dev/lib/modules/6.1.174/build
make -C /nix/store/pgx3l0psmq79nh792gkj6fa1807dfhxs-linux-6.1.174-dev/lib/modules/6.1.174/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/pgx3l0psmq79nh792gkj6fa1807dfhxs-linux-6.1.174-dev/lib/modules/6.1.174/build&#x27;
  CC [M]  /build/source/tsme-test.o
/build/source/tsme-test.c:20:10: fatal error: asm/msr-index.h: No such file or directory
   20 | #include &lt;asm/msr-index.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [/nix/store/pgx3l0psmq79nh792gkj6fa1807dfhxs-linux-6.1.174-dev/lib/modules/6.1.174/source/scripts/Makefile.build:250: /build/source/tsme-test.o] Error 1
make[1]: *** [/nix/store/pgx3l0psmq79nh792gkj6fa1807dfhxs-linux-6.1.174-dev/lib/modules/6.1.174/source/Makefile:2025: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/pgx3l0psmq79nh792gkj6fa1807dfhxs-linux-6.1.174-dev/lib/modules/6.1.174/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxKernel.packages.linux_6_12.tsme-test
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash CC=/nix/store/hy0wk8hisvsiql18i7v8qrvzkcagz1nc-gcc-15.2.0/bin/gcc LD=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld AR=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/strip OBJCOPY=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/d3hd2sfnklk9v5g9ssyx707k26pwi5pp-linux-6.12.91-dev/lib/modules/6.12.91/build KDIR=/nix/store/d3hd2sfnklk9v5g9ssyx707k26pwi5pp-linux-6.12.91-dev/lib/modules/6.12.91/build
make -C /nix/store/d3hd2sfnklk9v5g9ssyx707k26pwi5pp-linux-6.12.91-dev/lib/modules/6.12.91/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/d3hd2sfnklk9v5g9ssyx707k26pwi5pp-linux-6.12.91-dev/lib/modules/6.12.91/build&#x27;
  CC [M]  /build/source/tsme-test.o
/build/source/tsme-test.c:20:10: fatal error: asm/msr-index.h: No such file or directory
   20 | #include &lt;asm/msr-index.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [/nix/store/d3hd2sfnklk9v5g9ssyx707k26pwi5pp-linux-6.12.91-dev/lib/modules/6.12.91/source/scripts/Makefile.build:229: /build/source/tsme-test.o] Error 1
make[2]: *** [/nix/store/d3hd2sfnklk9v5g9ssyx707k26pwi5pp-linux-6.12.91-dev/lib/modules/6.12.91/source/Makefile:1958: /build/source] Error 2
make[1]: *** [/nix/store/d3hd2sfnklk9v5g9ssyx707k26pwi5pp-linux-6.12.91-dev/lib/modules/6.12.91/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/d3hd2sfnklk9v5g9ssyx707k26pwi5pp-linux-6.12.91-dev/lib/modules/6.12.91/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages.tsme-test
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash CC=/nix/store/hy0wk8hisvsiql18i7v8qrvzkcagz1nc-gcc-15.2.0/bin/gcc LD=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld AR=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/strip OBJCOPY=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/build KDIR=/nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/build
make -C /nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  tsme-test.o
tsme-test.c:20:10: fatal error: asm/msr-index.h: No such file or directory
   20 | #include &lt;asm/msr-index.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/source/scripts/Makefile.build:287: tsme-test.o] Error 1
make[3]: *** [/nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/source/Makefile:2026: .] Error 2
make[2]: *** [/nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/iqbl2gsskcl1am3i1bh5mbgd0c2r855w-linux-6.18.33-dev/lib/modules/6.18.33/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxKernel.packages.linux_6_6.tsme-test
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash CC=/nix/store/hy0wk8hisvsiql18i7v8qrvzkcagz1nc-gcc-15.2.0/bin/gcc LD=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld AR=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/strip OBJCOPY=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/m7k56ixwk2r9srxjiy03gsjlzf2wldf4-linux-6.6.141-dev/lib/modules/6.6.141/build KDIR=/nix/store/m7k56ixwk2r9srxjiy03gsjlzf2wldf4-linux-6.6.141-dev/lib/modules/6.6.141/build
make -C /nix/store/m7k56ixwk2r9srxjiy03gsjlzf2wldf4-linux-6.6.141-dev/lib/modules/6.6.141/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/m7k56ixwk2r9srxjiy03gsjlzf2wldf4-linux-6.6.141-dev/lib/modules/6.6.141/build&#x27;
  CC [M]  /build/source/tsme-test.o
/build/source/tsme-test.c:20:10: fatal error: asm/msr-index.h: No such file or directory
   20 | #include &lt;asm/msr-index.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [/nix/store/m7k56ixwk2r9srxjiy03gsjlzf2wldf4-linux-6.6.141-dev/lib/modules/6.6.141/source/scripts/Makefile.build:243: /build/source/tsme-test.o] Error 1
make[2]: *** [/nix/store/m7k56ixwk2r9srxjiy03gsjlzf2wldf4-linux-6.6.141-dev/lib/modules/6.6.141/source/Makefile:1933: /build/source] Error 2
make[1]: *** [/nix/store/m7k56ixwk2r9srxjiy03gsjlzf2wldf4-linux-6.6.141-dev/lib/modules/6.6.141/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/m7k56ixwk2r9srxjiy03gsjlzf2wldf4-linux-6.6.141-dev/lib/modules/6.6.141/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages_latest.tsme-test
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/zm75q602pac1pp3yv2za4zf9wj36dd76-bash-5.3p9/bin/bash CC=/nix/store/hy0wk8hisvsiql18i7v8qrvzkcagz1nc-gcc-15.2.0/bin/gcc LD=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld AR=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/strip OBJCOPY=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/80qdvnjd83wlh75pds2mp21h9l3a7ny7-binutils-wrapper-2.46/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/build KDIR=/nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/build
make -C /nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  tsme-test.o
tsme-test.c:20:10: fatal error: asm/msr-index.h: No such file or directory
   20 | #include &lt;asm/msr-index.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/source/scripts/Makefile.build:289: tsme-test.o] Error 1
make[3]: *** [/nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/source/Makefile:2110: .] Error 2
make[2]: *** [/nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/ddhf2rf20w3zgkv1ckbn8b03bk023784-linux-7.0.10-dev/lib/modules/7.0.10/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>
