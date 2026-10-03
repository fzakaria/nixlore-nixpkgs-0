From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-metal: 0.62.2 -> 0.79.0
Date: Sat, 03 Oct 2026 22:12:07 +0000
Message-ID: <569794.c5973994593@nixpkgs.nixlore.dev>
In-Reply-To: <569794@nixpkgs.nixlore.dev>
References: <569794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569794#issuecomment-5973994593
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569794`
Commit: `795bcdf77fa51ca57c2902d8ab1ceb240dd82801`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tt-metal

---

tt-metal
<pre>In file included from /build/source/tt_metal/impl/streaming_profiler/streaming_profiler_decode.hpp:16,
                 from /build/source/tt_metal/impl/streaming_profiler/streaming_profiler_receiver.hpp:16,
                 from /build/source/tt_metal/distributed/mesh_device.cpp:54,
                 from /build/source/build/tt_metal/distributed/CMakeFiles/distributed.dir/Unity/unity_0_cxx.cxx:49:
/build/source/tt_metal/impl/streaming_profiler/spsc_marker_decode.hpp:20:10: fatal error: immintrin.h: No such file or directory
   20 | #include &lt;immintrin.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
[840/1308] Building CXX object tt_metal/impl/CMakeFiles/impl.dir/Unity/unity_4_cxx.cxx.o
[841/1308] Building CXX object tt_metal/distributed/CMakeFiles/distributed.dir/Unity/unity_4_cxx.cxx.o
[842/1308] Building CXX object tt_metal/distributed/CMakeFiles/distributed.dir/Unity/unity_3_cxx.cxx.o
[843/1308] Building CXX object tt_metal/impl/CMakeFiles/impl.dir/Unity/unity_2_cxx.cxx.o
[844/1308] Building CXX object tt_metal/impl/CMakeFiles/impl.dir/Unity/unity_9_cxx.cxx.o
[845/1308] Building CXX object tt_metal/impl/CMakeFiles/impl.dir/Unity/unity_10_cxx.cxx.o
[846/1308] Building CXX object tt_metal/impl/CMakeFiles/impl.dir/Unity/unity_6_cxx.cxx.o
[847/1308] Building CXX object tt_metal/distributed/CMakeFiles/distributed.dir/Unity/unity_2_cxx.cxx.o
[848/1308] Building CXX object tt_metal/impl/CMakeFiles/impl.dir/Unity/unity_1_cxx.cxx.o
[849/1308] Building CXX object tt_metal/impl/CMakeFiles/impl.dir/Unity/unity_7_cxx.cxx.o
[850/1308] Building CXX object tt_metal/distributed/CMakeFiles/distributed.dir/Unity/unity_1_cxx.cxx.o
ninja: build stopped: subcommand failed.</pre>
