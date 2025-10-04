From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.1.1 -> 4.1.2
Date: Sat, 04 Oct 2025 13:59:12 +0000
Message-ID: <446919.c3368280223@nixpkgs.nixlore.dev>
In-Reply-To: <446919@nixpkgs.nixlore.dev>
References: <446919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446919#issuecomment-3368280223
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446919`
Commit: `d76eee5ad9f1aea8b6ce7c7769c024ab50f45324`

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
<pre>Call Stack (most recent call first):
  plugins/input/tiles/CMakeLists.txt:3 (mapnik_find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/20cck0r5dvh21c4w7wy8j3f7cc6wb5k2-boost-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found suitable version &quot;1.87.0&quot;, minimum required is &quot;1.83&quot;) found components: context
-- Using Boost version: 1.87.0
-- Checking for module &#x27;openssl&#x27;
--   No package &#x27;openssl&#x27; found
CMake Error at /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPkgConfig.cmake:645 (message):
  The following required packages were not found:

   - openssl

Call Stack (most recent call first):
  /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPkgConfig.cmake:873 (_pkg_check_modules_internal)
  cmake/MapnikFindPackage.cmake:38 (pkg_check_modules)
  plugins/input/tiles/CMakeLists.txt:13 (mapnik_pkg_check_modules)

-- Configuring incomplete, errors occurred!</pre>
