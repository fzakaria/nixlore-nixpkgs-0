From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Fri, 01 May 2026 11:48:55 +0000
Message-ID: <461881.c4359136075@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4359136075
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461881`
Commit: [`d626fe752b6dd206aa76ecc1450f305f9cbfff91`](https://github.com/NixOS/nixpkgs/commit/d626fe752b6dd206aa76ecc1450f305f9cbfff91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d626fe752b6dd206aa76ecc1450f305f9cbfff91..pull/461881/head))
Merge: [`0499362b57a78963d00c587b1fc89f61e5ece355`](https://github.com/NixOS/nixpkgs/commit/0499362b57a78963d00c587b1fc89f61e5ece355)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25213143593

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- polymc
- polymc-unwrapped

---

Error logs: `x86_64-linux`

polymc-unwrapped
<pre>-- Git tag: GIT-NOTFOUND
-- Git refspec: GITDIR-NOTFOUND
Strict DRM is enabled.
CMake Error at CMakeLists.txt:184 (find_package):
  By not providing &quot;FindQt6.cmake&quot; in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by &quot;Qt6&quot;, but
  CMake did not find one.

  Could not find a package configuration file provided by &quot;Qt6&quot; with any of
  the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of &quot;Qt6&quot; to CMAKE_PREFIX_PATH or set &quot;Qt6_DIR&quot;
  to a directory containing one of the above files.  If &quot;Qt6&quot; provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- polymc
- polymc-unwrapped

---

Error logs: `aarch64-linux`

polymc-unwrapped
<pre>-- Git tag: GIT-NOTFOUND
-- Git refspec: GITDIR-NOTFOUND
Strict DRM is enabled.
CMake Error at CMakeLists.txt:184 (find_package):
  By not providing &quot;FindQt6.cmake&quot; in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by &quot;Qt6&quot;, but
  CMake did not find one.

  Could not find a package configuration file provided by &quot;Qt6&quot; with any of
  the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of &quot;Qt6&quot; to CMAKE_PREFIX_PATH or set &quot;Qt6_DIR&quot;
  to a directory containing one of the above files.  If &quot;Qt6&quot; provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>
