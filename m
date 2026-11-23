From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpp-utilities: enable strictDeps, structuredAttrs, add pkgConfigModules/testMetaPkgConfig, modernize
Date: Mon, 23 Nov 2026 19:50:09 +0000
Message-ID: <592218.c7112170795@nixpkgs.nixlore.dev>
In-Reply-To: <592218@nixpkgs.nixlore.dev>
References: <592218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592218#issuecomment-7112170795
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592218 --tests`
Commit: `bb00bdf7a00132fac0d846f581b6c2a79a02403f`

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- libsForQt5.qtforkawesome
- libsForQt5.qtutilities
- syncthingtray
- syncthingtray-minimal
- tageditor

  ✅ 1 test built:

- cpp-utilities.tests.pkg-config

  ✅ 4 packages built:

- cpp-utilities
- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- kdePackages.qtutilities (qt6Packages.qtutilities)
- tagparser

---

syncthingtray-minimal
<pre>  cli/CMakeLists.txt:51 (include)

-- Using template for config.h.in from CPP_UTILITIES installation.
-- Linking syncthingmodel against special library for std::filesystem support is not required.
-- Configuring project syncthingmodel
-- Using default CXX11-ABI (not forcing old CXX11-ABI of libstdc++).
-- For the check target to work, it is required to call enable_testing() on the source directory root.
CMake Warning at /nix/store/l27aarxahrmywpc5a13awwac7vj1cszn-cpp-utilities-5.37.0/share/c++utilities/cmake/modules/BasicConfig.cmake:427 (message):
  Format rules for clang-format not found.
Call Stack (most recent call first):
  syncthingmodel/CMakeLists.txt:85 (include)

-- Building with Qt Widgets GUI.
-- Building WITHOUT Qt Quick GUI.
-- Linking syncthingmodel against Qt module Qt6::Concurrent.
-- Linking syncthingmodel against Qt module Qt6::Network.
-- Found OpenGL: /nix/store/2zkz5kim8b8qg8f8ngl78mi9wkzbcklw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found WrapOpenGL: TRUE</pre>
