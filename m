From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 13:28:35 +0000
Message-ID: <454801.c3436998353@nixpkgs.nixlore.dev>
In-Reply-To: <454801@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#issuecomment-3436998353
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, the build fails without `pkg-config`, I added it again.

```
- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/s0y168j937rkyz3xmai76b04s2gy4qgq-nixbit-0.1.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/h269wwxn4g5saknh3fiq43c6cspk68xw-nixbit-0.1.3
       Last 25 log lines:
       > -- Performing Test _OFFT_IS_64BIT - Success
       > -- Performing Test HAVE_DATE_TIME
       > -- Performing Test HAVE_DATE_TIME - Success
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
       > -- Found Threads: TRUE
       > -- Performing Test HAVE_STDATOMIC
       > -- Performing Test HAVE_STDATOMIC - Success
       > -- Found WrapAtomic: TRUE
       > -- Found OpenGL: /nix/store/mgppy9n5qcj0i8g5n4zk0a2mdvnhgcf7-libglvnd-1.7.0/lib/libOpenGL.so
       > -- Found WrapOpenGL: TRUE
       > -- Found WrapVulkanHeaders: /nix/store/3x5m49ikw6fa5ymrvi4x1l2vipv7y38g-vulkan-headers-1.4.321.0/include
       > -- Found KF6CoreAddons: /nix/store/wc02054grimsijxvl1mdbycx8cd7c3sn-kcoreaddons-6.19.0-dev/lib/cmake/KF6CoreAddons/KF6CoreAddonsConfig.cmake (found version "6.19.0")
       > -- Found Gettext: /nix/store/vxhqq9paalnry3qaxlfhiqda9886akd3-gettext-0.25.1/bin/msgmerge (found version "0.25.1")
       > -- Found KF6I18n: /nix/store/9ipil7wn7vaph19fkmg63i0xpsj3cir0-ki18n-6.19.0-dev/lib/cmake/KF6I18n/KF6I18nConfig.cmake (found version "6.19.0")
       > -- Found KF6: success (found version "6.19.0") found components: CoreAddons I18n
       > CMake Error at /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
       >   Could NOT find PkgConfig (missing: PKG_CONFIG_EXECUTABLE)
       > Call Stack (most recent call first):
       >   /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPkgConfig.cmake:108 (find_package_handle_standard_args)
       >   CMakeLists.txt:36 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
```
