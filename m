From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.3.2 -> 4.4.0, biblesync 2.1.0 -> 2.2.0
Date: Mon, 10 Aug 2026 23:17:23 +0000
Message-ID: <548658.c5247105918@nixpkgs.nixlore.dev>
In-Reply-To: <548658@nixpkgs.nixlore.dev>
References: <548658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548658#issuecomment-5247105918
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548658`
Commit: `042ce343dd02bde6b8077a568d0c762f9aac15f3`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- biblesync
- xiphos

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- biblesync
- xiphos

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 1 package failed to build:

- biblesync

---

biblesync
<pre>-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Deprecation Warning at CMakeLists.txt:11 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at cmake/FindUUID.cmake:106 (message):
  Could not find UUID
Call Stack (most recent call first):
  CMakeLists.txt:43 (FIND_PACKAGE)

-- Configuring incomplete, errors occurred!</pre>
