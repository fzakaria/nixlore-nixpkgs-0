From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: migrate trivial overrides to by-name
Date: Tue, 16 Jun 2026 06:09:43 +0000
Message-ID: <532199.patch.60adb7e08582@nixpkgs.nixlore.dev>
In-Reply-To: <532199@nixpkgs.nixlore.dev>
References: <532199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532199/commits/60adb7e0858269eb22d2fe9da721acbbc0a06292
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially migrated using an AI-generated script,
then manually checked and modified as necessary.

Assisted-by: Claude Sonnet 4.6
---
 pkgs/by-name/_7/_7zz-rar/package.nix          |   5 +
 pkgs/by-name/ac/acl2-minimal/package.nix      |   5 +
 .../ad/adaptivecppWithCuda/package.nix        |   5 +
 .../ad/adaptivecppWithRocm/package.nix        |   5 +
 pkgs/by-name/ad/adwaita-qt6/package.nix       |   5 +
 pkgs/by-name/al/alice-tools-qt5/package.nix   |   5 +
 pkgs/by-name/al/alice-tools-qt6/package.nix   |   5 +
 pkgs/by-name/ap/appimageupdate-qt/package.nix |   5 +
 pkgs/by-name/ar/arcan-wrapped/package.nix     |   5 +
 pkgs/by-name/ar/arduino/package.nix           |   5 +
 pkgs/by-name/ar/arpack-mpi/package.nix        |   5 +
 pkgs/by-name/au/audacious/package.nix         |   5 +
 pkgs/by-name/ba/bambootracker-qt6/package.nix |   5 +
 pkgs/by-name/bl/blas-ilp64/package.nix        |   5 +
 pkgs/by-name/bo/bogofilter-db/package.nix     |   6 +
 pkgs/by-name/bo/bogofilter-sqlite/package.nix |   6 +
 pkgs/by-name/bo/boinc-headless/package.nix    |   5 +
 pkgs/by-name/bo/botanEsdm/package.nix         |   5 +
 pkgs/by-name/bo/bozohttpd-minimal/package.nix |   5 +
 pkgs/by-name/bt/btop-cuda/package.nix         |   5 +
 pkgs/by-name/bt/btop-rocm/package.nix         |   5 +
 pkgs/by-name/ca/cameractrls-gtk3/package.nix  |   5 +
 pkgs/by-name/ca/cameractrls-gtk4/package.nix  |   5 +
 pkgs/by-name/co/codeblocksFull/package.nix    |   5 +
 pkgs/by-name/co/colmapWithCuda/package.nix    |   5 +
 pkgs/by-name/co/colord-gtk4/package.nix       |   5 +
 pkgs/by-name/cr/crystfel-headless/package.nix |   5 +
 pkgs/by-name/da/davix-copy/package.nix        |   5 +
 pkgs/by-name/db/dblatexFull/package.nix       |   5 +
 pkgs/by-name/dd/ddnet-server/package.nix      |   5 +
 .../dm/dmenu-rs-enable-plugins/package.nix    |   5 +
 pkgs/by-name/do/docker-client/package.nix     |   5 +
 pkgs/by-name/ep/eprover-ho/package.nix        |   5 +
 pkgs/by-name/fa/factorio-demo/package.nix     |   5 +
 pkgs/by-name/fa/factorio-headless/package.nix |   5 +
 .../by-name/fa/factorio-space-age/package.nix |   5 +
 pkgs/by-name/fc/fceux-qt5/package.nix         |   5 +
 pkgs/by-name/fc/fceux-qt6/package.nix         |   5 +
 pkgs/by-name/ff/fftwLongDouble/package.nix    |   5 +
 pkgs/by-name/ff/fftwMpi/package.nix           |   5 +
 pkgs/by-name/ff/fftwSinglePrec/package.nix    |   5 +
 pkgs/by-name/fi/firewalld-gui/package.nix     |   5 +
 pkgs/by-name/fl/fluffychat-web/package.nix    |   5 +
 pkgs/by-name/ga/gawkInteractive/package.nix   |   5 +
 pkgs/by-name/gd/gdbHostCpuOnly/package.nix    |   5 +
 .../ge/geoclue2-with-demo-agent/package.nix   |   5 +
 pkgs/by-name/gh/ghdl-gcc/package.nix          |   5 +
 pkgs/by-name/gh/ghdl-llvm/package.nix         |   5 +
 pkgs/by-name/gh/ghdl-mcode/package.nix        |   5 +
 pkgs/by-name/gi/giac-with-xcas/package.nix    |   5 +
 pkgs/by-name/gm/gmpxx/package.nix             |   5 +
 pkgs/by-name/go/go2tv-lite/package.nix        |   5 +
 pkgs/by-name/gp/gparted-full/package.nix      |   5 +
 pkgs/by-name/gp/gpm-ncurses/package.nix       |   5 +
 .../by-name/gr/graphicsmagick_q16/package.nix |   5 +
 .../by-name/gr/gridcoin-researchd/package.nix |   5 +
 .../gr/gruppled-white-cursors/package.nix     |   5 +
 .../gruppled-white-lite-cursors/package.nix   |   5 +
 pkgs/by-name/hd/hdf5-cpp/package.nix          |   5 +
 pkgs/by-name/hd/hdf5-fortran/package.nix      |   5 +
 pkgs/by-name/hi/highfive-mpi/package.nix      |   6 +
 pkgs/by-name/hp/hplipWithPlugin/package.nix   |   5 +
 pkgs/by-name/ht/htop-vim/package.nix          |   5 +
 pkgs/by-name/in/inspircdMinimal/package.nix   |   5 +
 pkgs/by-name/ja/jackmix_jack1/package.nix     |   6 +
 .../js/jsoncppSecureMemory/package.nix        |   5 +
 pkgs/by-name/ka/kanata-with-cmd/package.nix   |   5 +
 pkgs/by-name/la/lagrange-tui/package.nix      |   5 +
 pkgs/by-name/la/lapack-ilp64/package.nix      |   5 +
 .../li/libappindicator-gtk2/package.nix       |   5 +
 .../li/libappindicator-gtk3/package.nix       |   5 +
 pkgs/by-name/li/libastyle/package.nix         |   5 +
 pkgs/by-name/li/libdbusmenu-gtk2/package.nix  |   5 +
 pkgs/by-name/li/libdbusmenu-gtk3/package.nix  |   5 +
 pkgs/by-name/li/libindicator-gtk2/package.nix |   5 +
 pkgs/by-name/li/libindicator-gtk3/package.nix |   5 +
 pkgs/by-name/li/libjack2/package.nix          |   5 +
 pkgs/by-name/li/libjpeg8/package.nix          |   5 +
 pkgs/by-name/li/libkrun-sev/package.nix       |   5 +
 pkgs/by-name/li/libkrun-tdx/package.nix       |   5 +
 pkgs/by-name/li/libnma-gtk4/package.nix       |   5 +
 pkgs/by-name/li/libportal-gtk3/package.nix    |   5 +
 pkgs/by-name/li/libportal-gtk4/package.nix    |   5 +
 pkgs/by-name/li/libportal-qt5/package.nix     |   5 +
 pkgs/by-name/li/libportal-qt6/package.nix     |   5 +
 pkgs/by-name/li/libubox-nossl/package.nix     |   5 +
 pkgs/by-name/li/libva/package.nix             |   5 +
 pkgs/by-name/li/libxc_7/package.nix           |   5 +
 pkgs/by-name/li/libxcrypt-legacy/package.nix  |   5 +
 pkgs/by-name/li/libzint/package.nix           |   5 +
 pkgs/by-name/li/lightdm_qt/package.nix        |   5 +
 pkgs/by-name/li/limine-full/package.nix       |   5 +
 .../li/linux-router-without-wifi/package.nix  |   5 +
 pkgs/by-name/lk/lklWithFirewall/package.nix   |   5 +
 pkgs/by-name/ls/lshw-gui/package.nix          |   5 +
 pkgs/by-name/lu/luabind_luajit/package.nix    |   6 +
 pkgs/by-name/lu/luanti-client/package.nix     |   5 +
 pkgs/by-name/lu/luanti-server/package.nix     |   5 +
 pkgs/by-name/ma/mariadb-embedded/package.nix  |   5 +
 pkgs/by-name/me/mercurialFull/package.nix     |   5 +
 .../by-name/mi/miniupnpd-nftables/package.nix |   5 +
 pkgs/by-name/mk/mkShellNoCC/package.nix       |   6 +
 pkgs/by-name/mk/mkosi-full/package.nix        |   5 +
 pkgs/by-name/mt/mtr-gui/package.nix           |   5 +
 pkgs/by-name/ne/nest-mpi/package.nix          |   5 +
 pkgs/by-name/ne/neuron-mpi/package.nix        |   5 +
 pkgs/by-name/ni/nix-info-tested/package.nix   |   5 +
 .../nv/nv-codec-headers-10/package.nix        |   5 +
 .../nv/nv-codec-headers-11/package.nix        |   5 +
 .../nv/nv-codec-headers-12/package.nix        |   5 +
 .../by-name/nv/nv-codec-headers-9/package.nix |   5 +
 .../op/open-vm-tools-headless/package.nix     |   5 +
 pkgs/by-name/op/openblasCompat/package.nix    |   5 +
 pkgs/by-name/op/opensplatWithCuda/package.nix |   5 +
 pkgs/by-name/op/opensplatWithRocm/package.nix |   5 +
 pkgs/by-name/op/ophcrack-cli/package.nix      |   5 +
 pkgs/by-name/op/opnplug/package.nix           |   5 +
 pkgs/by-name/p4/p4est-dbg/package.nix         |   5 +
 pkgs/by-name/p4/p4est-sc-dbg/package.nix      |   5 +
 pkgs/by-name/pc/pcre-cpp/package.nix          |   5 +
 .../by-name/pd/pdfium-binaries-v8/package.nix |   5 +
 .../pg/pgadmin4-desktopmode/package.nix       |   5 +
 pkgs/by-name/pi/pinegrow6/package.nix         |   5 +
 pkgs/by-name/pm/pmars-x11/package.nix         |   5 +
 pkgs/by-name/po/pokerth-server/package.nix    |   5 +
 .../qb/qbittorrent-enhanced-nox/package.nix   |   5 +
 pkgs/by-name/qb/qbittorrent-nox/package.nix   |   5 +
 pkgs/by-name/qm/qmplay2-qt5/package.nix       |   5 +
 pkgs/by-name/qm/qmplay2-qt6/package.nix       |   5 +
 pkgs/by-name/ra/raxml-mpi/package.nix         |   5 +
 pkgs/by-name/re/recoll-nox/package.nix        |   5 +
 pkgs/by-name/rs/rstudio-server/package.nix    |   5 +
 .../rs/rstudioServerWrapper/package.nix       |   6 +
 .../rust-jemalloc-sys-unprefixed/package.nix  |   5 +
 pkgs/by-name/ru/rusty-psn-gui/package.nix     |   5 +
 pkgs/by-name/se/seabios-coreboot/package.nix  |   5 +
 pkgs/by-name/se/seabios-csm/package.nix       |   5 +
 pkgs/by-name/se/seabios-qemu/package.nix      |   5 +
 pkgs/by-name/st/strongswanNM/package.nix      |   5 +
 pkgs/by-name/st/strongswanTNC/package.nix     |   5 +
 pkgs/by-name/st/strongswanTPM/package.nix     |   5 +
 .../by-name/su/supercollider_scel/package.nix |   5 +
 pkgs/by-name/sw/swi-prolog-gui/package.nix    |   5 +
 pkgs/by-name/sy/synergyWithoutGUI/package.nix |   5 +
 pkgs/by-name/te/teeworlds-server/package.nix  |   5 +
 pkgs/by-name/te/testdisk-qt/package.nix       |   5 +
 .../by-name/te/texinfoInteractive/package.nix |   5 +
 pkgs/by-name/tr/trackma-curses/package.nix    |   5 +
 pkgs/by-name/tr/trackma-gtk/package.nix       |   5 +
 pkgs/by-name/tr/trackma-qt/package.nix        |   5 +
 pkgs/by-name/tr/trilinos-mpi/package.nix      |   5 +
 pkgs/by-name/tr/truecrack-cuda/package.nix    |   5 +
 pkgs/by-name/tt/ttfautohint-nox/package.nix   |   5 +
 .../uu/uutils-coreutils-noprefix/package.nix  |   5 +
 pkgs/by-name/va/vanillara/package.nix         |   5 +
 pkgs/by-name/va/vaultwarden-mysql/package.nix |   5 +
 .../va/vaultwarden-postgresql/package.nix     |   5 +
 .../vc/vcpkg-tool-unwrapped/package.nix       |   5 +
 pkgs/by-name/vl/vlc-bin-universal/package.nix |   5 +
 pkgs/by-name/vt/vtkWithQt6/package.nix        |   5 +
 pkgs/by-name/wa/waydroid-nftables/package.nix |   5 +
 pkgs/by-name/wi/wireshark-cli/package.nix     |   5 +
 pkgs/by-name/xg/xgboostWithCuda/package.nix   |   5 +
 pkgs/by-name/ya/yarn-berry_3/package.nix      |   5 +
 pkgs/by-name/ya/yarn-berry_4/package.nix      |   5 +
 pkgs/by-name/za/zap-chip-gui/package.nix      |   5 +
 pkgs/by-name/ze/zeroc-ice-cpp11/package.nix   |   5 +
 pkgs/top-level/all-packages.nix               | 289 ------------------
 168 files changed, 842 insertions(+), 289 deletions(-)
 create mode 100644 pkgs/by-name/_7/_7zz-rar/package.nix
 create mode 100644 pkgs/by-name/ac/acl2-minimal/package.nix
 create mode 100644 pkgs/by-name/ad/adaptivecppWithCuda/package.nix
 create mode 100644 pkgs/by-name/ad/adaptivecppWithRocm/package.nix
 create mode 100644 pkgs/by-name/ad/adwaita-qt6/package.nix
 create mode 100644 pkgs/by-name/al/alice-tools-qt5/package.nix
 create mode 100644 pkgs/by-name/al/alice-tools-qt6/package.nix
 create mode 100644 pkgs/by-name/ap/appimageupdate-qt/package.nix
 create mode 100644 pkgs/by-name/ar/arcan-wrapped/package.nix
 create mode 100644 pkgs/by-name/ar/arduino/package.nix
 create mode 100644 pkgs/by-name/ar/arpack-mpi/package.nix
 create mode 100644 pkgs/by-name/au/audacious/package.nix
 create mode 100644 pkgs/by-name/ba/bambootracker-qt6/package.nix
 create mode 100644 pkgs/by-name/bl/blas-ilp64/package.nix
 create mode 100644 pkgs/by-name/bo/bogofilter-db/package.nix
 create mode 100644 pkgs/by-name/bo/bogofilter-sqlite/package.nix
 create mode 100644 pkgs/by-name/bo/boinc-headless/package.nix
 create mode 100644 pkgs/by-name/bo/botanEsdm/package.nix
 create mode 100644 pkgs/by-name/bo/bozohttpd-minimal/package.nix
 create mode 100644 pkgs/by-name/bt/btop-cuda/package.nix
 create mode 100644 pkgs/by-name/bt/btop-rocm/package.nix
 create mode 100644 pkgs/by-name/ca/cameractrls-gtk3/package.nix
 create mode 100644 pkgs/by-name/ca/cameractrls-gtk4/package.nix
 create mode 100644 pkgs/by-name/co/codeblocksFull/package.nix
 create mode 100644 pkgs/by-name/co/colmapWithCuda/package.nix
 create mode 100644 pkgs/by-name/co/colord-gtk4/package.nix
 create mode 100644 pkgs/by-name/cr/crystfel-headless/package.nix
 create mode 100644 pkgs/by-name/da/davix-copy/package.nix
 create mode 100644 pkgs/by-name/db/dblatexFull/package.nix
 create mode 100644 pkgs/by-name/dd/ddnet-server/package.nix
 create mode 100644 pkgs/by-name/dm/dmenu-rs-enable-plugins/package.nix
 create mode 100644 pkgs/by-name/do/docker-client/package.nix
 create mode 100644 pkgs/by-name/ep/eprover-ho/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-demo/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-headless/package.nix
 create mode 100644 pkgs/by-name/fa/factorio-space-age/package.nix
 create mode 100644 pkgs/by-name/fc/fceux-qt5/package.nix
 create mode 100644 pkgs/by-name/fc/fceux-qt6/package.nix
 create mode 100644 pkgs/by-name/ff/fftwLongDouble/package.nix
 create mode 100644 pkgs/by-name/ff/fftwMpi/package.nix
 create mode 100644 pkgs/by-name/ff/fftwSinglePrec/package.nix
 create mode 100644 pkgs/by-name/fi/firewalld-gui/package.nix
 create mode 100644 pkgs/by-name/fl/fluffychat-web/package.nix
 create mode 100644 pkgs/by-name/ga/gawkInteractive/package.nix
 create mode 100644 pkgs/by-name/gd/gdbHostCpuOnly/package.nix
 create mode 100644 pkgs/by-name/ge/geoclue2-with-demo-agent/package.nix
 create mode 100644 pkgs/by-name/gh/ghdl-gcc/package.nix
 create mode 100644 pkgs/by-name/gh/ghdl-llvm/package.nix
 create mode 100644 pkgs/by-name/gh/ghdl-mcode/package.nix
 create mode 100644 pkgs/by-name/gi/giac-with-xcas/package.nix
 create mode 100644 pkgs/by-name/gm/gmpxx/package.nix
 create mode 100644 pkgs/by-name/go/go2tv-lite/package.nix
 create mode 100644 pkgs/by-name/gp/gparted-full/package.nix
 create mode 100644 pkgs/by-name/gp/gpm-ncurses/package.nix
 create mode 100644 pkgs/by-name/gr/graphicsmagick_q16/package.nix
 create mode 100644 pkgs/by-name/gr/gridcoin-researchd/package.nix
 create mode 100644 pkgs/by-name/gr/gruppled-white-cursors/package.nix
 create mode 100644 pkgs/by-name/gr/gruppled-white-lite-cursors/package.nix
 create mode 100644 pkgs/by-name/hd/hdf5-cpp/package.nix
 create mode 100644 pkgs/by-name/hd/hdf5-fortran/package.nix
 create mode 100644 pkgs/by-name/hi/highfive-mpi/package.nix
 create mode 100644 pkgs/by-name/hp/hplipWithPlugin/package.nix
 create mode 100644 pkgs/by-name/ht/htop-vim/package.nix
 create mode 100644 pkgs/by-name/in/inspircdMinimal/package.nix
 create mode 100644 pkgs/by-name/ja/jackmix_jack1/package.nix
 create mode 100644 pkgs/by-name/js/jsoncppSecureMemory/package.nix
 create mode 100644 pkgs/by-name/ka/kanata-with-cmd/package.nix
 create mode 100644 pkgs/by-name/la/lagrange-tui/package.nix
 create mode 100644 pkgs/by-name/la/lapack-ilp64/package.nix
 create mode 100644 pkgs/by-name/li/libappindicator-gtk2/package.nix
 create mode 100644 pkgs/by-name/li/libappindicator-gtk3/package.nix
 create mode 100644 pkgs/by-name/li/libastyle/package.nix
 create mode 100644 pkgs/by-name/li/libdbusmenu-gtk2/package.nix
 create mode 100644 pkgs/by-name/li/libdbusmenu-gtk3/package.nix
 create mode 100644 pkgs/by-name/li/libindicator-gtk2/package.nix
 create mode 100644 pkgs/by-name/li/libindicator-gtk3/package.nix
 create mode 100644 pkgs/by-name/li/libjack2/package.nix
 create mode 100644 pkgs/by-name/li/libjpeg8/package.nix
 create mode 100644 pkgs/by-name/li/libkrun-sev/package.nix
 create mode 100644 pkgs/by-name/li/libkrun-tdx/package.nix
 create mode 100644 pkgs/by-name/li/libnma-gtk4/package.nix
 create mode 100644 pkgs/by-name/li/libportal-gtk3/package.nix
 create mode 100644 pkgs/by-name/li/libportal-gtk4/package.nix
 create mode 100644 pkgs/by-name/li/libportal-qt5/package.nix
 create mode 100644 pkgs/by-name/li/libportal-qt6/package.nix
 create mode 100644 pkgs/by-name/li/libubox-nossl/package.nix
 create mode 100644 pkgs/by-name/li/libva/package.nix
 create mode 100644 pkgs/by-name/li/libxc_7/package.nix
 create mode 100644 pkgs/by-name/li/libxcrypt-legacy/package.nix
 create mode 100644 pkgs/by-name/li/libzint/package.nix
 create mode 100644 pkgs/by-name/li/lightdm_qt/package.nix
 create mode 100644 pkgs/by-name/li/limine-full/package.nix
 create mode 100644 pkgs/by-name/li/linux-router-without-wifi/package.nix
 create mode 100644 pkgs/by-name/lk/lklWithFirewall/package.nix
 create mode 100644 pkgs/by-name/ls/lshw-gui/package.nix
 create mode 100644 pkgs/by-name/lu/luabind_luajit/package.nix
 create mode 100644 pkgs/by-name/lu/luanti-client/package.nix
 create mode 100644 pkgs/by-name/lu/luanti-server/package.nix
 create mode 100644 pkgs/by-name/ma/mariadb-embedded/package.nix
 create mode 100644 pkgs/by-name/me/mercurialFull/package.nix
 create mode 100644 pkgs/by-name/mi/miniupnpd-nftables/package.nix
 create mode 100644 pkgs/by-name/mk/mkShellNoCC/package.nix
 create mode 100644 pkgs/by-name/mk/mkosi-full/package.nix
 create mode 100644 pkgs/by-name/mt/mtr-gui/package.nix
 create mode 100644 pkgs/by-name/ne/nest-mpi/package.nix
 create mode 100644 pkgs/by-name/ne/neuron-mpi/package.nix
 create mode 100644 pkgs/by-name/ni/nix-info-tested/package.nix
 create mode 100644 pkgs/by-name/nv/nv-codec-headers-10/package.nix
 create mode 100644 pkgs/by-name/nv/nv-codec-headers-11/package.nix
 create mode 100644 pkgs/by-name/nv/nv-codec-headers-12/package.nix
 create mode 100644 pkgs/by-name/nv/nv-codec-headers-9/package.nix
 create mode 100644 pkgs/by-name/op/open-vm-tools-headless/package.nix
 create mode 100644 pkgs/by-name/op/openblasCompat/package.nix
 create mode 100644 pkgs/by-name/op/opensplatWithCuda/package.nix
 create mode 100644 pkgs/by-name/op/opensplatWithRocm/package.nix
 create mode 100644 pkgs/by-name/op/ophcrack-cli/package.nix
 create mode 100644 pkgs/by-name/op/opnplug/package.nix
 create mode 100644 pkgs/by-name/p4/p4est-dbg/package.nix
 create mode 100644 pkgs/by-name/p4/p4est-sc-dbg/package.nix
 create mode 100644 pkgs/by-name/pc/pcre-cpp/package.nix
 create mode 100644 pkgs/by-name/pd/pdfium-binaries-v8/package.nix
 create mode 100644 pkgs/by-name/pg/pgadmin4-desktopmode/package.nix
 create mode 100644 pkgs/by-name/pi/pinegrow6/package.nix
 create mode 100644 pkgs/by-name/pm/pmars-x11/package.nix
 create mode 100644 pkgs/by-name/po/pokerth-server/package.nix
 create mode 100644 pkgs/by-name/qb/qbittorrent-enhanced-nox/package.nix
 create mode 100644 pkgs/by-name/qb/qbittorrent-nox/package.nix
 create mode 100644 pkgs/by-name/qm/qmplay2-qt5/package.nix
 create mode 100644 pkgs/by-name/qm/qmplay2-qt6/package.nix
 create mode 100644 pkgs/by-name/ra/raxml-mpi/package.nix
 create mode 100644 pkgs/by-name/re/recoll-nox/package.nix
 create mode 100644 pkgs/by-name/rs/rstudio-server/package.nix
 create mode 100644 pkgs/by-name/rs/rstudioServerWrapper/package.nix
 create mode 100644 pkgs/by-name/ru/rust-jemalloc-sys-unprefixed/package.nix
 create mode 100644 pkgs/by-name/ru/rusty-psn-gui/package.nix
 create mode 100644 pkgs/by-name/se/seabios-coreboot/package.nix
 create mode 100644 pkgs/by-name/se/seabios-csm/package.nix
 create mode 100644 pkgs/by-name/se/seabios-qemu/package.nix
 create mode 100644 pkgs/by-name/st/strongswanNM/package.nix
 create mode 100644 pkgs/by-name/st/strongswanTNC/package.nix
 create mode 100644 pkgs/by-name/st/strongswanTPM/package.nix
 create mode 100644 pkgs/by-name/su/supercollider_scel/package.nix
 create mode 100644 pkgs/by-name/sw/swi-prolog-gui/package.nix
 create mode 100644 pkgs/by-name/sy/synergyWithoutGUI/package.nix
 create mode 100644 pkgs/by-name/te/teeworlds-server/package.nix
 create mode 100644 pkgs/by-name/te/testdisk-qt/package.nix
 create mode 100644 pkgs/by-name/te/texinfoInteractive/package.nix
 create mode 100644 pkgs/by-name/tr/trackma-curses/package.nix
 create mode 100644 pkgs/by-name/tr/trackma-gtk/package.nix
 create mode 100644 pkgs/by-name/tr/trackma-qt/package.nix
 create mode 100644 pkgs/by-name/tr/trilinos-mpi/package.nix
 create mode 100644 pkgs/by-name/tr/truecrack-cuda/package.nix
 create mode 100644 pkgs/by-name/tt/ttfautohint-nox/package.nix
 create mode 100644 pkgs/by-name/uu/uutils-coreutils-noprefix/package.nix
 create mode 100644 pkgs/by-name/va/vanillara/package.nix
 create mode 100644 pkgs/by-name/va/vaultwarden-mysql/package.nix
 create mode 100644 pkgs/by-name/va/vaultwarden-postgresql/package.nix
 create mode 100644 pkgs/by-name/vc/vcpkg-tool-unwrapped/package.nix
 create mode 100644 pkgs/by-name/vl/vlc-bin-universal/package.nix
 create mode 100644 pkgs/by-name/vt/vtkWithQt6/package.nix
 create mode 100644 pkgs/by-name/wa/waydroid-nftables/package.nix
 create mode 100644 pkgs/by-name/wi/wireshark-cli/package.nix
 create mode 100644 pkgs/by-name/xg/xgboostWithCuda/package.nix
 create mode 100644 pkgs/by-name/ya/yarn-berry_3/package.nix
 create mode 100644 pkgs/by-name/ya/yarn-berry_4/package.nix
 create mode 100644 pkgs/by-name/za/zap-chip-gui/package.nix
 create mode 100644 pkgs/by-name/ze/zeroc-ice-cpp11/package.nix

