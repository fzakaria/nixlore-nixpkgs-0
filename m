From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Thu, 11 Jun 2026 17:18:41 +0000
Message-ID: <528303.c4683130294@nixpkgs.nixlore.dev>
In-Reply-To: <528303@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#issuecomment-4683130294
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528303`
Commit: [`cf2cb5d7a5b44eafc879ca84e3a58b74549f2dea`](https://github.com/NixOS/nixpkgs/commit/cf2cb5d7a5b44eafc879ca84e3a58b74549f2dea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf2cb5d7a5b44eafc879ca84e3a58b74549f2dea..pull/528303/head))
Merge: [`a867e5100bd3a7a94f1c2a2c48147563a3875950`](https://github.com/NixOS/nixpkgs/commit/a867e5100bd3a7a94f1c2a2c48147563a3875950)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27358410528

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.tilelang
- python314Packages.tilelang

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.tilelang
- python314Packages.tilelang

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.tilelang
- python314Packages.tilelang

---

python313Packages.tilelang
<pre>-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using TVM source: /nix/build/nix-5004-764400522/source/3rdparty/tvm
-- Found Python3: /nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/bin/python3.13 (found version &quot;3.13.13&quot;) found components: Interpreter
-- Find Z3 in path: /nix/store/jqah4756fgqcz5v78h81b4j3vk5g7qif-z3-4.16.0-python/lib/python3.13/site-packages/z3
CMake Error at cmake/pypi-z3/FindZ3.cmake:49 (message):
  Failed to normalize Z3 install name for
  /nix/build/nix-5004-764400522/source/build/lib/libz3.dylib
Call Stack (most recent call first):
  CMakeLists.txt:463 (find_package)

-- Configuring incomplete, errors occurred!

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.tilelang
<pre>-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using TVM source: /nix/build/nix-5004-764400523/source/3rdparty/tvm
-- Found Python3: /nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/bin/python3.14 (found version &quot;3.14.4&quot;) found components: Interpreter
-- Find Z3 in path: /nix/store/a9hp49g7m3wan8m3vihl8jhwjhsc9196-z3-4.16.0-python/lib/python3.14/site-packages/z3
CMake Error at cmake/pypi-z3/FindZ3.cmake:49 (message):
  Failed to normalize Z3 install name for
  /nix/build/nix-5004-764400523/source/build/lib/libz3.dylib
Call Stack (most recent call first):
  CMakeLists.txt:463 (find_package)

-- Configuring incomplete, errors occurred!

*** CMake configuration failed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- python314Packages.tilelang

  :white_check_mark: 1 package built:

- python313Packages.tilelang

---

python314Packages.tilelang
<pre>-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using TVM source: /nix/build/nix-3677-73643269/source/3rdparty/tvm
-- Found Python3: /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/bin/python3.14 (found version &quot;3.14.4&quot;) found components: Interpreter
-- Find Z3 in path: /nix/store/q9p8bv8f6f8i7ywpciiwdfzrxb97w8mr-z3-4.16.0-python/lib/python3.14/site-packages/z3
CMake Error at cmake/pypi-z3/FindZ3.cmake:49 (message):
  Failed to normalize Z3 install name for
  /nix/build/nix-3677-73643269/source/build/lib/libz3.dylib
Call Stack (most recent call first):
  CMakeLists.txt:463 (find_package)

-- Configuring incomplete, errors occurred!

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
