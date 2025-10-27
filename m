From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] superlu_dist: 9.1.0 -> 9.2.0
Date: Mon, 27 Oct 2025 12:48:54 +0000
Message-ID: <456119.c3451118985@nixpkgs.nixlore.dev>
In-Reply-To: <456119@nixpkgs.nixlore.dev>
References: <456119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456119#issuecomment-3451118985
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456119 -P superlu_dist.tests.ilp64`
Commit: [`a9281f952cb98c1ec84ddcd58d692aaaaaf18b02`](https://github.com/NixOS/nixpkgs/commit/a9281f952cb98c1ec84ddcd58d692aaaaaf18b02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9281f952cb98c1ec84ddcd58d692aaaaaf18b02..pull/456119/head))
Merge: [`37d6ad91f75d3e81d87d44587414ad7b6839c8ca`](https://github.com/NixOS/nixpkgs/commit/37d6ad91f75d3e81d87d44587414ad7b6839c8ca)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/18838692447

---
### `x86_64-linux`

  :x: 1 package failed to build:

- getdp

  :white_check_mark: 27 packages built:

- dolfinx
- parmetis
- petsc
- pflotran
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
- superlu_dist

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
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/share/doc/getdp -DCMAKE_INSTALL_INFODIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/z7xyjz3bd9fdcss73088qkrrrs7v7lsm-getdp-3.6.0 -DENABLE_MPI=1
CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- getdp

  :white_check_mark: 27 packages built:

- dolfinx
- parmetis
- petsc
- pflotran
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
- superlu_dist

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
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/share/doc/getdp -DCMAKE_INSTALL_INFODIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/9lnjcqcpgnfm54if5flgjcam8v4hznf0-getdp-3.6.0 -DENABLE_MPI=1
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

- parmetis
- superlu_dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.pyprecice
- python312Packages.pyprecice.dist

  :white_check_mark: 25 packages built:

- dolfinx
- parmetis
- petsc
- pflotran
- precice
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.petsctools
- python312Packages.petsctools.dist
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
- superlu_dist
