From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 25.1 -> 28.2
Date: Sun, 19 Oct 2025 14:47:27 +0000
Message-ID: <452172.c3419723116@nixpkgs.nixlore.dev>
In-Reply-To: <452172@nixpkgs.nixlore.dev>
References: <452172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452172#issuecomment-3419723116
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452172`
Commit: [`ab100b917bfac4a8cdb371a38c671d60e699b93a`](https://github.com/NixOS/nixpkgs/commit/ab100b917bfac4a8cdb371a38c671d60e699b93a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab100b917bfac4a8cdb371a38c671d60e699b93a..pull/452172/head))
Merge: [`740499b6d46348f715443745c50459627dd9a18e`](https://github.com/NixOS/nixpkgs/commit/740499b6d46348f715443745c50459627dd9a18e)

Logs: https://github.com/andrewzah/nixpkgs-review-gha/actions/runs/18631782950

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nano-wallet

---

Error logs: `x86_64-linux`

nano-wallet
<pre>[ 69%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/keyrange.cc.o
[ 69%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/lock_request.cc.o
[ 69%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/locktree.cc.o
[ 69%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/manager.cc.o
[ 69%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/range_buffer.cc.o
[ 69%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/treenode.cc.o
[ 69%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/txnid_set.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/wfg.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/standalone_port.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/util/dbt.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/util/memarena.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/port/port_posix.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/env/env_posix.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/env/fs_posix.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/env/io_posix.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/__/__/build_version.cc.o
[ 71%] Linking CXX static library librocksdb.a
[ 71%] Built target rocksdb
make[1]: *** [CMakeFiles/Makefile2:2744: CMakeFiles/nano_wallet.dir/rule] Error 2
make: *** [Makefile:294: nano_wallet] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nano-wallet

---

Error logs: `aarch64-linux`

nano-wallet
<pre>[ 70%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/lock_request.cc.o
[ 70%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/locktree.cc.o
[ 70%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/manager.cc.o
[ 70%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/range_buffer.cc.o
[ 70%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/treenode.cc.o
[ 70%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/txnid_set.cc.o
[ 70%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/locktree/wfg.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/standalone_port.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/util/dbt.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/utilities/transactions/lock/range/range_tree/lib/util/memarena.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/util/crc32c_arm64.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/port/port_posix.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/env/env_posix.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/env/fs_posix.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/env/io_posix.cc.o
[ 71%] Building CXX object submodules/rocksdb/CMakeFiles/rocksdb.dir/__/__/build_version.cc.o
[ 71%] Linking CXX static library librocksdb.a
[ 71%] Built target rocksdb
make[1]: *** [CMakeFiles/Makefile2:2744: CMakeFiles/nano_wallet.dir/rule] Error 2
make: *** [Makefile:294: nano_wallet] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