diff --git a/pkgs/by-name/_7/_7zz-rar/package.nix b/pkgs/by-name/_7/_7zz-rar/package.nix
new file mode 100644
index 000000000000..5c23490fce94
--- /dev/null
+++ b/pkgs/by-name/_7/_7zz-rar/package.nix
@@ -0,0 +1,5 @@
+{
+  _7zz,
+}:
+
+_7zz.override { enableUnfree = true; }
diff --git a/pkgs/by-name/ac/acl2-minimal/package.nix b/pkgs/by-name/ac/acl2-minimal/package.nix
new file mode 100644
index 000000000000..4471cf5537a4
--- /dev/null
+++ b/pkgs/by-name/ac/acl2-minimal/package.nix
@@ -0,0 +1,5 @@
+{
+  acl2,
+}:
+
+acl2.override { certifyBooks = false; }
diff --git a/pkgs/by-name/ad/adaptivecppWithCuda/package.nix b/pkgs/by-name/ad/adaptivecppWithCuda/package.nix
new file mode 100644
index 000000000000..134683accb41
--- /dev/null
+++ b/pkgs/by-name/ad/adaptivecppWithCuda/package.nix
@@ -0,0 +1,5 @@
+{
+  adaptivecpp,
+}:
+
+adaptivecpp.override { cudaSupport = true; }
diff --git a/pkgs/by-name/ad/adaptivecppWithRocm/package.nix b/pkgs/by-name/ad/adaptivecppWithRocm/package.nix
new file mode 100644
index 000000000000..b76c6a1d83fc
--- /dev/null
+++ b/pkgs/by-name/ad/adaptivecppWithRocm/package.nix
@@ -0,0 +1,5 @@
+{
+  adaptivecpp,
+}:
+
+adaptivecpp.override { rocmSupport = true; }
diff --git a/pkgs/by-name/ad/adwaita-qt6/package.nix b/pkgs/by-name/ad/adwaita-qt6/package.nix
new file mode 100644
index 000000000000..81da76ae28ce
--- /dev/null
+++ b/pkgs/by-name/ad/adwaita-qt6/package.nix
@@ -0,0 +1,5 @@
+{
+  adwaita-qt,
+}:
+
+adwaita-qt.override { useQt6 = true; }
diff --git a/pkgs/by-name/al/alice-tools-qt5/package.nix b/pkgs/by-name/al/alice-tools-qt5/package.nix
new file mode 100644
index 000000000000..f3ec1cba51e4
--- /dev/null
+++ b/pkgs/by-name/al/alice-tools-qt5/package.nix
@@ -0,0 +1,5 @@
+{
+  alice-tools,
+}:
+
+alice-tools.override { withQt5 = true; }
diff --git a/pkgs/by-name/al/alice-tools-qt6/package.nix b/pkgs/by-name/al/alice-tools-qt6/package.nix
new file mode 100644
index 000000000000..fd3a3a944293
--- /dev/null
+++ b/pkgs/by-name/al/alice-tools-qt6/package.nix
@@ -0,0 +1,5 @@
+{
+  alice-tools,
+}:
+
+alice-tools.override { withQt6 = true; }
diff --git a/pkgs/by-name/ap/appimageupdate-qt/package.nix b/pkgs/by-name/ap/appimageupdate-qt/package.nix
new file mode 100644
index 000000000000..fe699fdef934
--- /dev/null
+++ b/pkgs/by-name/ap/appimageupdate-qt/package.nix
@@ -0,0 +1,5 @@
+{
+  appimageupdate,
+}:
+
+appimageupdate.override { withQtUI = true; }
diff --git a/pkgs/by-name/ar/arcan-wrapped/package.nix b/pkgs/by-name/ar/arcan-wrapped/package.nix
new file mode 100644
index 000000000000..51fc4522191b
--- /dev/null
+++ b/pkgs/by-name/ar/arcan-wrapped/package.nix
@@ -0,0 +1,5 @@
+{
+  arcan,
+}:
+
+arcan.wrapper.override { }
diff --git a/pkgs/by-name/ar/arduino/package.nix b/pkgs/by-name/ar/arduino/package.nix
new file mode 100644
index 000000000000..52ae65388eb2
--- /dev/null
+++ b/pkgs/by-name/ar/arduino/package.nix
@@ -0,0 +1,5 @@
+{
+  arduino-core,
+}:
+
+arduino-core.override { withGui = true; }
diff --git a/pkgs/by-name/ar/arpack-mpi/package.nix b/pkgs/by-name/ar/arpack-mpi/package.nix
new file mode 100644
index 000000000000..0b6ddf1947a3
--- /dev/null
+++ b/pkgs/by-name/ar/arpack-mpi/package.nix
@@ -0,0 +1,5 @@
+{
+  arpack,
+}:
+
+arpack.override { useMpi = true; }
diff --git a/pkgs/by-name/au/audacious/package.nix b/pkgs/by-name/au/audacious/package.nix
new file mode 100644
index 000000000000..ef0099b85a42
--- /dev/null
+++ b/pkgs/by-name/au/audacious/package.nix
@@ -0,0 +1,5 @@
+{
+  audacious-bare,
+}:
+
+audacious-bare.override { withPlugins = true; }
diff --git a/pkgs/by-name/ba/bambootracker-qt6/package.nix b/pkgs/by-name/ba/bambootracker-qt6/package.nix
new file mode 100644
index 000000000000..f98948c1db26
--- /dev/null
+++ b/pkgs/by-name/ba/bambootracker-qt6/package.nix
@@ -0,0 +1,5 @@
+{
+  bambootracker,
+}:
+
+bambootracker.override { withQt6 = true; }
diff --git a/pkgs/by-name/bl/blas-ilp64/package.nix b/pkgs/by-name/bl/blas-ilp64/package.nix
new file mode 100644
index 000000000000..172447cb473f
--- /dev/null
+++ b/pkgs/by-name/bl/blas-ilp64/package.nix
@@ -0,0 +1,5 @@
+{
+  blas,
+}:
+
+blas.override { isILP64 = true; }
diff --git a/pkgs/by-name/bo/bogofilter-db/package.nix b/pkgs/by-name/bo/bogofilter-db/package.nix
new file mode 100644
index 000000000000..c470475b180a
--- /dev/null
+++ b/pkgs/by-name/bo/bogofilter-db/package.nix
@@ -0,0 +1,6 @@
+{
+  bogofilter,
+  db,
+}:
+
+bogofilter.override { database = db; }
diff --git a/pkgs/by-name/bo/bogofilter-sqlite/package.nix b/pkgs/by-name/bo/bogofilter-sqlite/package.nix
new file mode 100644
index 000000000000..04e20ba8de06
--- /dev/null
+++ b/pkgs/by-name/bo/bogofilter-sqlite/package.nix
@@ -0,0 +1,6 @@
+{
+  bogofilter,
+  sqlite,
+}:
+
+bogofilter.override { database = sqlite; }
diff --git a/pkgs/by-name/bo/boinc-headless/package.nix b/pkgs/by-name/bo/boinc-headless/package.nix
new file mode 100644
index 000000000000..e64bc4ea0750
--- /dev/null
+++ b/pkgs/by-name/bo/boinc-headless/package.nix
@@ -0,0 +1,5 @@
+{
+  boinc,
+}:
+
+boinc.override { headless = true; }
diff --git a/pkgs/by-name/bo/botanEsdm/package.nix b/pkgs/by-name/bo/botanEsdm/package.nix
new file mode 100644
index 000000000000..98fcaf8bda52
--- /dev/null
+++ b/pkgs/by-name/bo/botanEsdm/package.nix
@@ -0,0 +1,5 @@
+{
+  botan3,
+}:
+
+botan3.override { withEsdm = true; }
diff --git a/pkgs/by-name/bo/bozohttpd-minimal/package.nix b/pkgs/by-name/bo/bozohttpd-minimal/package.nix
new file mode 100644
index 000000000000..cb4db0fc5456
--- /dev/null
+++ b/pkgs/by-name/bo/bozohttpd-minimal/package.nix
@@ -0,0 +1,5 @@
+{
+  bozohttpd,
+}:
+
+bozohttpd.override { minimal = true; }
diff --git a/pkgs/by-name/bt/btop-cuda/package.nix b/pkgs/by-name/bt/btop-cuda/package.nix
new file mode 100644
index 000000000000..0adc53ce3a4e
--- /dev/null
+++ b/pkgs/by-name/bt/btop-cuda/package.nix
@@ -0,0 +1,5 @@
+{
+  btop,
+}:
+
+btop.override { cudaSupport = true; }
diff --git a/pkgs/by-name/bt/btop-rocm/package.nix b/pkgs/by-name/bt/btop-rocm/package.nix
new file mode 100644
index 000000000000..7d2d282d2645
--- /dev/null
+++ b/pkgs/by-name/bt/btop-rocm/package.nix
@@ -0,0 +1,5 @@
+{
+  btop,
+}:
+
+btop.override { rocmSupport = true; }
diff --git a/pkgs/by-name/ca/cameractrls-gtk3/package.nix b/pkgs/by-name/ca/cameractrls-gtk3/package.nix
new file mode 100644
index 000000000000..5ea1025e5aa8
--- /dev/null
+++ b/pkgs/by-name/ca/cameractrls-gtk3/package.nix
@@ -0,0 +1,5 @@
+{
+  cameractrls,
+}:
+
+cameractrls.override { withGtk = 3; }
diff --git a/pkgs/by-name/ca/cameractrls-gtk4/package.nix b/pkgs/by-name/ca/cameractrls-gtk4/package.nix
new file mode 100644
index 000000000000..5b77aace44a5
--- /dev/null
+++ b/pkgs/by-name/ca/cameractrls-gtk4/package.nix
@@ -0,0 +1,5 @@
+{
+  cameractrls,
+}:
+
+cameractrls.override { withGtk = 4; }
diff --git a/pkgs/by-name/co/codeblocksFull/package.nix b/pkgs/by-name/co/codeblocksFull/package.nix
new file mode 100644
index 000000000000..77e6987d9aa8
--- /dev/null
+++ b/pkgs/by-name/co/codeblocksFull/package.nix
@@ -0,0 +1,5 @@
+{
+  codeblocks,
+}:
+
+codeblocks.override { contribPlugins = true; }
diff --git a/pkgs/by-name/co/colmapWithCuda/package.nix b/pkgs/by-name/co/colmapWithCuda/package.nix
new file mode 100644
index 000000000000..a1dd5b88c937
--- /dev/null
+++ b/pkgs/by-name/co/colmapWithCuda/package.nix
@@ -0,0 +1,5 @@
+{
+  colmap,
+}:
+
+colmap.override { cudaSupport = true; }
diff --git a/pkgs/by-name/co/colord-gtk4/package.nix b/pkgs/by-name/co/colord-gtk4/package.nix
new file mode 100644
index 000000000000..05b1460b12b7
--- /dev/null
+++ b/pkgs/by-name/co/colord-gtk4/package.nix
@@ -0,0 +1,5 @@
+{
+  colord-gtk,
+}:
+
+colord-gtk.override { withGtk4 = true; }
diff --git a/pkgs/by-name/cr/crystfel-headless/package.nix b/pkgs/by-name/cr/crystfel-headless/package.nix
new file mode 100644
index 000000000000..f439d6a93c9f
--- /dev/null
+++ b/pkgs/by-name/cr/crystfel-headless/package.nix
@@ -0,0 +1,5 @@
+{
+  crystfel,
+}:
+
+crystfel.override { withGui = false; }
diff --git a/pkgs/by-name/da/davix-copy/package.nix b/pkgs/by-name/da/davix-copy/package.nix
new file mode 100644
index 000000000000..d22ce616732e
--- /dev/null
+++ b/pkgs/by-name/da/davix-copy/package.nix
@@ -0,0 +1,5 @@
+{
+  davix,
+}:
+
+davix.override { enableThirdPartyCopy = true; }
diff --git a/pkgs/by-name/db/dblatexFull/package.nix b/pkgs/by-name/db/dblatexFull/package.nix
new file mode 100644
index 000000000000..189cf35c8fff
--- /dev/null
+++ b/pkgs/by-name/db/dblatexFull/package.nix
@@ -0,0 +1,5 @@
+{
+  dblatex,
+}:
+
+dblatex.override { enableAllFeatures = true; }
diff --git a/pkgs/by-name/dd/ddnet-server/package.nix b/pkgs/by-name/dd/ddnet-server/package.nix
new file mode 100644
index 000000000000..1172a2b1079f
--- /dev/null
+++ b/pkgs/by-name/dd/ddnet-server/package.nix
@@ -0,0 +1,5 @@
+{
+  ddnet,
+}:
+
+ddnet.override { buildClient = false; }
diff --git a/pkgs/by-name/dm/dmenu-rs-enable-plugins/package.nix b/pkgs/by-name/dm/dmenu-rs-enable-plugins/package.nix
new file mode 100644
index 000000000000..1aa172623c39
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu-rs-enable-plugins/package.nix
@@ -0,0 +1,5 @@
+{
+  dmenu-rs,
+}:
+
+dmenu-rs.override { enablePlugins = true; }
diff --git a/pkgs/by-name/do/docker-client/package.nix b/pkgs/by-name/do/docker-client/package.nix
new file mode 100644
index 000000000000..dfa6cb6be0c9
--- /dev/null
+++ b/pkgs/by-name/do/docker-client/package.nix
@@ -0,0 +1,5 @@
+{
+  docker,
+}:
+
+docker.override { clientOnly = true; }
diff --git a/pkgs/by-name/ep/eprover-ho/package.nix b/pkgs/by-name/ep/eprover-ho/package.nix
new file mode 100644
index 000000000000..4aaef994dbd8
--- /dev/null
+++ b/pkgs/by-name/ep/eprover-ho/package.nix
@@ -0,0 +1,5 @@
+{
+  eprover,
+}:
+
+eprover.override { enableHO = true; }
diff --git a/pkgs/by-name/fa/factorio-demo/package.nix b/pkgs/by-name/fa/factorio-demo/package.nix
new file mode 100644
index 000000000000..172bc8e194f1
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-demo/package.nix
@@ -0,0 +1,5 @@
+{
+  factorio,
+}:
+
+factorio.override { releaseType = "demo"; }
diff --git a/pkgs/by-name/fa/factorio-headless/package.nix b/pkgs/by-name/fa/factorio-headless/package.nix
new file mode 100644
index 000000000000..9a7f88a27ce4
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-headless/package.nix
@@ -0,0 +1,5 @@
+{
+  factorio,
+}:
+
+factorio.override { releaseType = "headless"; }
diff --git a/pkgs/by-name/fa/factorio-space-age/package.nix b/pkgs/by-name/fa/factorio-space-age/package.nix
new file mode 100644
index 000000000000..8360a810e708
--- /dev/null
+++ b/pkgs/by-name/fa/factorio-space-age/package.nix
@@ -0,0 +1,5 @@
+{
+  factorio,
+}:
+
+factorio.override { releaseType = "expansion"; }
diff --git a/pkgs/by-name/fc/fceux-qt5/package.nix b/pkgs/by-name/fc/fceux-qt5/package.nix
new file mode 100644
index 000000000000..cf8912d3d9a0
--- /dev/null
+++ b/pkgs/by-name/fc/fceux-qt5/package.nix
@@ -0,0 +1,5 @@
+{
+  fceux,
+}:
+
+fceux.override { ___qtVersion = "5"; }
diff --git a/pkgs/by-name/fc/fceux-qt6/package.nix b/pkgs/by-name/fc/fceux-qt6/package.nix
new file mode 100644
index 000000000000..ca8c0afd720f
--- /dev/null
+++ b/pkgs/by-name/fc/fceux-qt6/package.nix
@@ -0,0 +1,5 @@
+{
+  fceux,
+}:
+
+fceux.override { ___qtVersion = "6"; }
diff --git a/pkgs/by-name/ff/fftwLongDouble/package.nix b/pkgs/by-name/ff/fftwLongDouble/package.nix
new file mode 100644
index 000000000000..68bd5787991a
--- /dev/null
+++ b/pkgs/by-name/ff/fftwLongDouble/package.nix
@@ -0,0 +1,5 @@
+{
+  fftw,
+}:
+
+fftw.override { precision = "long-double"; }
diff --git a/pkgs/by-name/ff/fftwMpi/package.nix b/pkgs/by-name/ff/fftwMpi/package.nix
new file mode 100644
index 000000000000..2c1a231e4f91
--- /dev/null
+++ b/pkgs/by-name/ff/fftwMpi/package.nix
@@ -0,0 +1,5 @@
+{
+  fftw,
+}:
+
+fftw.override { enableMpi = true; }
diff --git a/pkgs/by-name/ff/fftwSinglePrec/package.nix b/pkgs/by-name/ff/fftwSinglePrec/package.nix
new file mode 100644
index 000000000000..64fba19ef951
--- /dev/null
+++ b/pkgs/by-name/ff/fftwSinglePrec/package.nix
@@ -0,0 +1,5 @@
+{
+  fftw,
+}:
+
+fftw.override { precision = "single"; }
diff --git a/pkgs/by-name/fi/firewalld-gui/package.nix b/pkgs/by-name/fi/firewalld-gui/package.nix
new file mode 100644
index 000000000000..bec2dcb2b6ce
--- /dev/null
+++ b/pkgs/by-name/fi/firewalld-gui/package.nix
@@ -0,0 +1,5 @@
+{
+  firewalld,
+}:
+
+firewalld.override { withGui = true; }
diff --git a/pkgs/by-name/fl/fluffychat-web/package.nix b/pkgs/by-name/fl/fluffychat-web/package.nix
new file mode 100644
index 000000000000..562562cb53e7
--- /dev/null
+++ b/pkgs/by-name/fl/fluffychat-web/package.nix
@@ -0,0 +1,5 @@
+{
+  fluffychat,
+}:
+
+fluffychat.override { targetFlutterPlatform = "web"; }
diff --git a/pkgs/by-name/ga/gawkInteractive/package.nix b/pkgs/by-name/ga/gawkInteractive/package.nix
new file mode 100644
index 000000000000..336d3a93e40d
--- /dev/null
+++ b/pkgs/by-name/ga/gawkInteractive/package.nix
@@ -0,0 +1,5 @@
+{
+  gawk,
+}:
+
+gawk.override { interactive = true; }
diff --git a/pkgs/by-name/gd/gdbHostCpuOnly/package.nix b/pkgs/by-name/gd/gdbHostCpuOnly/package.nix
new file mode 100644
index 000000000000..0f7dbee6eba3
--- /dev/null
+++ b/pkgs/by-name/gd/gdbHostCpuOnly/package.nix
@@ -0,0 +1,5 @@
+{
+  gdb,
+}:
+
+gdb.override { hostCpuOnly = true; }
diff --git a/pkgs/by-name/ge/geoclue2-with-demo-agent/package.nix b/pkgs/by-name/ge/geoclue2-with-demo-agent/package.nix
new file mode 100644
index 000000000000..9343de4c3976
--- /dev/null
+++ b/pkgs/by-name/ge/geoclue2-with-demo-agent/package.nix
@@ -0,0 +1,5 @@
+{
+  geoclue2,
+}:
+
+geoclue2.override { withDemoAgent = true; }
diff --git a/pkgs/by-name/gh/ghdl-gcc/package.nix b/pkgs/by-name/gh/ghdl-gcc/package.nix
new file mode 100644
index 000000000000..77a08124ee6c
--- /dev/null
+++ b/pkgs/by-name/gh/ghdl-gcc/package.nix
@@ -0,0 +1,5 @@
+{
+  ghdl,
+}:
+
+ghdl.override { backend = "gcc"; }
diff --git a/pkgs/by-name/gh/ghdl-llvm/package.nix b/pkgs/by-name/gh/ghdl-llvm/package.nix
new file mode 100644
index 000000000000..e720a037f765
--- /dev/null
+++ b/pkgs/by-name/gh/ghdl-llvm/package.nix
@@ -0,0 +1,5 @@
+{
+  ghdl,
+}:
+
+ghdl.override { backend = "llvm"; }
diff --git a/pkgs/by-name/gh/ghdl-mcode/package.nix b/pkgs/by-name/gh/ghdl-mcode/package.nix
new file mode 100644
index 000000000000..fb62288629d4
--- /dev/null
+++ b/pkgs/by-name/gh/ghdl-mcode/package.nix
@@ -0,0 +1,5 @@
+{
+  ghdl,
+}:
+
+ghdl.override { backend = "mcode"; }
diff --git a/pkgs/by-name/gi/giac-with-xcas/package.nix b/pkgs/by-name/gi/giac-with-xcas/package.nix
new file mode 100644
index 000000000000..89556d76d4bb
--- /dev/null
+++ b/pkgs/by-name/gi/giac-with-xcas/package.nix
@@ -0,0 +1,5 @@
+{
+  giac,
+}:
+
+giac.override { enableGUI = true; }
diff --git a/pkgs/by-name/gm/gmpxx/package.nix b/pkgs/by-name/gm/gmpxx/package.nix
new file mode 100644
index 000000000000..c69d3de46b90
--- /dev/null
+++ b/pkgs/by-name/gm/gmpxx/package.nix
@@ -0,0 +1,5 @@
+{
+  gmp,
+}:
+
+gmp.override { cxx = true; }
diff --git a/pkgs/by-name/go/go2tv-lite/package.nix b/pkgs/by-name/go/go2tv-lite/package.nix
new file mode 100644
index 000000000000..cc0b5880e969
--- /dev/null
+++ b/pkgs/by-name/go/go2tv-lite/package.nix
@@ -0,0 +1,5 @@
+{
+  go2tv,
+}:
+
+go2tv.override { withGui = false; }
diff --git a/pkgs/by-name/gp/gparted-full/package.nix b/pkgs/by-name/gp/gparted-full/package.nix
new file mode 100644
index 000000000000..15e359a39e5d
--- /dev/null
+++ b/pkgs/by-name/gp/gparted-full/package.nix
@@ -0,0 +1,5 @@
+{
+  gparted,
+}:
+
+gparted.override { withAllTools = true; }
diff --git a/pkgs/by-name/gp/gpm-ncurses/package.nix b/pkgs/by-name/gp/gpm-ncurses/package.nix
new file mode 100644
index 000000000000..35fab637140f
--- /dev/null
+++ b/pkgs/by-name/gp/gpm-ncurses/package.nix
@@ -0,0 +1,5 @@
+{
+  gpm,
+}:
+
+gpm.override { withNcurses = true; }
diff --git a/pkgs/by-name/gr/graphicsmagick_q16/package.nix b/pkgs/by-name/gr/graphicsmagick_q16/package.nix
new file mode 100644
index 000000000000..626204cecea2
--- /dev/null
+++ b/pkgs/by-name/gr/graphicsmagick_q16/package.nix
@@ -0,0 +1,5 @@
+{
+  graphicsmagick,
+}:
+
+graphicsmagick.override { quantumdepth = 16; }
diff --git a/pkgs/by-name/gr/gridcoin-researchd/package.nix b/pkgs/by-name/gr/gridcoin-researchd/package.nix
new file mode 100644
index 000000000000..ba73e7433620
--- /dev/null
+++ b/pkgs/by-name/gr/gridcoin-researchd/package.nix
@@ -0,0 +1,5 @@
+{
+  gridcoin-research,
+}:
+
+gridcoin-research.override { withGui = false; }
diff --git a/pkgs/by-name/gr/gruppled-white-cursors/package.nix b/pkgs/by-name/gr/gruppled-white-cursors/package.nix
new file mode 100644
index 000000000000..937ded9015e9
--- /dev/null
+++ b/pkgs/by-name/gr/gruppled-white-cursors/package.nix
@@ -0,0 +1,5 @@
+{
+  gruppled-black-cursors,
+}:
+
+gruppled-black-cursors.override { theme = "white"; }
diff --git a/pkgs/by-name/gr/gruppled-white-lite-cursors/package.nix b/pkgs/by-name/gr/gruppled-white-lite-cursors/package.nix
new file mode 100644
index 000000000000..1b7ac1c310eb
--- /dev/null
+++ b/pkgs/by-name/gr/gruppled-white-lite-cursors/package.nix
@@ -0,0 +1,5 @@
+{
+  gruppled-black-lite-cursors,
+}:
+
+gruppled-black-lite-cursors.override { theme = "white"; }
diff --git a/pkgs/by-name/hd/hdf5-cpp/package.nix b/pkgs/by-name/hd/hdf5-cpp/package.nix
new file mode 100644
index 000000000000..cbf49e2a1380
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-cpp/package.nix
@@ -0,0 +1,5 @@
+{
+  hdf5,
+}:
+
+hdf5.override { cppSupport = true; }
diff --git a/pkgs/by-name/hd/hdf5-fortran/package.nix b/pkgs/by-name/hd/hdf5-fortran/package.nix
new file mode 100644
index 000000000000..595b3e6410d5
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-fortran/package.nix
@@ -0,0 +1,5 @@
+{
+  hdf5,
+}:
+
+hdf5.override { fortranSupport = true; }
diff --git a/pkgs/by-name/hi/highfive-mpi/package.nix b/pkgs/by-name/hi/highfive-mpi/package.nix
new file mode 100644
index 000000000000..d8cc0f1355b4
--- /dev/null
+++ b/pkgs/by-name/hi/highfive-mpi/package.nix
@@ -0,0 +1,6 @@
+{
+  highfive,
+  hdf5-mpi,
+}:
+
+highfive.override { hdf5 = hdf5-mpi; }
diff --git a/pkgs/by-name/hp/hplipWithPlugin/package.nix b/pkgs/by-name/hp/hplipWithPlugin/package.nix
new file mode 100644
index 000000000000..0c8c86ee50f1
--- /dev/null
+++ b/pkgs/by-name/hp/hplipWithPlugin/package.nix
@@ -0,0 +1,5 @@
+{
+  hplip,
+}:
+
+hplip.override { withPlugin = true; }
diff --git a/pkgs/by-name/ht/htop-vim/package.nix b/pkgs/by-name/ht/htop-vim/package.nix
new file mode 100644
index 000000000000..f37e533ee25d
--- /dev/null
+++ b/pkgs/by-name/ht/htop-vim/package.nix
@@ -0,0 +1,5 @@
+{
+  htop,
+}:
+
+htop.override { withVimKeys = true; }
diff --git a/pkgs/by-name/in/inspircdMinimal/package.nix b/pkgs/by-name/in/inspircdMinimal/package.nix
new file mode 100644
index 000000000000..b6e9f6f6d709
--- /dev/null
+++ b/pkgs/by-name/in/inspircdMinimal/package.nix
@@ -0,0 +1,5 @@
+{
+  inspircd,
+}:
+
+inspircd.override { extraModules = [ ]; }
diff --git a/pkgs/by-name/ja/jackmix_jack1/package.nix b/pkgs/by-name/ja/jackmix_jack1/package.nix
new file mode 100644
index 000000000000..1a193ca87b1c
--- /dev/null
+++ b/pkgs/by-name/ja/jackmix_jack1/package.nix
@@ -0,0 +1,6 @@
+{
+  jackmix,
+  jack1,
+}:
+
+jackmix.override { jack = jack1; }
diff --git a/pkgs/by-name/js/jsoncppSecureMemory/package.nix b/pkgs/by-name/js/jsoncppSecureMemory/package.nix
new file mode 100644
index 000000000000..0ccd88d84dee
--- /dev/null
+++ b/pkgs/by-name/js/jsoncppSecureMemory/package.nix
@@ -0,0 +1,5 @@
+{
+  jsoncpp,
+}:
+
+jsoncpp.override { secureMemory = true; }
diff --git a/pkgs/by-name/ka/kanata-with-cmd/package.nix b/pkgs/by-name/ka/kanata-with-cmd/package.nix
new file mode 100644
index 000000000000..9d3045bb6c6f
--- /dev/null
+++ b/pkgs/by-name/ka/kanata-with-cmd/package.nix
@@ -0,0 +1,5 @@
+{
+  kanata,
+}:
+
+kanata.override { withCmd = true; }
diff --git a/pkgs/by-name/la/lagrange-tui/package.nix b/pkgs/by-name/la/lagrange-tui/package.nix
new file mode 100644
index 000000000000..60a64685be2c
--- /dev/null
+++ b/pkgs/by-name/la/lagrange-tui/package.nix
@@ -0,0 +1,5 @@
+{
+  lagrange,
+}:
+
+lagrange.override { enableTUI = true; }
diff --git a/pkgs/by-name/la/lapack-ilp64/package.nix b/pkgs/by-name/la/lapack-ilp64/package.nix
new file mode 100644
index 000000000000..80ff33af722f
--- /dev/null
+++ b/pkgs/by-name/la/lapack-ilp64/package.nix
@@ -0,0 +1,5 @@
+{
+  lapack,
+}:
+
+lapack.override { isILP64 = true; }
diff --git a/pkgs/by-name/li/libappindicator-gtk2/package.nix b/pkgs/by-name/li/libappindicator-gtk2/package.nix
new file mode 100644
index 000000000000..5e554de4a3ae
--- /dev/null
+++ b/pkgs/by-name/li/libappindicator-gtk2/package.nix
@@ -0,0 +1,5 @@
+{
+  libappindicator,
+}:
+
+libappindicator.override { gtkVersion = "2"; }
diff --git a/pkgs/by-name/li/libappindicator-gtk3/package.nix b/pkgs/by-name/li/libappindicator-gtk3/package.nix
new file mode 100644
index 000000000000..c534fb2c5d54
--- /dev/null
+++ b/pkgs/by-name/li/libappindicator-gtk3/package.nix
@@ -0,0 +1,5 @@
+{
+  libappindicator,
+}:
+
+libappindicator.override { gtkVersion = "3"; }
diff --git a/pkgs/by-name/li/libastyle/package.nix b/pkgs/by-name/li/libastyle/package.nix
new file mode 100644
index 000000000000..29252f9ada60
--- /dev/null
+++ b/pkgs/by-name/li/libastyle/package.nix
@@ -0,0 +1,5 @@
+{
+  astyle,
+}:
+
+astyle.override { asLibrary = true; }
diff --git a/pkgs/by-name/li/libdbusmenu-gtk2/package.nix b/pkgs/by-name/li/libdbusmenu-gtk2/package.nix
new file mode 100644
index 000000000000..cbf826718328
--- /dev/null
+++ b/pkgs/by-name/li/libdbusmenu-gtk2/package.nix
@@ -0,0 +1,5 @@
+{
+  libdbusmenu,
+}:
+
+libdbusmenu.override { gtkVersion = "2"; }
diff --git a/pkgs/by-name/li/libdbusmenu-gtk3/package.nix b/pkgs/by-name/li/libdbusmenu-gtk3/package.nix
new file mode 100644
index 000000000000..0ce7ffdda98f
--- /dev/null
+++ b/pkgs/by-name/li/libdbusmenu-gtk3/package.nix
@@ -0,0 +1,5 @@
+{
+  libdbusmenu,
+}:
+
+libdbusmenu.override { gtkVersion = "3"; }
diff --git a/pkgs/by-name/li/libindicator-gtk2/package.nix b/pkgs/by-name/li/libindicator-gtk2/package.nix
new file mode 100644
index 000000000000..5330b0516d5f
--- /dev/null
+++ b/pkgs/by-name/li/libindicator-gtk2/package.nix
@@ -0,0 +1,5 @@
+{
+  libindicator,
+}:
+
+libindicator.override { gtkVersion = "2"; }
diff --git a/pkgs/by-name/li/libindicator-gtk3/package.nix b/pkgs/by-name/li/libindicator-gtk3/package.nix
new file mode 100644
index 000000000000..199d2b15a978
--- /dev/null
+++ b/pkgs/by-name/li/libindicator-gtk3/package.nix
@@ -0,0 +1,5 @@
+{
+  libindicator,
+}:
+
+libindicator.override { gtkVersion = "3"; }
diff --git a/pkgs/by-name/li/libjack2/package.nix b/pkgs/by-name/li/libjack2/package.nix
new file mode 100644
index 000000000000..de261903cde8
--- /dev/null
+++ b/pkgs/by-name/li/libjack2/package.nix
@@ -0,0 +1,5 @@
+{
+  jack2,
+}:
+
+jack2.override { prefix = "lib"; }
diff --git a/pkgs/by-name/li/libjpeg8/package.nix b/pkgs/by-name/li/libjpeg8/package.nix
new file mode 100644
index 000000000000..6c29dd2d900b
--- /dev/null
+++ b/pkgs/by-name/li/libjpeg8/package.nix
@@ -0,0 +1,5 @@
+{
+  libjpeg_turbo,
+}:
+
+libjpeg_turbo.override { enableJpeg8 = true; }
diff --git a/pkgs/by-name/li/libkrun-sev/package.nix b/pkgs/by-name/li/libkrun-sev/package.nix
new file mode 100644
index 000000000000..98347d4620e9
--- /dev/null
+++ b/pkgs/by-name/li/libkrun-sev/package.nix
@@ -0,0 +1,5 @@
+{
+  libkrun,
+}:
+
+libkrun.override { variant = "sev"; }
diff --git a/pkgs/by-name/li/libkrun-tdx/package.nix b/pkgs/by-name/li/libkrun-tdx/package.nix
new file mode 100644
index 000000000000..a01be449115a
--- /dev/null
+++ b/pkgs/by-name/li/libkrun-tdx/package.nix
@@ -0,0 +1,5 @@
+{
+  libkrun,
+}:
+
+libkrun.override { variant = "tdx"; }
diff --git a/pkgs/by-name/li/libnma-gtk4/package.nix b/pkgs/by-name/li/libnma-gtk4/package.nix
new file mode 100644
index 000000000000..e513ff465698
--- /dev/null
+++ b/pkgs/by-name/li/libnma-gtk4/package.nix
@@ -0,0 +1,5 @@
+{
+  libnma,
+}:
+
+libnma.override { withGtk4 = true; }
diff --git a/pkgs/by-name/li/libportal-gtk3/package.nix b/pkgs/by-name/li/libportal-gtk3/package.nix
new file mode 100644
index 000000000000..ed870ba27f59
--- /dev/null
+++ b/pkgs/by-name/li/libportal-gtk3/package.nix
@@ -0,0 +1,5 @@
+{
+  libportal,
+}:
+
+libportal.override { variant = "gtk3"; }
diff --git a/pkgs/by-name/li/libportal-gtk4/package.nix b/pkgs/by-name/li/libportal-gtk4/package.nix
new file mode 100644
index 000000000000..abf7679f8305
--- /dev/null
+++ b/pkgs/by-name/li/libportal-gtk4/package.nix
@@ -0,0 +1,5 @@
+{
+  libportal,
+}:
+
+libportal.override { variant = "gtk4"; }
diff --git a/pkgs/by-name/li/libportal-qt5/package.nix b/pkgs/by-name/li/libportal-qt5/package.nix
new file mode 100644
index 000000000000..e3f81e60285b
--- /dev/null
+++ b/pkgs/by-name/li/libportal-qt5/package.nix
@@ -0,0 +1,5 @@
+{
+  libportal,
+}:
+
+libportal.override { variant = "qt5"; }
diff --git a/pkgs/by-name/li/libportal-qt6/package.nix b/pkgs/by-name/li/libportal-qt6/package.nix
new file mode 100644
index 000000000000..f681d5765d1e
--- /dev/null
+++ b/pkgs/by-name/li/libportal-qt6/package.nix
@@ -0,0 +1,5 @@
+{
+  libportal,
+}:
+
+libportal.override { variant = "qt6"; }
diff --git a/pkgs/by-name/li/libubox-nossl/package.nix b/pkgs/by-name/li/libubox-nossl/package.nix
new file mode 100644
index 000000000000..eb6e2e1b00be
--- /dev/null
+++ b/pkgs/by-name/li/libubox-nossl/package.nix
@@ -0,0 +1,5 @@
+{
+  libubox,
+}:
+
+libubox.override { with_ustream_ssl = false; }
diff --git a/pkgs/by-name/li/libva/package.nix b/pkgs/by-name/li/libva/package.nix
new file mode 100644
index 000000000000..035590390426
--- /dev/null
+++ b/pkgs/by-name/li/libva/package.nix
@@ -0,0 +1,5 @@
+{
+  libva-minimal,
+}:
+
+libva-minimal.override { minimal = false; }
diff --git a/pkgs/by-name/li/libxc_7/package.nix b/pkgs/by-name/li/libxc_7/package.nix
new file mode 100644
index 000000000000..f602428cdeca
--- /dev/null
+++ b/pkgs/by-name/li/libxc_7/package.nix
@@ -0,0 +1,5 @@
+{
+  libxc,
+}:
+
+libxc.override { version = "7.0.0"; }
diff --git a/pkgs/by-name/li/libxcrypt-legacy/package.nix b/pkgs/by-name/li/libxcrypt-legacy/package.nix
new file mode 100644
index 000000000000..72a5866cd727
--- /dev/null
+++ b/pkgs/by-name/li/libxcrypt-legacy/package.nix
@@ -0,0 +1,5 @@
+{
+  libxcrypt,
+}:
+
+libxcrypt.override { enableHashes = "all"; }
diff --git a/pkgs/by-name/li/libzint/package.nix b/pkgs/by-name/li/libzint/package.nix
new file mode 100644
index 000000000000..945659c7b052
--- /dev/null
+++ b/pkgs/by-name/li/libzint/package.nix
@@ -0,0 +1,5 @@
+{
+  zint-qt,
+}:
+
+zint-qt.override { withGUI = false; }
diff --git a/pkgs/by-name/li/lightdm_qt/package.nix b/pkgs/by-name/li/lightdm_qt/package.nix
new file mode 100644
index 000000000000..115af642be49
--- /dev/null
+++ b/pkgs/by-name/li/lightdm_qt/package.nix
@@ -0,0 +1,5 @@
+{
+  lightdm,
+}:
+
+lightdm.override { withQt5 = true; }
diff --git a/pkgs/by-name/li/limine-full/package.nix b/pkgs/by-name/li/limine-full/package.nix
new file mode 100644
index 000000000000..a4211f3c04b8
--- /dev/null
+++ b/pkgs/by-name/li/limine-full/package.nix
@@ -0,0 +1,5 @@
+{
+  limine,
+}:
+
+limine.override { enableAll = true; }
diff --git a/pkgs/by-name/li/linux-router-without-wifi/package.nix b/pkgs/by-name/li/linux-router-without-wifi/package.nix
new file mode 100644
index 000000000000..1efbfa94d3be
--- /dev/null
+++ b/pkgs/by-name/li/linux-router-without-wifi/package.nix
@@ -0,0 +1,5 @@
+{
+  linux-router,
+}:
+
+linux-router.override { useWifiDependencies = false; }
diff --git a/pkgs/by-name/lk/lklWithFirewall/package.nix b/pkgs/by-name/lk/lklWithFirewall/package.nix
new file mode 100644
index 000000000000..5eed6740419e
--- /dev/null
+++ b/pkgs/by-name/lk/lklWithFirewall/package.nix
@@ -0,0 +1,5 @@
+{
+  lkl,
+}:
+
+lkl.override { firewallSupport = true; }
diff --git a/pkgs/by-name/ls/lshw-gui/package.nix b/pkgs/by-name/ls/lshw-gui/package.nix
new file mode 100644
index 000000000000..44eb00b27369
--- /dev/null
+++ b/pkgs/by-name/ls/lshw-gui/package.nix
@@ -0,0 +1,5 @@
+{
+  lshw,
+}:
+
+lshw.override { withGUI = true; }
diff --git a/pkgs/by-name/lu/luabind_luajit/package.nix b/pkgs/by-name/lu/luabind_luajit/package.nix
new file mode 100644
index 000000000000..8a4248d0f470
--- /dev/null
+++ b/pkgs/by-name/lu/luabind_luajit/package.nix
@@ -0,0 +1,6 @@
+{
+  luabind,
+  luajit,
+}:
+
+luabind.override { lua = luajit; }
diff --git a/pkgs/by-name/lu/luanti-client/package.nix b/pkgs/by-name/lu/luanti-client/package.nix
new file mode 100644
index 000000000000..1150f2d02ee0
--- /dev/null
+++ b/pkgs/by-name/lu/luanti-client/package.nix
@@ -0,0 +1,5 @@
+{
+  luanti,
+}:
+
+luanti.override { buildServer = false; }
diff --git a/pkgs/by-name/lu/luanti-server/package.nix b/pkgs/by-name/lu/luanti-server/package.nix
new file mode 100644
index 000000000000..02969e89c925
--- /dev/null
+++ b/pkgs/by-name/lu/luanti-server/package.nix
@@ -0,0 +1,5 @@
+{
+  luanti,
+}:
+
+luanti.override { buildClient = false; }
diff --git a/pkgs/by-name/ma/mariadb-embedded/package.nix b/pkgs/by-name/ma/mariadb-embedded/package.nix
new file mode 100644
index 000000000000..edbfd8167d1e
--- /dev/null
+++ b/pkgs/by-name/ma/mariadb-embedded/package.nix
@@ -0,0 +1,5 @@
+{
+  mariadb,
+}:
+
+mariadb.override { withEmbedded = true; }
diff --git a/pkgs/by-name/me/mercurialFull/package.nix b/pkgs/by-name/me/mercurialFull/package.nix
new file mode 100644
index 000000000000..ce859da4532c
--- /dev/null
+++ b/pkgs/by-name/me/mercurialFull/package.nix
@@ -0,0 +1,5 @@
+{
+  mercurial,
+}:
+
+mercurial.override { fullBuild = true; }
diff --git a/pkgs/by-name/mi/miniupnpd-nftables/package.nix b/pkgs/by-name/mi/miniupnpd-nftables/package.nix
new file mode 100644
index 000000000000..0f25837cdff4
--- /dev/null
+++ b/pkgs/by-name/mi/miniupnpd-nftables/package.nix
@@ -0,0 +1,5 @@
+{
+  miniupnpd,
+}:
+
+miniupnpd.override { firewall = "nftables"; }
diff --git a/pkgs/by-name/mk/mkShellNoCC/package.nix b/pkgs/by-name/mk/mkShellNoCC/package.nix
new file mode 100644
index 000000000000..d8a05c430686
--- /dev/null
+++ b/pkgs/by-name/mk/mkShellNoCC/package.nix
@@ -0,0 +1,6 @@
+{
+  mkShell,
+  stdenvNoCC,
+}:
+
+mkShell.override { stdenv = stdenvNoCC; }
diff --git a/pkgs/by-name/mk/mkosi-full/package.nix b/pkgs/by-name/mk/mkosi-full/package.nix
new file mode 100644
index 000000000000..489d1b7147fa
--- /dev/null
+++ b/pkgs/by-name/mk/mkosi-full/package.nix
@@ -0,0 +1,5 @@
+{
+  mkosi,
+}:
+
+mkosi.override { withQemu = true; }
diff --git a/pkgs/by-name/mt/mtr-gui/package.nix b/pkgs/by-name/mt/mtr-gui/package.nix
new file mode 100644
index 000000000000..341a5c9c6ffb
--- /dev/null
+++ b/pkgs/by-name/mt/mtr-gui/package.nix
@@ -0,0 +1,5 @@
+{
+  mtr,
+}:
+
+mtr.override { withGtk = true; }
diff --git a/pkgs/by-name/ne/nest-mpi/package.nix b/pkgs/by-name/ne/nest-mpi/package.nix
new file mode 100644
index 000000000000..de8fe3c01a71
--- /dev/null
+++ b/pkgs/by-name/ne/nest-mpi/package.nix
@@ -0,0 +1,5 @@
+{
+  nest,
+}:
+
+nest.override { withMpi = true; }
diff --git a/pkgs/by-name/ne/neuron-mpi/package.nix b/pkgs/by-name/ne/neuron-mpi/package.nix
new file mode 100644
index 000000000000..aaf44d7d8a24
--- /dev/null
+++ b/pkgs/by-name/ne/neuron-mpi/package.nix
@@ -0,0 +1,5 @@
+{
+  neuron,
+}:
+
+neuron.override { useMpi = true; }
diff --git a/pkgs/by-name/ni/nix-info-tested/package.nix b/pkgs/by-name/ni/nix-info-tested/package.nix
new file mode 100644
index 000000000000..dadaa55a74a4
--- /dev/null
+++ b/pkgs/by-name/ni/nix-info-tested/package.nix
@@ -0,0 +1,5 @@
+{
+  nix-info,
+}:
+
+nix-info.override { doCheck = true; }
diff --git a/pkgs/by-name/nv/nv-codec-headers-10/package.nix b/pkgs/by-name/nv/nv-codec-headers-10/package.nix
new file mode 100644
index 000000000000..d3ab90b4fd93
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers-10/package.nix
@@ -0,0 +1,5 @@
+{
+  nv-codec-headers,
+}:
+
+nv-codec-headers.override { majorVersion = "10"; }
diff --git a/pkgs/by-name/nv/nv-codec-headers-11/package.nix b/pkgs/by-name/nv/nv-codec-headers-11/package.nix
new file mode 100644
index 000000000000..c730e0f4d6de
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers-11/package.nix
@@ -0,0 +1,5 @@
+{
+  nv-codec-headers,
+}:
+
+nv-codec-headers.override { majorVersion = "11"; }
diff --git a/pkgs/by-name/nv/nv-codec-headers-12/package.nix b/pkgs/by-name/nv/nv-codec-headers-12/package.nix
new file mode 100644
index 000000000000..166e96084fca
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers-12/package.nix
@@ -0,0 +1,5 @@
+{
+  nv-codec-headers,
+}:
+
+nv-codec-headers.override { majorVersion = "12"; }
diff --git a/pkgs/by-name/nv/nv-codec-headers-9/package.nix b/pkgs/by-name/nv/nv-codec-headers-9/package.nix
new file mode 100644
index 000000000000..6fb43c3d2a5c
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers-9/package.nix
@@ -0,0 +1,5 @@
+{
+  nv-codec-headers,
+}:
+
+nv-codec-headers.override { majorVersion = "9"; }
diff --git a/pkgs/by-name/op/open-vm-tools-headless/package.nix b/pkgs/by-name/op/open-vm-tools-headless/package.nix
new file mode 100644
index 000000000000..0a77560dd94b
--- /dev/null
+++ b/pkgs/by-name/op/open-vm-tools-headless/package.nix
@@ -0,0 +1,5 @@
+{
+  open-vm-tools,
+}:
+
+open-vm-tools.override { withX = false; }
diff --git a/pkgs/by-name/op/openblasCompat/package.nix b/pkgs/by-name/op/openblasCompat/package.nix
new file mode 100644
index 000000000000..1ee1fb2f9c9a
--- /dev/null
+++ b/pkgs/by-name/op/openblasCompat/package.nix
@@ -0,0 +1,5 @@
+{
+  openblas,
+}:
+
+openblas.override { blas64 = false; }
diff --git a/pkgs/by-name/op/opensplatWithCuda/package.nix b/pkgs/by-name/op/opensplatWithCuda/package.nix
new file mode 100644
index 000000000000..72ad1525887f
--- /dev/null
+++ b/pkgs/by-name/op/opensplatWithCuda/package.nix
@@ -0,0 +1,5 @@
+{
+  opensplat,
+}:
+
+opensplat.override { cudaSupport = true; }
diff --git a/pkgs/by-name/op/opensplatWithRocm/package.nix b/pkgs/by-name/op/opensplatWithRocm/package.nix
new file mode 100644
index 000000000000..ca1d5f15760e
--- /dev/null
+++ b/pkgs/by-name/op/opensplatWithRocm/package.nix
@@ -0,0 +1,5 @@
+{
+  opensplat,
+}:
+
+opensplat.override { rocmSupport = true; }
diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
new file mode 100644
index 000000000000..f244e572afdb
--- /dev/null
+++ b/pkgs/by-name/op/ophcrack-cli/package.nix
@@ -0,0 +1,5 @@
+{
+  ophcrack,
+}:
+
+ophcrack.override { enableGui = false; }
diff --git a/pkgs/by-name/op/opnplug/package.nix b/pkgs/by-name/op/opnplug/package.nix
new file mode 100644
index 000000000000..8a443dc82454
--- /dev/null
+++ b/pkgs/by-name/op/opnplug/package.nix
@@ -0,0 +1,5 @@
+{
+  adlplug,
+}:
+
+adlplug.override { type = "OPN"; }
diff --git a/pkgs/by-name/p4/p4est-dbg/package.nix b/pkgs/by-name/p4/p4est-dbg/package.nix
new file mode 100644
index 000000000000..6310f9d56851
--- /dev/null
+++ b/pkgs/by-name/p4/p4est-dbg/package.nix
@@ -0,0 +1,5 @@
+{
+  p4est,
+}:
+
+p4est.override { debug = true; }
diff --git a/pkgs/by-name/p4/p4est-sc-dbg/package.nix b/pkgs/by-name/p4/p4est-sc-dbg/package.nix
new file mode 100644
index 000000000000..28ed064cce03
--- /dev/null
+++ b/pkgs/by-name/p4/p4est-sc-dbg/package.nix
@@ -0,0 +1,5 @@
+{
+  p4est-sc,
+}:
+
+p4est-sc.override { debug = true; }
diff --git a/pkgs/by-name/pc/pcre-cpp/package.nix b/pkgs/by-name/pc/pcre-cpp/package.nix
new file mode 100644
index 000000000000..a74861d75ba4
--- /dev/null
+++ b/pkgs/by-name/pc/pcre-cpp/package.nix
@@ -0,0 +1,5 @@
+{
+  pcre,
+}:
+
+pcre.override { variant = "cpp"; }
diff --git a/pkgs/by-name/pd/pdfium-binaries-v8/package.nix b/pkgs/by-name/pd/pdfium-binaries-v8/package.nix
new file mode 100644
index 000000000000..7cb19d09770d
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium-binaries-v8/package.nix
@@ -0,0 +1,5 @@
+{
+  pdfium-binaries,
+}:
+
+pdfium-binaries.override { withV8 = true; }
diff --git a/pkgs/by-name/pg/pgadmin4-desktopmode/package.nix b/pkgs/by-name/pg/pgadmin4-desktopmode/package.nix
new file mode 100644
index 000000000000..c9024b276b07
--- /dev/null
+++ b/pkgs/by-name/pg/pgadmin4-desktopmode/package.nix
@@ -0,0 +1,5 @@
+{
+  pgadmin4,
+}:
+
+pgadmin4.override { server-mode = false; }
diff --git a/pkgs/by-name/pi/pinegrow6/package.nix b/pkgs/by-name/pi/pinegrow6/package.nix
new file mode 100644
index 000000000000..f192dbc876e0
--- /dev/null
+++ b/pkgs/by-name/pi/pinegrow6/package.nix
@@ -0,0 +1,5 @@
+{
+  pinegrow,
+}:
+
+pinegrow.override { pinegrowVersion = "6"; }
diff --git a/pkgs/by-name/pm/pmars-x11/package.nix b/pkgs/by-name/pm/pmars-x11/package.nix
new file mode 100644
index 000000000000..e3d06bc7fa2b
--- /dev/null
+++ b/pkgs/by-name/pm/pmars-x11/package.nix
@@ -0,0 +1,5 @@
+{
+  pmars,
+}:
+
+pmars.override { enableXwinGraphics = true; }
diff --git a/pkgs/by-name/po/pokerth-server/package.nix b/pkgs/by-name/po/pokerth-server/package.nix
new file mode 100644
index 000000000000..b108ff904f24
--- /dev/null
+++ b/pkgs/by-name/po/pokerth-server/package.nix
@@ -0,0 +1,5 @@
+{
+  pokerth,
+}:
+
+pokerth.override { target = "server"; }
diff --git a/pkgs/by-name/qb/qbittorrent-enhanced-nox/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced-nox/package.nix
new file mode 100644
index 000000000000..9a005ecdf755
--- /dev/null
+++ b/pkgs/by-name/qb/qbittorrent-enhanced-nox/package.nix
@@ -0,0 +1,5 @@
+{
+  qbittorrent-enhanced,
+}:
+
+qbittorrent-enhanced.override { guiSupport = false; }
diff --git a/pkgs/by-name/qb/qbittorrent-nox/package.nix b/pkgs/by-name/qb/qbittorrent-nox/package.nix
new file mode 100644
index 000000000000..022adc326895
--- /dev/null
+++ b/pkgs/by-name/qb/qbittorrent-nox/package.nix
@@ -0,0 +1,5 @@
+{
+  qbittorrent,
+}:
+
+qbittorrent.override { guiSupport = false; }
diff --git a/pkgs/by-name/qm/qmplay2-qt5/package.nix b/pkgs/by-name/qm/qmplay2-qt5/package.nix
new file mode 100644
index 000000000000..0846b0853282
--- /dev/null
+++ b/pkgs/by-name/qm/qmplay2-qt5/package.nix
@@ -0,0 +1,5 @@
+{
+  qmplay2,
+}:
+
+qmplay2.override { qtVersion = "5"; }
diff --git a/pkgs/by-name/qm/qmplay2-qt6/package.nix b/pkgs/by-name/qm/qmplay2-qt6/package.nix
new file mode 100644
index 000000000000..2df9d2b39442
--- /dev/null
+++ b/pkgs/by-name/qm/qmplay2-qt6/package.nix
@@ -0,0 +1,5 @@
+{
+  qmplay2,
+}:
+
+qmplay2.override { qtVersion = "6"; }
diff --git a/pkgs/by-name/ra/raxml-mpi/package.nix b/pkgs/by-name/ra/raxml-mpi/package.nix
new file mode 100644
index 000000000000..4e8e6a3a3430
--- /dev/null
+++ b/pkgs/by-name/ra/raxml-mpi/package.nix
@@ -0,0 +1,5 @@
+{
+  raxml,
+}:
+
+raxml.override { useMpi = true; }
diff --git a/pkgs/by-name/re/recoll-nox/package.nix b/pkgs/by-name/re/recoll-nox/package.nix
new file mode 100644
index 000000000000..d4e089e7a1e4
--- /dev/null
+++ b/pkgs/by-name/re/recoll-nox/package.nix
@@ -0,0 +1,5 @@
+{
+  recoll,
+}:
+
+recoll.override { withGui = false; }
diff --git a/pkgs/by-name/rs/rstudio-server/package.nix b/pkgs/by-name/rs/rstudio-server/package.nix
new file mode 100644
index 000000000000..9c1473f57ecd
--- /dev/null
+++ b/pkgs/by-name/rs/rstudio-server/package.nix
@@ -0,0 +1,5 @@
+{
+  rstudio,
+}:
+
+rstudio.override { server = true; }
diff --git a/pkgs/by-name/rs/rstudioServerWrapper/package.nix b/pkgs/by-name/rs/rstudioServerWrapper/package.nix
new file mode 100644
index 000000000000..186b944743fe
--- /dev/null
+++ b/pkgs/by-name/rs/rstudioServerWrapper/package.nix
@@ -0,0 +1,6 @@
+{
+  rstudioWrapper,
+  rstudio-server,
+}:
+
+rstudioWrapper.override { rstudio = rstudio-server; }
diff --git a/pkgs/by-name/ru/rust-jemalloc-sys-unprefixed/package.nix b/pkgs/by-name/ru/rust-jemalloc-sys-unprefixed/package.nix
new file mode 100644
index 000000000000..75f6673c1fb8
--- /dev/null
+++ b/pkgs/by-name/ru/rust-jemalloc-sys-unprefixed/package.nix
@@ -0,0 +1,5 @@
+{
+  rust-jemalloc-sys,
+}:
+
+rust-jemalloc-sys.override { unprefixed = true; }
diff --git a/pkgs/by-name/ru/rusty-psn-gui/package.nix b/pkgs/by-name/ru/rusty-psn-gui/package.nix
new file mode 100644
index 000000000000..d456ea2045e9
--- /dev/null
+++ b/pkgs/by-name/ru/rusty-psn-gui/package.nix
@@ -0,0 +1,5 @@
+{
+  rusty-psn,
+}:
+
+rusty-psn.override { withGui = true; }
diff --git a/pkgs/by-name/se/seabios-coreboot/package.nix b/pkgs/by-name/se/seabios-coreboot/package.nix
new file mode 100644
index 000000000000..e09021f784b9
--- /dev/null
+++ b/pkgs/by-name/se/seabios-coreboot/package.nix
@@ -0,0 +1,5 @@
+{
+  seabios,
+}:
+
+seabios.override { ___build-type = "coreboot"; }
diff --git a/pkgs/by-name/se/seabios-csm/package.nix b/pkgs/by-name/se/seabios-csm/package.nix
new file mode 100644
index 000000000000..bbbbd41de107
--- /dev/null
+++ b/pkgs/by-name/se/seabios-csm/package.nix
@@ -0,0 +1,5 @@
+{
+  seabios,
+}:
+
+seabios.override { ___build-type = "csm"; }
diff --git a/pkgs/by-name/se/seabios-qemu/package.nix b/pkgs/by-name/se/seabios-qemu/package.nix
new file mode 100644
index 000000000000..588834a357ba
--- /dev/null
+++ b/pkgs/by-name/se/seabios-qemu/package.nix
@@ -0,0 +1,5 @@
+{
+  seabios,
+}:
+
+seabios.override { ___build-type = "qemu"; }
diff --git a/pkgs/by-name/st/strongswanNM/package.nix b/pkgs/by-name/st/strongswanNM/package.nix
new file mode 100644
index 000000000000..96989006eb05
--- /dev/null
+++ b/pkgs/by-name/st/strongswanNM/package.nix
@@ -0,0 +1,5 @@
+{
+  strongswan,
+}:
+
+strongswan.override { enableNetworkManager = true; }
diff --git a/pkgs/by-name/st/strongswanTNC/package.nix b/pkgs/by-name/st/strongswanTNC/package.nix
new file mode 100644
index 000000000000..e367bd0627f8
--- /dev/null
+++ b/pkgs/by-name/st/strongswanTNC/package.nix
@@ -0,0 +1,5 @@
+{
+  strongswan,
+}:
+
+strongswan.override { enableTNC = true; }
diff --git a/pkgs/by-name/st/strongswanTPM/package.nix b/pkgs/by-name/st/strongswanTPM/package.nix
new file mode 100644
index 000000000000..8b1b9454f4f6
--- /dev/null
+++ b/pkgs/by-name/st/strongswanTPM/package.nix
@@ -0,0 +1,5 @@
+{
+  strongswan,
+}:
+
+strongswan.override { enableTPM2 = true; }
diff --git a/pkgs/by-name/su/supercollider_scel/package.nix b/pkgs/by-name/su/supercollider_scel/package.nix
new file mode 100644
index 000000000000..c4b0a0ca98ee
--- /dev/null
+++ b/pkgs/by-name/su/supercollider_scel/package.nix
@@ -0,0 +1,5 @@
+{
+  supercollider,
+}:
+
+supercollider.override { useSCEL = true; }
diff --git a/pkgs/by-name/sw/swi-prolog-gui/package.nix b/pkgs/by-name/sw/swi-prolog-gui/package.nix
new file mode 100644
index 000000000000..c13bc7bdccd4
--- /dev/null
+++ b/pkgs/by-name/sw/swi-prolog-gui/package.nix
@@ -0,0 +1,5 @@
+{
+  swi-prolog,
+}:
+
+swi-prolog.override { withGui = true; }
diff --git a/pkgs/by-name/sy/synergyWithoutGUI/package.nix b/pkgs/by-name/sy/synergyWithoutGUI/package.nix
new file mode 100644
index 000000000000..ae6a98520243
--- /dev/null
+++ b/pkgs/by-name/sy/synergyWithoutGUI/package.nix
@@ -0,0 +1,5 @@
+{
+  synergy,
+}:
+
+synergy.override { withGUI = false; }
diff --git a/pkgs/by-name/te/teeworlds-server/package.nix b/pkgs/by-name/te/teeworlds-server/package.nix
new file mode 100644
index 000000000000..41fea49d1be3
--- /dev/null
+++ b/pkgs/by-name/te/teeworlds-server/package.nix
@@ -0,0 +1,5 @@
+{
+  teeworlds,
+}:
+
+teeworlds.override { buildClient = false; }
diff --git a/pkgs/by-name/te/testdisk-qt/package.nix b/pkgs/by-name/te/testdisk-qt/package.nix
new file mode 100644
index 000000000000..ec38249d6a89
--- /dev/null
+++ b/pkgs/by-name/te/testdisk-qt/package.nix
@@ -0,0 +1,5 @@
+{
+  testdisk,
+}:
+
+testdisk.override { enableQt = true; }
diff --git a/pkgs/by-name/te/texinfoInteractive/package.nix b/pkgs/by-name/te/texinfoInteractive/package.nix
new file mode 100644
index 000000000000..e94a6944dfe8
--- /dev/null
+++ b/pkgs/by-name/te/texinfoInteractive/package.nix
@@ -0,0 +1,5 @@
+{
+  texinfo,
+}:
+
+texinfo.override { interactive = true; }
diff --git a/pkgs/by-name/tr/trackma-curses/package.nix b/pkgs/by-name/tr/trackma-curses/package.nix
new file mode 100644
index 000000000000..56cca8ed4980
--- /dev/null
+++ b/pkgs/by-name/tr/trackma-curses/package.nix
@@ -0,0 +1,5 @@
+{
+  trackma,
+}:
+
+trackma.override { withCurses = true; }
diff --git a/pkgs/by-name/tr/trackma-gtk/package.nix b/pkgs/by-name/tr/trackma-gtk/package.nix
new file mode 100644
index 000000000000..6db94e97800b
--- /dev/null
+++ b/pkgs/by-name/tr/trackma-gtk/package.nix
@@ -0,0 +1,5 @@
+{
+  trackma,
+}:
+
+trackma.override { withGTK = true; }
diff --git a/pkgs/by-name/tr/trackma-qt/package.nix b/pkgs/by-name/tr/trackma-qt/package.nix
new file mode 100644
index 000000000000..870ac418f018
--- /dev/null
+++ b/pkgs/by-name/tr/trackma-qt/package.nix
@@ -0,0 +1,5 @@
+{
+  trackma,
+}:
+
+trackma.override { withQT = true; }
diff --git a/pkgs/by-name/tr/trilinos-mpi/package.nix b/pkgs/by-name/tr/trilinos-mpi/package.nix
new file mode 100644
index 000000000000..3f6484185012
--- /dev/null
+++ b/pkgs/by-name/tr/trilinos-mpi/package.nix
@@ -0,0 +1,5 @@
+{
+  trilinos,
+}:
+
+trilinos.override { withMPI = true; }
diff --git a/pkgs/by-name/tr/truecrack-cuda/package.nix b/pkgs/by-name/tr/truecrack-cuda/package.nix
new file mode 100644
index 000000000000..9b47ab9600ce
--- /dev/null
+++ b/pkgs/by-name/tr/truecrack-cuda/package.nix
@@ -0,0 +1,5 @@
+{
+  truecrack,
+}:
+
+truecrack.override { cudaSupport = true; }
diff --git a/pkgs/by-name/tt/ttfautohint-nox/package.nix b/pkgs/by-name/tt/ttfautohint-nox/package.nix
new file mode 100644
index 000000000000..f61fcbae87b0
--- /dev/null
+++ b/pkgs/by-name/tt/ttfautohint-nox/package.nix
@@ -0,0 +1,5 @@
+{
+  ttfautohint,
+}:
+
+ttfautohint.override { enableGUI = false; }
diff --git a/pkgs/by-name/uu/uutils-coreutils-noprefix/package.nix b/pkgs/by-name/uu/uutils-coreutils-noprefix/package.nix
new file mode 100644
index 000000000000..ce31e954e423
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-coreutils-noprefix/package.nix
@@ -0,0 +1,5 @@
+{
+  uutils-coreutils,
+}:
+
+uutils-coreutils.override { prefix = null; }
diff --git a/pkgs/by-name/va/vanillara/package.nix b/pkgs/by-name/va/vanillara/package.nix
new file mode 100644
index 000000000000..286710569b82
--- /dev/null
+++ b/pkgs/by-name/va/vanillara/package.nix
@@ -0,0 +1,5 @@
+{
+  vanillatd,
+}:
+
+vanillatd.override { appName = "vanillara"; }
diff --git a/pkgs/by-name/va/vaultwarden-mysql/package.nix b/pkgs/by-name/va/vaultwarden-mysql/package.nix
new file mode 100644
index 000000000000..5141296b8d84
--- /dev/null
+++ b/pkgs/by-name/va/vaultwarden-mysql/package.nix
@@ -0,0 +1,5 @@
+{
+  vaultwarden,
+}:
+
+vaultwarden.override { dbBackend = "mysql"; }
diff --git a/pkgs/by-name/va/vaultwarden-postgresql/package.nix b/pkgs/by-name/va/vaultwarden-postgresql/package.nix
new file mode 100644
index 000000000000..cedbaa1c890c
--- /dev/null
+++ b/pkgs/by-name/va/vaultwarden-postgresql/package.nix
@@ -0,0 +1,5 @@
+{
+  vaultwarden,
+}:
+
+vaultwarden.override { dbBackend = "postgresql"; }
diff --git a/pkgs/by-name/vc/vcpkg-tool-unwrapped/package.nix b/pkgs/by-name/vc/vcpkg-tool-unwrapped/package.nix
new file mode 100644
index 000000000000..cd608e396f84
--- /dev/null
+++ b/pkgs/by-name/vc/vcpkg-tool-unwrapped/package.nix
@@ -0,0 +1,5 @@
+{
+  vcpkg-tool,
+}:
+
+vcpkg-tool.override { doWrap = false; }
diff --git a/pkgs/by-name/vl/vlc-bin-universal/package.nix b/pkgs/by-name/vl/vlc-bin-universal/package.nix
new file mode 100644
index 000000000000..6f3480966966
--- /dev/null
+++ b/pkgs/by-name/vl/vlc-bin-universal/package.nix
@@ -0,0 +1,5 @@
+{
+  vlc-bin,
+}:
+
+vlc-bin.override { variant = "universal"; }
diff --git a/pkgs/by-name/vt/vtkWithQt6/package.nix b/pkgs/by-name/vt/vtkWithQt6/package.nix
new file mode 100644
index 000000000000..0f915e8de84d
--- /dev/null
+++ b/pkgs/by-name/vt/vtkWithQt6/package.nix
@@ -0,0 +1,5 @@
+{
+  vtk,
+}:
+
+vtk.override { withQt6 = true; }
diff --git a/pkgs/by-name/wa/waydroid-nftables/package.nix b/pkgs/by-name/wa/waydroid-nftables/package.nix
new file mode 100644
index 000000000000..1cabc3081a28
--- /dev/null
+++ b/pkgs/by-name/wa/waydroid-nftables/package.nix
@@ -0,0 +1,5 @@
+{
+  waydroid,
+}:
+
+waydroid.override { withNftables = true; }
diff --git a/pkgs/by-name/wi/wireshark-cli/package.nix b/pkgs/by-name/wi/wireshark-cli/package.nix
new file mode 100644
index 000000000000..c8327e25e38b
--- /dev/null
+++ b/pkgs/by-name/wi/wireshark-cli/package.nix
@@ -0,0 +1,5 @@
+{
+  wireshark,
+}:
+
+wireshark.override { withQt = false; }
diff --git a/pkgs/by-name/xg/xgboostWithCuda/package.nix b/pkgs/by-name/xg/xgboostWithCuda/package.nix
new file mode 100644
index 000000000000..e47e4c47b376
--- /dev/null
+++ b/pkgs/by-name/xg/xgboostWithCuda/package.nix
@@ -0,0 +1,5 @@
+{
+  xgboost,
+}:
+
+xgboost.override { cudaSupport = true; }
diff --git a/pkgs/by-name/ya/yarn-berry_3/package.nix b/pkgs/by-name/ya/yarn-berry_3/package.nix
new file mode 100644
index 000000000000..2f3d81a44940
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry_3/package.nix
@@ -0,0 +1,5 @@
+{
+  yarn-berry,
+}:
+
+yarn-berry.override { berryVersion = 3; }
diff --git a/pkgs/by-name/ya/yarn-berry_4/package.nix b/pkgs/by-name/ya/yarn-berry_4/package.nix
new file mode 100644
index 000000000000..757a8f30f82d
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry_4/package.nix
@@ -0,0 +1,5 @@
+{
+  yarn-berry,
+}:
+
+yarn-berry.override { berryVersion = 4; }
diff --git a/pkgs/by-name/za/zap-chip-gui/package.nix b/pkgs/by-name/za/zap-chip-gui/package.nix
new file mode 100644
index 000000000000..2566eadc7206
--- /dev/null
+++ b/pkgs/by-name/za/zap-chip-gui/package.nix
@@ -0,0 +1,5 @@
+{
+  zap-chip,
+}:
+
+zap-chip.override { withGui = true; }
diff --git a/pkgs/by-name/ze/zeroc-ice-cpp11/package.nix b/pkgs/by-name/ze/zeroc-ice-cpp11/package.nix
new file mode 100644
index 000000000000..c288e32b652b
--- /dev/null
+++ b/pkgs/by-name/ze/zeroc-ice-cpp11/package.nix
@@ -0,0 +1,5 @@
+{
+  zeroc-ice,
+}:
+
+zeroc-ice.override { cpp11 = true; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bed7cc349ca..fbffc6944a44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -298,8 +298,6 @@ with pkgs;
 
   appimageTools = callPackage ../build-support/appimage { };
 
-  appimageupdate-qt = appimageupdate.override { withQtUI = true; };
-
   stripJavaArchivesHook = makeSetupHook {
     name = "strip-java-archives-hook";
     propagatedBuildInputs = [ strip-nondeterminism ];
@@ -369,10 +367,6 @@ with pkgs;
 
   buildLakePackage = callPackage ../build-support/lake { };
 
-  cameractrls-gtk4 = cameractrls.override { withGtk = 4; };
-
-  cameractrls-gtk3 = cameractrls.override { withGtk = 3; };
-
   cgal_5 = callPackage ../by-name/cg/cgal/5.nix { };
 
   checkpointBuildTools = callPackage ../build-support/checkpoint-build.nix { };
@@ -409,8 +403,6 @@ with pkgs;
 
   inherit (gridlock) nyarr;
 
-  lshw-gui = lshw.override { withGUI = true; };
-
   kdePackages = callPackage ../kde { };
 
   buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
@@ -815,7 +807,6 @@ with pkgs;
   mkBinaryCache = callPackage ../build-support/binary-cache { };
 
   mkShell = callPackage ../build-support/mkshell { };
-  mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
 
   nixBufferBuilders = import ../applications/editors/emacs/build-support/buffer.nix {
     inherit lib writeText;
@@ -1031,14 +1022,10 @@ with pkgs;
 
   ### TOOLS
 
-  _7zz-rar = _7zz.override { enableUnfree = true; };
-
   acquire = with python3Packages; toPythonApplication acquire;
 
   actdiag = with python3.pkgs; toPythonApplication actdiag;
 
-  opnplug = adlplug.override { type = "OPN"; };
-
   aflplusplus = callPackage ../tools/security/aflplusplus { wine = null; };
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
@@ -1050,9 +1037,6 @@ with pkgs;
     akkuPackages
     ;
 
-  alice-tools-qt5 = alice-tools.override { withQt5 = true; };
-  alice-tools-qt6 = alice-tools.override { withQt6 = true; };
-
   auditwheel = with python3Packages; toPythonApplication auditwheel;
 
   btrsync = with python3Packages; toPythonApplication btrsync;
@@ -1076,19 +1060,11 @@ with pkgs;
     crate = "api";
   };
 
-  htop-vim = htop.override { withVimKeys = true; };
-
   inherit (callPackages ../tools/networking/iroh/default.nix { })
     iroh-relay
     iroh-dns-server
     ;
 
-  kanata-with-cmd = kanata.override { withCmd = true; };
-
-  linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
-
-  mkosi-full = mkosi.override { withQemu = true; };
-
   openbugs = pkgsi686Linux.callPackage ../applications/science/machine-learning/openbugs { };
 
   openusd = python3Packages.openusd.override {
@@ -1123,8 +1099,6 @@ with pkgs;
 
   vprof = with python3Packages; toPythonApplication vprof;
 
-  waydroid-nftables = waydroid.override { withNftables = true; };
-
   winbox = winbox4;
 
   ### APPLICATIONS/VERSION-MANAGEMENT
@@ -1232,9 +1206,6 @@ with pkgs;
     else
       throw "Don't know 32-bit platform for cross from: ${stdenv.hostPlatform.stdenv}";
 
-  fceux-qt5 = fceux.override { ___qtVersion = "5"; };
-  fceux-qt6 = fceux.override { ___qtVersion = "6"; };
-
   kega-fusion = pkgsi686Linux.callPackage ../applications/emulators/kega-fusion { };
 
   mame-tools = lib.addMetaAttrs {
@@ -1367,10 +1338,6 @@ with pkgs;
     };
   };
 
-  arduino = arduino-core.override { withGui = true; };
-
-  arpack-mpi = arpack.override { useMpi = true; };
-
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
   autoflake = with python3.pkgs; toPythonApplication autoflake;
@@ -1395,8 +1362,6 @@ with pkgs;
     else
       throw "freshBootstrapTools: unknown hostPlatform ${stdenv.hostPlatform.config}";
 
-  crystfel-headless = crystfel.override { withGui = false; };
-
   inherit (callPackages ../tools/security/bitwarden-directory-connector { })
     bitwarden-directory-connector-cli
     bitwarden-directory-connector
@@ -1440,8 +1405,6 @@ with pkgs;
 
   foxdot = with python3Packages; toPythonApplication foxdot;
 
-  fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
-
   gams = callPackage ../tools/misc/gams (config.gams or { });
 
   gancioPlugins = recurseIntoAttrs (callPackage ../by-name/ga/gancio/plugins.nix { });
@@ -1452,8 +1415,6 @@ with pkgs;
 
   glm_1_0_1 = callPackage ../by-name/gl/glm/1_0_1.nix { };
 
-  go2tv-lite = go2tv.override { withGui = false; };
-
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
   hwi = with python3Packages; toPythonApplication hwi;
@@ -1534,11 +1495,6 @@ with pkgs;
 
   blockdiag = with python3Packages; toPythonApplication blockdiag;
 
-  bogofilter-sqlite = bogofilter.override { database = sqlite; };
-  bogofilter-db = bogofilter.override { database = db; };
-
-  bozohttpd-minimal = bozohttpd.override { minimal = true; };
-
   cabal2nix-unwrapped = haskell.lib.compose.justStaticExecutables (
     haskellPackages.generateOptparseApplicativeCompletions [ "cabal2nix" ] haskellPackages.cabal2nix
   );
@@ -1659,8 +1615,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  dblatexFull = dblatex.override { enableAllFeatures = true; };
-
   latex2mathml = with python3Packages; toPythonApplication latex2mathml;
 
   pgf = pgf2;
@@ -1767,10 +1721,6 @@ with pkgs;
 
   nltk-data = recurseIntoAttrs (callPackage ../tools/text/nltk-data { });
 
-  seabios-coreboot = seabios.override { ___build-type = "coreboot"; };
-  seabios-csm = seabios.override { ___build-type = "csm"; };
-  seabios-qemu = seabios.override { ___build-type = "qemu"; };
-
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
   nodepy-runtime = with python3.pkgs; toPythonApplication nodepy-runtime;
@@ -1837,8 +1787,6 @@ with pkgs;
 
   bzip2 = callPackage ../tools/compression/bzip2 { };
 
-  davix-copy = davix.override { enableThirdPartyCopy = true; };
-
   libceph = ceph.lib;
   ceph-client = ceph.client;
   ceph-dev = ceph;
@@ -1849,8 +1797,6 @@ with pkgs;
     ;
   citrix_workspace = citrix_workspace_26_01_0;
 
-  colord-gtk4 = colord-gtk.override { withGtk4 = true; };
-
   connmanFull = connman.override {
     # TODO: Why is this in `connmanFull` and not the default build? See TODO in
     # nixos/modules/services/networking/connman.nix (near the assertions)
@@ -2065,8 +2011,6 @@ with pkgs;
 
   uusi = haskell.lib.compose.justStaticExecutables haskellPackages.uusi;
 
-  uutils-coreutils-noprefix = uutils-coreutils.override { prefix = null; };
-
   xkcdpass = with python3Packages; toPythonApplication xkcdpass;
 
   zonemaster-cli = perlPackages.ZonemasterCLI;
@@ -2156,8 +2100,6 @@ with pkgs;
   };
   gawkextlib = callPackage ../tools/text/gawk/gawkextlib.nix { };
 
-  gawkInteractive = gawk.override { interactive = true; };
-
   gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
 
   gitlab-ee = callPackage ../by-name/gi/gitlab/package.nix {
@@ -2256,8 +2198,6 @@ with pkgs;
 
   google-compute-engine = with python3.pkgs; toPythonApplication google-compute-engine;
 
-  gparted-full = gparted.override { withAllTools = true; };
-
   gdown = with python3Packages; toPythonApplication gdown;
 
   gpt4all-cuda = gpt4all.override {
@@ -2315,10 +2255,6 @@ with pkgs;
     cppSupport = false;
   };
 
-  hdf5-cpp = hdf5.override { cppSupport = true; };
-
-  hdf5-fortran = hdf5.override { fortranSupport = true; };
-
   hdf5-fortran-mpi = hdf5.override {
     fortranSupport = true;
     mpiSupport = true;
@@ -2451,8 +2387,6 @@ with pkgs;
     inherit (darwin) sigtool;
   };
 
-  limine-full = limine.override { enableAll = true; };
-
   logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
     # https://www.elastic.co/support/matrix#logstash-and-jvm
     jre = jdk11_headless;
@@ -2466,8 +2400,6 @@ with pkgs;
 
   logstash-contrib = callPackage ../tools/misc/logstash/contrib.nix { };
 
-  lagrange-tui = lagrange.override { enableTUI = true; };
-
   kzipmix = pkgsi686Linux.callPackage ../tools/compression/kzipmix { };
 
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
@@ -2606,11 +2538,6 @@ with pkgs;
     eri3PureSh = false;
   };
 
-  libportal-gtk3 = libportal.override { variant = "gtk3"; };
-  libportal-gtk4 = libportal.override { variant = "gtk4"; };
-  libportal-qt5 = libportal.override { variant = "qt5"; };
-  libportal-qt6 = libportal.override { variant = "qt6"; };
-
   licensee = callPackage ../tools/package-management/licensee { };
 
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
@@ -2627,8 +2554,6 @@ with pkgs;
 
   mcstatus = with python3Packages; toPythonApplication mcstatus;
 
-  miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
-
   mir-qualia = callPackage ../tools/text/mir-qualia {
     pythonPackages = python3Packages;
   };
@@ -2649,8 +2574,6 @@ with pkgs;
 
   metasploit = callPackage ../tools/security/metasploit { };
 
-  mtr-gui = mtr.override { withGtk = true; };
-
   multitran = recurseIntoAttrs (
     let
       callPackage = newScope pkgs.multitran;
@@ -2696,8 +2619,6 @@ with pkgs;
     };
   });
 
