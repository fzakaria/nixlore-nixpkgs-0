From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.1.1 -> 4.1.2
Date: Sun, 28 Sep 2025 14:18:28 +0000
Message-ID: <446919.c3343528028@nixpkgs.nixlore.dev>
In-Reply-To: <446919@nixpkgs.nixlore.dev>
References: <446919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446919#issuecomment-3343528028
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446919`
Commit: `faf0b8ec9d49285d9579050124ec539d70f61aaa`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mapnik
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist

---

Error logs: `x86_64-linux`

mapnik
<pre>-- Using JPEG version: 62
-- Found TIFF: /nix/store/0q4a1jjmxcvar584sdgig0rd0mn8sxrw-libtiff-4.7.0-dev/lib/cmake/tiff (found version &quot;4.7.0&quot;)
-- Using TIFF version: 4.7.0
-- Checking for module &#x27;libwebp&#x27;
--   Found libwebp, version 1.6.0
-- Using WebP version: 1.6.0
-- Checking for module &#x27;libavif&#x27;
--   No package &#x27;libavif&#x27; found
CMake Error at /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPkgConfig.cmake:645 (message):
  The following required packages were not found:

   - libavif

Call Stack (most recent call first):
  /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPkgConfig.cmake:873 (_pkg_check_modules_internal)
  cmake/MapnikFindPackage.cmake:38 (pkg_check_modules)
  CMakeLists.txt:333 (mapnik_pkg_check_modules)

-- Configuring incomplete, errors occurred!</pre>
