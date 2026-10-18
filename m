From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows.mcfgthreads: 2.4.2 -> 2.5.1
Date: Sun, 18 Oct 2026 16:36:32 +0000
Message-ID: <573426.c6252379841@nixpkgs.nixlore.dev>
In-Reply-To: <573426@nixpkgs.nixlore.dev>
References: <573426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573426#issuecomment-6252379841
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573426`
Commit: `4af42988093b57d8c0fb156d9b35466e5d05e3e8`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- airwave

  ✅ 53 packages built:

- dxvk
- iscc
- ltspice
- lmms-full
- opentrack
- me3
- heroic-unwrapped
- heroic
- q4wine
- vinegar
- slushload
- synthesia
- virt-v2v
- vtfedit
- vkd3d-proton
- winbox3
- wine (winePackages.full, winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- vkd3d
- wine-wayland (winePackages.waylandFull)
- wine64Packages.base (wine64Packages.stable)
- wine64 (wine64Packages.stableFull, wine64Packages.full)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstableFull
- wine64Packages.wayland
- wine64Packages.waylandFull
- wine64Packages.yabridge
- winePackages.base (winePackages.stable)
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- winePackages.wayland
- winePackages.yabridge
- wineWow64Packages.base (wineWow64Packages.stable)
- wineWow64Packages.full (wineWow64Packages.stableFull)
- wineWow64Packages.minimal
- wineWow64Packages.staging
- wineWow64Packages.stagingFull
- wineWow64Packages.unstable
- playonlinux
- wineWow64Packages.wayland
- wine64Packages.unstable
- wineWow64Packages.yabridge
- wineWow64Packages.unstableFull
- pipelight
- exactaudiocopy
- yabridgectl
- ankama-launcher
- wineWow64Packages.waylandFull
- wineasio
- yabridge
- winboat

---

airwave
<pre>  106 |     int width(const QString &amp;, int len = -1) const;
      |         ^~~~~
[ 93%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/widgets/prefixesview.cpp.o
[ 95%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/widgets/separatorlabel.cpp.o
[ 96%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/qrc_resources.cpp.o
/build/source/src/manager/widgets/nofocusdelegate.cpp: In member function &#x27;virtual void NoFocusDelegate::paint(QPainter*, const QStyleOptionViewItem&amp;, const QModelIndex&amp;) const&#x27;:
/build/source/src/manager/widgets/nofocusdelegate.cpp:15:32: warning: &#x27;QStyleOptionViewItemV4&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   15 |         QStyleOptionViewItemV4 opt = option;
      |                                ^~~
In file included from /nix/store/dfyf8xcshpvb0dad5nj308aazcysvgqz-qtbase-5.15.19-dev/include/QtWidgets/qabstractitemdelegate.h:45,
                 from /nix/store/dfyf8xcshpvb0dad5nj308aazcysvgqz-qtbase-5.15.19-dev/include/QtWidgets/qstyleditemdelegate.h:44,
                 from /nix/store/dfyf8xcshpvb0dad5nj308aazcysvgqz-qtbase-5.15.19-dev/include/QtWidgets/QStyledItemDelegate:1,
                 from /build/source/src/manager/widgets/nofocusdelegate.h:4,
                 from /build/source/src/manager/widgets/nofocusdelegate.cpp:1:
/nix/store/dfyf8xcshpvb0dad5nj308aazcysvgqz-qtbase-5.15.19-dev/include/QtWidgets/qstyleoption.h:473:48: note: declared here
  473 | typedef Q_DECL_DEPRECATED QStyleOptionViewItem QStyleOptionViewItemV4;
      |                                                ^~~~~~~~~~~~~~~~~~~~~~
[ 98%] Linking CXX executable airwave-manager
[100%] Built target airwave-manager
make: *** [Makefile:136: all] Error 2</pre>
