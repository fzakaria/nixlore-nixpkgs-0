From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypre: 2.33.0 -> 3.0.0
Date: Sun, 19 Oct 2025 02:22:45 +0000
Message-ID: <453393.c3419149581@nixpkgs.nixlore.dev>
In-Reply-To: <453393@nixpkgs.nixlore.dev>
References: <453393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453393#issuecomment-3419149581
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453393`
Commit: [`0d2b9e750916f689ed5bf3f3810045cb22404e10`](https://github.com/NixOS/nixpkgs/commit/0d2b9e750916f689ed5bf3f3810045cb22404e10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d2b9e750916f689ed5bf3f3810045cb22404e10..pull/453393/head))
Merge: [`3ffdb498300c81dd41940528f9233a21877a5872`](https://github.com/NixOS/nixpkgs/commit/3ffdb498300c81dd41940528f9233a21877a5872)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/18623490847

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- getdp
- pflotran

  :white_check_mark: 26 packages built:

- dolfinx
- hypre
- hypre.dev
- petsc
- precice
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.petsctools
- python312Packages.petsctools.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.slepc4py
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc

---

Error logs: `x86_64-linux`

getdp
<pre>source root is getdp-3.6.0-source
setting SOURCE_DATE_EPOCH to timestamp 1712159868 of file &quot;getdp-3.6.0-source/contrib/Arpack/snaupe.f&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/share/doc/getdp -DCMAKE_INSTALL_INFODIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fzi26lkc2azpk34lzgmcm2br1r03jy8d-getdp-3.6.0 -DENABLE_MPI=1
CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- getdp
- pflotran

  :white_check_mark: 26 packages built:

- dolfinx
- hypre
- hypre.dev
- petsc
- precice
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.petsctools
- python312Packages.petsctools.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.slepc4py
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc

---

Error logs: `aarch64-linux`

getdp
<pre>source root is getdp-3.6.0-source
setting SOURCE_DATE_EPOCH to timestamp 1712159868 of file &quot;getdp-3.6.0-source/contrib/Arpack/snaupe.f&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/share/doc/getdp -DCMAKE_INSTALL_INFODIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/dldvv92ykbpa766rpyai5bdb5cafqwbl-getdp-3.6.0 -DENABLE_MPI=1
CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hypre
- hypre.dev

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pflotran

  :white_check_mark: 26 packages built:

- dolfinx
- hypre
- hypre.dev
- petsc
- precice
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.petsctools
- python312Packages.petsctools.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.slepc4py
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc
