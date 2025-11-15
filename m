From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lttng-modules: 2.13.15 -> 2.14.3
Date: Sat, 15 Nov 2025 07:15:05 +0000
Message-ID: <461835.c3536141430@nixpkgs.nixlore.dev>
In-Reply-To: <461835@nixpkgs.nixlore.dev>
References: <461835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461835#issuecomment-3536141430
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461835`
Commit: `154d090b803d1d9fbad61f0aa15d0c58605f4f26`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages_lqx.lttng-modules (linuxKernel.packages.linux_lqx.lttng-modules)

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_15.lttng-modules
- linuxKernel.packages.linux_6_1.lttng-modules
- linuxPackages.lttng-modules (linuxKernel.packages.linux_6_12.lttng-modules)
- linuxKernel.packages.linux_hardened.lttng-modules (linuxKernel.packages.linux_6_12_hardened.lttng-modules)
- linuxPackages_latest.lttng-modules (linuxKernel.packages.linux_6_17.lttng-modules)
- linuxKernel.packages.linux_6_6.lttng-modules
- linuxPackages_xanmod.lttng-modules (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod_latest.lttng-modules (linuxKernel.packages.linux_xanmod_latest.lttng-modules, linuxPackages_xanmod_stable.lttng-modules)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)

---

Error logs: `x86_64-linux`

linuxPackages_lqx.lttng-modules
<pre>  CC [M]  probes/lttng-probe-asoc.o
  CC [M]  probes/lttng-probe-gpio.o
  CC [M]  probes/lttng-probe-jbd2.o
  CC [M]  probes/lttng-probe-regulator.o
  CC [M]  probes/lttng-probe-scsi.o
  CC [M]  probes/lttng-probe-vmscan.o
  CC [M]  probes/lttng-probe-btrfs.o
  CC [M]  probes/lttng-probe-compaction.o
  CC [M]  probes/lttng-probe-ext4.o
  CC [M]  probes/lttng-probe-printk.o
  CC [M]  probes/lttng-probe-rcu.o
  CC [M]  probes/lttng-probe-sunrpc.o
  CC [M]  probes/lttng-probe-workqueue.o
  CC [M]  probes/lttng-probe-writeback.o
make[3]: *** [/nix/store/83z5q5q21r756r762fbvsqi7fbsn27g2-linux-lqx-6.17.7-dev/lib/modules/6.17.7-lqx1/source/Makefile:2009: .] Error 2
make[2]: *** [/nix/store/83z5q5q21r756r762fbvsqi7fbsn27g2-linux-lqx-6.17.7-dev/lib/modules/6.17.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [/nix/store/83z5q5q21r756r762fbvsqi7fbsn27g2-linux-lqx-6.17.7-dev/lib/modules/6.17.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/83z5q5q21r756r762fbvsqi7fbsn27g2-linux-lqx-6.17.7-dev/lib/modules/6.17.7-lqx1/build&#x27;
make: *** [Makefile:44: modules] Error 2</pre>
