From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr, trellis: update to fix Boost 1.87+ compatibility
Date: Mon, 23 Feb 2026 23:21:34 +0000
Message-ID: <493397.c3947891844@nixpkgs.nixlore.dev>
In-Reply-To: <493397@nixpkgs.nixlore.dev>
References: <493397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397#issuecomment-3947891844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493397`
Commit: `44da91ee4ff8811be1f7a22f8cd2978d4f8419da`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- glasgow
- glasgow.dist
- nextpnr
- nextpnrWithGui

  :white_check_mark: 1 package built:

- trellis

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- glasgow
- glasgow.dist
- nextpnr
- nextpnrWithGui

  :white_check_mark: 1 package built:

- trellis

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- nextpnr
- nextpnrWithGui

  :white_check_mark: 1 package built:

- trellis

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- glasgow
- glasgow.dist
- nextpnr
- nextpnrWithGui

  :white_check_mark: 1 package built:

- trellis

---

Error logs: `x86_64-linux`

nextpnr
<pre>-- Performing Test HAS_Wno-format-truncation
-- Performing Test HAS_Wno-format-truncation - Success
CMake Error at /nix/store/0l48q7fbvh5y0p1mrbw4bryzqv159l4y-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/0l48q7fbvh5y0p1mrbw4bryzqv159l4y-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:176 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-linux`

nextpnr
<pre>-- Performing Test HAS_Wno-format-truncation
-- Performing Test HAS_Wno-format-truncation - Success
CMake Error at /nix/store/ya4ghyhl1lbbxm1229mb719sqp6rqhqy-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/ya4ghyhl1lbbxm1229mb719sqp6rqhqy-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/jzkw4x0b77fv2il53vpp6fylc09a6p75-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:176 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `x86_64-darwin`

nextpnr
<pre>-- Performing Test HAS_Wno-format-truncation
-- Performing Test HAS_Wno-format-truncation - Success
CMake Error at /nix/store/v8pwhpxq7xpq1g7gdhj7hlm8wmn6qim4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/v8pwhpxq7xpq1g7gdhj7hlm8wmn6qim4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/y2l23rw0nmn0a0fiv6a63faxbwn1vvca-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:176 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-darwin`

nextpnr
<pre>-- Performing Test HAS_Wno-format-truncation
-- Performing Test HAS_Wno-format-truncation - Success
CMake Error at /nix/store/k5a24gp2r9rvn9jhrvn4g63a63kc3hpa-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/k5a24gp2r9rvn9jhrvn4g63a63kc3hpa-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/nyj5c3998hrgrjs9ljn437kxvg9mfgsq-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:176 (find_package)

-- Configuring incomplete, errors occurred!</pre>
