From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuiohook: fix build with gcc 15
Date: Fri, 08 May 2026 14:56:28 +0000
Message-ID: <518080.c4407411409@nixpkgs.nixlore.dev>
In-Reply-To: <518080@nixpkgs.nixlore.dev>
References: <518080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518080#issuecomment-4407411409
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518080`
Commit: [`67ccbbfdbbbaba27b2a2cea8a19fd75bca8a4ca5`](https://github.com/NixOS/nixpkgs/commit/67ccbbfdbbbaba27b2a2cea8a19fd75bca8a4ca5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67ccbbfdbbbaba27b2a2cea8a19fd75bca8a4ca5..pull/518080/head))
Merge: [`fe221840c648ceffcfdc3e6d9c58e67ea340513b`](https://github.com/NixOS/nixpkgs/commit/fe221840c648ceffcfdc3e6d9c58e67ea340513b)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25562237281

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libuiohook
- libuiohook.test

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libuiohook
- libuiohook.test

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- libuiohook
- libuiohook.test

---

Error logs: `x86_64-darwin`

libuiohook
<pre>-- Check for working C compiler: /nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - not found
-- Check if compiler accepts -pthread
-- Check if compiler accepts -pthread - no
CMake Error at /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find Threads (missing: Threads_FOUND)
Call Stack (most recent call first):
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/xk7jw17nw5yfwwzr1r777p44sxgdrkhk-cmake-4.1.2/share/cmake-4.1/Modules/FindThreads.cmake:226 (find_package_handle_standard_args)
  CMakeLists.txt:225 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- libuiohook
- libuiohook.test
