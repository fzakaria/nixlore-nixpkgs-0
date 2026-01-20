From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastexcel: 0.18.0 -> 0.19.0
Date: Tue, 20 Jan 2026 12:11:34 +0000
Message-ID: <481929.c3772581875@nixpkgs.nixlore.dev>
In-Reply-To: <481929@nixpkgs.nixlore.dev>
References: <481929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481929#issuecomment-3772581875
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481929`
Commit: `acca917b8679db363bef406dc78eccc30367b633`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python314Packages.executorch
- python314Packages.executorch.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 10 packages built:

- python313Packages.fastexcel
- python313Packages.fastexcel.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.fastexcel
- python314Packages.fastexcel.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 10 packages built:

- python313Packages.fastexcel
- python313Packages.fastexcel.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.fastexcel
- python314Packages.fastexcel.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist

---
### `x86_64-darwin`

  :x: 12 packages failed to build:

- python313Packages.fastexcel
- python313Packages.fastexcel.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.fastexcel
- python314Packages.fastexcel.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 10 packages built:

- python313Packages.fastexcel
- python313Packages.fastexcel.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.fastexcel
- python314Packages.fastexcel.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/registry.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/grpc.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/flexbuffers.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/table.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/flatbuffer_builder.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/BuildFlatBuffers.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config-version.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/bin/flatc
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets-noconfig.cmake
[  3%] Completed &#x27;flatbuffers_ep&#x27;
[  3%] Built target flatbuffers_ep
[  3%] Linking CXX static library libeigen_blas.a
[  3%] Built target eigen_blas
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/l49d16mmf8q7fjjpyb5fm9kk7shilhnn-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
