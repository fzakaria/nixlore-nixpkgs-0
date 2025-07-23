From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] p2pool: 4.4 -> 4.8.1
Date: Wed, 23 Jul 2025 01:33:16 +0000
Message-ID: <427608.c3105336681@nixpkgs.nixlore.dev>
In-Reply-To: <427608@nixpkgs.nixlore.dev>
References: <427608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427608#issuecomment-3105336681
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427608 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16458991263

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- p2pool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- p2pool

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- p2pool

---

Error logs: `x86_64-darwin`

p2pool
<pre>/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(cpu_aarch64_fuchsia.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(cpu_aarch64_linux.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(cpu_aarch64_openbsd.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(cpu_aarch64_sysreg.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(cpu_aarch64_win.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(cpu_arm_freebsd.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(cpu_arm_linux.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(fips_shared_support.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(poly1305.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(poly1305_arm.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(deterministic.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(ios.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(passive.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(trusty.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(urandom.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(windows.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(thread_none.c.o) has no symbols
/nix/store/yi22n386iqm3x4j5mi8y9ca8lkqxc52d-clang-wrapper-19.1.7/bin/ranlib: file: libcrypto.a(thread_win.c.o) has no symbols
[ 13%] Built target crypto
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- p2pool

---

Error logs: `aarch64-darwin`

p2pool
<pre>[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_platform.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_process.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_query.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_rand.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_search.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_send.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strcasecmp.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strdup.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strsplit.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strerror.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_timeout.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_version.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_writev.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/bitncmp.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/inet_net_pton.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/inet_ntop.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/windows_port.c.o
[  4%] Linking C static library ../../nix/store/2pwi6k18h82h16d6gh5k3gvb1psfx948-p2pool-4.8.1/lib/libcares.a
[  4%] Built target c-ares
make: *** [Makefile:136: all] Error 2</pre>
