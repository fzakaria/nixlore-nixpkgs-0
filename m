From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Sat, 25 Apr 2026 14:42:25 +0000
Message-ID: <495872.c4319856727@nixpkgs.nixlore.dev>
In-Reply-To: <495872@nixpkgs.nixlore.dev>
References: <495872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495872#issuecomment-4319856727
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495872`
Commit: `e9cc3d83aa7ef165853bf14db53fb1df9213e4cc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- onedpl

---

Error logs: `x86_64-linux`

onedpl
<pre>cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/share/doc/oneDPL -DCMAKE_INSTALL_INFODIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1/lib -DCMAKE_STRIP=/nix/store/bnsr6lhm6k93a0isg3205aj1wjfa8r3g-intel-llvm-unstable-2025-11-14/bin/strip -DCMAKE_RANLIB=/nix/store/bnsr6lhm6k93a0isg3205aj1wjfa8r3g-intel-llvm-unstable-2025-11-14/bin/ranlib -DCMAKE_AR=/nix/store/bnsr6lhm6k93a0isg3205aj1wjfa8r3g-intel-llvm-unstable-2025-11-14/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/6qnknaik4slf9kx3my1lx9yr7q04x0bg-onedpl-2022.11.1 -DONEDPL_BACKEND:STRING=dpcpp
-- The CXX compiler identification is Clang 22.0.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/bnsr6lhm6k93a0isg3205aj1wjfa8r3g-intel-llvm-unstable-2025-11-14/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring oneDPL 2022.11.0
-- Checking for SYCL support
-- Performing Test _fsycl_option
-- Performing Test _fsycl_option - Success
-- Looking for C++ include sycl/sycl.hpp
-- Looking for C++ include sycl/sycl.hpp - not found
-- Looking for C++ include CL/sycl.hpp
-- Looking for C++ include CL/sycl.hpp - not found
CMake Error at CMakeLists.txt:112 (message):
  SYCL is not supported.  It is required for ONEDPL_BACKEND=dpcpp

-- Configuring incomplete, errors occurred!</pre>
