From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows.mcfgthreads: 2.4.1 -> 2.4.2
Date: Mon, 13 Jul 2026 15:43:10 +0000
Message-ID: <541368.c4959780329@nixpkgs.nixlore.dev>
In-Reply-To: <541368@nixpkgs.nixlore.dev>
References: <541368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541368#issuecomment-4959780329
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541368`
Commit: `e5141cc3cc461395dca93884389461ed0a01a25f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- airwave

  :white_check_mark: 53 packages built:

- ankama-launcher
- dxvk
- exactaudiocopy
- heroic
- heroic-unwrapped
- iscc
- lmms-full
- ltspice
- me3
- opentrack
- pipelight
- playonlinux
- q4wine
- slushload
- synthesia
- vinegar
- virt-v2v
- vkd3d
- vkd3d-proton
- vtfedit
- winboat
- winbox3
- wine (winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64 (wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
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
- wineWow64Packages.unstableFull
- wineWow64Packages.wayland
- wineWow64Packages.waylandFull
- wineWow64Packages.yabridge
- wineasio
- yabridge
- yabridgectl

---

airwave
<pre>      |         ^~~~~
[ 91%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/widgets/nofocusdelegate.cpp.o
[ 93%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/widgets/prefixesview.cpp.o
[ 95%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/widgets/separatorlabel.cpp.o
[ 96%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/qrc_resources.cpp.o
/build/source/src/manager/widgets/nofocusdelegate.cpp: In member function &#x27;virtual void NoFocusDelegate::paint(QPainter*, const QStyleOptionViewItem&amp;, const QModelIndex&amp;) const&#x27;:
/build/source/src/manager/widgets/nofocusdelegate.cpp:15:32: warning: &#x27;QStyleOptionViewItemV4&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   15 |         QStyleOptionViewItemV4 opt = option;
      |                                ^~~
In file included from /nix/store/5bncq30y8fckyvfrl7jslqkimwk0h0nd-qtbase-5.15.19-dev/include/QtWidgets/qabstractitemdelegate.h:45,
                 from /nix/store/5bncq30y8fckyvfrl7jslqkimwk0h0nd-qtbase-5.15.19-dev/include/QtWidgets/qstyleditemdelegate.h:44,
                 from /nix/store/5bncq30y8fckyvfrl7jslqkimwk0h0nd-qtbase-5.15.19-dev/include/QtWidgets/QStyledItemDelegate:1,
                 from /build/source/src/manager/widgets/nofocusdelegate.h:4,
                 from /build/source/src/manager/widgets/nofocusdelegate.cpp:1:
/nix/store/5bncq30y8fckyvfrl7jslqkimwk0h0nd-qtbase-5.15.19-dev/include/QtWidgets/qstyleoption.h:473:48: note: declared here
  473 | typedef Q_DECL_DEPRECATED QStyleOptionViewItem QStyleOptionViewItemV4;
      |                                                ^~~~~~~~~~~~~~~~~~~~~~
[ 98%] Linking CXX executable airwave-manager
[100%] Built target airwave-manager
make: *** [Makefile:136: all] Error 2</pre>
