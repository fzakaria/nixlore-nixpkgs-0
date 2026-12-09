From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darling: re init at unstable-2026-06-09
Date: Wed, 09 Dec 2026 15:21:32 +0000
Message-ID: <548378.c7555952037@nixpkgs.nixlore.dev>
In-Reply-To: <548378@nixpkgs.nixlore.dev>
References: <548378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548378#issuecomment-7555952037
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548378`
Commit: `b54a3f2e422cef04d50c9f513cade949853a8cd3`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- darling

---

darling
<pre>
-- Found Setcap: /nix/store/p0wvr9gzjm57iz1faxyqnxfyb9c6bb9r-libcap-2.78/bin/setcap
-- Compiler include path detected as /nix/store/jk1gs3v3ykcn4k7kdwrl5i20gpf6g7nj-clang-wrapper-21.1.8/resource-root/include/
-- Found BISON: /nix/store/daxvzr83k9lpns4ssjglk401sfk3836f-bison-3.8.2/bin/bison (found version &quot;3.8.2&quot;)
-- Found FLEX: /nix/store/h8ldfrkdhj5yb6pv1x92w4h1fjy0xq8x-flex-2.6.4/bin/flex (found version &quot;2.6.4&quot;)
-- Found PkgConfig: /nix/store/pwb58krz8i9lh9dhgi3nzp046abawapl-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- Checking for one of the modules &#x27;openssl&#x27;
-- Checking for module &#x27;fuse&#x27;
--   No package &#x27;fuse&#x27; found
CMake Error at /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPkgConfig.cmake:1243 (message):
  The following required packages were not found:

   - fuse

Call Stack (most recent call first):
  /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPkgConfig.cmake:1295 (_pkg_check_modules_internal)
  src/external/darling-dmg/CMakeLists.txt:122 (pkg_check_modules)

-- Configuring incomplete, errors occurred!</pre>
