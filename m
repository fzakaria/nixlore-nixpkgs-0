From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freesmlauncher: init at 2.2.2
Date: Thu, 06 Aug 2026 12:01:42 +0000
Message-ID: <549018.c5204374441@nixpkgs.nixlore.dev>
In-Reply-To: <549018@nixpkgs.nixlore.dev>
References: <549018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549018#issuecomment-5204374441
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549018`
Commit: `71e2d3ef442e116a7f06472f7a5900fd14f4e43a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- freesmlauncher
- freesmlauncher-unwrapped

---

freesmlauncher-unwrapped
<pre>-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:162 (find_package):
  Could not find a package configuration file provided by &quot;ECM&quot; with any of
  the following names:

    ECM.cps
    ecm.cps
    ECMConfig.cmake
    ecm-config.cmake

  Add the installation prefix of &quot;ECM&quot; to CMAKE_PREFIX_PATH or set &quot;ECM_DIR&quot;
  to a directory containing one of the above files.  If &quot;ECM&quot; provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>
