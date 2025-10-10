From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ois: fix cmake 4 compatibility
Date: Fri, 10 Oct 2025 15:41:34 +0000
Message-ID: <449741.c3390838848@nixpkgs.nixlore.dev>
In-Reply-To: <449741@nixpkgs.nixlore.dev>
References: <449741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449741#issuecomment-3390838848
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449741`
Commit: `27a54cd0c8ea38f97e98777c81211ad61387163b`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- cegui
- opendungeons
- portmod
- portmod.dist
- stuntrally

  :white_check_mark: 5 packages built:

- mygui
- ogre (ogre_14)
- ogre_13
- ois
- openmw

---

Error logs: `x86_64-linux`

cegui
<pre>unpacking source archive /nix/store/cmj85v2dpz57c2g8xr08yivx2wnw5kf1-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/share/doc/cegui -DCMAKE_INSTALL_INFODIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7954hj3895awx2qmii1zj3yydfj2q031-cegui-0-unstable-2025-04-06 -DCEGUI_OPTION_DEFAULT_IMAGECODEC=OgreRenderer-0
CMake Error at CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

stuntrally
<pre>
Call Stack (most recent call first):
  cmake/DependenciesFunctions.cmake:294 (include)
  CMakeLists.txt:92 (resolve_conan_dependencies)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/nbsja6vgwdy7k881iya4hz1rb2yvww3p-boost-1.83.0-dev/lib/cmake/Boost-1.83.0/BoostConfig.cmake (found version "1.83.0") found components: system thread filesystem wave
-- Adding Boost::Boost target
-- Adding OGRE::OGRE target
CMake Error at data/tracks/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
