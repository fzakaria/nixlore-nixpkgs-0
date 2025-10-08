From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shiboken2: fix build against CMake >= 3.5
Date: Wed, 08 Oct 2025 15:47:42 +0000
Message-ID: <449873.c3382190925@nixpkgs.nixlore.dev>
In-Reply-To: <449873@nixpkgs.nixlore.dev>
References: <449873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449873#issuecomment-3382190925
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449873`
Commit: [`9fdbdc08a88804133678de09e6ff6c8da993acf0`](https://github.com/NixOS/nixpkgs/commit/9fdbdc08a88804133678de09e6ff6c8da993acf0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fdbdc08a88804133678de09e6ff6c8da993acf0..pull/449873/head))
Merge: [`3dfe5c04fdf6a3d246d2541cce9fcca417eea554`](https://github.com/NixOS/nixpkgs/commit/3dfe5c04fdf6a3d246d2541cce9fcca417eea554)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18350099338

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- kohighlights
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- patray
- patray.dist
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.pyside2
- python312Packages.pyside2-tools
- renderdoc
- renderdoc.dev
- renderdoc.doc
- shadps4
- sl1-to-photon
- sl1-to-photon.dist

  :white_check_mark: 1 package built:

- python312Packages.shiboken2

---

Error logs: `x86_64-linux`

python312Packages.pyside2
<pre>patching file sources/cmake_helpers/helpers.cmake
Hunk #1 succeeded at 168 (offset 29 lines).
applying patch /nix/store/xysg7f127vhkbdnrld1nypl66w4zcpjj-Modify-sendCommand-signatures.patch
patching file sources/pyside2/PySide2/Qt3DCore/typesystem_3dcore.xml
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/share/doc/pysidebindings -DCMAKE_INSTALL_INFODIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zdw9kbyykiwqx56d25qvslz5np4n24n6-pyside2-5.15.17 -DBUILD_TESTS=OFF -DPYTHON_EXECUTABLE=/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/bin/python3.12
CMake Error at CMakeLists.txt:3 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- kohighlights
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- patray
- patray.dist
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.pyside2
- python312Packages.pyside2-tools
- sl1-to-photon
- sl1-to-photon.dist

  :white_check_mark: 1 package built:

- python312Packages.shiboken2

---

Error logs: `aarch64-linux`

python312Packages.pyside2
<pre>patching file sources/cmake_helpers/helpers.cmake
Hunk #1 succeeded at 168 (offset 29 lines).
applying patch /nix/store/xysg7f127vhkbdnrld1nypl66w4zcpjj-Modify-sendCommand-signatures.patch
patching file sources/pyside2/PySide2/Qt3DCore/typesystem_3dcore.xml
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/share/doc/pysidebindings -DCMAKE_INSTALL_INFODIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/include -DCMAKE_INSTALL_SBINDIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/8xbxkg8qhivwdb7m28dsy9d6aygqim78-pyside2-5.15.17 -DBUILD_TESTS=OFF -DPYTHON_EXECUTABLE=/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/bin/python3.12
CMake Error at CMakeLists.txt:3 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python312Packages.shiboken2

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python312Packages.shiboken2
