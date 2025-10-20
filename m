From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webos.{cmake-modules, novacom, novacomd}: fix build with cmake4
Date: Mon, 20 Oct 2025 10:22:56 +0000
Message-ID: <453808.c3421457878@nixpkgs.nixlore.dev>
In-Reply-To: <453808@nixpkgs.nixlore.dev>
References: <453808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453808#issuecomment-3421457878
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453808`
Commit: [`6269c4ceb28672e272c29fda6d1e00a9b79160d1`](https://github.com/NixOS/nixpkgs/commit/6269c4ceb28672e272c29fda6d1e00a9b79160d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6269c4ceb28672e272c29fda6d1e00a9b79160d1..pull/453808/head))
Merge: [`f1d43aa7cd600e5946ab2a6cb0c2c9f75d99699d`](https://github.com/NixOS/nixpkgs/commit/f1d43aa7cd600e5946ab2a6cb0c2c9f75d99699d)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18648887554

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- webos.novacom
- webos.novacomd

  :white_check_mark: 1 package built:

- webos.cmake-modules

---

Error logs: `x86_64-linux`

webos.novacom
<pre>unpacking source archive /nix/store/hkd3yv9q1vzr64adr6g28h53i8yps1l3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/share/doc/novacom -DCMAKE_INSTALL_INFODIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/include -DCMAKE_INSTALL_SBINDIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18 -DCMAKE_MODULE_PATH=/nix/store/pk86w358zpb1h6r753iswax7v7x2azqf-cmake-modules-webos-19/lib/cmake -DWEBOS_INSTALL_ROOT=/nix/store/dr8q62ddqcgx7icpz84yqrk9pn1hxrpj-novacom-18
CMake Error at CMakeLists.txt:19 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

webos.novacomd
<pre>patching file src/host/usb-linux.c
applying patch /nix/store/wdbpgk1wmybik8fnzz643mah399y3c8n-0011-Remove-verbose-output.patch
patching file src/host/usb-linux.c
Hunk #1 succeeded at 355 (offset -30 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/share/doc/novacomd -DCMAKE_INSTALL_INFODIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/include -DCMAKE_INSTALL_SBINDIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127 -DWEBOS_TARGET_MACHINE_IMPL=host -DCMAKE_MODULE_PATH=/nix/store/pk86w358zpb1h6r753iswax7v7x2azqf-cmake-modules-webos-19/lib/cmake -DWEBOS_INSTALL_ROOT=/nix/store/chff3si172ls1j4fb6cq98z88mzpa9x4-novacomd-127
CMake Error at CMakeLists.txt:19 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- webos.novacom
- webos.novacomd

  :white_check_mark: 1 package built:

- webos.cmake-modules

---

Error logs: `aarch64-linux`

webos.novacom
<pre>unpacking source archive /nix/store/hkd3yv9q1vzr64adr6g28h53i8yps1l3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/share/doc/novacom -DCMAKE_INSTALL_INFODIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/include -DCMAKE_INSTALL_SBINDIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18 -DCMAKE_MODULE_PATH=/nix/store/mi0s10n3h1j6jdj0p0l5rqpshffdysb8-cmake-modules-webos-19/lib/cmake -DWEBOS_INSTALL_ROOT=/nix/store/67nxfmm9fl0w246xcgryy3gyzyij03vb-novacom-18
CMake Error at CMakeLists.txt:19 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

webos.novacomd
<pre>patching file src/host/usb-linux.c
applying patch /nix/store/wdbpgk1wmybik8fnzz643mah399y3c8n-0011-Remove-verbose-output.patch
patching file src/host/usb-linux.c
Hunk #1 succeeded at 355 (offset -30 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/share/doc/novacomd -DCMAKE_INSTALL_INFODIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/include -DCMAKE_INSTALL_SBINDIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127 -DWEBOS_TARGET_MACHINE_IMPL=host -DCMAKE_MODULE_PATH=/nix/store/mi0s10n3h1j6jdj0p0l5rqpshffdysb8-cmake-modules-webos-19/lib/cmake -DWEBOS_INSTALL_ROOT=/nix/store/6gpks0lzg0396mz08rz4s4g9rs32qc02-novacomd-127
CMake Error at CMakeLists.txt:19 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- webos.cmake-modules

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- webos.cmake-modules
