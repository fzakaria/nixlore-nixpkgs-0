From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylance: 1.0.2 -> 1.0.3
Date: Thu, 22 Jan 2026 08:53:25 +0000
Message-ID: <482481.c3783255262@nixpkgs.nixlore.dev>
In-Reply-To: <482481@nixpkgs.nixlore.dev>
References: <482481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482481#issuecomment-3783255262
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482481`
Commit: `073c2971182ccb3f8eb3b0e12930bc1c5b6576ab`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python314Packages.lancedb
- python314Packages.lancedb.dist
- python314Packages.pylance
- python314Packages.pylance.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python314Packages.lancedb
- python314Packages.lancedb.dist
- python314Packages.pylance
- python314Packages.pylance.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pylance
- python313Packages.pylance.dist

  :white_check_mark: 4 packages built:

- python314Packages.lancedb
- python314Packages.lancedb.dist
- python314Packages.pylance
- python314Packages.pylance.dist

---

Error logs: `aarch64-darwin`

python313Packages.pylance
<pre>
Command:
clang++ /nix/var/nix/builds/nix-33203-4126515587/tmpr0wa500u/header.hpp -D TORCH_INDUCTOR_CPP_WRAPPER -D STANDALONE_TORCH_HEADER -D C10_USING_CUSTOM_GENERATED_MACROS -D CPU_CAPABILITY_NEON -D AT_BUILD_ARM_VEC256_WITH_SLEEF -O3 -DNDEBUG -fno-trapping-math -funsafe-math-optimizations -ffinite-math-only -fno-signed-zeros -fno-math-errno -fno-finite-math-only -fno-unsafe-math-optimizations -ffp-contract=off -fexcess-precision=fast -fPIC -Wall -std=c++17 -Wno-unused-variable -Wno-unknown-pragmas -pedantic -Xclang -fopenmp -I/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/include/python3.13 -I/nix/store/nkwqlwkn27jw3kmbcg13i2cpsg5acrai-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/include -I/nix/store/nkwqlwkn27jw3kmbcg13i2cpsg5acrai-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/include/torch/csrc/api/include -E -P -o /nix/var/nix/builds/nix-33203-4126515587/tmpr0wa500u/header.i

Output:
In file included from /nix/var/nix/builds/nix-33203-4126515587/tmpr0wa500u/header.hpp:1:
/nix/store/nkwqlwkn27jw3kmbcg13i2cpsg5acrai-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/include/torch/csrc/inductor/cpp_prefix.h:3:10: fatal error: &#x27;omp.h&#x27; file not found
    3 | #include &lt;omp.h&gt;
      |          ^~~~~~~
1 error generated.

OpenMP support not found. Please try one of the following solutions:
(1) Set the `CXX` environment variable to a compiler other than Apple clang++/g++ that has builtin OpenMP support;
(2) install OpenMP via conda: `conda install llvm-openmp`;
(3) install libomp via brew: `brew install libomp`;
(4) manually setup OpenMP and set the `OMP_PREFIX` environment variable to point to a path with `include/omp.h` under it.

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you&#x27;re reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS=&quot;+dynamo&quot;
= 10 failed, 688 passed, 85 skipped, 21 deselected, 6 warnings in 61.16s (0:01:01) =</pre>
