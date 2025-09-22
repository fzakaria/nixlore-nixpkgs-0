From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msi-ec: 0-unstable-2025-05-17 -> 0-unstable-2025-09-17
Date: Mon, 22 Sep 2025 01:31:28 +0000
Message-ID: <443786.c3316465320@nixpkgs.nixlore.dev>
In-Reply-To: <443786@nixpkgs.nixlore.dev>
References: <443786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443786#issuecomment-3316465320
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443786`
Commit: [`01371010e577b8efd25e91da4a7d8c7b3fc8d239`](https://github.com/NixOS/nixpkgs/commit/01371010e577b8efd25e91da4a7d8c7b3fc8d239) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01371010e577b8efd25e91da4a7d8c7b3fc8d239..pull/443786/head))
Merge: [`09987e1b81ee83ffd951c790b9bde4746d377778`](https://github.com/NixOS/nixpkgs/commit/09987e1b81ee83ffd951c790b9bde4746d377778)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17901874129

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- linuxPackages.msi-ec (linuxKernel.packages.linux_6_12.msi-ec)
- linuxKernel.packages.linux_hardened.msi-ec (linuxKernel.packages.linux_6_12_hardened.msi-ec)
- linuxPackages_latest.msi-ec (linuxKernel.packages.linux_6_16.msi-ec)
- linuxKernel.packages.linux_6_6.msi-ec
- linuxPackages_latest-libre.msi-ec (linuxKernel.packages.linux_latest_libre.msi-ec)
- linuxPackages-libre.msi-ec (linuxKernel.packages.linux_libre.msi-ec)
- linuxPackages_lqx.msi-ec (linuxKernel.packages.linux_lqx.msi-ec)
- linuxPackages_xanmod.msi-ec (linuxKernel.packages.linux_xanmod.msi-ec)
- linuxPackages_xanmod_latest.msi-ec (linuxKernel.packages.linux_xanmod_latest.msi-ec, linuxPackages_xanmod_stable.msi-ec)
- linuxPackages_zen.msi-ec (linuxKernel.packages.linux_zen.msi-ec)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest.msi-ec (linuxKernel.packages.linux_6_16.msi-ec)
- linuxPackages_latest-libre.msi-ec (linuxKernel.packages.linux_latest_libre.msi-ec)

  :white_check_mark: 4 packages built:

- linuxPackages.msi-ec (linuxKernel.packages.linux_6_12.msi-ec)
- linuxKernel.packages.linux_hardened.msi-ec (linuxKernel.packages.linux_6_12_hardened.msi-ec)
- linuxKernel.packages.linux_6_6.msi-ec
- linuxPackages-libre.msi-ec (linuxKernel.packages.linux_libre.msi-ec)

---

Error logs: `aarch64-linux`

linuxPackages_latest.msi-ec
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash CC=/nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/bin/gcc LD=/nix/store/rbiv5lk989aiz4px6ynlbhgmv80683w1-binutils-2.44/bin/ld AR=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/rbiv5lk989aiz4px6ynlbhgmv80683w1-binutils-2.44/bin/strip OBJCOPY=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/7f0vb35apsmpbakqy7y1mwkbnmflkmzi-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/7f0vb35apsmpbakqy7y1mwkbnmflkmzi-binutils-wrapper-2.44/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/5ky1zrakcg098brp4zafq62vhg5ns024-linux-6.16.8-dev/lib/modules/6.16.8/build KERNELDIR=/nix/store/5ky1zrakcg098brp4zafq62vhg5ns024-linux-6.16.8-dev/lib/modules/6.16.8/build INSTALL_MOD_PATH=\$\(out\)
make[1]: Entering directory &#x27;/nix/store/5ky1zrakcg098brp4zafq62vhg5ns024-linux-6.16.8-dev/lib/modules/6.16.8/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  msi-ec.o
  MODPOST Module.symvers
ERROR: modpost: &quot;ec_read&quot; [msi-ec.ko] undefined!
ERROR: modpost: &quot;ec_write&quot; [msi-ec.ko] undefined!
make[4]: *** [/nix/store/5ky1zrakcg098brp4zafq62vhg5ns024-linux-6.16.8-dev/lib/modules/6.16.8/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/5ky1zrakcg098brp4zafq62vhg5ns024-linux-6.16.8-dev/lib/modules/6.16.8/source/Makefile:1953: modpost] Error 2
make[2]: *** [/nix/store/5ky1zrakcg098brp4zafq62vhg5ns024-linux-6.16.8-dev/lib/modules/6.16.8/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/5ky1zrakcg098brp4zafq62vhg5ns024-linux-6.16.8-dev/lib/modules/6.16.8/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/5ky1zrakcg098brp4zafq62vhg5ns024-linux-6.16.8-dev/lib/modules/6.16.8/build&#x27;
make: *** [Makefile:14: modules] Error 2</pre>

linuxPackages_latest-libre.msi-ec
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash CC=/nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/bin/gcc LD=/nix/store/rbiv5lk989aiz4px6ynlbhgmv80683w1-binutils-2.44/bin/ld AR=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/rbiv5lk989aiz4px6ynlbhgmv80683w1-binutils-2.44/bin/strip OBJCOPY=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/7f0vb35apsmpbakqy7y1mwkbnmflkmzi-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/7f0vb35apsmpbakqy7y1mwkbnmflkmzi-binutils-wrapper-2.44/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/2iz1b74cak12x7j1sx80ac64kq46p01l-linux-libre-6.16.8-dev/lib/modules/6.16.8-gnu/build KERNELDIR=/nix/store/2iz1b74cak12x7j1sx80ac64kq46p01l-linux-libre-6.16.8-dev/lib/modules/6.16.8-gnu/build INSTALL_MOD_PATH=\$\(out\)
make[1]: Entering directory &#x27;/nix/store/2iz1b74cak12x7j1sx80ac64kq46p01l-linux-libre-6.16.8-dev/lib/modules/6.16.8-gnu/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  msi-ec.o
  MODPOST Module.symvers
ERROR: modpost: &quot;ec_read&quot; [msi-ec.ko] undefined!
ERROR: modpost: &quot;ec_write&quot; [msi-ec.ko] undefined!
make[4]: *** [/nix/store/2iz1b74cak12x7j1sx80ac64kq46p01l-linux-libre-6.16.8-dev/lib/modules/6.16.8-gnu/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/2iz1b74cak12x7j1sx80ac64kq46p01l-linux-libre-6.16.8-dev/lib/modules/6.16.8-gnu/source/Makefile:1953: modpost] Error 2
make[2]: *** [/nix/store/2iz1b74cak12x7j1sx80ac64kq46p01l-linux-libre-6.16.8-dev/lib/modules/6.16.8-gnu/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/2iz1b74cak12x7j1sx80ac64kq46p01l-linux-libre-6.16.8-dev/lib/modules/6.16.8-gnu/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/2iz1b74cak12x7j1sx80ac64kq46p01l-linux-libre-6.16.8-dev/lib/modules/6.16.8-gnu/build&#x27;
make: *** [Makefile:14: modules] Error 2</pre>
