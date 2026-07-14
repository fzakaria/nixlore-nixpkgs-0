From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender: (Enhancement) add oneAPI support
Date: Tue, 14 Jul 2026 18:28:40 +0000
Message-ID: <447245.c4972614795@nixpkgs.nixlore.dev>
In-Reply-To: <447245@nixpkgs.nixlore.dev>
References: <447245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447245#issuecomment-4972614795
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `intel-compute-runtime` and `level-zero`.

Adding the runtime to `buildInputs` and L0 to `nativeBuildInputs` doesn't work though.

```
-- Could NOT find SYCL (missing: SYCL_LIBRARY SYCL_INCLUDE_DIR) 
-- Found LevelZero: /nix/store/7r75i0yak71dgd6sd41md81p8sqcnp9j-level-zero-1.31.0/lib/libze_loader.so
CMake Error at build_files/cmake/macros.cmake:1358 (message):
  oneAPI required but not found
Call Stack (most recent call first):
  intern/cycles/cmake/external_libs.cmake:108 (set_and_warn_library_found)
  intern/cycles/CMakeLists.txt:25 (include)


-- SYCL 6.0+ or Level Zero not found, disabling WITH_CYCLES_DEVICE_ONEAPI
```
