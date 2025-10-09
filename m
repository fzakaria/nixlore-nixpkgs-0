From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shufflecake: 0.5.2 -> 0.5.5
Date: Thu, 09 Oct 2025 22:07:54 +0000
Message-ID: <450458.c3387626896@nixpkgs.nixlore.dev>
In-Reply-To: <450458@nixpkgs.nixlore.dev>
References: <450458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450458#issuecomment-3387626896
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: build of '/nix/store/5s1z12vkfv77sgdp69zb5arnw9n27s09-shufflecake.drv' on 'ssh-ng://remotebuild@eihort' failed: builder for '/nix/store/5s1z12vkfv77sgdp69zb5arnw9n27s09-shufflecake.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  lite/flush.o
       >   CC [M]  lite/discard.o
       >   LD [M]  dm-sflc.o
       >   MODPOST Module.symvers
       > WARNING: modpost: missing MODULE_DESCRIPTION() in dm-sflc.o
       >   CC [M]  dm-sflc.mod.o
       >   CC [M]  .module-common.o
       >   LD [M]  dm-sflc.ko
       >   BTF [M] dm-sflc.ko
       > Skipping BTF generation for dm-sflc.ko due to unavailability of vmlinux
       > make[3]: Leaving directory '/build/source/dm-sflc/bin'
       > make[2]: Leaving directory '/nix/store/89aik8mac5w67b4cnskqrhcfvqrzv2pl-linux-6.16.9-dev/lib/modules/6.16.9/build'
       > make[1]: Leaving directory '/build/source/dm-sflc'
       > cp dm-sflc/bin/dm-sflc.ko ./dm-sflc.ko
       > make -C shufflecake-userland
       > make[1]: Entering directory '/build/source/shufflecake-userland'
       > Compiling source files
       > \t---> bin/proj_build/utils/crypto.o
       > src/utils/crypto.c:28:10: fatal error: gcrypt.h: No such file or directory
       >    28 | #include <gcrypt.h>
       >       |          ^~~~~~~~~~
       > compilation terminated.
       > make[1]: *** [Makefile:113: bin/proj_build/utils/crypto.o] Error 1
       > make[1]: Leaving directory '/build/source/shufflecake-userland'
       > make: *** [Makefile:28: default] Error 2
       For full logs, run:
         nix log /nix/store/5s1z12vkfv77sgdp69zb5arnw9n27s09-shufflecake.drv
error: builder for '/nix/store/5s1z12vkfv77sgdp69zb5arnw9n27s09-shufflecake.drv' failed with exit code 1
```
