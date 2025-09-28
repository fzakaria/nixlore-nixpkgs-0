From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopehal-apps: 0-unstable-2024-09-16 -> 0.1
Date: Sun, 28 Sep 2025 07:43:16 +0000
Message-ID: <446585.c3342484871@nixpkgs.nixlore.dev>
In-Reply-To: <446585@nixpkgs.nixlore.dev>
References: <446585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446585#issuecomment-3342484871
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446585`
Commit: `edb248b1df1f6556443b236d12892dbef58f7073`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scopehal-apps

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scopehal-apps

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- scopehal-apps

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- scopehal-apps

---

Error logs: `x86_64-darwin`

scopehal-apps
<pre>-- Detecting CXX compile features - done
-- Could NOT find Git (missing: GIT_EXECUTABLE)
Git not detected, scopehal-apps version unknown
-- Found PkgConfig: /nix/store/za7iazvgg64cs4gmshnk540mjf5yxm9f-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenMP_C: -fopenmp=libomp (found version &quot;5.1&quot;)
-- Found OpenMP_CXX: -fopenmp=libomp (found version &quot;5.1&quot;)
-- Found OpenMP: TRUE (found version &quot;5.1&quot;)
-- Found glslc: /nix/store/j1k4ilwmqir2h576vcf727pc3chnaq7r-shaderc-2025.3-bin/bin/glslc
-- Checking for module &#x27;hidapi&#x27;
--   Found hidapi, version 0.15.0
-- Found ZLIB: /nix/store/3rr56b63qirkys6dwf3izwf2nddyr27k-zlib-1.3.1/lib/libz.dylib (found version &quot;1.3.1&quot;)
-- Found PNG: /nix/store/4sycqja7q80i54r7rflmx2g86nvycxrw-libpng-apng-1.6.49/lib/libpng.dylib (found version &quot;1.6.49&quot;)
CMake Error at src/ngscopeclient/CMakeLists.txt:264 (message):
  failed to find Homebrew prefix for molten-vk

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-darwin`

scopehal-apps
<pre>-- Detecting CXX compile features - done
-- Could NOT find Git (missing: GIT_EXECUTABLE)
Git not detected, scopehal-apps version unknown
-- Found PkgConfig: /nix/store/yc7mj2h6kh2cm4h61v57c5qmycaq4x2z-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenMP_C: -fopenmp=libomp (found version &quot;5.1&quot;)
-- Found OpenMP_CXX: -fopenmp=libomp (found version &quot;5.1&quot;)
-- Found OpenMP: TRUE (found version &quot;5.1&quot;)
-- Found glslc: /nix/store/xwap19mz3mmiwy1vj9n5z1ga6cmm26km-shaderc-2025.3-bin/bin/glslc
-- Checking for module &#x27;hidapi&#x27;
--   Found hidapi, version 0.15.0
-- Found ZLIB: /nix/store/nx8r6a40877h1dmb8cm7lhl1ch2yb4jc-zlib-1.3.1/lib/libz.dylib (found version &quot;1.3.1&quot;)
-- Found PNG: /nix/store/3phm5w9qv904sk76q4srxml0b8dc8iqp-libpng-apng-1.6.49/lib/libpng.dylib (found version &quot;1.6.49&quot;)
CMake Error at src/ngscopeclient/CMakeLists.txt:264 (message):
  failed to find Homebrew prefix for molten-vk

-- Configuring incomplete, errors occurred!</pre>