-  libnma-gtk4 = libnma.override { withGtk4 = true; };
-
   inherit (callPackages ../servers/nextcloud { })
     nextcloud32
     nextcloud33
@@ -2741,8 +2662,6 @@ with pkgs;
 
   ome_zarr = with python3Packages; toPythonApplication ome-zarr;
 
-  ophcrack-cli = ophcrack.override { enableGui = false; };
-
   open-interpreter = with python3Packages; toPythonApplication open-interpreter;
 
   openmvs = callPackage ../applications/science/misc/openmvs {
@@ -2855,8 +2774,6 @@ with pkgs;
 
   pdfminer = with python3Packages; toPythonApplication pdfminer-six;
 
-  pdfium-binaries-v8 = pdfium-binaries.override { withV8 = true; };
-
   pdsh = callPackage ../tools/networking/pdsh {
     rsh = true; # enable internal rsh implementation
     ssh = openssh;
@@ -2957,8 +2874,6 @@ with pkgs;
     opensslSupport = false;
   };
 
-  recoll-nox = recoll.override { withGui = false; };
-
   reptor = with python3.pkgs; toPythonApplication reptor;
 
   inherit (callPackage ../development/misc/resholve { })
@@ -3041,10 +2956,6 @@ with pkgs;
 
   stutter = haskell.lib.compose.justStaticExecutables haskellPackages.stutter;
 
-  strongswanTNC = strongswan.override { enableTNC = true; };
-  strongswanTPM = strongswan.override { enableTPM2 = true; };
-  strongswanNM = strongswan.override { enableNetworkManager = true; };
-
   stylish-haskell = haskell.lib.compose.justStaticExecutables haskellPackages.stylish-haskell;
 
   su = shadow.su;
@@ -3081,12 +2992,6 @@ with pkgs;
     withPlymouth = true;
   };
 
