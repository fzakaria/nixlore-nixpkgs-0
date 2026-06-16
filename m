From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tt-kmd: 2.7.0 -> 2.10.0
Date: Tue, 16 Jun 2026 19:56:47 +0000
Message-ID: <507602.c4722885133@nixpkgs.nixlore.dev>
In-Reply-To: <507602@nixpkgs.nixlore.dev>
References: <507602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507602#issuecomment-4722885133
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507602`
Commit: `c56fa235e800def7643dea65a04ada5ccbe79274`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxPackages_latest.tt-kmd

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_10.tt-kmd
- linuxKernel.packages.linux_5_15.tt-kmd
- linuxKernel.packages.linux_6_1.tt-kmd
- linuxKernel.packages.linux_6_12.tt-kmd
- linuxPackages.tt-kmd (linuxKernel.packages.linux_6_18.tt-kmd)
- linuxKernel.packages.linux_6_6.tt-kmd
- linuxKernel.packages.linux_7_0.tt-kmd

---

linuxPackages_latest.tt-kmd
<pre>  CC [M]  chardev.o
  CC [M]  enumerate.o
  CC [M]  interrupt.o
  CC [M]  wormhole.o
  CC [M]  blackhole.o
  CC [M]  msgqueue.o
  CC [M]  pcie.o
  CC [M]  sg_helpers.o
  CC [M]  memory.o
memory.c: In function &#x27;tenstorrent_vma_open&#x27;:
memory.c:1050:17: error: implicit declaration of function &#x27;zap_vma_ptes&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 1050 |                 zap_vma_ptes(vma, vma-&gt;vm_start, vma-&gt;vm_end - vma-&gt;vm_start);
      |                 ^~~~~~~~~~~~
make[4]: *** [/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/scripts/Makefile.build:289: memory.o] Error 1
make[3]: *** [/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:2144: .] Error 2
make[2]: *** [/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/build&#x27;
make: *** [Makefile:21: modules] Error 2</pre>
