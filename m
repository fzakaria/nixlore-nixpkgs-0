From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Sun, 26 Jul 2026 12:56:00 +0000
Message-ID: <541907.c5083563529@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5083563529
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently seems to be blocked here, as `intel-ocloc` isn't packaged:

```
-- Found SYCL: /nix/store/pzbicirvqiillahqhnqk97w0a0n08csq-intel-llvm-unstable-2025-11-14/lib/libsycl.so (found version "8.0.0")
-- Found LevelZero: /nix/store/5vvsv0gmk6p2jw2pyq7nab7ryajp68li-level-zero-1.32.0/lib/libze_loader.so
-- oneAPI ocloc directory not found as /nix/store/pzbicirvqiillahqhnqk97w0a0n08csq-intel-llvm-unstable-2025-11-14/lib/ocloc. A different ocloc directory can be set using OCLOC_INSTALL_DIR cmake variable.
CMake Error at build_files/cmake/macros.cmake:1452 (message):
  ocloc required but not found
Call Stack (most recent call first):
  intern/cycles/cmake/external_libs.cmake:207 (set_and_warn_library_found)
  intern/cycles/CMakeLists.txt:25 (include)
```
