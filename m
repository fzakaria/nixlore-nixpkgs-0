From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Wed, 08 Oct 2025 06:37:52 +0000
Message-ID: <448121.c3379920066@nixpkgs.nixlore.dev>
In-Reply-To: <448121@nixpkgs.nixlore.dev>
References: <448121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448121#issuecomment-3379920066
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kzcbfgpq2qbbrrzi79x7zw4xrg5vbr45-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/share/doc/nordlicht -DCMAKE_INSTALL_INFODIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/include -DCMAKE_INSTALL_SBINDIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/r02n3rp6a3igd30p88l4f6p1487zwb2k-nordlicht-0.4.5
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
```