-  trackma-curses = trackma.override { withCurses = true; };
-
-  trackma-gtk = trackma.override { withGTK = true; };
-
-  trackma-qt = trackma.override { withQT = true; };
-
   trezorctl =
     with python3Packages;
     toPythonApplication (
@@ -3105,8 +3010,6 @@ with pkgs;
 
   trytond = with python3Packages; toPythonApplication trytond;
 
-  ttfautohint-nox = ttfautohint.override { enableGUI = false; };
-
   uftraceFull = uftrace.override {
     withLuaJIT = true;
     withPython = true;
@@ -3138,12 +3041,8 @@ with pkgs;
 
   testdisk = libsForQt5.callPackage ../tools/system/testdisk { };
 
-  testdisk-qt = testdisk.override { enableQt = true; };
-
   tweet-hs = haskell.lib.compose.justStaticExecutables haskellPackages.tweet-hs;
 
-  truecrack-cuda = truecrack.override { cudaSupport = true; };
-
   unbound-with-systemd = unbound.override {
     withSystemd = true;
   };
@@ -3207,11 +3106,9 @@ with pkgs;
 
   yapf = with python3Packages; toPythonApplication yapf;
 
-  yarn-berry_4 = yarn-berry.override { berryVersion = 4; };
   yarn-berry_4-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
     yarn-berry = yarn-berry_4;
   };
-  yarn-berry_3 = yarn-berry.override { berryVersion = 3; };
   yarn-berry_3-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
     yarn-berry = yarn-berry_3;
   };
