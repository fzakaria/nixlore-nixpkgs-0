From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord-rpc: fix build with CMake 4; various: disable discord-rpc
Date: Tue, 07 Oct 2025 13:44:51 +0000
Message-ID: <449212.c3376966949@nixpkgs.nixlore.dev>
In-Reply-To: <449212@nixpkgs.nixlore.dev>
References: <449212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449212#issuecomment-3376966949
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449212`
Commit: [`297f8fb901ffc15d1a1f425b4875c50247dcc5c5`](https://github.com/NixOS/nixpkgs/commit/297f8fb901ffc15d1a1f425b4875c50247dcc5c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/297f8fb901ffc15d1a1f425b4875c50247dcc5c5..pull/449212/head))
Merge: [`7f72f226e17c22d03d18a9bb9fe74f35741b602b`](https://github.com/NixOS/nixpkgs/commit/7f72f226e17c22d03d18a9bb9fe74f35741b602b)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18314219557

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mudlet
- openrct2

  :white_check_mark: 4 packages built:

- discord-rpc
- parallel-launcher
- rmg
- rmg-wayland

---

Error logs: `x86_64-linux`

mudlet
<pre>patching file src/CMakeLists.txt
Hunk #1 succeeded at 524 (offset -38 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./3rdparty/edbee-lib/vendor/onig/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./3rdparty/edbee-lib/vendor/onig/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/share/doc/mudlet -DCMAKE_INSTALL_INFODIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/mrwn1f5p89l1g0ldbffyxgisjb4gp1bi-mudlet-4.17.2 -DCMAKE_SKIP_BUILD_RPATH=ON
CMake Error at CMakeLists.txt:36 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mudlet
- openrct2

  :white_check_mark: 3 packages built:

- discord-rpc
- rmg
- rmg-wayland

---

Error logs: `aarch64-linux`

mudlet
<pre>patching file src/CMakeLists.txt
Hunk #1 succeeded at 524 (offset -38 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./3rdparty/edbee-lib/vendor/onig/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./3rdparty/edbee-lib/vendor/onig/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/share/doc/mudlet -DCMAKE_INSTALL_INFODIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/69vxrbknrcbjclavanhdqcgd8pbch946-mudlet-4.17.2 -DCMAKE_SKIP_BUILD_RPATH=ON
CMake Error at CMakeLists.txt:36 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- discord-rpc
- mudlet

---

Error logs: `x86_64-darwin`

discord-rpc
<pre>  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /nix/build/nix-9750-505625855/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 36 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash
[  0%] Built target clangformat
[ 16%] Building CXX object src/CMakeFiles/discord-rpc.dir/serialization.cpp.o
[ 33%] Building CXX object src/CMakeFiles/discord-rpc.dir/rpc_connection.cpp.o
[ 50%] Building CXX object src/CMakeFiles/discord-rpc.dir/discord_rpc.cpp.o</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- discord-rpc
- mudlet

---

Error logs: `aarch64-darwin`

discord-rpc
<pre>CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /nix/build/nix-7511-3336183747/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
[  0%] Built target clangformat
[ 16%] Building CXX object src/CMakeFiles/discord-rpc.dir/discord_rpc.cpp.o
[ 33%] Building CXX object src/CMakeFiles/discord-rpc.dir/rpc_connection.cpp.o
[ 50%] Building CXX object src/CMakeFiles/discord-rpc.dir/serialization.cpp.o</pre>
