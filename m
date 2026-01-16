From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.betterproto: cleanup, fix on python>=3.14
Date: Fri, 16 Jan 2026 13:47:15 +0000
Message-ID: <480688.c3760095771@nixpkgs.nixlore.dev>
In-Reply-To: <480688@nixpkgs.nixlore.dev>
References: <480688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480688#issuecomment-3760095771
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480688`
Commit: `f6ac5cd2bc60b843853d712a12c0aa79fd2967d5`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python314Packages.executorch
- python314Packages.executorch.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 20 packages built:

- python313Packages.betterproto
- python313Packages.betterproto.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.betterproto
- python314Packages.betterproto.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist
- python314Packages.sigstore.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 20 packages built:

- python313Packages.betterproto
- python313Packages.betterproto.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.betterproto
- python314Packages.betterproto.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist
- python314Packages.sigstore.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 16 packages built:

- python313Packages.betterproto
- python313Packages.betterproto.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist
- python314Packages.betterproto
- python314Packages.betterproto.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist
- python314Packages.sigstore.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.torchtune
- python314Packages.torchtune.dist

  :white_check_mark: 20 packages built:

- python313Packages.betterproto
- python313Packages.betterproto.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.betterproto
- python314Packages.betterproto.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist
- python314Packages.sigstore.dist

---

Error logs: `x86_64-linux`

python313Packages.executorch
<pre>-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/buffer_ref.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/stl_emulation.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/flatc.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/string.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/include/flatbuffers/struct.h
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/BuildFlatBuffers.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/flatbuffers-config-version.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/bin/flatc
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out/third-party/flatc_ep/lib64/cmake/flatbuffers/FlatcTargets-noconfig.cmake
[ 70%] Completed &#x27;flatbuffers_ep&#x27;
[ 70%] Built target flatbuffers_ep
[ 70%] Linking CXX static library libeigen_blas.a
[ 70%] Built target eigen_blas
make[1]: *** [CMakeFiles/Makefile2:1156: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:221: portable_lib] Error 2
error: command &#x27;/nix/store/l49d16mmf8q7fjjpyb5fm9kk7shilhnn-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.kagglehub
<pre>E       when serializing datasets.table.InMemoryTable object

/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/pickle.py:1064: TypeError
----------------------------- Captured stdout call -----------------------------
Downloading from http://localhost:7777/api/v1/datasets/download/lastplacelarry/fake-dataset?dataset_version_number=2&amp;file_name=shapes.csv...
Extracting zip of shapes.csv...
----------------------------- Captured stderr call -----------------------------

  0%|          | 0.00/298 [00:00&lt;?, ?B/s]
100%|██████████| 298/298 [00:00&lt;00:00, 2.22MB/s]
------------------------------ Captured log call -------------------------------
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:35] &quot;GET /api/v1/datasets/view/lastplacelarry/fake-dataset HTTP/1.1&quot; 200 -
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:35] &quot;GET /api/v1/datasets/download/lastplacelarry/fake-dataset?dataset_version_number=2&amp;file_name=shapes.csv HTTP/1.1&quot; 302 -
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:35] &quot;GET /mock-gcs-bucket/file-path/shapes.csv.zip?X-Goog-Headers=all-kinds-of-stuff HTTP/1.1&quot; 200 -
=========================== short test summary info ============================
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_other_loader_kwargs_prints_warning - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_splits_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_valid_kwargs_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
================= 4 failed, 251 passed, 1 deselected in 52.16s =================</pre>

---

Error logs: `aarch64-linux`

python314Packages.kagglehub
<pre>E       TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 were given
E       when serializing datasets.table.InMemoryTable state
E       when serializing datasets.table.InMemoryTable object

/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/python3.14/pickle.py:1064: TypeError
----------------------------- Captured stdout call -----------------------------
Downloading from http://localhost:7777/api/v1/datasets/download/lastplacelarry/fake-dataset?dataset_version_number=2&amp;file_name=shapes.csv...
Extracting zip of shapes.csv...
----------------------------- Captured stderr call -----------------------------
100%|██████████| 298/298 [00:00&lt;00:00, 781kB/s]
------------------------------ Captured log call -------------------------------
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:40] &quot;GET /api/v1/datasets/view/lastplacelarry/fake-dataset HTTP/1.1&quot; 200 -
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:40] &quot;GET /api/v1/datasets/download/lastplacelarry/fake-dataset?dataset_version_number=2&amp;file_name=shapes.csv HTTP/1.1&quot; 302 -
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:40] &quot;GET /mock-gcs-bucket/file-path/shapes.csv.zip?X-Goog-Headers=all-kinds-of-stuff HTTP/1.1&quot; 200 -
=========================== short test summary info ============================
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_other_loader_kwargs_prints_warning - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_splits_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_valid_kwargs_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
================= 4 failed, 251 passed, 1 deselected in 43.68s =================</pre>

---

Error logs: `aarch64-darwin`

python314Packages.kagglehub
<pre>E       TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 were given
E       when serializing datasets.table.InMemoryTable state
E       when serializing datasets.table.InMemoryTable object

/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/pickle.py:1064: TypeError
----------------------------- Captured stdout call -----------------------------
Downloading from http://localhost:7777/api/v1/datasets/download/lastplacelarry/fake-dataset?dataset_version_number=2&amp;file_name=shapes.csv...
Extracting zip of shapes.csv...
----------------------------- Captured stderr call -----------------------------
100%|██████████| 298/298 [00:00&lt;00:00, 1.82MB/s]
------------------------------ Captured log call -------------------------------
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:33] &quot;GET /api/v1/datasets/view/lastplacelarry/fake-dataset HTTP/1.1&quot; 200 -
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:33] &quot;GET /api/v1/datasets/download/lastplacelarry/fake-dataset?dataset_version_number=2&amp;file_name=shapes.csv HTTP/1.1&quot; 302 -
INFO     werkzeug:_internal.py:97 127.0.0.1 - - [16/Jan/2026 13:38:33] &quot;GET /mock-gcs-bucket/file-path/shapes.csv.zip?X-Goog-Headers=all-kinds-of-stuff HTTP/1.1&quot; 200 -
=========================== short test summary info ============================
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_other_loader_kwargs_prints_warning - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_splits_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
FAILED tests/test_dataset_load.py::TestLoadHfDataset::test_hf_dataset_with_valid_kwargs_succeeds - TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 wer...
================= 4 failed, 251 passed, 1 deselected in 23.15s =================</pre>