@@ -3291,9 +3188,6 @@ with pkgs;
   semeru-bin = semeru-bin-21;
   semeru-jre-bin = semeru-jre-bin-21;
 
-  adaptivecppWithCuda = adaptivecpp.override { cudaSupport = true; };
-  adaptivecppWithRocm = adaptivecpp.override { rocmSupport = true; };
-
   binaryen = callPackage ../development/compilers/binaryen {
     nodejs = nodejs-slim;
     inherit (python3Packages) filecheck;
@@ -3303,11 +3197,6 @@ with pkgs;
     inherit (llvmPackages) lld stdenv;
   };
 
-  colmapWithCuda = colmap.override { cudaSupport = true; };
-
-  opensplatWithRocm = opensplat.override { rocmSupport = true; };
-  opensplatWithCuda = opensplat.override { cudaSupport = true; };
-
   chickenPackages_4 = recurseIntoAttrs (callPackage ../development/compilers/chicken/4 { });
   chickenPackages_5 = recurseIntoAttrs (callPackage ../development/compilers/chicken/5 { });
   chickenPackages = dontRecurseIntoAttrs chickenPackages_5;
@@ -3789,12 +3678,6 @@ with pkgs;
     }
   );
 
-  ghdl-mcode = ghdl.override { backend = "mcode"; };
-
-  ghdl-gcc = ghdl.override { backend = "gcc"; };
-
-  ghdl-llvm = ghdl.override { backend = "llvm"; };
-
   gcc-arm-embedded = gcc-arm-embedded-15;
 
   # Haskell and GHC
