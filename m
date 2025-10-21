From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: fix build on darwin
Date: Tue, 21 Oct 2025 18:31:30 +0000
Message-ID: <452143.c3428705008@nixpkgs.nixlore.dev>
In-Reply-To: <452143@nixpkgs.nixlore.dev>
References: <452143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452143#issuecomment-3428705008
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452143`
Commit: `cb95077c89f7c6a6d612d98674e9258cda26d2ca`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- mysql-shell (mysql-shell_8)
- mysql-shell-innovation

---

Error logs: `aarch64-darwin`

mysql-shell
<pre>-- CURL_VERSION (system) is 8.16
-- RAPIDJSON_INCLUDE_DIR /nix/var/nix/builds/nix-86204-377643222/mysql/extra/rapidjson/include
-- RAPIDJSON_MAJOR_VERSION is 1
-- RAPIDJSON_MINOR_VERSION is 1
-- Looking for fido.h
-- Looking for fido.h - found
-- FIDO_VERSION (system) is 1.16.0
CMake Error at CMakeLists.txt:2043 (MESSAGE):
  WITH_ICU=system is not compatible with Homebrew boost

  MySQL depends on boost_1_84_0 with a set of patches.

  Including headers from /opt/homebrew/include will break the build.

  Please use WITH_ICU=bundled

  or do &#x27;brew uninstall boost&#x27; or &#x27;brew unlink boost&#x27;

-- Configuring incomplete, errors occurred!</pre>

mysql-shell-innovation
<pre>-- CURL_VERSION (system) is 8.16
-- RAPIDJSON_INCLUDE_DIR /nix/var/nix/builds/nix-86204-377643223/mysql/extra/rapidjson/include
-- RAPIDJSON_MAJOR_VERSION is 1
-- RAPIDJSON_MINOR_VERSION is 1
-- Looking for fido.h
-- Looking for fido.h - found
-- FIDO_VERSION (system) is 1.16.0
CMake Error at CMakeLists.txt:2080 (MESSAGE):
  WITH_ICU=system is not compatible with Homebrew boost

  MySQL depends on boost_1_87_0 with a set of patches.

  Including headers from /opt/homebrew/include will break the build.

  Please use WITH_ICU=bundled

  or do &#x27;brew uninstall boost&#x27; or &#x27;brew unlink boost&#x27;

-- Configuring incomplete, errors occurred!</pre>
