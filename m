From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Mon, 09 Mar 2026 05:13:59 +0000
Message-ID: <428824.c4021200747@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4021200747
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All but a few are merged now so here's a new list made with grep! (while making this I noted a couple mistakes that slipped by in my previous PRs, I'll clean those up in a new group PR tomorrow, sorryyyyyy)

There's enough here to look at that I haven't done the nix-index thing just yet. There are only 23 unannotated matches though!
affected files
- [ ] pkgs/applications/audio/zynaddsubfx/default.nix (false positive)
- [ ] pkgs/applications/editors/android-studio/common.nix
- [ ] pkgs/applications/editors/android-studio-for-platform/common.nix
- [ ] pkgs/applications/editors/cudatext/default.nix
- [ ] pkgs/applications/editors/eclipse/build-eclipse.nix
- [ ] pkgs/applications/editors/vscode/generic.nix
- [ ] pkgs/applications/editors/vscode/with-extensions.nix
- [ ] pkgs/applications/misc/diffpdf/default.nix (stray empty folder, oops) #498325
- [ ] pkgs/applications/misc/googleearth-pro/default.nix (insecure)
- [ ] pkgs/applications/misc/nixnote2/default.nix (insecure)
- [ ] pkgs/applications/misc/pdfstudio/common.nix (we package a ton of really old editions of this that have different icons, do we really need all of them?)
- [ ] pkgs/applications/misc/xpdf/default.nix (insecure)
- [ ] pkgs/applications/science/logic/coq/default.nix
- [ ] pkgs/applications/science/math/cplex/default.nix (needs special setup)
- [ ] pkgs/applications/video/clipgrab/default.nix (insecure)
- [ ] pkgs/applications/video/qctools/default.nix (rectangular)
- [ ] pkgs/applications/video/tartube/default.nix (insecure)
- [ ] pkgs/by-name/ar/armitage/package.nix #499108
- [ ] pkgs/by-name/ci/cider-2/package.nix (false positive)
- [ ] pkgs/by-name/cl/clamtk/package.nix #492727
- [ ] pkgs/by-name/cu/cubelify/package.nix #498979
- [ ] pkgs/by-name/cu/cubiomes-viewer/package.nix #492732
- [ ] pkgs/by-name/di/dirbuster/package.nix #492736
- [ ] pkgs/by-name/ds/dsda-launcher/package.nix #492741
- [ ] pkgs/by-name/ec/eclipse-mat/package.nix #492745
- [x] pkgs/by-name/ed/edhm-ui/package.nix #498980
- [ ] pkgs/by-name/en/ente-auth/package.nix #492748
- [ ] pkgs/by-name/ev/everspace/package.nix #532053
- [ ] pkgs/by-name/fi/filen-desktop/package.nix (wrong on darwin, oops) #483392
- [ ] pkgs/by-name/fi/firefly-desktop/package.nix #494636
- [ ] pkgs/by-name/fl/flexoptix-app/package.nix #494645
- [x] pkgs/by-name/gn/gnujump/package.nix #498411
- [ ] pkgs/by-name/gp/gpsprune/package.nix (stray directory) #498325
- [ ] pkgs/by-name/gt/gtkradiant/package.nix (won't build)
- [ ] pkgs/by-name/hi/higan/package.nix (rectangular)
- [ ] pkgs/by-name/ho/honey-home/package.nix (won't build)
- [ ] pkgs/by-name/in/insomnia/package.nix #495966
- [ ] pkgs/by-name/ja/jabref/package.nix (weird size, but svg)
- [ ] pkgs/by-name/je/jetbrains-toolbox/package.nix #495976
- [x] pkgs/by-name/jp/jpsxdec/package.nix #498356
- [ ] pkgs/by-name/ka/karlyriceditor/package.nix #498661
- [ ] pkgs/by-name/kc/kchmviewer/package.nix (insecure)
- [ ] pkgs/by-name/ke/keymapp/linux.nix #495938
- [x] pkgs/by-name/ko/koules/package.nix #498960
- [ ] pkgs/by-name/kr/krunker/linux.nix (massive icon)
- [ ] pkgs/by-name/lo/looking-glass-client/package.nix (large icon, slightly rectangular)
- [ ] pkgs/by-name/lu/lunar-client/package.nix #495778
- [ ] pkgs/by-name/ma/mangayomi/package.nix (large icon)
- [x] pkgs/by-name/ma/marvin/package.nix #499069
- [ ] pkgs/by-name/mu/mudlet/package.nix (won't build)
- [ ] pkgs/by-name/no/notesnook/package.nix #496392
- [x] pkgs/by-name/nw/nwg-look/package.nix #496414
- [ ] pkgs/by-name/oh/oh-my-git/package.nix (giant rectangle)
- [ ] pkgs/by-name/op/open-ecard/package.nix (svg but strange size)
- [ ] pkgs/by-name/op/opentabletdriver/package.nix #496428
- [ ] pkgs/by-name/op/openterface-qt/package.nix (won't build)
- [ ] pkgs/by-name/ov/ovito/package.nix (rectangular)
- [ ] pkgs/by-name/pa/pax-britannica/package.nix (rectangular, also something else seems weird)
- [ ] pkgs/by-name/po/positron-bin/package.nix (large icon, also the desktop item seems weird)
- [ ] pkgs/by-name/pr/pragha/package.nix (something weird is going on here)
- [ ] pkgs/by-name/pr/premid/package.nix #496408
- [ ] pkgs/by-name/pr/protonup-qt/package.nix (something might be up with the desktop file as well)
- [ ] pkgs/by-name/pr/protonvpn-gui/package.nix (svg, but strange size)
- [x] pkgs/by-name/pr/prusa-slicer/package.nix #499351
- [ ] pkgs/by-name/qr/qradiolink/package.nix #520253
- [ ] pkgs/by-name/ra/rare/package.nix #495026
- [ ] pkgs/by-name/rf/rfdump/package.nix (false positive)
- [ ] pkgs/by-name/sk/skyemu/package.nix #491528
- [ ] pkgs/by-name/sn/snapmaker-luban/package.nix (insecure)
- [ ] pkgs/by-name/so/socalabs-rp2a03/package.nix (rectangular)
- [ ] pkgs/by-name/so/socalabs-sn76489/package.nix (rectangular)
- [ ] pkgs/by-name/so/socalabs-voc/package.nix (rectangular)
- [ ] pkgs/by-name/sq/sqlitestudio/package.nix (giant svg)
- [ ] pkgs/by-name/st/streamdeck-ui/package.nix (rectangular)
- [x] pkgs/by-name/ti/tixati/package.nix #498969
- [ ] pkgs/by-name/tu/tuxpaint/package.nix (false positive)
- [ ] pkgs/by-name/ve/veracrypt/package.nix (repo has other icons we could install, do we need them?)
- [x] pkgs/by-name/vi/vital/package.nix #499361
- [ ] pkgs/by-name/vo/vorta/package.nix (potentially additional icons we should install)
- [x] pkgs/by-name/vv/vvvvvv/package.nix #499359
- [ ] pkgs/by-name/xc/xcpc/package.nix (false positive)
- [ ] pkgs/by-name/xe/xephem/package.nix #498408
- [ ] pkgs/by-name/xi/xivlauncher/package.nix (large icon, wonky size though)
- [ ] pkgs/by-name/ya/yazi-unwrapped/package.nix (slightly rectangular)
- [ ] pkgs/development/tools/alloy/default.nix (we vendor this icon at a weird size)
- [ ] pkgs/games/openra_2019/engines.nix
- [ ] pkgs/games/openra_2019/mod.nix
- [ ] pkgs/games/quake2/yquake2/default.nix #492744
- [ ] pkgs/games/quake2/yquake2/wrapper.nix #492744
- [ ] pkgs/tools/graphics/nifskope/default.nix (stray reference, oops) #498325

A decent portion of these are broken or insecure so we might just want to drop them instead.

Also related is #497432
