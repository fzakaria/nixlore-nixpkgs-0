From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libutp: fix build with cmake 4
Date: Thu, 09 Oct 2025 16:18:55 +0000
Message-ID: <449457.c3386564222@nixpkgs.nixlore.dev>
In-Reply-To: <449457@nixpkgs.nixlore.dev>
References: <449457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449457#issuecomment-3386564222
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449457`
Commit: [`925f3bdf356e6a36955f8bc6610f45a308e4a6c7`](https://github.com/NixOS/nixpkgs/commit/925f3bdf356e6a36955f8bc6610f45a308e4a6c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/925f3bdf356e6a36955f8bc6610f45a308e4a6c7..pull/449457/head))
Merge: [`9221891158352a066eded4f7d75e02b240fc57f0`](https://github.com/NixOS/nixpkgs/commit/9221891158352a066eded4f7d75e02b240fc57f0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18381874549

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- libtransmission_3
- libtransmission_3.apparmor
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- torrential
- transmission_3
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor
- transmission_3_noSystemd
- transmission_3_noSystemd.apparmor

  :white_check_mark: 1 package built:

- libutp

---

Error logs: `x86_64-linux`

libtransmission_3
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fhs1hmmgyz066mr13pqz7dppymk6989v-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=OFF -DENABLE_QT=OFF -DENABLE_DAEMON=OFF -DENABLE_CLI=OFF -DINSTALL_LIB=ON
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

transmission_3
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/dxrgfncq0n6fwwabmr3xd9n5wfw6m5qf-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=OFF -DENABLE_QT=OFF -DENABLE_DAEMON=ON -DENABLE_CLI=ON -DINSTALL_LIB=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

transmission_3-gtk
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3b2a40cvlpbccn0rs9ngiqf0qbyiv65d-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=ON -DENABLE_QT=OFF -DENABLE_DAEMON=ON -DENABLE_CLI=ON -DINSTALL_LIB=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

transmission_3-qt
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/d8ri54xais9bx35jl2sq60440grdqv6z-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=OFF -DENABLE_QT=ON -DENABLE_DAEMON=ON -DENABLE_CLI=ON -DINSTALL_LIB=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

transmission_3_noSystemd
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ir0rgaajr7pjfwzjhyiqh0635bipcmqd-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=OFF -DENABLE_QT=OFF -DENABLE_DAEMON=ON -DENABLE_CLI=ON -DINSTALL_LIB=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- libtransmission_3
- libtransmission_3.apparmor
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- torrential
- transmission_3
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor
- transmission_3_noSystemd
- transmission_3_noSystemd.apparmor

  :white_check_mark: 1 package built:

- libutp

---

Error logs: `aarch64-linux`

libtransmission_3
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/y2qavd3yzjajdanv8azgxqy3c7rwsghr-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=OFF -DENABLE_QT=OFF -DENABLE_DAEMON=OFF -DENABLE_CLI=OFF -DINSTALL_LIB=ON
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

transmission_3
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/37qdpxmp3nibl5awjkjq8560adpdf0cm-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=OFF -DENABLE_QT=OFF -DENABLE_DAEMON=ON -DENABLE_CLI=ON -DINSTALL_LIB=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

transmission_3-gtk
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/s14d3lmzcg2pfl0kbbgi8xq1byr2kqrh-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=ON -DENABLE_QT=OFF -DENABLE_DAEMON=ON -DENABLE_CLI=ON -DINSTALL_LIB=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

transmission_3-qt
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ib8ni16v66r8alighyskzsr34dkkggsi-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=OFF -DENABLE_QT=ON -DENABLE_DAEMON=ON -DENABLE_CLI=ON -DINSTALL_LIB=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

transmission_3_noSystemd
<pre>applying patch /nix/store/qgvwr9rwbrvad408djfdjvwvn205slvp-transmission-3.00-openssl-3.patch
patching file libtransmission/crypto-utils-openssl.c
applying patch /nix/store/5wsp10a30qr6sg32zg6mdj9vbi6pgrgm-transmission-3.00-miniupnpc-2.2.8.patch
patching file libtransmission/upnp.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/share/doc/transmission -DCMAKE_INSTALL_INFODIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/include -DCMAKE_INSTALL_SBINDIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/291cmgxrvbljpj1rfaygf4k44clhib75-transmission-3.00 -DENABLE_MAC=OFF -DENABLE_GTK=OFF -DENABLE_QT=OFF -DENABLE_DAEMON=ON -DENABLE_CLI=ON -DINSTALL_LIB=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- libtransmission_3
- libtransmission_3.apparmor
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- transmission_3 (transmission_3_noSystemd)
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor (transmission_3_noSystemd.apparmor)

  :white_check_mark: 1 package built:

- libutp

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- libtransmission_3
- libtransmission_3.apparmor
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- transmission_3 (transmission_3_noSystemd)
- transmission_3-gtk
- transmission_3-gtk.apparmor
- transmission_3-qt
- transmission_3-qt.apparmor
- transmission_3.apparmor (transmission_3_noSystemd.apparmor)

  :white_check_mark: 1 package built:

- libutp
