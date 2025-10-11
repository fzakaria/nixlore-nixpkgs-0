From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20230101 -> 20251009
Date: Sat, 11 Oct 2025 14:30:08 +0000
Message-ID: <450770.c3393383443@nixpkgs.nixlore.dev>
In-Reply-To: <450770@nixpkgs.nixlore.dev>
References: <450770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450770#issuecomment-3393383443
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450770 --package fontforge-fonttools --package fontforge-gtk --package fontforge`
Commit: `f87f0618cbce5eb2d32107f870b806d3105b97de`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fontforge-gtk

  :white_check_mark: 1 package built:

- fontforge

---

Error logs: `x86_64-linux`

fontforge-gtk
<pre>Perhaps you should add the directory containing `sysprof-capture-4.pc&#x27;
to the PKG_CONFIG_PATH environment variable
Package &#x27;sysprof-capture-4&#x27;, required by &#x27;glib-2.0&#x27;, not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc&#x27;
to the PKG_CONFIG_PATH environment variable
Package &#x27;sysprof-capture-4&#x27;, required by &#x27;glib-2.0&#x27;, not found
-- Checking for module &#x27;gtkmm-3.0&#x27;
--   No package &#x27;gtkmm-3.0&#x27; found
CMake Error at /nix/store/a9j5aj0g9d9872wpflidbx10775nfnlq-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:639 (message):
  The following required packages were not found:

   - gtkmm-3.0

Call Stack (most recent call first):
  /nix/store/a9j5aj0g9d9872wpflidbx10775nfnlq-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:867 (_pkg_check_modules_internal)
  CMakeLists.txt:132 (pkg_check_modules)

-- Configuring incomplete, errors occurred!</pre>
