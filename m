From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgraphviewer: fix build with CMake 4
Date: Wed, 29 Oct 2025 14:08:22 +0000
Message-ID: <456230.c3461739524@nixpkgs.nixlore.dev>
In-Reply-To: <456230@nixpkgs.nixlore.dev>
References: <456230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456230#issuecomment-3461739524
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456230`
Commit: [`2f5b43c1c203d165c5b13a18cea20fb08d7eab5b`](https://github.com/NixOS/nixpkgs/commit/2f5b43c1c203d165c5b13a18cea20fb08d7eab5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f5b43c1c203d165c5b13a18cea20fb08d7eab5b..pull/456230/head))
Merge: [`897df49d24fcda96a365b771c10adf16629ff02f`](https://github.com/NixOS/nixpkgs/commit/897df49d24fcda96a365b771c10adf16629ff02f)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18908959964

---
### `x86_64-linux`

  :x: 1 package failed to build:

- massif-visualizer

  :white_check_mark: 1 package built:

- kgraphviewer

---

Error logs: `x86_64-linux`

massif-visualizer
<pre>source root is massif-visualizer-0.7.0
setting SOURCE_DATE_EPOCH to timestamp 1504786057 of file &quot;massif-visualizer-0.7.0/po/zh_TW/massif-visualizer.po&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/doc/massif-visualizer -DCMAKE_INSTALL_INFODIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0 -DKDE_INSTALL_EXECROOTDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0 -DKDE_INSTALL_BINDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share -DKDE_INSTALL_DATADIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/metainfo -DKDE_INSTALL_MANDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/lib/qt-5.15.17/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/lib/qt-5.15.17/plugins -DKDE_INSTALL_QMLDIR=/nix/store/fzv9had8kpf1gv065m745h4731w8aizk-massif-visualizer-0.7.0/lib/qt-5.15.17/qml -DECM_DIR=/nix/store/6qbd89v49lva9xkhxkjcgnjmzwd92kbg-extra-cmake-modules-5.116.0/share/ECM/cmake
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

- massif-visualizer

  :white_check_mark: 1 package built:

- kgraphviewer

---

Error logs: `aarch64-linux`

massif-visualizer
<pre>source root is massif-visualizer-0.7.0
setting SOURCE_DATE_EPOCH to timestamp 1504786057 of file &quot;massif-visualizer-0.7.0/po/zh_TW/massif-visualizer.po&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/doc/massif-visualizer -DCMAKE_INSTALL_INFODIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0 -DKDE_INSTALL_EXECROOTDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0 -DKDE_INSTALL_BINDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share -DKDE_INSTALL_DATADIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/metainfo -DKDE_INSTALL_MANDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/lib/qt-5.15.17/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/lib/qt-5.15.17/plugins -DKDE_INSTALL_QMLDIR=/nix/store/68l8hn58w5bpi77g8x9ixnvglxcrfxns-massif-visualizer-0.7.0/lib/qt-5.15.17/qml -DECM_DIR=/nix/store/6kmb3yr0s6b22wp4fw5bw7jgl1v97ind-extra-cmake-modules-5.116.0/share/ECM/cmake
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
