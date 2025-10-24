From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-build-tools_0_13: fix build with cmake4
Date: Fri, 24 Oct 2025 17:47:37 +0000
Message-ID: <455306.c3444246284@nixpkgs.nixlore.dev>
In-Reply-To: <455306@nixpkgs.nixlore.dev>
References: <455306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455306#issuecomment-3444246284
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455306`
Commit: [`274de6a8cf3e1a8d64a6a1e700d885c765eb52fe`](https://github.com/NixOS/nixpkgs/commit/274de6a8cf3e1a8d64a6a1e700d885c765eb52fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/274de6a8cf3e1a8d64a6a1e700d885c765eb52fe..pull/455306/head))
Merge: [`eab884cc94824e7317bfc466d0bcda4698712d13`](https://github.com/NixOS/nixpkgs/commit/eab884cc94824e7317bfc466d0bcda4698712d13)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18787600425

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- lxqt.compton-conf
- lxqt.libfm-qt_1_4
- lxqt.libqtxdg_3_12
- lxqt.qtermwidget_1_4

  :white_check_mark: 1 package built:

- lxqt.lxqt-build-tools_0_13

---

Error logs: `x86_64-linux`

lxqt.compton-conf
<pre>unpacking source archive /nix/store/xkd0afz4wf82rywyryxysfx64j3fxsd3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/share/doc/compton-conf -DCMAKE_INSTALL_INFODIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/akcy82cx7sdxhxr19yyy8f2q12p3vkw7-compton-conf-0.16.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

lxqt.libfm-qt_1_4
<pre>unpacking source archive /nix/store/m70dzswx0w4zgcxnnp0kc9vixjrd35rb-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/share/doc/libfm-qt -DCMAKE_INSTALL_INFODIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/9w1bk6ch6qkmbx61bgl4525sl051zy2a-libfm-qt-1.4.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

lxqt.libqtxdg_3_12
<pre>unpacking source archive /nix/store/f6ypk5zjh4crmc5y9139mp99j67g7rxd-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/share/doc/libqtxdg -DCMAKE_INSTALL_INFODIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations -DQTXDGX_ICONENGINEPLUGIN_INSTALL_PATH=/nix/store/m9fvqfsfdaxak03x8rbldv9mjz0pbfa6-libqtxdg-3.12.0/lib/qt-5.15.17/plugins/iconengines -DCMAKE_INSTALL_INCLUDEDIR=include -DCMAKE_INSTALL_LIBDIR=lib
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

lxqt.qtermwidget_1_4
<pre>unpacking source archive /nix/store/n9h3gd0zpxv034bwvz2rrqbnrzlc15b4-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/share/doc/qtermwidget -DCMAKE_INSTALL_INFODIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/84gk0j21s3nj093gldbr3x95x3i4dg4n-qtermwidget-1.4.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- lxqt.compton-conf
- lxqt.libfm-qt_1_4
- lxqt.libqtxdg_3_12
- lxqt.qtermwidget_1_4

  :white_check_mark: 1 package built:

- lxqt.lxqt-build-tools_0_13

---

Error logs: `aarch64-linux`

lxqt.compton-conf
<pre>unpacking source archive /nix/store/xkd0afz4wf82rywyryxysfx64j3fxsd3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/share/doc/compton-conf -DCMAKE_INSTALL_INFODIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/ykj3j498x2zwjanmaq82zr6i2iy78wbf-compton-conf-0.16.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

lxqt.libfm-qt_1_4
<pre>unpacking source archive /nix/store/m70dzswx0w4zgcxnnp0kc9vixjrd35rb-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/share/doc/libfm-qt -DCMAKE_INSTALL_INFODIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/4c04cb8y75ibzlddblq58gkbj07h8ih7-libfm-qt-1.4.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

lxqt.libqtxdg_3_12
<pre>unpacking source archive /nix/store/f6ypk5zjh4crmc5y9139mp99j67g7rxd-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/share/doc/libqtxdg -DCMAKE_INSTALL_INFODIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations -DQTXDGX_ICONENGINEPLUGIN_INSTALL_PATH=/nix/store/gzydxgwyjg0p2nf6i1s80d7jwvh3v9dy-libqtxdg-3.12.0/lib/qt-5.15.17/plugins/iconengines -DCMAKE_INSTALL_INCLUDEDIR=include -DCMAKE_INSTALL_LIBDIR=lib
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

lxqt.qtermwidget_1_4
<pre>unpacking source archive /nix/store/n9h3gd0zpxv034bwvz2rrqbnrzlc15b4-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/share/doc/qtermwidget -DCMAKE_INSTALL_INFODIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0 -DLXQT_LIBRARY_NAME=lxqt -DLXQT_SHARE_DIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/share/lxqt -DLXQT_TRANSLATIONS_DIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/share/lxqt/translations -DLXQT_GRAPHICS_DIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/share/lxqt/graphics -DLXQT_ETC_XDG_DIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/etc/xdg -DLXQT_DATA_DIR=/nix/store/kxgrqqdh64pzzz7h37b2y87nnd21rfsy-qtermwidget-1.4.0/share -DLXQT_RELATIVE_SHARE_DIR=lxqt -DLXQT_RELATIVE_SHARE_TRANSLATIONS_DIR=lxqt/translations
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
