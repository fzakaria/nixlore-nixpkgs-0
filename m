From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slang-server: init at 0.2.10
Date: Sun, 16 Aug 2026 20:26:22 +0000
Message-ID: <551676.c5309506553@nixpkgs.nixlore.dev>
In-Reply-To: <551676@nixpkgs.nixlore.dev>
References: <551676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551676#issuecomment-5309506553
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551676`
Commit: `833c4399af2b734728e804a9df23c27376a7fcf7`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slang-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slang-server

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- slang-server

---

slang-server
<pre>build flags: -j4
[1/349] Generating syntax
[2/349] Generating diagnostics
[3/349] Scanning /nix/var/nix/builds/nix-38738-1756177850/source/src/gen_config_main.cpp for CXX dependencies
FAILED: [code=1] CMakeFiles/gen_config_schema.dir/src/gen_config_main.cpp.o.ddi
&quot;/nix/store/6kn9qvn44svacm5n7w8drhn2ajs539b2-clang-21.1.8/bin/clang-scan-deps&quot; -format=p1689 -- /nix/store/fy71z4s85kl6114vz7ksp3m5z4fz275k-clang-wrapper-21.1.8/bin/clang++  -I/nix/var/nix/builds/nix-38738-1756177850/source/include -I/nix/var/nix/builds/nix-38738-1756177850/source/external/reflect-cpp/include/rfl/thirdparty -isystem /nix/var/nix/builds/nix-38738-1756177850/source/external/reflect-cpp/include -stdlib=libc++ -O3 -DNDEBUG -std=c++20 -arch arm64 -isysroot /nix/store/v73qn1sfxcydj8ickzml9cy9cm5h1vrz-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wall -Wextra -Wno-missing-declarations -Wno-missing-field-initializers -Wmissing-include-dirs -x c++ /nix/var/nix/builds/nix-38738-1756177850/source/src/gen_config_main.cpp -c -o CMakeFiles/gen_config_schema.dir/src/gen_config_main.cpp.o -resource-dir &quot;/nix/store/fy71z4s85kl6114vz7ksp3m5z4fz275k-clang-wrapper-21.1.8/resource-root&quot; -MT CMakeFiles/gen_config_schema.dir/src/gen_config_main.cpp.o.ddi -MD -MF CMakeFiles/gen_config_schema.dir/src/gen_config_main.cpp.o.ddi.d &gt; CMakeFiles/gen_config_schema.dir/src/gen_config_main.cpp.o.ddi.tmp &amp;&amp; mv CMakeFiles/gen_config_schema.dir/src/gen_config_main.cpp.o.ddi.tmp CMakeFiles/gen_config_schema.dir/src/gen_config_main.cpp.o.ddi
Error while scanning dependencies for /nix/var/nix/builds/nix-38738-1756177850/source/src/gen_config_main.cpp:
In file included from /nix/var/nix/builds/nix-38738-1756177850/source/src/gen_config_main.cpp:9:
In file included from /nix/var/nix/builds/nix-38738-1756177850/source/include/Config.h:9:
/nix/var/nix/builds/nix-38738-1756177850/source/external/reflect-cpp/include/rfl/Deprecated.hpp:4:10: fatal error: &#x27;algorithm&#x27; file not found
[4/349] Scanning /nix/var/nix/builds/nix-38738-1756177850/source/build/external/slang/source/AllSyntax.cpp for CXX dependencies
FAILED: [code=1] external/slang/source/CMakeFiles/slang_slang.dir/AllSyntax.cpp.o.ddi
&quot;/nix/store/6kn9qvn44svacm5n7w8drhn2ajs539b2-clang-21.1.8/bin/clang-scan-deps&quot; -format=p1689 -- /nix/store/fy71z4s85kl6114vz7ksp3m5z4fz275k-clang-wrapper-21.1.8/bin/clang++ -DFMT_SHARED -DSLANG_STATIC_DEFINE -DSLANG_USE_SYSTEM_BOOST -DSLANG_USE_THREADS -I/nix/var/nix/builds/nix-38738-1756177850/source/external/slang/source/../include -I/nix/var/nix/builds/nix-38738-1756177850/source/build/external/slang/source -isystem /nix/var/nix/builds/nix-38738-1756177850/source/external/slang/source/../external -stdlib=libc++ -O3 -DNDEBUG -std=c++20 -arch arm64 -isysroot /nix/store/v73qn1sfxcydj8ickzml9cy9cm5h1vrz-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -Wextra -Wno-missing-declarations -Wno-missing-field-initializers -Wmissing-include-dirs -DTOML_HEADER_ONLY=0 -DTOML_SHARED_LIB=1 -x c++ /nix/var/nix/builds/nix-38738-1756177850/source/build/external/slang/source/AllSyntax.cpp -c -o external/slang/source/CMakeFiles/slang_slang.dir/AllSyntax.cpp.o -resource-dir &quot;/nix/store/fy71z4s85kl6114vz7ksp3m5z4fz275k-clang-wrapper-21.1.8/resource-root&quot; -MT external/slang/source/CMakeFiles/slang_slang.dir/AllSyntax.cpp.o.ddi -MD -MF external/slang/source/CMakeFiles/slang_slang.dir/AllSyntax.cpp.o.ddi.d &gt; external/slang/source/CMakeFiles/slang_slang.dir/AllSyntax.cpp.o.ddi.tmp &amp;&amp; mv external/slang/source/CMakeFiles/slang_slang.dir/AllSyntax.cpp.o.ddi.tmp external/slang/source/CMakeFiles/slang_slang.dir/AllSyntax.cpp.o.ddi
Error while scanning dependencies for /nix/var/nix/builds/nix-38738-1756177850/source/build/external/slang/source/AllSyntax.cpp:
In file included from /nix/var/nix/builds/nix-38738-1756177850/source/build/external/slang/source/AllSyntax.cpp:8:
In file included from /nix/var/nix/builds/nix-38738-1756177850/source/build/external/slang/source/slang/syntax/AllSyntax.h:10:
/nix/var/nix/builds/nix-38738-1756177850/source/external/slang/source/../include/slang/parsing/Token.h:10:10: fatal error: &#x27;array&#x27; file not found
[5/349] Building CXX object external/reflect-cpp/CMakeFiles/reflectcpp.dir/cmake_pch.hxx.pch
[6/349] Building CXX object CMakeFiles/slang_server_obj_lib.dir/cmake_pch.hxx.pch
ninja: build stopped: subcommand failed.</pre>
