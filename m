From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ois: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 13:05:55 +0000
Message-ID: <449741.c3385786516@nixpkgs.nixlore.dev>
In-Reply-To: <449741@nixpkgs.nixlore.dev>
References: <449741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449741#issuecomment-3385786516
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449741`
Commit: [`fcca79ae4e10cd9d30b80221b3da8491110777d2`](https://github.com/NixOS/nixpkgs/commit/fcca79ae4e10cd9d30b80221b3da8491110777d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcca79ae4e10cd9d30b80221b3da8491110777d2..pull/449741/head))
Merge: [`6d76778892106cf8fbfcea5c357b10edb7e7f001`](https://github.com/NixOS/nixpkgs/commit/6d76778892106cf8fbfcea5c357b10edb7e7f001)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18376410789

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- cegui
- mygui
- ogre (ogre_14)
- ogre_13
- ois
- opendungeons
- openmw
- portmod
- portmod.dist
- stuntrally

---

Error logs: `x86_64-linux`

ois
<pre>-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Configuring done (6.4s)
CMake Error at CMakeLists.txt:191 (add_dependencies):
  The dependency target &quot;X11&quot; of target &quot;OIS&quot; does not exist.

-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- cegui
- mygui
- ogre (ogre_14)
- ogre_13
- ois
- opendungeons
- openmw
- portmod
- portmod.dist
- stuntrally

---

Error logs: `aarch64-linux`

ois
<pre>-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Configuring done (2.7s)
CMake Error at CMakeLists.txt:191 (add_dependencies):
  The dependency target &quot;X11&quot; of target &quot;OIS&quot; does not exist.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cegui

  :white_check_mark: 3 packages built:

- ogre (ogre_14)
- ogre_13
- ois

---

Error logs: `x86_64-darwin`

cegui
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cmj85v2dpz57c2g8xr08yivx2wnw5kf1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/share/doc/cegui -DCMAKE_INSTALL_INFODIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/include -DCMAKE_INSTALL_SBINDIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/is78525jp059m5c3zx7gqjblzpfksgds-cegui-0-unstable-2025-04-06 -DCEGUI_OPTION_DEFAULT_IMAGECODEC=OgreRenderer-0 -DCMAKE_OSX_ARCHITECTURES=x86_64
CMake Error at CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cegui

  :white_check_mark: 3 packages built:

- ogre (ogre_14)
- ogre_13
- ois

---

Error logs: `aarch64-darwin`

cegui
<pre>unpacking source archive /nix/store/cmj85v2dpz57c2g8xr08yivx2wnw5kf1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/share/doc/cegui -DCMAKE_INSTALL_INFODIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/include -DCMAKE_INSTALL_SBINDIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/yx183mvh82lq7vdflq15m1ipma72p4sh-cegui-0-unstable-2025-04-06 -DCEGUI_OPTION_DEFAULT_IMAGECODEC=OgreRenderer-0 -DCMAKE_OSX_ARCHITECTURES=arm64
CMake Error at CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
