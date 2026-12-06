From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows.mcfgthreads: 2.5.1 -> 2.5.2
Date: Sun, 06 Dec 2026 11:53:58 +0000
Message-ID: <595193.c7456945299@nixpkgs.nixlore.dev>
In-Reply-To: <595193@nixpkgs.nixlore.dev>
References: <595193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595193#issuecomment-7456945299
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595193`
Commit: `87f37593e316737dcb19293b1762ff422e5f2f5e`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- vkd3d-proton
- airwave

  ✅ 53 packages built:

- ltspice
- winbox3
- winboat
- vinegar
- iscc
- wine64 (wine64Packages.full, wine64Packages.stableFull)
- lmms-full
- slushload
- wine64Packages.staging
- wine (winePackages.full, winePackages.stableFull)
- vkd3d
- me3
- wine-wayland (winePackages.waylandFull)
- wine-staging (winePackages.stagingFull)
- synthesia
- wine64Packages.wayland
- wine64Packages.waylandFull
- wine64Packages.stagingFull
- q4wine
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- wine64Packages.unstable
- winePackages.wayland
- vtfedit
- winePackages.base (winePackages.stable)
- wineWow64Packages.minimal
- wineWow64Packages.base (wineWow64Packages.stable)
- wineWow64Packages.full (wineWow64Packages.stableFull)
- wineWow64Packages.staging
- wineWow64Packages.unstable
- wineWow64Packages.wayland
- wineWow64Packages.stagingFull
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.yabridge
- opentrack
- winePackages.yabridge
- wineWow64Packages.waylandFull
- wineWow64Packages.yabridge
- wine64Packages.unstableFull
- wineasio
- yabridgectl
- heroic-unwrapped
- heroic
- ankama-launcher
- wineWow64Packages.unstableFull
- yabridge
- exactaudiocopy
- amethyst-mod-manager-unfree
- amethyst-mod-manager
- pipelight
- virt-v2v
- playonlinux

---

vkd3d-proton
<pre>      |                                              ^~~~~~~~~~~~~~~
In function &#x27;d3d12_command_list_begin_rendering&#x27;,
    inlined from &#x27;d3d12_command_list_begin_render_pass&#x27; at ../libs/vkd3d/command.c:8702:5:
../libs/vkd3d/command.c:8623:47: warning: &#x27;depth_load_op&#x27; may be used uninitialized [-Wmaybe-uninitialized]
 8623 |             list-&gt;rendering_info.depth.loadOp = depth_load_op;
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
../libs/vkd3d/command.c: In function &#x27;d3d12_command_list_begin_render_pass&#x27;:
../libs/vkd3d/command.c:8575:28: note: &#x27;depth_load_op&#x27; was declared here
 8575 |         VkAttachmentLoadOp depth_load_op, stencil_load_op;
      |                            ^~~~~~~~~~~~~
In function &#x27;d3d12_command_list_begin_rendering&#x27;,
    inlined from &#x27;d3d12_command_list_begin_render_pass&#x27; at ../libs/vkd3d/command.c:8702:5:
../libs/vkd3d/command.c:8624:49: warning: &#x27;stencil_load_op&#x27; may be used uninitialized [-Wmaybe-uninitialized]
 8624 |             list-&gt;rendering_info.stencil.loadOp = stencil_load_op;
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
../libs/vkd3d/command.c: In function &#x27;d3d12_command_list_begin_render_pass&#x27;:
../libs/vkd3d/command.c:8575:43: note: &#x27;stencil_load_op&#x27; was declared here
 8575 |         VkAttachmentLoadOp depth_load_op, stencil_load_op;
      |                                           ^~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

airwave
<pre>      |         ^~~~~
[ 91%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/widgets/nofocusdelegate.cpp.o
[ 93%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/widgets/prefixesview.cpp.o
[ 95%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/widgets/separatorlabel.cpp.o
[ 96%] Building CXX object src/manager/CMakeFiles/airwave-manager.dir/qrc_resources.cpp.o
/build/source/src/manager/widgets/nofocusdelegate.cpp: In member function &#x27;virtual void NoFocusDelegate::paint(QPainter*, const QStyleOptionViewItem&amp;, const QModelIndex&amp;) const&#x27;:
/build/source/src/manager/widgets/nofocusdelegate.cpp:15:32: warning: &#x27;QStyleOptionViewItemV4&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   15 |         QStyleOptionViewItemV4 opt = option;
      |                                ^~~
In file included from /nix/store/6zya7yn1m3j1k9sck8d8zy4w7hzpzml6-qtbase-5.15.19-dev/include/QtWidgets/qabstractitemdelegate.h:45,
                 from /nix/store/6zya7yn1m3j1k9sck8d8zy4w7hzpzml6-qtbase-5.15.19-dev/include/QtWidgets/qstyleditemdelegate.h:44,
                 from /nix/store/6zya7yn1m3j1k9sck8d8zy4w7hzpzml6-qtbase-5.15.19-dev/include/QtWidgets/QStyledItemDelegate:1,
                 from /build/source/src/manager/widgets/nofocusdelegate.h:4,
                 from /build/source/src/manager/widgets/nofocusdelegate.cpp:1:
/nix/store/6zya7yn1m3j1k9sck8d8zy4w7hzpzml6-qtbase-5.15.19-dev/include/QtWidgets/qstyleoption.h:473:48: note: declared here
  473 | typedef Q_DECL_DEPRECATED QStyleOptionViewItem QStyleOptionViewItemV4;
      |                                                ^~~~~~~~~~~~~~~~~~~~~~
[ 98%] Linking CXX executable airwave-manager
[100%] Built target airwave-manager
make: *** [Makefile:139: all] Error 2</pre>
