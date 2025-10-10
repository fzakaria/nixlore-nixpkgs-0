From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muparserx: fix build against CMake >= 4.0
Date: Fri, 10 Oct 2025 22:17:33 +0000
Message-ID: <450807.c3392470914@nixpkgs.nixlore.dev>
In-Reply-To: <450807@nixpkgs.nixlore.dev>
References: <450807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450807#issuecomment-3392470914
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450807`
Commit: [`fe3f300887c27abf24d28764a2f9ce0438b8d56c`](https://github.com/NixOS/nixpkgs/commit/fe3f300887c27abf24d28764a2f9ce0438b8d56c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe3f300887c27abf24d28764a2f9ce0438b8d56c..pull/450807/head))
Merge: [`51c41f54879c131b9e5b50b26c9cd7c7d395ea67`](https://github.com/NixOS/nixpkgs/commit/51c41f54879c131b9e5b50b26c9cd7c7d395ea67)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18419367786

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- otb
- pothos
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

  :white_check_mark: 1 package built:

- muparserx

---

Error logs: `x86_64-linux`

pothos
<pre>patching file blocks/file/BinaryFileSink.cpp
patching file blocks/file/BinaryFileSource.cpp
patching file blocks/file/TextFileSink.cpp
patching file soapy/DemoController.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/share/doc/Pothos -DCMAKE_INSTALL_INFODIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3i5h9dfv0mpcl34dwsp6hpaidcxf5g1w-pothos-0.7.1
CMake Error at CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- otb
- pothos
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

  :white_check_mark: 1 package built:

- muparserx

---

Error logs: `aarch64-linux`

pothos
<pre>patching file blocks/file/BinaryFileSink.cpp
patching file blocks/file/BinaryFileSource.cpp
patching file blocks/file/TextFileSink.cpp
patching file soapy/DemoController.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/share/doc/Pothos -DCMAKE_INSTALL_INFODIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/282kib1ha8s6n6qp09q5md63jfb115kv-pothos-0.7.1
CMake Error at CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- muparserx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- muparserx
