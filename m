From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb-apache: 2.21.0 -> 2.21.1
Date: Tue, 22 Jul 2025 14:52:08 +0000
Message-ID: <427447.c3103174450@nixpkgs.nixlore.dev>
In-Reply-To: <427447@nixpkgs.nixlore.dev>
References: <427447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427447#issuecomment-3103174450
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427447`
Commit: `5db41209e37b1cb64077c4fb037fa475e4a6fce4`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 6 packages built:

- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 6 packages built:

- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 6 packages built:

- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 6 packages built:

- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---

Error logs: `x86_64-linux`

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/3ad14mrkakbd9nhkhrriy7r4wghi5j9n-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:381 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-linux`

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/zkbwxxl5i9ja5giqpmn5xgzqr4vlszs7-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:381 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `x86_64-darwin`

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/vqkcm78a2vdq2mhn6dklrw2dz56j26z2-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:381 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-darwin`

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/lhm8z2hb66nd1vzrgcx1w3sjanykqnf0-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:381 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>
