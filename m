From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hnswlib: 0.8.0 -> 0.9.0
Date: Thu, 23 Apr 2026 03:46:16 +0000
Message-ID: <504568.c4301595619@nixpkgs.nixlore.dev>
In-Reply-To: <504568@nixpkgs.nixlore.dev>
References: <504568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504568#issuecomment-4301595619
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504568`
Commit: `a05752f8f5a2aa1aa55069ba1783bb44bcfb9cb0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dragonflydb

  :white_check_mark: 30 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- hnswlib
- open-webui
- open-webui.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.hnswlib
- python313Packages.hnswlib.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.chromadb
- python314Packages.chromadb.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.hnswlib
- python314Packages.hnswlib.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dragonflydb

  :white_check_mark: 9 packages built:

- hnswlib
- python313Packages.hnswlib
- python313Packages.hnswlib.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.hnswlib
- python314Packages.hnswlib.dist
- python314Packages.txtai
- python314Packages.txtai.dist

---
### `x86_64-darwin`

  :white_check_mark: 5 packages built:

- hnswlib
- python313Packages.hnswlib
- python313Packages.hnswlib.dist
- python314Packages.hnswlib
- python314Packages.hnswlib.dist

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :x: 2 packages failed to build:

- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist

  :white_check_mark: 15 packages built:

- hnswlib
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.hnswlib
- python313Packages.hnswlib.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python314Packages.chromadb
- python314Packages.chromadb.dist
- python314Packages.hnswlib
- python314Packages.hnswlib.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- seagoat
- seagoat.dist

---

Error logs: `x86_64-linux`

dragonflydb
<pre>patching file absl/debugging/internal/symbolize.h
Hunk #1 FAILED at 28.
1 out of 1 hunk FAILED -- saving rejects to file absl/debugging/internal/symbolize.h.rej
FAILED: [code=1] abseil_cpp-populate-prefix/src/abseil_cpp-populate-stamp/abseil_cpp-populate-patch /build/source/build/_deps/abseil_cpp-subbuild/abseil_cpp-populate-prefix/src/abseil_cpp-populate-stamp/abseil_cpp-populate-patch
cd /build/source/build/_deps/abseil_cpp-src &amp;&amp; patch -p1 &lt; /build/source/helio/cmake/../patches/abseil-20250512.1.patch &amp;&amp; /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/bin/cmake -E touch /build/source/build/_deps/abseil_cpp-subbuild/abseil_cpp-populate-prefix/src/abseil_cpp-populate-stamp/abseil_cpp-populate-patch
ninja: build stopped: subcommand failed.

CMake Error at /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1918 (message):
  Build step for abseil_cpp failed: 1
Call Stack (most recent call first):
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1978:EVAL:1 (__FetchContent_Populate)
  /nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1978 (cmake_language)
  helio/cmake/third_party.cmake:190 (FetchContent_Populate)
  CMakeLists.txt:63 (include)

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-linux`

dragonflydb
<pre>patching file absl/debugging/internal/symbolize.h
Hunk #1 FAILED at 28.
1 out of 1 hunk FAILED -- saving rejects to file absl/debugging/internal/symbolize.h.rej
FAILED: [code=1] abseil_cpp-populate-prefix/src/abseil_cpp-populate-stamp/abseil_cpp-populate-patch /build/source/build/_deps/abseil_cpp-subbuild/abseil_cpp-populate-prefix/src/abseil_cpp-populate-stamp/abseil_cpp-populate-patch
cd /build/source/build/_deps/abseil_cpp-src &amp;&amp; patch -p1 &lt; /build/source/helio/cmake/../patches/abseil-20250512.1.patch &amp;&amp; /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/bin/cmake -E touch /build/source/build/_deps/abseil_cpp-subbuild/abseil_cpp-populate-prefix/src/abseil_cpp-populate-stamp/abseil_cpp-populate-patch
ninja: build stopped: subcommand failed.

CMake Error at /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1918 (message):
  Build step for abseil_cpp failed: 1
Call Stack (most recent call first):
  /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1978:EVAL:1 (__FetchContent_Populate)
  /nix/store/726yh2ybv8zsap087dkknrznqynhcv99-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1978 (cmake_language)
  helio/cmake/third_party.cmake:190 (FetchContent_Populate)
  CMakeLists.txt:63 (include)

-- Configuring incomplete, errors occurred!</pre>
