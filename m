From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: 4.8.1 -> 4.9
Date: Wed, 23 Jul 2025 12:54:15 +0000
Message-ID: <427381.c3108046639@nixpkgs.nixlore.dev>
In-Reply-To: <427381@nixpkgs.nixlore.dev>
References: <427381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427381#issuecomment-3108046639
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427381`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16470476043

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
<pre>[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strcasecmp.c.o
[  3%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strdup.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strerror.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strsplit.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_timeout.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_version.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_writev.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/bitncmp.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/inet_net_pton.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/inet_ntop.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/windows_port.c.o
[  4%] Linking C static library ../../nix/store/yg73q56063kl8cgy203czhk0ckwxhqmc-p2pool-4.9/lib/libcares.a
/nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/ranlib: file: ../../nix/store/yg73q56063kl8cgy203czhk0ckwxhqmc-p2pool-4.9/lib/libcares.a(ares_android.c.o) has no symbols
/nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/ranlib: file: ../../nix/store/yg73q56063kl8cgy203czhk0ckwxhqmc-p2pool-4.9/lib/libcares.a(ares_getenv.c.o) has no symbols
/nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/ranlib: file: ../../nix/store/yg73q56063kl8cgy203czhk0ckwxhqmc-p2pool-4.9/lib/libcares.a(ares_platform.c.o) has no symbols
/nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/ranlib: file: ../../nix/store/yg73q56063kl8cgy203czhk0ckwxhqmc-p2pool-4.9/lib/libcares.a(ares_strcasecmp.c.o) has no symbols
/nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/ranlib: file: ../../nix/store/yg73q56063kl8cgy203czhk0ckwxhqmc-p2pool-4.9/lib/libcares.a(ares_writev.c.o) has no symbols
/nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/ranlib: file: ../../nix/store/yg73q56063kl8cgy203czhk0ckwxhqmc-p2pool-4.9/lib/libcares.a(windows_port.c.o) has no symbols
[  4%] Built target c-ares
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
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strerror.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_strsplit.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_timeout.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_version.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/ares_writev.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/bitncmp.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/inet_net_pton.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/inet_ntop.c.o
[  4%] Building C object external/src/grpc/third_party/cares/cares/src/lib/CMakeFiles/c-ares.dir/windows_port.c.o
[  4%] Linking C static library ../../nix/store/2qxy3cvpp6mhwns4c72g6dsk6kk2cmb7-p2pool-4.9/lib/libcares.a
[  4%] Built target c-ares
make: *** [Makefile:136: all] Error 2</pre>
