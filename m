From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty buildInputs assignments
Date: Mon, 20 Apr 2026 17:28:45 +0000
Message-ID: <511766.c4282939994@nixpkgs.nixlore.dev>
In-Reply-To: <511766@nixpkgs.nixlore.dev>
References: <511766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511766#issuecomment-4282939994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511766`
Commit: `1ddff13b154ef88a2545212c7feaa5112e3457ab`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- kdePackages.breeze-grub
- kdePackages.breeze-grub.debug

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- kdePackages.breeze-grub
- kdePackages.breeze-grub.debug

---

Error logs: `x86_64-linux`

kdePackages.breeze-grub
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/00fhb6mz5r2n8l31vv8qspk72dda5dc1-breeze-grub-6.6.4.tar.xz
source root is breeze-grub-6.6.4
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1775548477 of file &quot;breeze-grub-6.6.4/mkfont.sh&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/share/doc/breeze-grub -DCMAKE_INSTALL_INFODIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4/lib -DCMAKE_STRIP=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7sap8ffbxnrliy379qsdn5skngv5a64s-breeze-grub-6.6.4 -DQT_MAJOR_VERSION=6
CMake Warning:
  Ignoring extra path from command line:

   &quot;..&quot;

CMake Error: The source directory &quot;/build/breeze-grub-6.6.4&quot; does not appear to contain CMakeLists.txt.
Specify --help for usage, or press the help button on the CMake GUI.</pre>

---

Error logs: `aarch64-linux`

kdePackages.breeze-grub
<pre>copying path &#x27;/nix/store/z6731dsphsi98wzssaw7vhh30bf9ncdi-qtdeclarative-6.10.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/2jaxs5mzn3x88gpih525iycxmaa41dc1-qmllint-validate-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/00fhb6mz5r2n8l31vv8qspk72dda5dc1-breeze-grub-6.6.4.tar.xz
source root is breeze-grub-6.6.4
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1775548477 of file &quot;breeze-grub-6.6.4/mkfont.sh&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/share/doc/breeze-grub -DCMAKE_INSTALL_INFODIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4/lib -DCMAKE_STRIP=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7w4p32r0q242jshpqkayvmxvvrk7xcca-breeze-grub-6.6.4 -DQT_MAJOR_VERSION=6
CMake Warning:
  Ignoring extra path from command line:

   &quot;..&quot;

CMake Error: The source directory &quot;/build/breeze-grub-6.6.4&quot; does not appear to contain CMakeLists.txt.
Specify --help for usage, or press the help button on the CMake GUI.</pre>
