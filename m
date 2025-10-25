From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cegui: fix build with cmake 4
Date: Sat, 25 Oct 2025 21:00:42 +0000
Message-ID: <455100.c3447766004@nixpkgs.nixlore.dev>
In-Reply-To: <455100@nixpkgs.nixlore.dev>
References: <455100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455100#issuecomment-3447766004
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455100`
Commit: [`c4cc3fe926f4b35681afb2cf6111dc76903854d6`](https://github.com/NixOS/nixpkgs/commit/c4cc3fe926f4b35681afb2cf6111dc76903854d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4cc3fe926f4b35681afb2cf6111dc76903854d6..pull/455100/head))
Merge: [`503bceaae083a36e3c0a3a261d734a59eb8b3ddc`](https://github.com/NixOS/nixpkgs/commit/503bceaae083a36e3c0a3a261d734a59eb8b3ddc)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18808314256

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opendungeons

  :white_check_mark: 1 package built:

- cegui

---

Error logs: `x86_64-linux`

opendungeons
<pre>patching file CMakeLists.txt
applying patch /nix/store/3816igmxd7qbxr2p35b74n4vn833f7w8-fix_link_date_time.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 533 (offset -5 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/share/doc/opendungeons -DCMAKE_INSTALL_INFODIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7568421hn2zk10x2j6w5hsvd9v65msd8-opendungeons-0-unstable-2024-07-27 -DOD_TREAT_WARNINGS_AS_ERRORS:BOOL=FALSE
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

- opendungeons

  :white_check_mark: 1 package built:

- cegui

---

Error logs: `aarch64-linux`

opendungeons
<pre>patching file CMakeLists.txt
applying patch /nix/store/3816igmxd7qbxr2p35b74n4vn833f7w8-fix_link_date_time.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 533 (offset -5 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/share/doc/opendungeons -DCMAKE_INSTALL_INFODIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jsvhc1ksbcpil9kkcdafqg2r50yw2yzz-opendungeons-0-unstable-2024-07-27 -DOD_TREAT_WARNINGS_AS_ERRORS:BOOL=FALSE
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cegui

---

Error logs: `x86_64-darwin`

cegui
<pre>ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUICoreWindowRendererSet.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUICoreWindowRendererSet.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUICommonDialogs-0.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUICommonDialogs-0.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_CommonDialogs.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_CommonDialogs.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_ScrollablePane.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_ScrollablePane.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUIOgreRenderer-0.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUIOgreRenderer-0.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Inventory.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_Inventory.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Minesweeper.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_Minesweeper.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Effects.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_Effects.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUIBase-0.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUIBase-0.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Text.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_Text.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUIExpatParser.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUIExpatParser.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUILookNFeelOverviewDemo.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUILookNFeelOverviewDemo.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_TabControl.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_TabControl.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_EditboxValidation.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_EditboxValidation.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_RestaurantGame.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_RestaurantGame.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Widgets.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_Widgets.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/!(*_d).dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/dependencies/lib/dynamic/!(*_d).dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_DragAndDrop.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_DragAndDrop.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/pkda8bqc7y1k5nixrp0r7422fgbbf9yh-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Tree.dylib points to /nix/build/nix-36816-1440112744 directory: /nix/build/nix-36816-1440112744/source/build/lib/libCEGUISample_Tree.dylib
ERROR: noBrokenSymlinks: found 24 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cegui

---

Error logs: `aarch64-darwin`

cegui
<pre>ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUICoreWindowRendererSet.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUICoreWindowRendererSet.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUICommonDialogs-0.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUICommonDialogs-0.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_CommonDialogs.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_CommonDialogs.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_ScrollablePane.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_ScrollablePane.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUIOgreRenderer-0.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUIOgreRenderer-0.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Inventory.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_Inventory.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Minesweeper.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_Minesweeper.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Effects.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_Effects.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUIBase-0.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUIBase-0.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Text.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_Text.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUIExpatParser.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUIExpatParser.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUILookNFeelOverviewDemo.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUILookNFeelOverviewDemo.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_TabControl.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_TabControl.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_EditboxValidation.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_EditboxValidation.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_RestaurantGame.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_RestaurantGame.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Widgets.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_Widgets.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/!(*_d).dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/dependencies/lib/dynamic/!(*_d).dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_DragAndDrop.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_DragAndDrop.dylib
ERROR: noBrokenSymlinks: the symlink /nix/store/wky4kqdnmqqdi207f3z63dflzmp3m91c-cegui-0-unstable-2025-04-06/lib/CEGUISampleFramework-0.9999.app/Contents/Frameworks/libCEGUISample_Tree.dylib points to /nix/build/nix-27095-1395186876 directory: /nix/build/nix-27095-1395186876/source/build/lib/libCEGUISample_Tree.dylib
ERROR: noBrokenSymlinks: found 24 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
