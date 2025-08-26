From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 1.9.4 -> 1.9.6
Date: Tue, 26 Aug 2025 22:50:56 +0000
Message-ID: <432698.c3225971692@nixpkgs.nixlore.dev>
In-Reply-To: <432698@nixpkgs.nixlore.dev>
References: <432698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432698#issuecomment-3225971692
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build failed

```
error: Cannot build '/nix/store/fqz7ll183p2gvxq81m15nqfnaihxlk1y-rpi-imager-1.9.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rspmwyvd3vi2ns7kihmi1m55vwd9wwjx-rpi-imager-1.9.6
       Last 25 log lines:
       > -- Looking for lzma_easy_encoder in /nix/store/9vqlyl8bba49rih9pnpkwsbx7nvg4cq7-xz-5.8.1/lib/liblzma.dylib - not found
       > -- Looking for lzma_lzma_preset in /nix/store/9vqlyl8bba49rih9pnpkwsbx7nvg4cq7-xz-5.8.1/lib/liblzma.dylib
       > -- Looking for lzma_lzma_preset in /nix/store/9vqlyl8bba49rih9pnpkwsbx7nvg4cq7-xz-5.8.1/lib/liblzma.dylib - not found
       > -- Could NOT find LibLZMA (missing: LIBLZMA_HAS_AUTO_DECODER LIBLZMA_HAS_EASY_ENCODER LIBLZMA_HAS_LZMA_PRESET) (found version "5.8.1")
       > CMake Error at /nix/store/mn8piv26gjnq7hvmsg7z97vyqcjdz5vb-cmake-3.31.7/share/cmake-3.31/Modules/ExternalProject/shared_internal_commands.cmake:943 (message):
       >   error: could not find git for clone of xz-populate
       > Call Stack (most recent call first):
       >   /nix/store/mn8piv26gjnq7hvmsg7z97vyqcjdz5vb-cmake-3.31.7/share/cmake-3.31/Modules/ExternalProject.cmake:3041 (_ep_add_download_command)
       >   CMakeLists.txt:29 (ExternalProject_Add)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > 
       > CMake Error at /nix/store/mn8piv26gjnq7hvmsg7z97vyqcjdz5vb-cmake-3.31.7/share/cmake-3.31/Modules/FetchContent.cmake:1906 (message):
       >   CMake step for xz failed: 1
       > Call Stack (most recent call first):
       >   /nix/store/mn8piv26gjnq7hvmsg7z97vyqcjdz5vb-cmake-3.31.7/share/cmake-3.31/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
       >   /nix/store/mn8piv26gjnq7hvmsg7z97vyqcjdz5vb-cmake-3.31.7/share/cmake-3.31/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
       >   /nix/store/mn8piv26gjnq7hvmsg7z97vyqcjdz5vb-cmake-3.31.7/share/cmake-3.31/Modules/FetchContent.cmake:2145 (cmake_language)
       >   /nix/store/mn8piv26gjnq7hvmsg7z97vyqcjdz5vb-cmake-3.31.7/share/cmake-3.31/Modules/FetchContent.cmake:1978:EVAL:1 (__FetchContent_Populate)
       >   /nix/store/mn8piv26gjnq7hvmsg7z97vyqcjdz5vb-cmake-3.31.7/share/cmake-3.31/Modules/FetchContent.cmake:1978 (cmake_language)
       >   CMakeLists.txt:102 (FetchContent_Populate)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/fqz7ll183p2gvxq81m15nqfnaihxlk1y-rpi-imager-1.9.6.drv
```
