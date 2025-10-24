From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencolorio_1: fix build with cmake4, yaml-cpp_0_3: init at 0.3.0
Date: Fri, 24 Oct 2025 18:55:50 +0000
Message-ID: <455325.c3444473920@nixpkgs.nixlore.dev>
In-Reply-To: <455325@nixpkgs.nixlore.dev>
References: <455325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455325#issuecomment-3444473920
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455325`
Commit: [`06a49cbe69d7f94c2d422a35059d986d90b78ac7`](https://github.com/NixOS/nixpkgs/commit/06a49cbe69d7f94c2d422a35059d986d90b78ac7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06a49cbe69d7f94c2d422a35059d986d90b78ac7..pull/455325/head))
Merge: [`ff11fed2f2328016bfa1e03cdbf1d161bbfd3f3c`](https://github.com/NixOS/nixpkgs/commit/ff11fed2f2328016bfa1e03cdbf1d161bbfd3f3c)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18789048590

---
### `x86_64-linux`

  :x: 1 package failed to build:

- djv

  :white_check_mark: 4 packages built:

- opencolorio_1
- opencolorio_1.bin
- opencolorio_1.dev
- yaml-cpp_0_3

---
### `aarch64-linux`

  :x: 1 package failed to build:

- djv

  :white_check_mark: 4 packages built:

- opencolorio_1
- opencolorio_1.bin
- opencolorio_1.dev
- yaml-cpp_0_3

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- opencolorio_1
- opencolorio_1.bin
- opencolorio_1.dev
- yaml-cpp_0_3

---

Error logs: `x86_64-darwin`

yaml-cpp_0_3
<pre>/nix/build/nix-8164-3672571512/source/include/yaml-cpp/iterator.h:20:17: error: no template named &#x27;auto_ptr&#x27; in namespace &#x27;std&#x27;
   20 |                 Iterator(std::auto_ptr&lt;IterPriv&gt; pData);
      |                          ~~~~~^
/nix/build/nix-8164-3672571512/source/include/yaml-cpp/iterator.h:36:8: error: no template named &#x27;auto_ptr&#x27; in namespace &#x27;std&#x27;
   36 |                 std::auto_ptr&lt;IterPriv&gt; m_pData;
      |                 ~~~~~^
In file included from /nix/build/nix-8164-3672571512/source/src/aliasmanager.cpp:2:
/nix/build/nix-8164-3672571512/source/include/yaml-cpp/node.h:43:8: error: no template named &#x27;auto_ptr&#x27; in namespace &#x27;std&#x27;
   43 |                 std::auto_ptr&lt;Node&gt; Clone() const;
      |                 ~~~~~^
/nix/build/nix-8164-3672571512/source/include/yaml-cpp/node.h:117:8: error: no template named &#x27;auto_ptr&#x27; in namespace &#x27;std&#x27;
  117 |                 std::auto_ptr&lt;NodeOwnership&gt; m_pOwnership;
      |                 ~~~~~^
4 errors generated.
4 errors generated.
make[2]: *** [CMakeFiles/yaml-cpp.dir/build.make:93: CMakeFiles/yaml-cpp.dir/src/binary.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/yaml-cpp.dir/build.make:79: CMakeFiles/yaml-cpp.dir/src/aliasmanager.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:132: CMakeFiles/yaml-cpp.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- opencolorio_1
- opencolorio_1.bin
- opencolorio_1.dev
- yaml-cpp_0_3

---

Error logs: `aarch64-darwin`

yaml-cpp_0_3
<pre>/nix/build/nix-6079-621588684/source/include/yaml-cpp/node.h:43:8: error: no template named &#x27;auto_ptr&#x27; in namespace &#x27;std&#x27;
   43 |                 std::auto_ptr&lt;Node&gt; Clone() const;
      |                 ~~~~~^
/nix/build/nix-6079-621588684/source/include/yaml-cpp/node.h:117:8: error: no template named &#x27;auto_ptr&#x27; in namespace &#x27;std&#x27;
  117 |                 std::auto_ptr&lt;NodeOwnership&gt; m_pOwnership;
      |                 ~~~~~^
In file included from /nix/build/nix-6079-621588684/source/src/binary.cpp:2:
/nix/build/nix-6079-621588684/source/include/yaml-cpp/node.h:43:8: error: no template named &#x27;auto_ptr&#x27; in namespace &#x27;std&#x27;
   43 |                 std::auto_ptr&lt;Node&gt; Clone() const;
      |                 ~~~~~^
/nix/build/nix-6079-621588684/source/include/yaml-cpp/node.h:117:8: error: no template named &#x27;auto_ptr&#x27; in namespace &#x27;std&#x27;
  117 |                 std::auto_ptr&lt;NodeOwnership&gt; m_pOwnership;
      |                 ~~~~~^
4 errors generated.
4 errors generated.
make[2]: *** [CMakeFiles/yaml-cpp.dir/build.make:79: CMakeFiles/yaml-cpp.dir/src/aliasmanager.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/yaml-cpp.dir/build.make:93: CMakeFiles/yaml-cpp.dir/src/binary.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:132: CMakeFiles/yaml-cpp.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
