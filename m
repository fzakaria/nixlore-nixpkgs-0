From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dnf5
Date: Sun, 08 Nov 2026 14:02:17 +0000
Message-ID: <584955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584955
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build nixpkgs#dnf5`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352362951

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/r3wxsinhvyhaa9hjsyjl8vsnpcsqdl1w-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/share/doc/dnf5 -DCMAKE_INSTALL_INFODIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ikzj7gq3mg8vkv8ap82hf9sndx2in91l-dnf5-5.4.6.0-man/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/lib -DCMAKE_STRIP=/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0 -DWITH_PERL5:BOOL=FALSE -DWITH_PYTHON3:BOOL=FALSE -DWITH_RUBY:BOOL=FALSE -DWITH_SYSTEMD:BOOL=FALSE -DWITH_PLUGIN_RHSM:BOOL=FALSE -DPython3_EXECUTABLE:STRING=/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14 -DCMAKE_INSTALL_INCLUDEDIR:STRING=include -DCMAKE_INSTALL_LIBDIR:STRING=lib
Running CMake on dnf5...
-- The CXX compiler identification is GNU 16.2.0
-- The C compiler identification is GNU 16.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
Building dnf5 version 5.4.6.0
-- Found PkgConfig: /nix/store/mhq8zg6nwlv2fjhqac0ikvl9f541irp3-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'fmt'
--   Found fmt, version 12.2.0
-- Checking for module 'json-c'
--   Found json-c, version 0.19
-- Checking for module 'libacl'
--   Found libacl, version 2.4.0
-- Checking for module 'modulemd-2.0>=2.11.2'
--   Found modulemd-2.0, version 2.15.0
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'libsolv>=0.7.36'
--   Found libsolv, version 0.7.39
-- Checking for module 'libsolvext>=0.7.7'
--   Found libsolvext, version 0.7.39
-- Checking for module 'rpm>=4.19.0'
--   Found rpm, version 4.20.1
-- Looking for rpmteSetVfyLevel in rpm
-- Looking for rpmteSetVfyLevel in rpm - not found
-- Checking for module 'libxml-2.0'
--   Found libxml-2.0, version 2.15.4
-- Checking for module 'glib-2.0>=2.46.0'
--   Found glib-2.0, version 2.90.0
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'librepo>=1.20.0'
--   Found librepo, version 1.20.0
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'sqlite3>=3.35.0'
--   Found sqlite3, version 3.54.0
-- Found Gettext: /nix/store/5fqzqh8jg38w6m3xn76gymn44n0n5bwm-gettext-1.0/bin/msgmerge (found version "1.0")
-- Checking for module 'smartcols'
--   Found smartcols, version 2.42.4
-- Checking for module 'appstream>=0.16'
--   Found appstream, version 1.1.3
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'rpm'
--   Found rpm, version 4.20.1
-- Checking for module 'sdbus-c++>=1'
--   Found sdbus-c++, version 2.2.1
-- Using sdbus-c++ version 2
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Using sdbus-c++ version 2
-- Checking for module 'rpm>=4.19.0'
--   Found rpm, version 4.20.1
CMake Warning at dnf5/CMakeLists.txt:59 (find_package):
  By not providing "Findbash-completion.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "bash-completion", but CMake did not find one.

  Could not find a package configuration file provided by "bash-completion"
  with any of the following names:

    bash-completion.cps
    bash-completionConfig.cmake
    bash-completion-config.cmake

  Add the installation prefix of "bash-completion" to CMAKE_PREFIX_PATH or
  set "bash-completion_DIR" to a directory containing one of the above files.
  If "bash-completion" provides a separate development package or SDK, be
  sure it has been installed.