@@ -4335,8 +4218,6 @@ with pkgs;
     swiftpm2nix
     ;
 
-  swi-prolog-gui = swi-prolog.override { withGui = true; };
-
   teyjus = callPackage ../development/compilers/teyjus {
     inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
     stdenv = gcc14Stdenv;
@@ -4452,8 +4333,6 @@ with pkgs;
 
   ### DEVELOPMENT / INTERPRETERS
 
-  acl2-minimal = acl2.override { certifyBooks = false; };
-
   uiua-unstable = callPackage ../by-name/ui/uiua/package.nix { uiua_versionType = "unstable"; };
 
   # BQN interpreters and compilers
@@ -4857,8 +4736,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  supercollider_scel = supercollider.override { useSCEL = true; };
-
   supercolliderPlugins = recurseIntoAttrs {
     sc3-plugins = callPackage ../development/interpreters/supercollider/plugins/sc3-plugins.nix {
       fftw = fftwSinglePrec;
@@ -4980,8 +4857,6 @@ with pkgs;
 
   apacheKafka = apacheKafka_4_2;
 
-  libastyle = astyle.override { asLibrary = true; };
-
   aws-adfs = with python3Packages; toPythonApplication aws-adfs;
 
   electron-source = callPackage ../development/tools/electron { };
@@ -5566,7 +5441,6 @@ with pkgs;
     texinfo7
     ;
   texinfo = texinfo7;
-  texinfoInteractive = texinfo.override { interactive = true; };
 
   tflint-plugins = recurseIntoAttrs (callPackage ../development/tools/analysis/tflint-plugins { });
 
@@ -5577,16 +5451,12 @@ with pkgs;
     enablePythonApi = false;
   };
 
-  gdbHostCpuOnly = gdb.override { hostCpuOnly = true; };
-
   valgrind-light = (valgrind.override { gdb = null; }).overrideAttrs (oldAttrs: {
     meta = oldAttrs.meta // {
       description = "${oldAttrs.meta.description} (without GDB)";
     };
   });
 
-  vcpkg-tool-unwrapped = vcpkg-tool.override { doWrap = false; };
-
   wild =
     let
       ldWrapper = ../build-support/bintools-wrapper/ld-wrapper.sh;
@@ -5688,8 +5558,6 @@ with pkgs;
 
   boost = boost189;
 
-  botanEsdm = botan3.override { withEsdm = true; };
-
   c-aresMinimal = callPackage ../by-name/c-/c-ares/package.nix { withCMake = false; };
 
   niv = lib.getBin (haskell.lib.compose.justStaticExecutables haskellPackages.niv);
@@ -5791,15 +5659,12 @@ with pkgs;
     ffmpeg-full
     ;
 
-  fftwSinglePrec = fftw.override { precision = "single"; };
   fftwFloat = fftwSinglePrec; # the configure option is just an alias
-  fftwLongDouble = fftw.override { precision = "long-double"; };
   # Need gcc >= 4.6.0 to build with FFTW with quad precision, but Darwin defaults to Clang
   fftwQuad = fftw.override {
     precision = "quad-precision";
     stdenv = gccStdenv;
   };
-  fftwMpi = fftw.override { enableMpi = true; };
 
   fltk_1_3-minimal = fltk_1_3.override {
     withGL = false;
@@ -5834,8 +5699,6 @@ with pkgs;
 
   gamt = callPackage ../by-name/am/amtterm/package.nix { withGamt = true; };
 
-  geoclue2-with-demo-agent = geoclue2.override { withDemoAgent = true; };
-
   geoipWithDatabase = makeOverridable (callPackage ../by-name/ge/geoip/package.nix) {
     drvName = "geoip-tools";
     geoipDatabase = geolite-legacy;
@@ -5872,8 +5735,6 @@ with pkgs;
       }
   );
 
-  jsoncppSecureMemory = jsoncpp.override { secureMemory = true; };
-
   mtrace = callPackage ../development/libraries/glibc/mtrace.nix { };
 
   # Provided by libc on Operating Systems that use the Extensible Linker Format.
@@ -5997,7 +5858,6 @@ with pkgs;
 
   gmp6 = callPackage ../development/libraries/gmp/6.x.nix { };
   gmp = gmp6;
-  gmpxx = gmp.override { cxx = true; };
 
   #GMP ex-satellite, so better keep it near gmp
   # A GMP fork
@@ -6063,8 +5923,6 @@ with pkgs;
     withIcu = true;
   };
 
