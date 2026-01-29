From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost187 -> boost189
Date: Thu, 29 Jan 2026 15:35:32 +0000
Message-ID: <460515.c3818451746@nixpkgs.nixlore.dev>
In-Reply-To: <460515@nixpkgs.nixlore.dev>
References: <460515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460515#issuecomment-3818451746
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460515 --package arc_unpacker --package librime --package dtee --package srsran --package eiquadprog --package qbittorrent --package brewtarget --package nova-filters --package performous --package audiowaveform --package knobkraft-orm --package cairomm_1_16 --package flightgear --package polymake --package nix-du --package xmlcopyeditor --package arjun-cnf --package hamlib_4 --package innoextract --package jasp-desktop`
Commit: `186f1b3fd624e63c99fe0780a6abcc84008887e9`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- arc_unpacker
- innoextract
- jasp-desktop
- performous
- srsran
- srsran.dev (srsran.dev.dev)

  :white_check_mark: 17 packages built:

- arjun-cnf
- audiowaveform
- brewtarget
- cairomm_1_16
- cairomm_1_16.dev (cairomm_1_16.dev.dev)
- dtee
- eiquadprog
- eiquadprog.doc (eiquadprog.doc.doc)
- flightgear
- hamlib_4
- knobkraft-orm
- librime
- nix-du
- nova-filters
- polymake
- qbittorrent
- xmlcopyeditor

---

Error logs: `x86_64-linux`

arc_unpacker
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/7n6cnv3hy65am4kcdh4m7nfkihhcvld0-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/7n6cnv3hy65am4kcdh4m7nfkihhcvld0-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/n38khwgydcb8j7war9swavpg022wsw9i-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:22 (find_package)

-- Configuring incomplete, errors occurred!</pre>

innoextract
<pre>-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
-- Could NOT find Python (missing: Python_EXECUTABLE Interpreter)
-- Found LZMA: /nix/store/a6psyn1h7xg9yd4i93nwd1kjs35p6mb7-xz-5.8.2/lib/liblzma.so
CMake Error at /nix/store/7n6cnv3hy65am4kcdh4m7nfkihhcvld0-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/7n6cnv3hy65am4kcdh4m7nfkihhcvld0-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  CMakeLists.txt:176 (find_package)

-- Configuring incomplete, errors occurred!</pre>

performous
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/7n6cnv3hy65am4kcdh4m7nfkihhcvld0-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/7n6cnv3hy65am4kcdh4m7nfkihhcvld0-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/n38khwgydcb8j7war9swavpg022wsw9i-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  game/CMakeLists.txt:92 (find_package)

-- Configuring incomplete, errors occurred!</pre>

srsran
<pre>-- Checking for module &#x27;SoapySDR&#x27;
--   Found SoapySDR, version 0.8.1
-- Found libSOAPYSDR: /nix/store/padvc4j52091v2hrl3xlix7sa11wwa6b-soapysdr-0.8.1-unstable-2025-10-05-03/include, /nix/store/padvc4j52091v2hrl3xlix7sa11wwa6b-soapysdr-0.8.1-unstable-2025-10-05-03/lib/libSoapySDR.so
-- FINDING ZEROMQ.
-- Checking for module &#x27;ZeroMQ&#x27;
--   No package &#x27;ZeroMQ&#x27; found
-- Found libZEROMQ: /nix/store/ggc2n1ygk33zm666jpq7wqr9nsnn9rvb-zeromq-4.3.5/include, /nix/store/ggc2n1ygk33zm666jpq7wqr9nsnn9rvb-zeromq-4.3.5/lib/libzmq.so
CMake Warning (dev) at CMakeLists.txt:290 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run &quot;cmake
  --help-policy CMP0167&quot; for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Could NOT find Boost: missing: system (found /nix/store/7n6cnv3hy65am4kcdh4m7nfkihhcvld0-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake (found suitable version &quot;1.89.0&quot;, minimum required is &quot;1.35&quot;))
CMake Error at CMakeLists.txt:296 (message):
  Boost required to build srsRAN

-- Configuring incomplete, errors occurred!</pre>
