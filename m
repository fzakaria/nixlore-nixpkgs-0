From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flann, dartsim: fix build on darwin
Date: Mon, 17 Nov 2025 20:16:10 +0000
Message-ID: <462439.c3543671541@nixpkgs.nixlore.dev>
In-Reply-To: <462439@nixpkgs.nixlore.dev>
References: <462439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462439#issuecomment-3543671541
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462439`
Commit: `ff2544d5fd89b17b758e7b4bdbd75e370752276f`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- cloudcompare
- colmap
- colmapWithCuda
- dartsim
- digikam
- flann
- hugin
- pcl
- python312Packages.dartsim
- python313Packages.dartsim
- rtabmap

---

Error logs: `x86_64-linux`

flann
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/dvdz6w5kmm1k3ga07wbcn54ckqmwsif9-0001-Updated-fix-cmake-hdf5.patch
patching file CMakeLists.txt
patching file examples/CMakeLists.txt
patching file test/CMakeLists.txt
applying patch /nix/store/d4caqy55hbdggr1mc2gq1p6karlcdw2z-0001-src-cpp-fix-cmake-3.11-build.patch
patching file src/cpp/CMakeLists.txt
Hunk #2 succeeded at 83 (offset -2 lines).
patching file src/cpp/empty.cpp
applying patch /nix/store/cp3c85v8sknsf143fxsp1a155qlmz3yc-0003-Use-system-version-of-liblz4.patch
patching file CMakeLists.txt
patching file cmake/flann.pc.in
patching file examples/CMakeLists.txt
patching file src/cpp/CMakeLists.txt
patching file src/cpp/flann/util/serialization.h
applying patch /nix/store/b5ljks57hzdkpz1zqxqzwiyrbhcf3h23-25eb56ec78472bd419a121c6905095a793cf8992.patch
patching file CMakeLists.txt
Hunk #2 succeeded at 144 (offset -4 lines).
patching file cmake/flann.pc.in
substituteStream() in derivation flann-1.9.1: ERROR: pattern cmake_minimum_required\(VERSION\ 2.6\) doesn&#x27;t match anything in file &#x27;CMakeLists.txt&#x27;</pre>