-  highfive-mpi = highfive.override { hdf5 = hdf5-mpi; };
-
   hunspellDicts = recurseIntoAttrs (callPackages ../by-name/hu/hunspell/dictionaries.nix { });
 
   hunspellDictsChromium = recurseIntoAttrs (
@@ -6145,8 +6003,6 @@ with pkgs;
 
   itk = itk_5;
 
-  rust-jemalloc-sys-unprefixed = rust-jemalloc-sys.override { unprefixed = true; };
-
   json2yaml = haskell.lib.compose.justStaticExecutables haskellPackages.json2yaml;
 
   libkrb5 = krb5; # TODO(de11n) Try to make krb5 reuse libkrb5 as a dependency
@@ -6157,9 +6013,6 @@ with pkgs;
 
   lcms = lcms2;
 
-  libappindicator-gtk2 = libappindicator.override { gtkVersion = "2"; };
-  libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
-
   libbass = (callPackage ../development/libraries/audio/libbass { }).bass;
   libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
   libbassmidi = (callPackage ../development/libraries/audio/libbass { }).bassmidi;
@@ -6187,9 +6040,6 @@ with pkgs;
     withSqlite = false;
   };
 
-  libdbusmenu-gtk2 = libdbusmenu.override { gtkVersion = "2"; };
-  libdbusmenu-gtk3 = libdbusmenu.override { gtkVersion = "3"; };
-
   dwarfdump = libdwarf.bin;
 
   libfm-extra = libfm.override {
@@ -6207,8 +6057,6 @@ with pkgs;
     genPosixLockObjOnly = true;
   };
 
-  libindicator-gtk2 = libindicator.override { gtkVersion = "2"; };
-  libindicator-gtk3 = libindicator.override { gtkVersion = "3"; };
   inherit (callPackage ../development/libraries/libliftoff { }) libliftoff_0_4 libliftoff_0_5;
   libliftoff = libliftoff_0_5;
 
@@ -6281,7 +6129,6 @@ with pkgs;
 
   # also known as libturbojpeg
   libjpeg = libjpeg_turbo;
-  libjpeg8 = libjpeg_turbo.override { enableJpeg8 = true; };
 
   malcontent = callPackage ../development/libraries/malcontent { };
 
@@ -6316,8 +6163,6 @@ with pkgs;
 
   libtorrent-rasterbar = libtorrent-rasterbar-2_0_x;
 
-  libubox-nossl = libubox.override { with_ustream_ssl = false; };
-
   libubox = callPackage ../development/libraries/libubox { with_ustream_ssl = true; };
 
   libubox-mbedtls = libubox.override {
@@ -6350,7 +6195,6 @@ with pkgs;
   );
 
   libva-minimal = callPackage ../development/libraries/libva { minimal = true; };
-  libva = libva-minimal.override { minimal = false; };
   libva-utils = callPackage ../development/libraries/libva/utils.nix { };
 
   libwnck = callPackage ../development/libraries/libwnck { };
@@ -6367,7 +6211,6 @@ with pkgs;
       fetchurl = stdenv.fetchurlBoot;
     };
   };
-  libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
 
   libxkbcommon = libxkbcommon_8;
 
@@ -6413,8 +6256,6 @@ with pkgs;
 
   luabind = callPackage ../development/libraries/luabind { lua = lua5_1; };
 
-  luabind_luajit = luabind.override { lua = luajit; };
-
   luksmeta = callPackage ../development/libraries/luksmeta {
     asciidoc = asciidoc-full;
   };
@@ -6551,11 +6392,6 @@ with pkgs;
       _: dicts
     );
 
-  nv-codec-headers-9 = nv-codec-headers.override { majorVersion = "9"; };
-  nv-codec-headers-10 = nv-codec-headers.override { majorVersion = "10"; };
-  nv-codec-headers-11 = nv-codec-headers.override { majorVersion = "11"; };
-  nv-codec-headers-12 = nv-codec-headers.override { majorVersion = "12"; };
-
   nvidiaCtkPackages = recurseIntoAttrs (
     callPackage ../by-name/nv/nvidia-container-toolkit/packages.nix { }
   );
