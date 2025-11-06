From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arc_unpacker: fix aarch64 build
Date: Thu, 06 Nov 2025 01:48:17 +0000
Message-ID: <458984.c3494435612@nixpkgs.nixlore.dev>
In-Reply-To: <458984@nixpkgs.nixlore.dev>
References: <458984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458984#issuecomment-3494435612
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458984`
Commit: `9e40e0571d65d20a4f94df0a4daef9ff0d24a64e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arc_unpacker

---
### `aarch64-linux`

  :x: 1 package failed to build:

- arc_unpacker

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- arc_unpacker

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- arc_unpacker

---

Error logs: `aarch64-linux`

arc_unpacker
<pre>[717/736] Building CXX object CMakeFiles/run_tests.dir/tests/io/file_test.cc.o
[718/736] Building CXX object CMakeFiles/run_tests.dir/tests/io/file_byte_stream_test.cc.o
[719/736] Building CXX object CMakeFiles/run_tests.dir/tests/test_support/common.cc.o
[720/736] Building CXX object CMakeFiles/run_tests.dir/tests/test_support/file_support.cc.o
[721/736] Building CXX object CMakeFiles/run_tests.dir/tests/res/pixel_format_test.cc.o
[722/736] Building CXX object CMakeFiles/run_tests.dir/tests/flow/nested_decoding_error_test.cc.o
[723/736] Building CXX object CMakeFiles/run_tests.dir/tests/flow/unpacking_virtual_file_system_test.cc.o
[724/736] Building CXX object CMakeFiles/run_tests.dir/tests/test_support/flow_support.cc.o
[725/736] Building CXX object CMakeFiles/run_tests.dir/tests/test_support/decoder_support.cc.o
[726/736] Linking CXX executable arc_unpacker
[727/736] Building CXX object CMakeFiles/run_tests.dir/tests/flow/unpacking_recursion_test.cc.o
[728/736] Building CXX object CMakeFiles/run_tests.dir/tests/test_support/image_support.cc.o
[729/736] Building CXX object CMakeFiles/run_tests.dir/tests/io/bit_stream_test.cc.o
[730/736] Building CXX object CMakeFiles/run_tests.dir/tests/res/image_test.cc.o
[731/736] Building CXX object CMakeFiles/run_tests.dir/tests/test_support/stream_test.cc.o
[732/736] Building CXX object CMakeFiles/run_tests.dir/tests/io/path_test.cc.o
[733/736] Building CXX object CMakeFiles/run_tests.dir/tests/docs_test.cc.o
[734/736] Building CXX object CMakeFiles/run_tests.dir/tests/types_test.cc.o
[735/736] Building CXX object CMakeFiles/run_tests.dir/tests/main.cc.o
ninja: build stopped: subcommand failed.</pre>
