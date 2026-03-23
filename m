From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmvs: 2.2.0 -> 2.4.0
Date: Mon, 23 Mar 2026 16:38:48 +0000
Message-ID: <488214.r3993075794@nixpkgs.nixlore.dev>
In-Reply-To: <488214@nixpkgs.nixlore.dev>
References: <488214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488214#pullrequestreview-3993075794
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It doesn't build for me on top of current master:

```
CMake Error at /nix/store/j9a9cgdw7gai3cb6agjf4pnsmvg3lg90-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by "boost_system"
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of "boost_system" to CMAKE_PREFIX_PATH or set
  "boost_system_DIR" to a directory containing one of the above files.  If
  "boost_system" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/j9a9cgdw7gai3cb6agjf4pnsmvg3lg90-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  CMakeLists.txt:238 (FIND_PACKAGE)
```