@@ -6667,7 +6503,6 @@ with pkgs;
     ;
 
   # pcre32 seems unused
-  pcre-cpp = pcre.override { variant = "cpp"; };
 
   pcre2 = callPackage ../development/libraries/pcre2 { };
 
@@ -7022,8 +6857,6 @@ with pkgs;
     pythonSupport = true;
   };
 
-  vtkWithQt6 = vtk.override { withQt6 = true; };
-
   wayland = callPackage ../development/libraries/wayland { };
   wayland-scanner = callPackage ../development/libraries/wayland/scanner.nix { };
 
@@ -7058,8 +6891,6 @@ with pkgs;
     libmagic = file;
   };
 
-  xgboostWithCuda = xgboost.override { cudaSupport = true; };
-
   zlib = callPackage ../development/libraries/zlib {
     stdenv =
       # zlib is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
@@ -7097,8 +6928,6 @@ with pkgs;
   # This should be kept updated to ensure the default zls version matches the default zig version.
   zls = zls_0_16;
 
-  libzint = zint-qt.override { withGUI = false; };
-
   aroccPackages = recurseIntoAttrs (callPackage ../development/compilers/arocc { });
   arocc = aroccPackages.latest;
 
@@ -7398,8 +7227,6 @@ with pkgs;
     packages = [ ];
   };
 
-  rstudioServerWrapper = rstudioWrapper.override { rstudio = rstudio-server; };
-
   rPackages =
     recurseIntoAttrsWith
       {
@@ -7576,8 +7403,6 @@ with pkgs;
     theme-spring = callPackage ../servers/icingaweb2/theme-spring { };
   };
 
-  inspircdMinimal = inspircd.override { extraModules = [ ]; };
-
   inherit (callPackages ../servers/http/jetty { })
     jetty_11
     jetty_12
@@ -7738,7 +7563,6 @@ with pkgs;
     mariadb_118
     ;
   mariadb = mariadb_114;
-  mariadb-embedded = mariadb.override { withEmbedded = true; };
 
   mongodb = hiPrio mongodb-7_0;
 
@@ -7985,11 +7809,6 @@ with pkgs;
       fusePackages.fuse_3
   );
 
-  gpm-ncurses = gpm.override { withNcurses = true; };
-
-  btop-cuda = btop.override { cudaSupport = true; };
-  btop-rocm = btop.override { rocmSupport = true; };
-
   ipu6ep-camera-hal = ipu6-camera-hal.override {
     ipuVersion = "ipu6ep";
   };
@@ -8005,11 +7824,6 @@ with pkgs;
 
   jool-cli = callPackage ../os-specific/linux/jool/cli.nix { };
 
-  libkrun-sev = libkrun.override { variant = "sev"; };
-  libkrun-tdx = libkrun.override { variant = "tdx"; };
-
-  lklWithFirewall = lkl.override { firewallSupport = true; };
-
   inherit (callPackages ../os-specific/linux/kernel-headers { inherit (pkgsBuildBuild) elf-header; })
     linuxHeaders
     makeLinuxHeaders
@@ -8167,8 +7981,6 @@ with pkgs;
 
   nftables = callPackage ../os-specific/linux/nftables { };
 
-  open-vm-tools-headless = open-vm-tools.override { withX = false; };
-
   pam =
     if stdenv.hostPlatform.isLinux then
       linux-pam
@@ -8405,8 +8217,6 @@ with pkgs;
 
   ### DATA
 
-  adwaita-qt6 = adwaita-qt.override { useQt6 = true; };
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
   docbook_sgml_dtd_41 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix { };
@@ -8455,9 +8265,6 @@ with pkgs;
 
   spacx-gtk-theme = callPackage ../data/themes/gtk-theme-framework { theme = "spacx"; };
 
-  gruppled-white-cursors = gruppled-black-cursors.override { theme = "white"; };
-  gruppled-white-lite-cursors = gruppled-black-lite-cursors.override { theme = "white"; };
-
   iosevka-comfy = recurseIntoAttrs (callPackages ../data/fonts/iosevka/comfy.nix { });
 
   /**
@@ -8616,10 +8423,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  audacious = audacious-bare.override { withPlugins = true; };
-
-  bambootracker-qt6 = bambootracker.override { withQt6 = true; };
-
   awesome = callPackage ../applications/window-managers/awesome {
     cairo = cairo.override { xcbSupport = true; };
     inherit (texFunctions) fontsConf;
@@ -8676,8 +8479,6 @@ with pkgs;
   cni = callPackage ../applications/networking/cluster/cni { };
   cni-plugins = callPackage ../applications/networking/cluster/cni/plugins.nix { };
 
-  codeblocksFull = codeblocks.override { contribPlugins = true; };
-
   cudatext-qt = callPackage ../applications/editors/cudatext { widgetset = "qt5"; };
   cudatext-gtk = callPackage ../applications/editors/cudatext { widgetset = "gtk2"; };
   cudatext = cudatext-qt;
@@ -8715,15 +8516,12 @@ with pkgs;
 
   djview4 = djview;
 
-  dmenu-rs-enable-plugins = dmenu-rs.override { enablePlugins = true; };
-
   inherit (callPackage ../applications/virtualization/docker { })
     docker_25
     docker_29
     ;
 
   docker = docker_29;
-  docker-client = docker.override { clientOnly = true; };
 
   docker-gc = callPackage ../applications/virtualization/docker/gc.nix { };
   docker-machine-hyperkit =
@@ -8806,8 +8604,6 @@ with pkgs;
         ];
       };
 
-  firewalld-gui = firewalld.override { withGui = true; };
-
   fossil = callPackage ../applications/version-management/fossil {
     sqlite = sqlite.override { enableDeserialize = true; };
   };
@@ -8841,7 +8637,6 @@ with pkgs;
   };
 
   tshark = wireshark-cli;
-  wireshark-cli = wireshark.override { withQt = false; };
 
   buildMozillaMach =
     opts: callPackage (import ../build-support/build-mozilla-mach/default.nix opts) { };
@@ -9014,7 +8809,6 @@ with pkgs;
 
   minari = python3Packages.toPythonApplication python3Packages.minari;
 
-  graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
   graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
   gpsbabel-gui = gpsbabel.override {
@@ -9141,8 +8935,6 @@ with pkgs;
     callPackages ../applications/graphics/inkscape/extensions.nix { }
   );
 
-  jackmix_jack1 = jackmix.override { jack = jack1; };
-
   inherit (callPackage ../applications/networking/cluster/k3s { })
     k3s_1_33
     k3s_1_34
@@ -9248,8 +9040,6 @@ with pkgs;
 
   mendeley = callPackage ../applications/office/mendeley { };
 
-  mercurialFull = mercurial.override { fullBuild = true; };
-
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
   };
@@ -9333,8 +9123,6 @@ with pkgs;
 
   pijuice = with python3Packages; toPythonApplication pijuice;
 
-  pinegrow6 = pinegrow.override { pinegrowVersion = "6"; };
-
   pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { };
 
   pleroma-bot = python3Packages.callPackage ../development/python-modules/pleroma-bot { };
@@ -9447,10 +9235,6 @@ with pkgs;
   puredata-with-plugins =
     plugins: callPackage ../by-name/pu/puredata/wrapper.nix { inherit plugins; };
 
-  qbittorrent-nox = qbittorrent.override { guiSupport = false; };
-
-  qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
-
   qemu-python-utils = python3Packages.toPythonApplication (
     python3Packages.qemu.override {
       fuseSupport = true;
@@ -9469,9 +9253,6 @@ with pkgs;
 
   wrapQemuBinfmtP = callPackage ../by-name/qe/qemu/binfmt-p-wrapper.nix { };
 
-  qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
-  qmplay2-qt6 = qmplay2.override { qtVersion = "6"; };
-
   quasselClient = quassel.override {
     monolithic = false;
     client = true;
@@ -9544,8 +9325,6 @@ with pkgs;
     backend = "wayland";
   };
 
-  rstudio-server = rstudio.override { server = true; };
-
   foks-server = foks.server;
 
   inherit (callPackages ../applications/radio/rtl-sdr { })
@@ -9556,8 +9335,6 @@ with pkgs;
 
   rtl-sdr = rtl-sdr-blog;
 
-  rusty-psn-gui = rusty-psn.override { withGui = true; };
-
   scantailor-advanced = callPackage ../applications/graphics/scantailor/advanced.nix { };
 
   scantailor-universal = callPackage ../applications/graphics/scantailor/universal.nix { };
@@ -9573,8 +9350,6 @@ with pkgs;
 
   myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
 
-  lightdm_qt = lightdm.override { withQt5 = true; };
-
   curaengine_stable = callPackage ../applications/misc/curaengine/stable.nix { };
 
   super-slicer-beta = super-slicer.beta;
@@ -9638,8 +9413,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  synergyWithoutGUI = synergy.override { withGUI = false; };
-
   tabbed = callPackage ../applications/window-managers/tabbed {
     # if you prefer a custom config, write the config.h in tabbed.config.h
     # and enable
@@ -9865,8 +9638,6 @@ with pkgs;
     }
   );
 
-  vlc-bin-universal = vlc-bin.override { variant = "universal"; };
-
   libvlc = vlc.override {
     withQt5 = false;
     onlyLibVLC = true;
@@ -10056,8 +9827,6 @@ with pkgs;
   zathuraPkgs = recurseIntoAttrs (callPackage ../applications/misc/zathura { });
   zathura = zathuraPkgs.zathuraWrapper;
 
-  zeroc-ice-cpp11 = zeroc-ice.override { cpp11 = true; };
-
   zed-editor-fhs = zed-editor.fhs;
 
   zynaddsubfx-fltk = zynaddsubfx.override {
@@ -10086,8 +9855,6 @@ with pkgs;
     withGui = false;
   };
 
-  gridcoin-researchd = gridcoin-research.override { withGui = false; };
-
   groestlcoind = groestlcoin.override {
     withGui = false;
   };
@@ -10130,10 +9897,6 @@ with pkgs;
     fteqcc
     ;
 
-  pmars-x11 = pmars.override { enableXwinGraphics = true; };
-
-  vanillara = vanillatd.override { appName = "vanillara"; };
-
   anki-utils = callPackage ../by-name/an/anki/addons/anki-utils.nix { };
   ankiAddons = recurseIntoAttrs (callPackage ../by-name/an/anki/addons { });
 
@@ -10166,8 +9929,6 @@ with pkgs;
     ncurses = null;
   };
 
-  ddnet-server = ddnet.override { buildClient = false; };
-
   dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
 
   inherit (dwarf-fortress-packages) dwarf-fortress dwarf-fortress-full dwarf-therapist;
@@ -10189,22 +9950,16 @@ with pkgs;
     experimental = true;
   };
 
-  factorio-headless = factorio.override { releaseType = "headless"; };
-
   factorio-headless-experimental = factorio.override {
     releaseType = "headless";
     experimental = true;
   };
 
-  factorio-demo = factorio.override { releaseType = "demo"; };
-
   factorio-demo-experimental = factorio.override {
     releaseType = "demo";
     experimental = true;
   };
 
-  factorio-space-age = factorio.override { releaseType = "expansion"; };
-
   factorio-space-age-experimental = factorio.override {
     releaseType = "expansion";
     experimental = true;
@@ -10266,9 +10021,6 @@ with pkgs;
 
   minecraftServers = callPackage ../by-name/mi/minecraft-server/versions.nix { };
 
-  luanti-client = luanti.override { buildServer = false; };
-  luanti-server = luanti.override { buildClient = false; };
-
   blightmud-tts = callPackage ../by-name/bl/blightmud/package.nix { withTTS = true; };
 
   run-npush = callPackage ../by-name/np/npush/run.nix { };
@@ -10288,8 +10040,6 @@ with pkgs;
 
   papermc = papermcServers.papermc;
 
-  pokerth-server = pokerth.override { target = "server"; };
-
   inherit (import ../games/quake3 pkgs.callPackage)
     quake3wrapper
     quake3arenadata
@@ -10334,8 +10084,6 @@ with pkgs;
 
   protonup-ng = with python3Packages; toPythonApplication protonup-ng;
 
-  teeworlds-server = teeworlds.override { buildClient = false; };
-
   tengine = callPackage ../servers/http/tengine {
     modules = with nginxModules; [
       rtmp
@@ -10392,7 +10140,6 @@ with pkgs;
 
   ### DESKTOP ENVIRONMENTS
 
-  arcan-wrapped = arcan.wrapper.override { };
   arcan-all-wrapped = arcan.wrapper.override {
     name = "arcan-all-wrapped";
     appls = [
@@ -10494,8 +10241,6 @@ with pkgs;
 
   ### SCIENCE/CHEMISTY
 
-  libxc_7 = pkgs.libxc.override { version = "7.0.0"; };
-
   molbar = with python3Packages; toPythonApplication molbar;
 
   nwchem = callPackage ../applications/science/chemistry/nwchem {
@@ -10522,10 +10267,6 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  nest-mpi = nest.override { withMpi = true; };
-
-  neuron-mpi = neuron.override { useMpi = true; };
-
   neuron-full = neuron-mpi.override {
     useCore = true;
     useRx3d = true;
@@ -10535,18 +10276,12 @@ with pkgs;
     inherit (perlPackages) perl TextFormat;
   };
 
-  raxml-mpi = raxml.override { useMpi = true; };
-
   ### SCIENCE/MACHINE LEARNING
 
   streamlit = with python3Packages; toPythonApplication streamlit;
 
   ### SCIENCE/MATH
 
-  blas-ilp64 = blas.override { isILP64 = true; };
-
-  lapack-ilp64 = lapack.override { isILP64 = true; };
-
   liblapack = lapack-reference;
 
   notus-scanner = with python3Packages; toPythonApplication notus-scanner;
@@ -10557,7 +10292,6 @@ with pkgs;
 
   # A version of OpenBLAS using 32-bit integers on all platforms for compatibility with
   # standard BLAS and LAPACK.
-  openblasCompat = openblas.override { blas64 = false; };
 
   magma-cuda = magma.override {
     cudaSupport = true;
@@ -10586,17 +10320,11 @@ with pkgs;
     cudaSupport = true;
   };
 
-  p4est-sc-dbg = p4est-sc.override { debug = true; };
-
-  p4est-dbg = p4est.override { debug = true; };
-
   scalapack-ilp64 = scalapack.override {
     blas = blas-ilp64;
     lapack = lapack-ilp64;
   };
 
-  trilinos-mpi = trilinos.override { withMPI = true; };
-
   wolfram-for-jupyter-kernel = callPackage ../applications/editors/jupyter-kernels/wolfram { };
 
   ### SCIENCE/MOLECULAR-DYNAMICS
@@ -10737,10 +10465,6 @@ with pkgs;
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
 
-  eprover-ho = eprover.override { enableHO = true; };
-
-  giac-with-xcas = giac.override { enableGUI = true; };
-
   glucose-syrup = glucose.override {
     enableUnfree = true;
   };
@@ -10837,8 +10561,6 @@ with pkgs;
 
   ### SCIENCE / MISC
 
-  boinc-headless = boinc.override { headless = true; };
-
   celestia = callPackage ../applications/science/astronomy/celestia {
     inherit (gnome2) gtkglext;
   };
@@ -10915,12 +10637,8 @@ with pkgs;
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
 
-  hplipWithPlugin = hplip.override { withPlugin = true; };
-
   hjson = with python3Packages; toPythonApplication hjson;
 
-  libjack2 = jack2.override { prefix = "lib"; };
-
   jack_autoconnect = jack-autoconnect;
 
   j2cli = with python311Packages; toPythonApplication j2cli;
@@ -11096,7 +10814,6 @@ with pkgs;
   nix-diff = haskell.lib.compose.justStaticExecutables haskellPackages.nix-diff;
 
   nix-info = callPackage ../tools/nix/info { };
-  nix-info-tested = nix-info.override { doCheck = true; };
 
   nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
 
@@ -11134,8 +10851,6 @@ with pkgs;
     }
   );
 
-  pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };
-
   philipstv = with python3Packages; toPythonApplication philipstv;
 
   pyupgrade = with python3Packages; toPythonApplication pyupgrade;
@@ -11196,8 +10911,6 @@ with pkgs;
   vaultenv = haskell.lib.justStaticExecutables haskellPackages.vaultenv;
 
   vaultwarden-sqlite = vaultwarden;
-  vaultwarden-mysql = vaultwarden.override { dbBackend = "mysql"; };
-  vaultwarden-postgresql = vaultwarden.override { dbBackend = "postgresql"; };
   vaultwarden-webvault = vaultwarden.webvault;
 
   vimUtils = callPackage ../applications/editors/vim/plugins/utils/vim-utils.nix { };
@@ -11250,8 +10963,6 @@ with pkgs;
 
   yamale = with python3Packages; toPythonApplication yamale;
 
-  zap-chip-gui = zap-chip.override { withGui = true; };
-
   myEnvFun = callPackage ../misc/my-env {
     inherit (stdenv) mkDerivation;
   };
