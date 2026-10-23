From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.17.2 -> 2.17.4
Date: Fri, 23 Oct 2026 13:20:06 +0000
Message-ID: <563542.c6365838714@nixpkgs.nixlore.dev>
In-Reply-To: <563542@nixpkgs.nixlore.dev>
References: <563542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563542#issuecomment-6365838714
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563542`
Commit: `fca649095379551426e622f1328d8e9a90e2c19a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxKernel.packages.linux_6_1.ena

  ✅ 8 packages built:

- linuxPackages.ena (linuxKernel.packages.linux_6_18.ena)
- linuxPackages_latest.ena (linuxKernel.packages.linux_7_3.ena)
- linuxKernel.packages.linux_6_12.ena
- linuxKernel.packages.linux_6_6.ena
- linuxPackages_xanmod.ena (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)
- linuxPackages_xanmod_stable.ena (linuxKernel.packages.linux_xanmod_latest.ena, linuxKernel.packages.linux_xanmod_stable.ena, linuxPackages_xanmod_latest.ena)
- linuxKernel.packages.linux_7_2.ena

---

linuxKernel.packages.linux_6_1.ena
<pre>make[2]: *** [/nix/store/ck10zrij1k26gx73fpz5k0r1dcfqx29a-linux-6.1.190-dev/lib/modules/6.1.190/source/scripts/Makefile.build:250: /build/source/kernel/linux/ena/net_dim.o] Error 1
make[2]: *** [/nix/store/ck10zrij1k26gx73fpz5k0r1dcfqx29a-linux-6.1.190-dev/lib/modules/6.1.190/source/scripts/Makefile.build:250: /build/source/kernel/linux/ena/../common/ena_com//ena_eth_com.o] Error 1
make[2]: *** [/nix/store/ck10zrij1k26gx73fpz5k0r1dcfqx29a-linux-6.1.190-dev/lib/modules/6.1.190/source/scripts/Makefile.build:250: /build/source/kernel/linux/ena/dim.o] Error 1
make[2]: *** [/nix/store/ck10zrij1k26gx73fpz5k0r1dcfqx29a-linux-6.1.190-dev/lib/modules/6.1.190/source/scripts/Makefile.build:250: /build/source/kernel/linux/ena/ena_debugfs.o] Error 1
In file included from /build/source/kernel/linux/ena/ena_netdev.h:9,
                 from /build/source/kernel/linux/ena/ena_netdev.c:27:
/build/source/kernel/linux/ena/kcompat.h:728:20: error: redefinition of &#x27;eth_hw_addr_set&#x27;
  728 | static inline void eth_hw_addr_set(struct net_device *dev, const u8 *addr)
      |                    ^~~~~~~~~~~~~~~
compilation terminated due to -Wfatal-errors.
make[2]: *** [/nix/store/ck10zrij1k26gx73fpz5k0r1dcfqx29a-linux-6.1.190-dev/lib/modules/6.1.190/source/scripts/Makefile.build:250: /build/source/kernel/linux/ena/ena_netdev.o] Error 1
In file included from /build/source/kernel/linux/ena/../common/ena_com//ena_com.h:21,
                 from /build/source/kernel/linux/ena/../common/ena_com//ena_com.c:6:
/build/source/kernel/linux/ena/kcompat.h:728:20: error: redefinition of &#x27;eth_hw_addr_set&#x27;
  728 | static inline void eth_hw_addr_set(struct net_device *dev, const u8 *addr)
      |                    ^~~~~~~~~~~~~~~
compilation terminated due to -Wfatal-errors.
make[2]: *** [/nix/store/ck10zrij1k26gx73fpz5k0r1dcfqx29a-linux-6.1.190-dev/lib/modules/6.1.190/source/scripts/Makefile.build:250: /build/source/kernel/linux/ena/../common/ena_com//ena_com.o] Error 1
make[1]: *** [/nix/store/ck10zrij1k26gx73fpz5k0r1dcfqx29a-linux-6.1.190-dev/lib/modules/6.1.190/source/Makefile:2025: /build/source/kernel/linux/ena] Error 2
make: *** [Makefile:92: ena.ko] Error 2</pre>
