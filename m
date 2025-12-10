From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drbd driver: 9.2.15 -> 9.2.16
Date: Wed, 10 Dec 2025 15:50:57 +0000
Message-ID: <466211.c3637751004@nixpkgs.nixlore.dev>
In-Reply-To: <466211@nixpkgs.nixlore.dev>
References: <466211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466211#issuecomment-3637751004
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466211`
Commit: [`2c68ed80512f9a4edc5024272c9eef25def61dd7`](https://github.com/NixOS/nixpkgs/commit/2c68ed80512f9a4edc5024272c9eef25def61dd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c68ed80512f9a4edc5024272c9eef25def61dd7..pull/466211/head))
Merge: [`ad953dddbedfcd46c029e895dcc235128003e25b`](https://github.com/NixOS/nixpkgs/commit/ad953dddbedfcd46c029e895dcc235128003e25b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20102057735

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.drbd

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_17.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_lqx.drbd (linuxKernel.packages.linux_lqx.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- linuxPackages_latest.drbd

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_6_17.drbd
- linuxPackages_latest.drbd

  :white_check_mark: 5 packages built:

- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_6_17.drbd
<pre>  CC [M]  drbd_debugfs.o
  CC [M]  drbd_transport_tcp.o
  CC [M]  drbd_transport_lb-tcp.o
  CC [M]  drbd_transport_rdma.o
  CC [M]  drbd_strings.o
  LD [M]  drbd.o
  MODPOST Module.symvers
ERROR: modpost: &quot;drbd_dax_al_update&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_open&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_bitmap&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_map&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_close&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_al_initialize&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_al_begin_io_commit&quot; [drbd.ko] undefined!
make[4]: *** [/nix/store/paz9nz5n3r6sj3hvnlnzlyq8kmwyw5wg-linux-6.17.11-dev/lib/modules/6.17.11/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/paz9nz5n3r6sj3hvnlnzlyq8kmwyw5wg-linux-6.17.11-dev/lib/modules/6.17.11/source/Makefile:1961: modpost] Error 2
make[2]: *** [/nix/store/paz9nz5n3r6sj3hvnlnzlyq8kmwyw5wg-linux-6.17.11-dev/lib/modules/6.17.11/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_latest.drbd
<pre>  CC [M]  drbd_debugfs.o
  CC [M]  drbd_transport_tcp.o
  CC [M]  drbd_transport_lb-tcp.o
  CC [M]  drbd_transport_rdma.o
  CC [M]  drbd_strings.o
  LD [M]  drbd.o
  MODPOST Module.symvers
ERROR: modpost: &quot;drbd_dax_al_update&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_open&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_bitmap&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_map&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_close&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_al_initialize&quot; [drbd.ko] undefined!
ERROR: modpost: &quot;drbd_dax_al_begin_io_commit&quot; [drbd.ko] undefined!
make[4]: *** [/nix/store/ba19mp0xkggnw850i7v37nc98633hddv-linux-6.18-dev/lib/modules/6.18.0/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/ba19mp0xkggnw850i7v37nc98633hddv-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:1960: modpost] Error 2
make[2]: *** [/nix/store/ba19mp0xkggnw850i7v37nc98633hddv-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>
