From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: 0.74.0 -> 0.75.0
Date: Tue, 21 Oct 2025 06:16:34 +0000
Message-ID: <453974.c3424874825@nixpkgs.nixlore.dev>
In-Reply-To: <453974@nixpkgs.nixlore.dev>
References: <453974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453974#issuecomment-3424874825
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453974`
Commit: [`fb06ba194b26c902e5b65e775ed08e1273f7e566`](https://github.com/NixOS/nixpkgs/commit/fb06ba194b26c902e5b65e775ed08e1273f7e566) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb06ba194b26c902e5b65e775ed08e1273f7e566..pull/453974/head))
Merge: [`d5617df59a0bb5727908eaaa8862b88a68f8d91c`](https://github.com/NixOS/nixpkgs/commit/d5617df59a0bb5727908eaaa8862b88a68f8d91c)

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/18674548036

---
### `x86_64-linux`

  :x: 1 package failed to build:

- microdnf

  :white_check_mark: 17 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- python312Packages.dnf-plugins-core
- python312Packages.dnf-plugins-core.man
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py
- python312Packages.libdnf (python312Packages.libdnf.dev, python312Packages.libdnf.py)
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py

---

Error logs: `x86_64-linux`

microdnf
<pre>unpacking source archive /nix/store/n9bql1bf095v02qf44bd4qalxm4s4m8f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/share/doc/microdnf -DCMAKE_INSTALL_INFODIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/mw1y2iyarf2d736sql38c8gx6xsm9m2k-microdnf-3.10.1
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- microdnf

  :white_check_mark: 17 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- python312Packages.dnf-plugins-core
- python312Packages.dnf-plugins-core.man
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py
- python312Packages.libdnf (python312Packages.libdnf.dev, python312Packages.libdnf.py)
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py

---

Error logs: `aarch64-linux`

microdnf
<pre>unpacking source archive /nix/store/n9bql1bf095v02qf44bd4qalxm4s4m8f-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/share/doc/microdnf -DCMAKE_INSTALL_INFODIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/idizc7r2skbfg282fwinpdi8n0rjjb00-microdnf-3.10.1
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
