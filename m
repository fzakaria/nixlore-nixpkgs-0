From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.zenpower: fix build for 6.16
Date: Tue, 22 Jul 2025 18:06:34 +0000
Message-ID: <427517.c3104161339@nixpkgs.nixlore.dev>
In-Reply-To: <427517@nixpkgs.nixlore.dev>
References: <427517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427517#issuecomment-3104161339
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427517`
Commit: `744a1c914f2a5b9c355514037ea8683658b8d8e6`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest-libre.zenpower (linuxKernel.packages.linux_latest_libre.zenpower)
- linuxPackages-libre.zenpower (linuxKernel.packages.linux_libre.zenpower)

  :white_check_mark: 16 packages built:

- linuxKernel.packages.linux_5_10.zenpower
- linuxPackages_5_10_hardened.zenpower (linuxKernel.packages.linux_5_10_hardened.zenpower)
- linuxKernel.packages.linux_5_15.zenpower
- linuxPackages_5_15_hardened.zenpower (linuxKernel.packages.linux_5_15_hardened.zenpower)
- linuxKernel.packages.linux_5_4.zenpower
- linuxKernel.packages.linux_6_1.zenpower
- linuxPackages.zenpower (linuxKernel.packages.linux_6_12.zenpower)
- linuxPackages_hardened.zenpower (linuxPackages_6_12_hardened.zenpower)
- linuxPackages_latest.zenpower (linuxKernel.packages.linux_6_15.zenpower)
- linuxPackages_6_1_hardened.zenpower (linuxKernel.packages.linux_6_1_hardened.zenpower)
- linuxKernel.packages.linux_6_6.zenpower
- linuxPackages_6_6_hardened.zenpower (linuxKernel.packages.linux_6_6_hardened.zenpower)
- linuxPackages_lqx.zenpower (linuxKernel.packages.linux_lqx.zenpower)
- linuxPackages_xanmod.zenpower (linuxKernel.packages.linux_xanmod.zenpower)
- linuxPackages_xanmod_latest.zenpower (linuxKernel.packages.linux_xanmod_latest.zenpower, linuxPackages_xanmod_stable.zenpower)
- linuxPackages_zen.zenpower (linuxKernel.packages.linux_zen.zenpower)

  6.16
```
› nix-build -A linuxKernel.packages.linux_testing.zenpower          
these 3 derivations will be built:
  /nix/store/3n9w6k84nxzf4kc5asdjpjv9f9kxsrwx-source.drv
  /nix/store/abj8il8a6h13gghfgyx970c3nv1vvkik-uname.drv
  /nix/store/iw6a0fp2fax2kfbg5rgcp24ww506vx58-zenpower-unstable-2025-06-17.drv
these 2 paths will be fetched (344.27 MiB download, 790.19 MiB unpacked):
  /nix/store/8zc3rvvq6l2i7xfd44a03vkr2ipzg51w-linux-6.16-rc6
  /nix/store/fyf7dim95izhr7g38pswqym8ygzwxknf-linux-6.16-rc6-dev
copying path '/nix/store/8zc3rvvq6l2i7xfd44a03vkr2ipzg51w-linux-6.16-rc6' from 'https://cache.nixos.org'...
building '/nix/store/3n9w6k84nxzf4kc5asdjpjv9f9kxsrwx-source.drv'...
building '/nix/store/abj8il8a6h13gghfgyx970c3nv1vvkik-uname.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase

trying https://github.com/AliEmreSenel/zenpower3/archive/41e042935ee9840c0b9dd55d61b6ddd58bc4fde6.tar.gz
Running phase: checkPhase
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/vbjnq53yvh101jbmsp4a8ldnmc1k9ck3-uname
checking for references to /build/ in /nix/store/vbjnq53yvh101jbmsp4a8ldnmc1k9ck3-uname...
patching script interpreter paths in /nix/store/vbjnq53yvh101jbmsp4a8ldnmc1k9ck3-uname
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 14180    0 14180    0     0  21387      0 --:--:-- --:--:-- --:--:-- 21387
unpacking source archive /build/download.tar.gz
copying path '/nix/store/fyf7dim95izhr7g38pswqym8ygzwxknf-linux-6.16-rc6-dev' from 'https://cache.nixos.org'...
building '/nix/store/iw6a0fp2fax2kfbg5rgcp24ww506vx58-zenpower-unstable-2025-06-17.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/24irffabsjsd934axmvra1glqdl8ywlx-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash KERNEL_BUILD=/nix/store/fyf7dim95izhr7g38pswqym8ygzwxknf-linux-6.16-rc6-dev/lib/modules/6.16.0-rc6/build
make[1]: Entering directory '/nix/store/fyf7dim95izhr7g38pswqym8ygzwxknf-linux-6.16-rc6-dev/lib/modules/6.16.0-rc6/build'
make[2]: Entering directory '/build/source'
  CC [M]  zenpower.o
zenpower.c:259:1: warning: 'static' is not at beginning of declaration [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-old-style-declaration-Wold-style-declaration8;;]
  259 | int static debug_addrs_arr[] = {
      | ^~~
zenpower.c: In function 'kernel_smn_read':
zenpower.c:500:9: warning: ignoring return value of 'amd_smn_read' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  500 |         amd_smn_read(node_id, address, regval);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  MODPOST Module.symvers
  CC [M]  zenpower.mod.o
  CC [M]  .module-common.o
  LD [M]  zenpower.ko
  BTF [M] zenpower.ko
Skipping BTF generation for zenpower.ko due to unavailability of vmlinux
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/nix/store/fyf7dim95izhr7g38pswqym8ygzwxknf-linux-6.16-rc6-dev/lib/modules/6.16.0-rc6/build'
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/2slj16bm5f903fipqfqkdbw07jmdskad-zenpower-unstable-2025-06-17
shrinking /nix/store/2slj16bm5f903fipqfqkdbw07jmdskad-zenpower-unstable-2025-06-17/lib/modules/6.16.0-rc6/kernel/drivers/hwmon/zenpower/zenpower.ko
patchelf: wrong ELF type
checking for references to /build/ in /nix/store/2slj16bm5f903fipqfqkdbw07jmdskad-zenpower-unstable-2025-06-17...
patchelf: wrong ELF type
patching script interpreter paths in /nix/store/2slj16bm5f903fipqfqkdbw07jmdskad-zenpower-unstable-2025-06-17
stripping (with command strip and flags -S -p) in  /nix/store/2slj16bm5f903fipqfqkdbw07jmdskad-zenpower-unstable-2025-06-17/lib
/nix/store/2slj16bm5f903fipqfqkdbw07jmdskad-zenpower-unstable-2025-06-17
```
