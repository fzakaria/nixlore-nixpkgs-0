From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxWithExtpack: refactor to avoid rebuilding virtualbox
Date: Mon, 09 Feb 2026 20:20:51 +0000
Message-ID: <488807.c3873641612@nixpkgs.nixlore.dev>
In-Reply-To: <488807@nixpkgs.nixlore.dev>
References: <488807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488807#issuecomment-3873641612
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488807`
Commit: [`69d0a31b50d468163e7f9c8f8066b91b54245fe8`](https://github.com/NixOS/nixpkgs/commit/69d0a31b50d468163e7f9c8f8066b91b54245fe8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69d0a31b50d468163e7f9c8f8066b91b54245fe8..pull/488807/head))
Merge: [`542b5069a2c125149a3c00e4de717d00d05e4bc9`](https://github.com/NixOS/nixpkgs/commit/542b5069a2c125149a3c00e4de717d00d05e4bc9)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/21835036088

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_12_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_19.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- virtualboxKvm

  :white_check_mark: 8 packages built:

- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.virtualbox
<pre>chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/semevent-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/waitqueue-r0drv-linux.h&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/alloc-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/assert-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/thread-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/process-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/initterm-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/thread2-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/string.h&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/fileio-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/semfastmutex-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/semeventmulti-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/linux/mp-r0drv-linux.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/generic&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/generic/semspinmutex-r0drv-generic.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/r0drv/generic/threadctxhooks-r0drv-generic.cpp&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/VBox&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/VBox/log-vbox.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/VBox/RTLogWriteVmm-amd64-x86.c&#x27;: Operation not permitted
chmod: changing permissions of &#x27;virtualbox-7.2.6-modsrc/vboxdrv/Makefile&#x27;: Operation not permitted</pre>
