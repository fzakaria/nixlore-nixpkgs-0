From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-modules: 2.13.15 -> 2.13.22
Date: Mon, 17 Nov 2025 02:49:29 +0000
Message-ID: <462449.c3539743396@nixpkgs.nixlore.dev>
In-Reply-To: <462449@nixpkgs.nixlore.dev>
References: <462449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462449#issuecomment-3539743396
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462449`
Commit: `3ebad1ce69617f2eebabe7821b85fd414d33de07`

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
<pre>  CC [M]  probes/lttng-probe-regulator.o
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
  CC [M]  probes/lttng-kprobes.o
  CC [M]  probes/lttng-uprobes.o
  CC [M]  probes/lttng-kretprobes.o
make[3]: *** [/nix/store/83z5q5q21r756r762fbvsqi7fbsn27g2-linux-lqx-6.17.7-dev/lib/modules/6.17.7-lqx1/source/Makefile:2009: .] Error 2
make[2]: *** [/nix/store/83z5q5q21r756r762fbvsqi7fbsn27g2-linux-lqx-6.17.7-dev/lib/modules/6.17.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [/nix/store/83z5q5q21r756r762fbvsqi7fbsn27g2-linux-lqx-6.17.7-dev/lib/modules/6.17.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/83z5q5q21r756r762fbvsqi7fbsn27g2-linux-lqx-6.17.7-dev/lib/modules/6.17.7-lqx1/build&#x27;
make: *** [Makefile:31: modules] Error 2</pre>
