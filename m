From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sigstore: 4.0.0 -> 4.1.0
Date: Tue, 13 Jan 2026 14:54:45 +0000
Message-ID: <479704.c3744798330@nixpkgs.nixlore.dev>
In-Reply-To: <479704@nixpkgs.nixlore.dev>
References: <479704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479704#issuecomment-3744798330
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479704`
Commit: `f04a347e9ac885586484438f03396745d5a201b6`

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

  :white_check_mark: 8 packages built:

- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/array.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/util.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/reflection.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/buffer.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/idl.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/base.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/file_manager.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/BuildFlatBuffers.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config-version.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/bin/flatc
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets-noconfig.cmake
[  3%] Completed &#x27;flatbuffers_ep&#x27;
[  3%] Built target flatbuffers_ep
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/l49d16mmf8q7fjjpyb5fm9kk7shilhnn-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