-- Using fallback bash completion dir /nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/etc/bash_completion.d
-- Using zsh completion dir /nix/store/rrf5n9ckssyqs0vi4cp4dvsi3m33qz4r-dnf5-5.4.6.0/share/zsh/site-functions
-- Using sdbus-c++ version 2
-- Checking for module 'rpm'
--   Found rpm, version 4.20.1
-- Found CURL: /nix/store/ykyk7ajsw31ybw4yq72pa4a6xp7jl3zs-curl-8.23.0/lib/libcurl.so (found suitable version "8.23.0", minimum required is "7.62.0")
-- Found ZLIB: /nix/store/kp68n1q6r8lzpf5mxjmfasn3zq2pql4x-zlib-1.3.2/lib/libz.so (found version "1.3.2")
-- Using sdbus-c++ version 2
-- Checking for module 'libpkgmanifest'
--   Found libpkgmanifest, version 0.5.9
Package yaml-cpp was not found in the pkg-config search path.
Perhaps you should add the directory containing `yaml-cpp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'yaml-cpp', required by 'libpkgmanifest', not found
Package yaml-cpp was not found in the pkg-config search path.
Perhaps you should add the directory containing `yaml-cpp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'yaml-cpp', required by 'libpkgmanifest', not found
Package yaml-cpp was not found in the pkg-config search path.
Perhaps you should add the directory containing `yaml-cpp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'yaml-cpp', required by 'libpkgmanifest', not found
Package yaml-cpp was not found in the pkg-config search path.
Perhaps you should add the directory containing `yaml-cpp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'yaml-cpp', required by 'libpkgmanifest', not found
Building tests
-- Checking for module 'cppunit'
--   Found cppunit, version 1.15.1
-- Checking for module 'libsolv>=0.7.21'
--   Found libsolv, version 0.7.39
-- Using sdbus-c++ version 2
-- Checking for module 'rpm>=4.19.0'
--   Found rpm, version 4.20.1
-- Configuring done (2.4s)
-- Generating done (0.2s)
CMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash
[  0%] Generating ar.gmo
[  0%] Generating ar.gmo
[  0%] Generating ar.gmo
[  0%] Building CXX object common/CMakeFiles/common_obj.dir/utils/auth.cpp.o
[  0%] Generating cs.gmo
[  0%] Generating ar.gmo
[  0%] Generating cs.gmo
[  0%] Generating ar.gmo
[  0%] Generating ar.gmo
[  0%] Generating ar.gmo
[  0%] Generating ar.gmo
[  0%] Generating ar.gmo
[  0%] Generating ar.gmo
[  0%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory.cpp.o
[  0%] Generating ar.gmo
[  0%] Generating ar.gmo
[  0%] Built target translations_8
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Generating ca.gmo
[  0%] Built target translations_4
[  1%] Generating ca.gmo
[  1%] Generating cs.gmo
[  1%] Generating ca.gmo
[  2%] Generating cs.gmo
[  2%] Generating cs.gmo
[  2%] Generating cs.gmo
[  2%] Generating cs.gmo
[  2%] Generating cs.gmo
[  2%] Generating cs.gmo
[  2%] Generating de.gmo
[  2%] Generating cs.gmo
[  2%] Generating cs.gmo
[  2%] Generating cs.gmo
[  2%] Building CXX object common/CMakeFiles/common_obj.dir/utils/string.cpp.o
[  2%] Generating de.gmo
[  2%] Generating cs.gmo
[  2%] Generating cs.gmo
[  2%] Generating el.gmo
[  2%] Generating de.gmo
[  2%] Generating de.gmo
[  2%] Generating de.gmo
[  2%] Generating de.gmo
[  2%] Generating de.gmo
[  2%] Generating de.gmo
[  2%] Generating de.gmo
[  2%] Generating cs.gmo
[  2%] Generating el.gmo
[  2%] Generating el.gmo
[  2%] Built target translations_15
[  2%] Generating de.gmo
[  4%] Generating de.gmo
[  4%] Generating de.gmo
[  4%] Generating eo.gmo
[  4%] Generating el.gmo
[  4%] Generating el.gmo
[  4%] Generating el.gmo
[  4%] Generating el.gmo
[  4%] Generating eo.gmo
[  4%] Generating el.gmo
[  5%] Generating el.gmo
[  5%] Generating eo.gmo
[  5%] Generating eo.gmo
[  5%] Generating el.gmo
[  5%] Generating el.gmo
[  5%] Generating es.gmo
[  5%] Generating eo.gmo
[  5%] Generating eo.gmo
[  5%] Generating eo.gmo
[  5%] Generating es.gmo
[  5%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory_collection.cpp.o
[  5%] Generating eo.gmo
[  5%] Generating eo.gmo
[  5%] Generating es.gmo
[  5%] Generating es.gmo
[  5%] Generating eo.gmo
[  5%] Generating el.gmo
[  5%] Generating es.gmo
[  7%] Generating et.gmo
[  7%] Generating eo.gmo
[  7%] Generating es.gmo
[  7%] Generating es.gmo
[  7%] Generating es.gmo
[  7%] Generating et.gmo
[  7%] Generating es.gmo
[  7%] Generating et.gmo
[  7%] Generating et.gmo
[  7%] Generating es.gmo
[  7%] Generating et.gmo
[  7%] Generating eu.gmo
[  7%] Generating et.gmo
[  7%] Generating eu.gmo
[  7%] Generating eu.gmo
[  7%] Generating et.gmo
[  7%] Generating et.gmo
[  7%] Generating et.gmo
[  7%] Generating eu.gmo
[  7%] Generating eo.gmo
[  7%] Generating eu.gmo
[  7%] Generating et.gmo
[  7%] Generating eu.gmo
[  7%] Generating fi.gmo
[  8%] Generating es.gmo
[  8%] Generating eu.gmo
[  8%] Generating fi.gmo
[  8%] Generating fi.gmo
[  8%] Generating eu.gmo
[  8%] Generating fi.gmo
[  8%] Generating eu.gmo
[  8%] Generating fi.gmo
[  8%] Generating fi.gmo
[  8%] Generating eu.gmo
[  8%] Generating fi.gmo
[  8%] Generating fr.gmo
[  8%] Generating fr.gmo
[  8%] Generating es.gmo
[  8%] Generating fr.gmo
[  8%] Building CXX object common/CMakeFiles/common_obj.dir/utils/url.cpp.o
[ 10%] Generating fi.gmo
[ 10%] Generating fr.gmo
[ 11%] Generating fr.gmo
[ 11%] Generating fi.gmo
[ 11%] Generating fr.gmo
[ 11%] Generating fr.gmo
[ 11%] Generating et.gmo
[ 11%] Generating fi.gmo
[ 11%] Generating hu.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating fr.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating fr.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating et.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating fr.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating eu.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating hu.gmo
[ 13%] Generating id.gmo
[ 13%] Generating eu.gmo
[ 13%] Generating id.gmo
[ 13%] Generating fi.gmo
[ 13%] Generating id.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating id.gmo
[ 13%] Generating id.gmo
[ 13%] Generating ia.gmo
[ 13%] Generating id.gmo
[ 14%] Generating ia.gmo
[ 14%] Generating id.gmo
[ 14%] Generating it.gmo
[ 14%] Generating id.gmo
[ 14%] Generating it.gmo
[ 14%] Generating it.gmo
[ 16%] Generating it.gmo
[ 17%] Generating id.gmo
[ 17%] Generating it.gmo
[ 16%] Generating it.gmo
[ 17%] Generating fi.gmo
[ 17%] Generating fr.gmo
[ 17%] Generating id.gmo
[ 17%] Generating it.gmo
[ 17%] Generating ja.gmo
[ 17%] Generating ja.gmo
[ 17%] Generating it.gmo
[ 17%] Generating ja.gmo
[ 17%] Generating ja.gmo
[ 17%] Generating ja.gmo
[ 17%] Generating it.gmo
[ 17%] Generating ja.gmo
[ 17%] Generating it.gmo
[ 17%] Generating hu.gmo
[ 17%] Generating ka.gmo
[ 19%] Generating ka.gmo
[ 19%] Generating fr.gmo
[ 19%] Generating ja.gmo
[ 19%] Generating ja.gmo
[ 19%] Generating ka.gmo
[ 19%] Generating ja.gmo
[ 19%] Generating ka.gmo
[ 19%] Generating ka.gmo
[ 19%] Generating ja.gmo
[ 20%] Generating ka.gmo
[ 20%] Generating ka.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating ka.gmo
[ 20%] Generating ka.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating ia.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating hu.gmo
[ 20%] Generating ka.gmo
[ 20%] Generating kk.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating kk.gmo
[ 20%] Generating kab.gmo
[ 20%] Generating kk.gmo
[ 20%] Generating kk.gmo
[ 20%] Generating kk.gmo
[ 20%] Generating id.gmo
[ 22%] Generating kab.gmo
[ 22%] Generating kk.gmo
[ 22%] Generating km.gmo
[ 22%] Generating kk.gmo
[ 22%] Generating kk.gmo
[ 22%] Generating ia.gmo
[ 22%] Generating km.gmo
[ 23%] Generating km.gmo
[ 23%] Generating km.gmo
[ 23%] Generating kk.gmo
[ 23%] Generating km.gmo
[ 23%] Generating kk.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating km.gmo
[ 23%] Generating km.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating km.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating it.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating id.gmo
[ 23%] Generating km.gmo
[ 23%] Generating km.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating kw.gmo
[ 23%] Generating kw.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating kw.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating kw.gmo
[ 23%] Generating kw.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating ko.gmo
[ 23%] Generating it.gmo
[ 23%] Generating kw.gmo
[ 23%] Generating ja.gmo
[ 23%] Generating kw.gmo
[ 23%] Generating lo.gmo
[ 23%] Generating lo.gmo
[ 25%] Generating kw.gmo
[ 25%] Generating lo.gmo
[ 25%] Generating lo.gmo
[ 25%] Generating kw.gmo
[ 25%] Generating lo.gmo
[ 25%] Generating kw.gmo
[ 25%] Generating lt.gmo
[ 25%] Generating lo.gmo
[ 25%] Generating lt.gmo
[ 25%] Generating lt.gmo
[ 25%] Generating lo.gmo
[ 25%] Generating ja.gmo
[ 25%] Generating lo.gmo
[ 25%] Generating lt.gmo
[ 25%] Generating lo.gmo
[ 25%] Generating lt.gmo
[ 25%] Generating lo.gmo
[ 25%] Generating ka.gmo
[ 25%] Generating lt.gmo
[ 25%] Generating nl.gmo
[ 26%] Generating lt.gmo
[ 26%] Generating lt.gmo
[ 26%] Generating nl.gmo
[ 27%] Generating nl.gmo
[ 27%] Generating lt.gmo
[ 27%] Generating ka.gmo
[ 27%] Generating lv.gmo
[ 27%] Generating nl.gmo
[ 27%] Generating nl.gmo
[ 27%] Generating kab.gmo
[ 27%] Generating lt.gmo
[ 27%] Generating nl.gmo
[ 27%] Generating nn.gmo
[ 27%] Generating nl.gmo
[ 27%] Generating nn.gmo
[ 27%] Generating nn.gmo
[ 27%] Generating nl.gmo
[ 27%] Generating nl.gmo
[ 27%] Generating nn.gmo
[ 27%] Generating nn.gmo
[ 27%] Generating nn.gmo
[ 27%] Generating nl.gmo
[ 27%] Generating kab.gmo
[ 29%] Generating pa.gmo
[ 29%] Generating pa.gmo
[ 29%] Generating nn.gmo
[ 29%] Generating pa.gmo
[ 29%] Generating kk.gmo
[ 29%] Generating nn.gmo
[ 29%] Generating pa.gmo
[ 29%] Generating nn.gmo
[ 29%] Generating pl.gmo
[ 29%] Generating pa.gmo
[ 29%] Generating nn.gmo
[ 29%] Generating pa.gmo
[ 29%] Generating pl.gmo
[ 29%] Generating pa.gmo
[ 29%] Generating pl.gmo
[ 29%] Generating km.gmo
[ 29%] Generating kk.gmo
[ 30%] Generating pl.gmo
[ 30%] Generating pt_BR.gmo
[ 30%] Generating pa.gmo
[ 30%] Generating pa.gmo
[ 30%] Generating pl.gmo
[ 30%] Generating pa.gmo
[ 30%] Generating pt_BR.gmo
[ 30%] Generating pl.gmo
[ 30%] Generating pl.gmo
[ 30%] Generating pt_BR.gmo
[ 30%] Generating ro.gmo
[ 30%] Generating pt_BR.gmo
[ 30%] Generating km.gmo
[ 30%] Generating pl.gmo
[ 30%] Generating ro.gmo
[ 30%] Generating pt_BR.gmo
[ 30%] Generating pl.gmo
[ 32%] Generating pl.gmo
[ 32%] Generating ro.gmo
[ 32%] Generating pt_BR.gmo
[ 32%] Generating ko.gmo
[ 32%] Generating pt_BR.gmo
[ 32%] Generating ru.gmo
[ 32%] Generating ro.gmo
[ 32%] Generating pt_BR.gmo
[ 32%] Generating ru.gmo
[ 32%] Generating pt_BR.gmo
[ 32%] Generating ro.gmo
[ 32%] Generating ro.gmo
[ 33%] Generating ru.gmo
[ 33%] Generating pt_BR.gmo
[ 33%] Generating ro.gmo
[ 33%] Generating ko.gmo
[ 33%] Generating sr.gmo
[ 35%] Generating kw.gmo
[ 35%] Generating ru.gmo
[ 35%] Generating sr.gmo
[ 35%] Generating ro.gmo
[ 35%] Generating sr.gmo
[ 35%] Generating ro.gmo
[ 35%] Generating ro.gmo
[ 35%] Generating ru.gmo
[ 35%] Generating ru.gmo
[ 35%] Generating sv.gmo
[ 35%] Generating sv.gmo
[ 36%] Generating sr.gmo
[ 36%] Generating ru.gmo
[ 36%] Generating sr.gmo
[ 36%] Generating sv.gmo
[ 36%] Generating lo.gmo
[ 36%] Generating ru.gmo
[ 36%] Generating ru.gmo
[ 36%] Generating ru.gmo
[ 36%] Generating kw.gmo
[ 36%] Generating sr.gmo
[ 36%] Generating tr.gmo
[ 36%] Generating tr.gmo
[ 36%] Generating sv.gmo
[ 36%] Generating sr.gmo
[ 36%] Generating tr.gmo
[ 36%] Generating sv.gmo
[ 38%] Generating sr.gmo
[ 38%] Generating sr.gmo
[ 38%] Generating lo.gmo
[ 38%] Generating sr.gmo
[ 38%] Generating sv.gmo
[ 38%] Generating lt.gmo
[ 38%] Generating tr.gmo
[ 38%] Generating vi.gmo
[ 38%] Generating tr.gmo
[ 38%] Generating vi.gmo
[ 38%] Generating vi.gmo
[ 38%] Generating sv.gmo
[ 38%] Generating sv.gmo
[ 38%] Generating sv.gmo
[ 38%] Generating tr.gmo
[ 38%] Generating lt.gmo
[ 38%] Generating nl.gmo
[ 38%] Generating sv.gmo
[ 38%] Generating vi.gmo
[ 38%] Generating zh_CN.gmo
[ 38%] Generating zh_CN.gmo
[ 38%] Generating zh_CN.gmo
[ 38%] Generating vi.gmo
[ 38%] Generating tr.gmo
[ 38%] Generating tr.gmo
[ 38%] Generating vi.gmo
[ 39%] Generating tr.gmo
[ 39%] Generating zh_Hans.gmo
[ 39%] Generating zh_Hans.gmo
[ 39%] Generating zh_CN.gmo
[ 39%] Generating tr.gmo
[ 41%] Generating nl.gmo
[ 41%] Generating zh_CN.gmo
[ 41%] Generating zh_Hans.gmo
[ 41%] Generating nn.gmo
[ 41%] Generating vi.gmo
[ 41%] Generating vi.gmo
[ 41%] Generating zh_CN.gmo
[ 41%] Generating zh_Hant.gmo
[ 41%] Generating zh_Hant.gmo
[ 41%] Generating vi.gmo
[ 41%] Generating zh_Hans.gmo
[ 41%] Generating vi.gmo
[ 41%] Generating zh_Hans.gmo
[ 41%] Generating zh_Hant.gmo
[ 41%] Generating pa.gmo
[ 41%] Generating zh_Hans.gmo
[ 41%] Generating zh_Hant.gmo
[ 41%] Generating zh_CN.gmo
[ 41%] Generating zh_Hant.gmo
[ 41%] Generating nn.gmo
[ 42%] Generating zh_CN.gmo
[ 42%] Generating zh_TW.gmo
[ 42%] Generating zh_TW.gmo
[ 42%] Generating zh_CN.gmo
[ 42%] Generating zh_CN.gmo
[ 42%] Generating zh_TW.gmo
[ 42%] Generating zh_TW.gmo
[ 42%] Generating zh_Hant.gmo
[ 42%] Generating zh_TW.gmo
[ 42%] Built target translations_9
[ 42%] Generating zh_Hans.gmo
[ 42%] Built target translations_13
[ 44%] Generating zh_Hans.gmo
[ 44%] Generating zh_Hans.gmo
[ 44%] Built target translations_14
[ 44%] Generating zh_Hans.gmo
[ 44%] Generating pl.gmo
[ 44%] Built target translations_6
[ 44%] Generating pt_BR.gmo
[ 44%] Built target translations_5
[ 44%] Generating pa.gmo
[ 44%] Generating zh_Hant.gmo
[ 44%] Generating zh_Hant.gmo
[ 45%] Generating zh_TW.gmo
[ 45%] Generating zh_TW.gmo
[ 45%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory_module.cpp.o
Building target platforms: noarch
Building for target noarch
error: cannot open Packages database in /var/lib/rpm
error: Unable to open temp file: Permission denied
error: failed to create package build directory /build/tmp.cJeImtcICG/BUILD/cmdline-1.2-build: Permission denied

RPM build errors:
    cannot open Packages database in /var/lib/rpm
    Unable to open temp file: Permission denied
    failed to create package build directory /build/tmp.cJeImtcICG/BUILD/cmdline-1.2-build: Permission denied
[ 45%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory_package.cpp.o
[ 45%] Generating zh_Hant.gmo
[ 45%] Generating zh_Hant.gmo
Building target platforms: noarch
Building for target noarch
error: cannot open Packages database in /var/lib/rpm
error: Unable to open temp file: Permission denied
error: failed to create package build directory /build/tmp.4XSwWDCLrS/BUILD/one-1-build: Permission denied

RPM build errors:
    cannot open Packages database in /var/lib/rpm
    Unable to open temp file: Permission denied
    failed to create package build directory /build/tmp.4XSwWDCLrS/BUILD/one-1-build: Permission denied
[ 45%] Generating zh_TW.gmo
[ 45%] Built target translations_3
[ 45%] Generating ro.gmo
[ 45%] Generating zh_TW.gmo
[ 45%] Built target translations_10
Building target platforms: noarch
Building for target noarch
[ 45%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory_query.cpp.o
[ 45%] Generating pl.gmo
error: cannot open Packages database in /var/lib/rpm
error: Unable to open temp file: Permission denied
error: failed to create package build directory /build/tmp.UptuQ08tL3/BUILD/one-2-build: Permission denied

RPM build errors:
    cannot open Packages database in /var/lib/rpm
    Unable to open temp file: Permission denied
    failed to create package build directory /build/tmp.UptuQ08tL3/BUILD/one-2-build: Permission denied
[ 45%] Generating ru.gmo
[ 45%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory_reference.cpp.o
[ 45%] Generating zh_TW.gmo
[ 45%] Generating pt_BR.gmo
[ 45%] Built target translations_12
Directory walk started
Directory walk done - 0 packages
Temporary output repo path: /build/source/build/test/data/repos-rpm/rpm-repo1/.repodata/
Pool started (with 5 workers)
Pool finished
[ 45%] Built target translations_2
[ 45%] Generating sr.gmo
[ 45%] Built target translations_11
[ 45%] Generating ro.gmo
[ 45%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory_set.cpp.o
[ 45%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory_sack.cpp.o
[ 45%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/advisory/advisory_set_iterator.cpp.o
[ 45%] Building CXX object test/shared/CMakeFiles/test_shared.dir/base_test_case.cpp.o
[ 45%] Building CXX object test/shared/CMakeFiles/test_shared.dir/test_case_fixture.cpp.o
Building target platforms: noarch
Building for target noarch
error: cannot open Packages database in /var/lib/rpm
error: Unable to open temp file: Permission denied
error: failed to create package build directory /build/tmp.fL8PtlcR5f/BUILD/two-2-build: Permission denied

RPM build errors:
    cannot open Packages database in /var/lib/rpm
    Unable to open temp file: Permission denied
    failed to create package build directory /build/tmp.fL8PtlcR5f/BUILD/two-2-build: Permission denied
[ 45%] Generating ru.gmo
Directory walk started
Directory walk done - 0 packages
Temporary output repo path: /build/source/build/test/data/repos-rpm/rpm-repo2/.repodata/
Pool started (with 5 workers)
Pool finished
[ 45%] Generating sv.gmo
[ 45%] Generating sr.gmo
[ 45%] Generating tr.gmo
Building target platforms: noarch
Building for target noarch
error: cannot open Packages database in /var/lib/rpm
error: Unable to open temp file: Permission denied
error: failed to create package build directory /build/tmp.M7MBdaby8W/BUILD/three-1-build: Permission denied

RPM build errors:
    cannot open Packages database in /var/lib/rpm
    Unable to open temp file: Permission denied
    failed to create package build directory /build/tmp.M7MBdaby8W/BUILD/three-1-build: Permission denied
[ 45%] Generating sv.gmo
Directory walk started
Directory walk done - 0 packages
Temporary output repo path: /build/source/build/test/data/repos-rpm/rpm-repo3/.repodata/
Pool started (with 5 workers)
Pool finished
[ 45%] Generating vi.gmo
[ 45%] Generating tr.gmo
[ 45%] Built target build_rpm_and_repos
[ 47%] Generating zh_CN.gmo
[ 47%] Generating zh_Hans.gmo
[ 47%] Generating vi.gmo
[ 47%] Building CXX object test/shared/CMakeFiles/test_shared.dir/test_logger.cpp.o
[ 47%] Generating zh_Hant.gmo
[ 47%] Generating zh_CN.gmo
[ 47%] Generating zh_Hans.gmo
[ 47%] Generating zh_TW.gmo
[ 47%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/active_transaction_info.cpp.o
[ 47%] Generating zh_Hant.gmo
[ 47%] Built target translations_7
[ 47%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/base.cpp.o
[ 48%] Generating zh_TW.gmo
[ 48%] Built target translations_1
[ 48%] Building CXX object test/shared/CMakeFiles/test_shared.dir/utils.cpp.o
[ 48%] Built target common_obj
[ 48%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/goal.cpp.o
[ 48%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/goal_elements.cpp.o
[ 48%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/interaction_callbacks.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/log_event.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/solver_problems.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/text_validator.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/text_validator_callback.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/transaction.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/transaction_environment.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/transaction_group.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/transaction_module.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/transaction_package.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/base/vendor_change_manager.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/common/exception.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/common/message.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/common/proc.cpp.o
[ 50%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/common/sack/match_int64.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/common/sack/match_string.cpp.o
[ 51%] Built target test_shared
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/comps/comps_sack.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/common/sack/query.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/common/xdg.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/comps/environment/environment.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/comps/environment/query.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/comps/group/group.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/comps/group/package.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/comps/group/query.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/config.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/config_main.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/config_parser.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/config_utils.cpp.o
[ 51%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option_binds.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option_bool.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option_enum.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option_number.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option_path.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option_seconds.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option_string.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/vars.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/conf/option_string_list.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/factory.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/glib_log_handler.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/global_logger.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/log_router.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/logger.cpp.o
[ 52%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/memory_buffer_logger.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/null_logger.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/rotating_file_logger.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/logger/stream_logger.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/module_db.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/module_dependency.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/module_goal_private.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/module_item.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/module_profile.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/module_metadata.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/module_query.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/module_sack.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/module/nsvcap.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/plugin/iplugin.cpp.o
[ 54%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/plugin/plugin_info.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/plugin/plugins.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/plugin/utils.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/config_repo.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/download_callbacks.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/download_data.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/file_downloader.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/librepo.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/package_downloader.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/repo.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/repo_cache.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/repo_callbacks.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/repo_config_override.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/repo_downloader.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/repo_pgp.cpp.o
[ 55%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/repo_query.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/repo_sack.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/solv_repo.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/repo/temp_files_memory.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/arch.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/changelog.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/checksum.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/nevra.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/package.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/package_query.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/package_sack.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/package_set.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/package_set_iterator.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/reldep.cpp.o
[ 57%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/reldep_list.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/reldep_list_iterator.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/rpm_log_guard.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/rpm_signature.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/solv/goal_private.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/transaction.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/transaction_callbacks.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/rpm/versionlock_config.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/solv/pool.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/solv/reldep_parser.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/solv/solver.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/solv/vendor_change_manager.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/system/state.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/comps_environment.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/comps_group.cpp.o
[ 58%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/arch.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/comps_environment.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/comps_environment_group.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/comps_group.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/comps_group_package.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/db.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/item.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/pkg_name.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/repo.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/rpm.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/trans.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/db/trans_item.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/offline.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/rpm_package.cpp.o
[ 60%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_history.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_item.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_item_action.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_item_reason.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_item_state.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_item_type.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_merge.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_sr.cpp.o
[ 61%] Building C object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/bgettext/bgettext.c.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/bootc.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/dnf4convert/config_module.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/dnf4convert/dnf4convert.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/fs/file.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/fs/temp.cpp.o
[ 61%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/fs/utils.cpp.o
[ 63%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/iniparser.cpp.o
[ 63%] Building CXX object libdnf5/CMakeFiles/libdnf5_obj.dir/utils/library.cpp.o
In file included from /nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/json.h:33,
                 from /build/source/libdnf5/utils/bootc.cpp:27:
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:448:36: error: 'lh_entry* lh_entry_prev(const lh_entry*)' defined but not used [-Werror=unused-function]
  448 | static _LH_INLINE struct lh_entry *lh_entry_prev(const struct lh_entry *e)
      |                                    ^~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:438:36: error: 'lh_entry* lh_entry_next(const lh_entry*)' defined but not used [-Werror=unused-function]
  438 | static _LH_INLINE struct lh_entry *lh_entry_next(const struct lh_entry *e)
      |                                    ^~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:428:24: error: 'void lh_entry_set_val(lh_entry*, void*)' defined but not used [-Werror=unused-function]
  428 | static _LH_INLINE void lh_entry_set_val(struct lh_entry *e, void *newval)
      |                        ^~~~~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:419:25: error: 'void* lh_entry_v(const lh_entry*)' defined but not used [-Werror=unused-function]
  419 | static _LH_INLINE void *lh_entry_v(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:408:23: error: 'int lh_entry_k_is_constant(const lh_entry*)' defined but not used [-Werror=unused-function]
  408 | static _LH_INLINE int lh_entry_k_is_constant(const struct lh_entry *e)
      |                       ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:398:25: error: 'void* lh_entry_k(const lh_entry*)' defined but not used [-Werror=unused-function]
  398 | static _LH_INLINE void *lh_entry_k(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:376:33: error: 'long unsigned int lh_get_hash(const lh_table*, const void*)' defined but not used [-Werror=unused-function]
  376 | static _LH_INLINE unsigned long lh_get_hash(const struct lh_table *t, const void *k)
      |                                 ^~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:360:36: error: 'lh_entry* lh_table_head(const lh_table*)' defined but not used [-Werror=unused-function]
  360 | static _LH_INLINE struct lh_entry *lh_table_head(const lh_table *t)
      |                                    ^~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [libdnf5/CMakeFiles/libdnf5_obj.dir/build.make:2011: libdnf5/CMakeFiles/libdnf5_obj.dir/utils/bootc.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/json.h:33,
                 from /build/source/libdnf5/transaction/transaction_sr.cpp:27:
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:448:36: error: 'lh_entry* lh_entry_prev(const lh_entry*)' defined but not used [-Werror=unused-function]
  448 | static _LH_INLINE struct lh_entry *lh_entry_prev(const struct lh_entry *e)
      |                                    ^~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:438:36: error: 'lh_entry* lh_entry_next(const lh_entry*)' defined but not used [-Werror=unused-function]
  438 | static _LH_INLINE struct lh_entry *lh_entry_next(const struct lh_entry *e)
      |                                    ^~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:428:24: error: 'void lh_entry_set_val(lh_entry*, void*)' defined but not used [-Werror=unused-function]
  428 | static _LH_INLINE void lh_entry_set_val(struct lh_entry *e, void *newval)
      |                        ^~~~~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:419:25: error: 'void* lh_entry_v(const lh_entry*)' defined but not used [-Werror=unused-function]
  419 | static _LH_INLINE void *lh_entry_v(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:408:23: error: 'int lh_entry_k_is_constant(const lh_entry*)' defined but not used [-Werror=unused-function]
  408 | static _LH_INLINE int lh_entry_k_is_constant(const struct lh_entry *e)
      |                       ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:398:25: error: 'void* lh_entry_k(const lh_entry*)' defined but not used [-Werror=unused-function]
  398 | static _LH_INLINE void *lh_entry_k(const struct lh_entry *e)
      |                         ^~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:376:33: error: 'long unsigned int lh_get_hash(const lh_table*, const void*)' defined but not used [-Werror=unused-function]
  376 | static _LH_INLINE unsigned long lh_get_hash(const struct lh_table *t, const void *k)
      |                                 ^~~~~~~~~~~
/nix/store/l298a6r6x228sgm49rfr6r2hqzs5h0zf-json-c-0.19-dev/include/json-c/linkhash.h:360:36: error: 'lh_entry* lh_table_head(const lh_table*)' defined but not used [-Werror=unused-function]
  360 | static _LH_INLINE struct lh_entry *lh_table_head(const lh_table *t)
      |                                    ^~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [libdnf5/CMakeFiles/libdnf5_obj.dir/build.make:1983: libdnf5/CMakeFiles/libdnf5_obj.dir/transaction/transaction_sr.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1761: libdnf5/CMakeFiles/libdnf5_obj.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261104.c9e1c5f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/pig3fhmcz446rv2zazh9ngaq282xg67r-source`

### Notify maintainers

@malt3 @katexochen 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584955
