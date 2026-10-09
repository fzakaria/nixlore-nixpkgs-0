From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwbxml: modernize
Date: Fri, 09 Oct 2026 22:31:06 +0000
Message-ID: <570048.c6090338414@nixpkgs.nixlore.dev>
In-Reply-To: <570048@nixpkgs.nixlore.dev>
References: <570048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570048#issuecomment-6090338414
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570048 --additional-package libwbxml.tests`
Commit: `0202ac5c92bcdce5fac1612b7aafef52676c85cc`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- libwbxml.tests.cmake-config

  ✅ 1 test built:

- libwbxml.tests.pkg-config

  ✅ 1 package built:

- libwbxml

---

libwbxml.tests.cmake-config
<pre>  CMake did not find one.

  Could not find a package configuration file provided by &quot;Expat&quot; with any of
  the following names:

    Expat.cps
    expat.cps
    ExpatConfig.cmake
    expat-config.cmake

  Add the installation prefix of &quot;Expat&quot; to CMAKE_PREFIX_PATH or set
  &quot;Expat_DIR&quot; to a directory containing one of the above files.  If &quot;Expat&quot;
  provides a separate development package or SDK, be sure it has been
  installed.
Call Stack (most recent call first):
  CMakeLists.txt:4 (find_package)

-- Configuring incomplete, errors occurred!
❌ cmake-config module libwbxml2 was not found</pre>
