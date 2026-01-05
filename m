From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tuf: allow build with current hatchling
Date: Mon, 05 Jan 2026 14:35:14 +0000
Message-ID: <476919.c3710688882@nixpkgs.nixlore.dev>
In-Reply-To: <476919@nixpkgs.nixlore.dev>
References: <476919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476919#issuecomment-3710688882
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476919`
Commit: `be2a4ec4350fa35e8d71cbdc895fca94eb8afc3d`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist

  :white_check_mark: 12 packages built:

- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.tuf
- python313Packages.tuf.dist
- python314Packages.tuf
- python314Packages.tuf.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/grpc.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/verifier.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/flatbuffers.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/code_generator.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/array.h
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
