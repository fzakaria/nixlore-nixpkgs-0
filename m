From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frei0r
Date: Thu, 06 Aug 2026 08:54:11 +0000
Message-ID: <549395.c5202501531@nixpkgs.nixlore.dev>
In-Reply-To: <549395@nixpkgs.nixlore.dev>
References: <549395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549395#issuecomment-5202501531
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on nixos-unstable linux-x86_64 too with cudaSupport:
frei0r-plugins-3.2.1

```
       > CMake Error at /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:911 (message):
       >   Could not find `nvcc` executable in any searched paths, please set
       >   CUDAToolkit_ROOT
       > Call Stack (most recent call first):
       >   /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindCUDAToolkit.cmake:962 (_CUDAToolkit_find_failure_message)
       >   /nix/store/153zwn96df5g76ahwl2pcn5hsi6xxgmg-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
       >   /nix/store/153zwn96df5g76ahwl2pcn5hsi6xxgmg-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   CMakeLists.txt:27 (find_package)
```
