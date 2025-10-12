From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surgescript: fix build with cmake4
Date: Sun, 12 Oct 2025 20:37:42 +0000
Message-ID: <451373.c3395331943@nixpkgs.nixlore.dev>
In-Reply-To: <451373@nixpkgs.nixlore.dev>
References: <451373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451373#issuecomment-3395331943
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451373`
Commit: [`601aeb9233c07e13b13ba2db5dbcb0cdb4d4e5a6`](https://github.com/NixOS/nixpkgs/commit/601aeb9233c07e13b13ba2db5dbcb0cdb4d4e5a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/601aeb9233c07e13b13ba2db5dbcb0cdb4d4e5a6..pull/451373/head))
Merge: [`e52e885d3863f821647ced0c5448fd3fcb704ae4`](https://github.com/NixOS/nixpkgs/commit/e52e885d3863f821647ced0c5448fd3fcb704ae4)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18448710081

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opensurge

  :white_check_mark: 1 package built:

- surgescript

---

Error logs: `x86_64-linux`

opensurge
<pre>unpacking source archive /nix/store/9j4cisiv9kj39brwhl7x3yjnsyinb7zz-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/share/doc/opensurge -DCMAKE_INSTALL_INFODIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2 -DGAME_BINDIR=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/bin -DDESKTOP_ICON_PATH=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/share/pixmaps -DDESKTOP_METAINFO_PATH=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/share/metainfo -DDESKTOP_ENTRY_PATH=/nix/store/zrnbrb5pfrzcspwigvhlb5crg0d3i220-opensurge-0.6.1.2/share/applications -DWANT_BUILD_DATE=OFF
CMake Error at CMakeLists.txt:26 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opensurge

  :white_check_mark: 1 package built:

- surgescript

---

Error logs: `aarch64-linux`

opensurge
<pre>unpacking source archive /nix/store/9j4cisiv9kj39brwhl7x3yjnsyinb7zz-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/share/doc/opensurge -DCMAKE_INSTALL_INFODIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2 -DGAME_BINDIR=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/bin -DDESKTOP_ICON_PATH=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/share/pixmaps -DDESKTOP_METAINFO_PATH=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/share/metainfo -DDESKTOP_ENTRY_PATH=/nix/store/1bcb6p3k2a6f2chhrw4cdynqg3y3qdfm-opensurge-0.6.1.2/share/applications -DWANT_BUILD_DATE=OFF
CMake Error at CMakeLists.txt:26 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opensurge

  :white_check_mark: 1 package built:

- surgescript

---

Error logs: `x86_64-darwin`

opensurge
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9j4cisiv9kj39brwhl7x3yjnsyinb7zz-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/share/doc/opensurge -DCMAKE_INSTALL_INFODIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2 -DGAME_BINDIR=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/bin -DDESKTOP_ICON_PATH=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/share/pixmaps -DDESKTOP_METAINFO_PATH=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/share/metainfo -DDESKTOP_ENTRY_PATH=/nix/store/7bc0smvlmh8hdblilh388521rwxkbm6j-opensurge-0.6.1.2/share/applications -DWANT_BUILD_DATE=OFF
CMake Error at CMakeLists.txt:26 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opensurge

  :white_check_mark: 1 package built:

- surgescript

---

Error logs: `aarch64-darwin`

opensurge
<pre>unpacking source archive /nix/store/9j4cisiv9kj39brwhl7x3yjnsyinb7zz-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/share/doc/opensurge -DCMAKE_INSTALL_INFODIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2 -DGAME_BINDIR=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/bin -DDESKTOP_ICON_PATH=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/share/pixmaps -DDESKTOP_METAINFO_PATH=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/share/metainfo -DDESKTOP_ENTRY_PATH=/nix/store/gi527c1isfj0lbh5fy50yrfppldwkcs0-opensurge-0.6.1.2/share/applications -DWANT_BUILD_DATE=OFF
CMake Error at CMakeLists.txt:26 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
