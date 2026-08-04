From: "Positrone311" <Positrone311@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprland
Date: Tue, 04 Aug 2026 17:49:42 +0000
Message-ID: <549201.c5182661902@nixpkgs.nixlore.dev>
In-Reply-To: <549201@nixpkgs.nixlore.dev>
References: <549201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549201#issuecomment-5182661902
X-GitHub-Login: Positrone311
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same problem, though i install hyprland via its flake so the output is slightly different

```error: Cannot build '/nix/store/3qxhsnw9yn6z7spx16njw73lax1dmmyx-hyprland-0.56.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0gfvyilrvm2qayvx404pndz9q6dxqn8n-hyprland-0.56.1-man
         /nix/store/7sm7rjhay59a79i18zhmh7n553qndiyr-hyprland-0.56.1-debug
         /nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1
         /nix/store/qx9mwl1v8ry7sxfgc2fpsp72fmay2m73-hyprland-0.56.1-dev
       Last 25 log lines:
       > --   No package 'udis86' found
       > -- Found Python3: /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14 (found version "3.14.6") found components: Interpreter
       > Building itab.c/itab.h...
       > -- udis86 dependency not found, falling back to subproject
       > -- Found wayland-protocols at //nix/store/3x49w2va1a3m60v9kdcd8qxmqcz3z2w8-wayland-protocols-1.49/share/wayland-protocols
       > -- Found wayland-scanner pkgdatadir at //nix/store/by8lpjalxynan51w9whykw0g9qgy49md-wayland-scanner-1.26.0/share/wayland
       > -- Configuring Hyprland in Release with CMake
       > -- Checking deps...
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
       > -- Found Threads: TRUE
       > -- Found OpenGL: /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib/libOpenGL.so  found components: GLES3
       > -- glaze dependency not found, retrieving v7.2.0 with FetchContent
       > CMake Error at /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject/shared_internal_commands.cmake:928 (message):
       >   error: could not find git for clone of glaze
       > Call Stack (most recent call first):
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:1703 (_ep_add_download_command)
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:1620 (__FetchContent_populateDirect)
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2158:EVAL:2 (__FetchContent_doPopulation)
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2158 (cmake_language)
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2399 (__FetchContent_Populate)
       >   CMakeLists.txt:144 (FetchContent_MakeAvailable)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/3qxhsnw9yn6z7spx16njw73lax1dmmyx-hyprland-0.56.1.drv
error: Cannot build '/nix/store/3qxhsnw9yn6z7spx16njw73lax1dmmyx-hyprland-0.56.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0gfvyilrvm2qayvx404pndz9q6dxqn8n-hyprland-0.56.1-man
         /nix/store/7sm7rjhay59a79i18zhmh7n553qndiyr-hyprland-0.56.1-debug
         /nix/store/ns80x107dbx1kcx3fvpkqqg1ljfrppn7-hyprland-0.56.1
         /nix/store/qx9mwl1v8ry7sxfgc2fpsp72fmay2m73-hyprland-0.56.1-dev
       Last 25 log lines:
       > --   No package 'udis86' found
       > -- Found Python3: /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14 (found version "3.14.6") found components: Interpreter
       > Building itab.c/itab.h...
       > -- udis86 dependency not found, falling back to subproject
       > -- Found wayland-protocols at //nix/store/3x49w2va1a3m60v9kdcd8qxmqcz3z2w8-wayland-protocols-1.49/share/wayland-protocols
       > -- Found wayland-scanner pkgdatadir at //nix/store/by8lpjalxynan51w9whykw0g9qgy49md-wayland-scanner-1.26.0/share/wayland
       > -- Configuring Hyprland in Release with CMake
       > -- Checking deps...
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
       > -- Found Threads: TRUE
       > -- Found OpenGL: /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib/libOpenGL.so  found components: GLES3
       > -- glaze dependency not found, retrieving v7.2.0 with FetchContent
       > CMake Error at /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject/shared_internal_commands.cmake:928 (message):
       >   error: could not find git for clone of glaze
       > Call Stack (most recent call first):
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:1703 (_ep_add_download_command)
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:1620 (__FetchContent_populateDirect)
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2158:EVAL:2 (__FetchContent_doPopulation)
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2158 (cmake_language)
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FetchContent.cmake:2399 (__FetchContent_Populate)
       >   CMakeLists.txt:144 (FetchContent_MakeAvailable)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/3qxhsnw9yn6z7spx16njw73lax1dmmyx-hyprland-0.56.1.drv
error: Cannot build '/nix/store/nmv8kq2vhpfcgn49zriqr2yfywsnh3q8-desktops.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hncx81ndvsxkdhwv786n5jcqq3s0dk1k-desktops
error: Cannot build '/nix/store/hjnqlvlv4s2gbdaf88hcm35ps4h81d14-ensure-all-wrappers-paths-exist.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6kf9gvxpr7zf0w3pvqzav4ip1x28c332-ensure-all-wrappers-paths-exist
error: Cannot build '/nix/store/734whlvyda2i233vpkf9whmx7ajdsv64-hyprshot-1.3.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5r0a1kqmn0lxka8vvvwhi2l83if30cdg-hyprshot-1.3.0
error: Cannot build '/nix/store/rk9rrd80vqwhw5z38d2lihi59jlf21x8-security-wrapper-Hyprland-x86_64-unknown-linux-musl.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iyz99c97h4vari09c5748r5qbq6kh647-security-wrapper-Hyprland-x86_64-unknown-linux-musl
error: Cannot build '/nix/store/54n7craflcjrn5y55i34vrafz1lpyn33-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d2g1xbsmycpw6frvfrnsykpva0240pfj-system-path
error: Cannot build '/nix/store/a2vs1g61lc5rxgr339y59cqqj1fp05fd-xdg-desktop-portal-hyprland-1.4.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1nm68lyp9658mfb822s3cklmnsfc7hv7-xdg-desktop-portal-hyprland-1.4.1
         /nix/store/627yacz2nliy0nsk5cv9p6ngp7hs6yl3-xdg-desktop-portal-hyprland-1.4.1-debug
error: Cannot build '/nix/store/5w1696xgfjwgy15b3qqxv8gcf050y0rn-nixos-system-desktop-26.11.20260804.e72e4f2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lzf2n03mzs7zph6rsbzf70a1z6i9jagf-nixos-system-desktop-26.11.20260804.e72e4f2
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."desktop".config.system.build.toplevel' --no-link' returned non-zero exit status 1.```
