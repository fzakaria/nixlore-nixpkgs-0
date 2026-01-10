From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] treewide: rename all references to xorg.libXcursor to libxcursor
Date: Sat, 10 Jan 2026 21:52:23 +0000
Message-ID: <478832.patch.7204695c1e11@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/7204695c1e1168899a4f38816127de2870a3576b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix  | 3 ++-
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix  | 3 ++-
 pkgs/applications/editors/android-studio/common.nix       | 4 ++--
 pkgs/applications/editors/emacs/make-emacs.nix            | 4 ++--
 pkgs/applications/emulators/wine/base.nix                 | 2 +-
 pkgs/applications/misc/avalonia-ilspy/default.nix         | 4 ++--
 pkgs/applications/misc/organicmaps/default.nix            | 3 ++-
 pkgs/applications/misc/parsec/bin.nix                     | 4 ++--
 pkgs/applications/networking/browsers/chromium/common.nix | 6 +++---
 .../networking/instant-messengers/discord/linux.nix       | 4 ++--
 .../networking/instant-messengers/franz/generic.nix       | 3 ++-
 .../networking/instant-messengers/ripcord/default.nix     | 5 +++--
 pkgs/applications/networking/netmaker/default.nix         | 3 ++-
 pkgs/applications/science/electronics/eagle/eagle.nix     | 6 +++---
 pkgs/applications/science/math/wolfram-engine/default.nix | 3 ++-
 pkgs/applications/version-management/p4v/linux.nix        | 4 ++--
 pkgs/applications/video/streamlink-twitch-gui/bin.nix     | 3 ++-
 pkgs/applications/virtualization/virtualbox/default.nix   | 4 ++--
 .../virtualization/virtualbox/guest-additions/builder.nix | 4 ++--
 .../virtualization/virtualbox/guest-additions/default.nix | 3 ++-
 pkgs/build-support/appimage/default.nix                   | 2 +-
 pkgs/build-support/build-mozilla-mach/default.nix         | 3 ++-
 pkgs/by-name/_4/_4d-minesweeper/package.nix               | 4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix                   | 4 ++--
 pkgs/by-name/aa/aaaaxy/package.nix                        | 4 ++--
 pkgs/by-name/ad/adlplug/package.nix                       | 4 ++--
 pkgs/by-name/ai/airshipper/package.nix                    | 8 ++++----
 pkgs/by-name/ai/airwin2rack/package.nix                   | 3 ++-
 pkgs/by-name/al/alacritty/package.nix                     | 3 ++-
 pkgs/by-name/al/alvr/package.nix                          | 4 ++--
 pkgs/by-name/am/amdgpu_top/package.nix                    | 4 ++--
 pkgs/by-name/an/anarch/package.nix                        | 3 ++-
 pkgs/by-name/an/anvil-editor/package.nix                  | 3 ++-
 pkgs/by-name/ap/apotris/package.nix                       | 4 ++--
 pkgs/by-name/ap/appgate-sdp/package.nix                   | 3 ++-
 pkgs/by-name/ar/arrow/package.nix                         | 4 ++--
 pkgs/by-name/as/aseprite/package.nix                      | 4 ++--
 pkgs/by-name/at/atlauncher/package.nix                    | 3 ++-
 pkgs/by-name/av/avalonia/package.nix                      | 4 ++--
 pkgs/by-name/av/avocode/package.nix                       | 3 ++-
 pkgs/by-name/az/azpainter/package.nix                     | 4 ++--
 pkgs/by-name/be/bepass/package.nix                        | 4 ++--
 pkgs/by-name/be/bespokesynth/package.nix                  | 6 +++---
 pkgs/by-name/bi/binocle/package.nix                       | 3 ++-
 pkgs/by-name/bi/bitwig-studio3/package.nix                | 3 ++-
 pkgs/by-name/bl/bloodhound/package.nix                    | 3 ++-
 pkgs/by-name/bo/boilr/package.nix                         | 3 ++-
 pkgs/by-name/bo/bonzomatic/package.nix                    | 4 ++--
 pkgs/by-name/bo/bottles/package.nix                       | 2 +-
 pkgs/by-name/bo/box2d/package.nix                         | 4 ++--
 pkgs/by-name/bo/box2d_2/package.nix                       | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                      | 4 ++--
 pkgs/by-name/ca/cardinal/package.nix                      | 4 ++--
 pkgs/by-name/ca/cargo-ui/package.nix                      | 3 ++-
 pkgs/by-name/ce/celeste64/package.nix                     | 3 ++-
 pkgs/by-name/ce/celestegame/package.nix                   | 2 +-
 pkgs/by-name/ce/centerpiece/package.nix                   | 3 ++-
 pkgs/by-name/ch/chiptrack/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-centaur/package.nix                  | 4 ++--
 pkgs/by-name/ch/chow-kick/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-phaser/package.nix                   | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix               | 4 ++--
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix            | 3 ++-
 pkgs/by-name/cl/clipqr/package.nix                        | 4 ++--
 pkgs/by-name/cl/clonehero/package.nix                     | 4 ++--
 pkgs/by-name/co/coppwr/package.nix                        | 3 ++-
 pkgs/by-name/cr/crusader/package.nix                      | 3 ++-
 pkgs/by-name/ct/ctagdrc/package.nix                       | 4 ++--
 pkgs/by-name/cu/curv/package.nix                          | 3 ++-
 pkgs/by-name/da/daggerfall-unity/package.nix              | 4 ++--
 pkgs/by-name/da/darktile/package.nix                      | 4 ++--
 pkgs/by-name/da/davinci-resolve/package.nix               | 3 ++-
 pkgs/by-name/de/delayarchitect/package.nix                | 4 ++--
 pkgs/by-name/de/dexed/package.nix                         | 4 ++--
 pkgs/by-name/di/diopser/package.nix                       | 4 ++--
 pkgs/by-name/di/distrho-ports/package.nix                 | 4 ++--
 pkgs/by-name/ea/easyrpg-player/package.nix                | 4 ++--
 pkgs/by-name/el/electron-fiddle/package.nix               | 2 +-
 pkgs/by-name/em/emulsion/package.nix                      | 4 ++--
 pkgs/by-name/en/ensemble-chorus/package.nix               | 4 ++--
 pkgs/by-name/ep/epick/package.nix                         | 3 ++-
 pkgs/by-name/ev/everspace/package.nix                     | 3 ++-
 pkgs/by-name/ex/exodus/package.nix                        | 3 ++-
 pkgs/by-name/fa/factorio/package.nix                      | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                        | 4 ++--
 pkgs/by-name/fi/fire/package.nix                          | 4 ++--
 pkgs/by-name/fo/foxotron/package.nix                      | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                       | 4 ++--
 pkgs/by-name/fu/furtherance/package.nix                   | 3 ++-
 pkgs/by-name/fv/fvwm2/package.nix                         | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                         | 4 ++--
 pkgs/by-name/fy/fyne/package.nix                          | 4 ++--
 pkgs/by-name/ga/gamescope/package.nix                     | 3 ++-
 pkgs/by-name/gc/gcs/package.nix                           | 4 ++--
 pkgs/by-name/gd/gdlauncher-carbon/package.nix             | 3 ++-
 pkgs/by-name/gi/gitkraken/package.nix                     | 4 ++--
 pkgs/by-name/gl/glamoroustoolkit/package.nix              | 4 ++--
 pkgs/by-name/gl/glfw3/package.nix                         | 4 ++--
 pkgs/by-name/gl/glslviewer/package.nix                    | 4 ++--
 pkgs/by-name/gm/gmsh/package.nix                          | 3 ++-
 pkgs/by-name/go/go-hass-agent/package.nix                 | 3 ++-
 pkgs/by-name/go/go2tv/package.nix                         | 3 ++-
 pkgs/by-name/go/google-chrome/package.nix                 | 4 ++--
 pkgs/by-name/go/gopher64/package.nix                      | 4 ++--
 pkgs/by-name/go/gossip/package.nix                        | 4 ++--
 pkgs/by-name/go/gotraceui/package.nix                     | 4 ++--
 pkgs/by-name/gp/gpustat/package.nix                       | 4 ++--
 pkgs/by-name/gr/graphite/package.nix                      | 4 ++--
 pkgs/by-name/ha/halloy/package.nix                        | 3 ++-
 pkgs/by-name/he/helio-workstation/package.nix             | 3 ++-
 pkgs/by-name/he/helm/package.nix                          | 3 ++-
 pkgs/by-name/he/hey-mail/package.nix                      | 3 ++-
 pkgs/by-name/hm/hmcl/package.nix                          | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                       | 2 +-
 pkgs/by-name/ho/hover/package.nix                         | 3 ++-
 pkgs/by-name/hu/hubstaff/package.nix                      | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                         | 4 ++--
 pkgs/by-name/hy/hyperspeedcube/package.nix                | 4 ++--
 pkgs/by-name/hy/hyprland/package.nix                      | 3 ++-
 pkgs/by-name/in/inlyne/package.nix                        | 3 ++-
 pkgs/by-name/is/isle-portable/package.nix                 | 3 ++-
 pkgs/by-name/jo/jogl/package.nix                          | 3 ++-
 pkgs/by-name/ju/jumpy/package.nix                         | 3 ++-
 .../ke/keylight-controller-mschneider82/package.nix       | 3 ++-
 pkgs/by-name/ki/kitty/package.nix                         | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                      | 4 ++--
 pkgs/by-name/kr/krillinai/package.nix                     | 3 ++-
 pkgs/by-name/la/lapce/package.nix                         | 3 ++-
 pkgs/by-name/le/legends-of-equestria/package.nix          | 3 ++-
 pkgs/by-name/li/liana/package.nix                         | 3 ++-
 pkgs/by-name/li/libation/package.nix                      | 3 ++-
 pkgs/by-name/li/libcosmicAppHook/package.nix              | 3 ++-
 pkgs/by-name/li/librearp-lv2/package.nix                  | 4 ++--
 pkgs/by-name/li/librearp/package.nix                      | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix          | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                        | 4 ++--
 pkgs/by-name/lo/louvre/package.nix                        | 4 ++--
 pkgs/by-name/lu/ludusavi/package.nix                      | 6 +++---
 pkgs/by-name/lu/lunacy/package.nix                        | 6 +++---
 pkgs/by-name/lu/lutgen-studio/package.nix                 | 3 ++-
 pkgs/by-name/lu/lutris/package.nix                        | 2 +-
 pkgs/by-name/ma/material-maker/package.nix                | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                   | 3 ++-
 pkgs/by-name/mi/microsoft-edge/package.nix                | 4 ++--
 pkgs/by-name/mi/midivisualizer/package.nix                | 4 ++--
 pkgs/by-name/mo/modrinth-app/package.nix                  | 3 ++-
 pkgs/by-name/mo/mongodb-compass/package.nix               | 3 ++-
 pkgs/by-name/mo/mousetweaks/package.nix                   | 3 ++-
 pkgs/by-name/ms/mslicer/package.nix                       | 3 ++-
 pkgs/by-name/mu/mullvad-vpn/package.nix                   | 3 ++-
 pkgs/by-name/mu/mutter/package.nix                        | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                      | 4 ++--
 pkgs/by-name/ne/neothesia/package.nix                     | 3 ++-
 pkgs/by-name/ne/neovide/package.nix                       | 3 ++-
 pkgs/by-name/ne/netbird/package.nix                       | 4 ++--
 pkgs/by-name/ne/netsurf-browser/package.nix               | 4 ++--
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix        | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                      | 3 ++-
 pkgs/by-name/no/noriskclient-launcher/package.nix         | 4 ++--
 pkgs/by-name/nz/nzportable/fteqw.nix                      | 5 +++--
 pkgs/by-name/oc/ocelot-desktop/package.nix                | 4 ++--
 pkgs/by-name/oc/oculante/package.nix                      | 4 ++--
 pkgs/by-name/od/odin2/package.nix                         | 4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                     | 4 ++--
 pkgs/by-name/om/omnissa-horizon-client/package.nix        | 2 +-
 pkgs/by-name/on/onagre/package.nix                        | 3 ++-
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix     | 3 ++-
 pkgs/by-name/op/openbox/package.nix                       | 4 ++--
 pkgs/by-name/op/opengothic/package.nix                    | 4 ++--
 pkgs/by-name/op/openmeters/package.nix                    | 3 ++-
 pkgs/by-name/op/opensubdiv/package.nix                    | 3 ++-
 pkgs/by-name/ou/outfly/package.nix                        | 4 ++--
 pkgs/by-name/pa/par-lang/package.nix                      | 3 ++-
 pkgs/by-name/pe/pencil/package.nix                        | 3 ++-
 pkgs/by-name/pi/pixieditor/package.nix                    | 4 ++--
 pkgs/by-name/pl/planetary_annihilation/package.nix        | 5 +++--
 pkgs/by-name/pl/plasticscm-client-gui/package.nix         | 2 +-
 pkgs/by-name/pl/plugdata/package.nix                      | 3 ++-
 pkgs/by-name/pl/pluginval/package.nix                     | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix               | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix              | 4 ++--
 pkgs/by-name/po/portablemc/package.nix                    | 4 ++--
 pkgs/by-name/po/postman/linux.nix                         | 4 ++--
 pkgs/by-name/pr/premid/package.nix                        | 4 ++--
 pkgs/by-name/pr/prismlauncher/package.nix                 | 4 ++--
 pkgs/by-name/pr/proteus/package.nix                       | 4 ++--
 pkgs/by-name/pu/pugl/package.nix                          | 3 ++-
 pkgs/by-name/pw/pw-viz/package.nix                        | 3 ++-
 pkgs/by-name/qd/qdelay/package.nix                        | 4 ++--
 pkgs/by-name/qq/qqmusic/package.nix                       | 3 ++-
 pkgs/by-name/ra/raccoin/package.nix                       | 3 ++-
 pkgs/by-name/ra/ragnarwm/package.nix                      | 4 ++--
 pkgs/by-name/ra/rapidraw/package.nix                      | 3 ++-
 pkgs/by-name/rd/rdesktop/package.nix                      | 4 ++--
 pkgs/by-name/re/react-native-debugger/package.nix         | 3 ++-
 pkgs/by-name/re/renoise/package.nix                       | 4 ++--
 pkgs/by-name/re/restish/package.nix                       | 3 ++-
 pkgs/by-name/ri/ringboard/package.nix                     | 3 ++-
 pkgs/by-name/ri/rio/package.nix                           | 4 ++--
 pkgs/by-name/ri/ripplerx/package.nix                      | 4 ++--
 pkgs/by-name/ro/roam-research/linux.nix                   | 4 ++--
 pkgs/by-name/ru/ruffle/package.nix                        | 4 ++--
 pkgs/by-name/ru/rusty-path-of-building/package.nix        | 3 ++-
 pkgs/by-name/ru/rusty-psn/package.nix                     | 3 ++-
 pkgs/by-name/rx/rx/package.nix                            | 3 ++-
 pkgs/by-name/ry/rymdport/package.nix                      | 3 ++-
 pkgs/by-name/ry/ryubing/package.nix                       | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                | 2 +-
 pkgs/by-name/sa/saleae-logic/package.nix                  | 4 ++--
 pkgs/by-name/sc/scilab-bin/package.nix                    | 3 ++-
 pkgs/by-name/sc/scrolls/package.nix                       | 4 ++--
 pkgs/by-name/sd/sdl3/package.nix                          | 4 ++--
 pkgs/by-name/se/segger-jlink/qt4-bundled.nix              | 3 ++-
 pkgs/by-name/se/segger-ozone/package.nix                  | 4 ++--
 pkgs/by-name/se/servo/package.nix                         | 3 ++-
 pkgs/by-name/sf/sfml/package.nix                          | 4 ++--
 pkgs/by-name/sf/sfml_2/package.nix                        | 4 ++--
 pkgs/by-name/sg/sg-323/package.nix                        | 4 ++--
 pkgs/by-name/sh/show-midi/package.nix                     | 4 ++--
 pkgs/by-name/sh/shticker-book-unwritten/package.nix       | 2 +-
 pkgs/by-name/si/signal-desktop-bin/generic.nix            | 4 ++--
 pkgs/by-name/sk/skyemu/package.nix                        | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                           | 3 ++-
 pkgs/by-name/sl/slint-lsp/package.nix                     | 3 ++-
 pkgs/by-name/sn/snapmaker-luban/package.nix               | 4 ++--
 pkgs/by-name/sn/sniffnet/package.nix                      | 3 ++-
 pkgs/by-name/sn/snowemu/package.nix                       | 3 ++-
 pkgs/by-name/so/socalabs-papu/package.nix                 | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix               | 4 ++--
 pkgs/by-name/so/socalabs-sid/package.nix                  | 3 ++-
 pkgs/by-name/so/socalabs-sn76489/package.nix              | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                  | 4 ++--
 pkgs/by-name/so/sointu/package.nix                        | 3 ++-
 pkgs/by-name/so/sonobus/package.nix                       | 4 ++--
 pkgs/by-name/so/sourcegit/package.nix                     | 4 ++--
 pkgs/by-name/sp/space-station-14-launcher/package.nix     | 4 ++--
 pkgs/by-name/sp/spectrwm/package.nix                      | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                         | 3 ++-
 pkgs/by-name/st/staruml/package.nix                       | 3 ++-
 pkgs/by-name/st/stochas/package.nix                       | 4 ++--
 pkgs/by-name/st/styluslabs-write/package.nix              | 3 ++-
 pkgs/by-name/su/sumo/package.nix                          | 3 ++-
 pkgs/by-name/su/supersonic/package.nix                    | 3 ++-
 pkgs/by-name/su/surfer/package.nix                        | 4 ++--
 pkgs/by-name/su/surge-XT/package.nix                      | 4 ++--
 pkgs/by-name/sx/sxcs/package.nix                          | 4 ++--
 pkgs/by-name/ta/tableplus/linux.nix                       | 3 ++-
 pkgs/by-name/ta/tauon/package.nix                         | 4 ++--
 pkgs/by-name/te/tev/package.nix                           | 3 ++-
 pkgs/by-name/tk/tkmm/package.nix                          | 4 ++--
 pkgs/by-name/to/tonelib-gfx/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-jam/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-metal/package.nix                 | 4 ++--
 pkgs/by-name/to/tonelib-noisereducer/package.nix          | 4 ++--
 pkgs/by-name/to/tonelib-zoom/package.nix                  | 4 ++--
 pkgs/by-name/to/touchosc/package.nix                      | 4 ++--
 pkgs/by-name/tr/transito/package.nix                      | 3 ++-
 pkgs/by-name/tu/tunefish/package.nix                      | 4 ++--
 pkgs/by-name/ty/typora/package.nix                        | 2 +-
 pkgs/by-name/uh/uhhyou-plugins-juce/package.nix           | 4 ++--
 pkgs/by-name/uh/uhhyou-plugins/package.nix                | 4 ++--
 pkgs/by-name/ui/uiua/package.nix                          | 3 ++-
 pkgs/by-name/un/unityhub/package.nix                      | 2 +-
 pkgs/by-name/un/universal-android-debloater/package.nix   | 3 ++-
 pkgs/by-name/up/upwork/package.nix                        | 4 ++--
 pkgs/by-name/ur/urdf-viz/package.nix                      | 5 +++--
 pkgs/by-name/v2/v2rayn/package.nix                        | 3 ++-
 pkgs/by-name/va/vaporizer2/package.nix                    | 4 ++--
 pkgs/by-name/va/vatprism/package.nix                      | 4 ++--
 pkgs/by-name/ve/veloren/package.nix                       | 4 ++--
 pkgs/by-name/vi/viber/package.nix                         | 3 ++-
 pkgs/by-name/vi/vinegar/package.nix                       | 3 ++-
 pkgs/by-name/vi/vintagestory/package.nix                  | 3 ++-
 pkgs/by-name/vi/vivaldi/package.nix                       | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix            | 3 ++-
 pkgs/by-name/vo/voxinput/package.nix                      | 3 ++-
 pkgs/by-name/wa/wallutils/package.nix                     | 4 ++--
 pkgs/by-name/wa/warp-terminal/package.nix                 | 3 ++-
 pkgs/by-name/we/webex/package.nix                         | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                    | 3 ++-
 pkgs/by-name/we/weston/package.nix                        | 4 ++--
 pkgs/by-name/we/weylus/package.nix                        | 3 ++-
 pkgs/by-name/wi/wiliwili/package.nix                      | 3 ++-
 pkgs/by-name/wi/wired/package.nix                         | 3 ++-
 pkgs/by-name/wo/wolf-shaper/package.nix                   | 4 ++--
 pkgs/by-name/wo/wonderdraft/package.nix                   | 3 ++-
 pkgs/by-name/xc/xcolor/package.nix                        | 4 ++--
 pkgs/by-name/xc/xcur2png/package.nix                      | 4 ++--
 pkgs/by-name/xl/xlayoutdisplay/package.nix                | 3 ++-
 pkgs/by-name/xm/xmoji/package.nix                         | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                         | 4 ++--
 pkgs/by-name/ya/yarg/package.nix                          | 4 ++--
 pkgs/by-name/ys/ysfx/package.nix                          | 4 ++--
 pkgs/by-name/ze/zeroad-unwrapped/package.nix              | 6 +++---
 pkgs/by-name/zl/zlcompressor/package.nix                  | 4 ++--
 pkgs/by-name/zl/zlequalizer/package.nix                   | 4 ++--
 pkgs/by-name/zl/zlsplitter/package.nix                    | 4 ++--
 pkgs/by-name/zo/zotero-beta/package.nix                   | 3 ++-
 pkgs/by-name/zo/zotero/linux.nix                          | 3 ++-
 pkgs/desktops/enlightenment/efl/default.nix               | 3 ++-
 pkgs/desktops/lumina/lumina/default.nix                   | 3 ++-
 pkgs/desktops/lxqt/lxqt-config/default.nix                | 4 ++--
 pkgs/development/compilers/flutter/engine/package.nix     | 3 ++-
 pkgs/development/compilers/jetbrains-jdk/17.nix           | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix      | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix            | 4 ++--
 pkgs/development/cuda-modules/packages/nsight_systems.nix | 3 ++-
 pkgs/development/interpreters/python/conda/default.nix    | 2 +-
 pkgs/development/libraries/allegro/5.nix                  | 4 ++--
 pkgs/development/libraries/allegro/default.nix            | 4 ++--
 pkgs/development/libraries/fltk/1.4.nix                   | 4 ++--
 pkgs/development/libraries/fltk/default.nix               | 4 ++--
 pkgs/development/libraries/fox/default.nix                | 4 ++--
 pkgs/development/libraries/fox/fox-1.6.nix                | 4 ++--
 pkgs/development/libraries/gtk/2.x.nix                    | 4 ++--
 pkgs/development/libraries/gtk/3.x.nix                    | 3 ++-
 pkgs/development/libraries/gtk/4.x.nix                    | 3 ++-
 .../libraries/kde-frameworks/frameworkintegration.nix     | 4 ++--
 pkgs/development/libraries/libopenshot-audio/default.nix  | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix        | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix   | 4 ++--
 .../libraries/qt-6/modules/qtwebengine/default.nix        | 4 ++--
 pkgs/development/libraries/vtk/generic.nix                | 4 ++--
 pkgs/development/mobile/androidenv/emulator.nix           | 2 +-
 pkgs/development/ocaml-modules/raylib/default.nix         | 4 ++--
 pkgs/development/tools/godot/3/default.nix                | 4 ++--
 pkgs/development/tools/godot/common.nix                   | 6 +++---
 pkgs/development/tools/nwjs/default.nix                   | 3 ++-
 pkgs/games/fteqw/default.nix                              | 3 ++-
 pkgs/games/stuntrally/default.nix                         | 4 ++--
 pkgs/kde/gear/kio-extras/default.nix                      | 4 ++--
 pkgs/kde/plasma/plasma-desktop/default.nix                | 3 ++-
 pkgs/kde/plasma/plasma-integration/default.nix            | 4 ++--
 pkgs/kde/plasma/plasma-workspace/default.nix              | 3 ++-
 pkgs/servers/mir/common.nix                               | 4 ++--
 pkgs/tools/security/keybase/gui.nix                       | 3 ++-
 336 files changed, 670 insertions(+), 536 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index c62ed4964bb7..89ca6b27b1cb 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -20,6 +20,7 @@
   wrapGAppsHook3,
   xdg-utils,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   zlib,
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
     # libjpeg8 is required for converting jpeg's to colour palettes
     libjpeg
     libxcb
-    xorg.libXcursor
+    libxcursor
     libx11
     xorg.libXtst
     libxkbcommon
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index fa15010e4c3b..6221e2c91444 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -27,6 +27,7 @@
   xcb-imdkit,
   xdg-utils,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   zlib,
@@ -67,7 +68,7 @@ stdenv.mkDerivation rec {
     libjpeg
     libnghttp2
     libxcb
-    xorg.libXcursor
+    libxcursor
     libx11
     xorg.libXtst
     libxkbcommon
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index f4ca3d1e4013..838362f5fa85 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -45,7 +45,7 @@
   xcbutilcursor,
   libxkbfile,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -180,7 +180,7 @@ let
             libsm
             libxkbfile
             libxcomposite
-            libXcursor
+            libxcursor
             libXdamage
             libXfixes
             libGL
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index cf3e020bf5b7..45693642de3d 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -31,7 +31,7 @@
   imagemagick,
   jansson,
   libxaw,
-  libXcursor,
+  libxcursor,
   libXft,
   libXi,
   libXpm,
@@ -485,7 +485,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = lib.optionalString (stdenv.hostPlatform.isLinux && withX && toolkit == "lucid") ''
-    patchelf --add-rpath ${lib.makeLibraryPath [ libXcursor ]} $out/bin/emacs
+    patchelf --add-rpath ${lib.makeLibraryPath [ libxcursor ]} $out/bin/emacs
     patchelf --add-needed "libXcursor.so.1" "$out/bin/emacs"
   '';
 
diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 0841003e8382..936d9b87ed8f 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -167,7 +167,7 @@ stdenv.mkDerivation (
           [
             libx11
             libxcomposite
-            xorg.libXcursor
+            libxcursor
             xorg.libXext
             xorg.libXfixes
             xorg.libXi
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index a1434745b8fc..a5009b5fa9a2 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -8,7 +8,7 @@
   libice,
   libsm,
   libXi,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrandr,
   fontconfig,
@@ -63,7 +63,7 @@ buildDotnetModule rec {
     libice
     libsm
     libXi
-    libXcursor
+    libxcursor
     libXext
     libXrandr
     fontconfig
diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index 1782a051373e..39445487601e 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -20,6 +20,7 @@
   freetype,
   pugixml,
   xorg,
+  libxcursor,
   nix-update-script,
 }:
 
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     pugixml
     xorg.libXrandr
     xorg.libXinerama
-    xorg.libXcursor
+    libxcursor
   ];
 
   # Yes, this is PRE configure. The configure phase uses cmake
diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index 73dd02516948..982d2e0764e2 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -11,7 +11,7 @@
   udev,
   libglvnd,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   libXrandr,
   libXfixes,
@@ -59,7 +59,7 @@ stdenvNoCC.mkDerivation {
     libjpeg8
     curl
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXrandr
     libXfixes
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index c8dde22e0a70..3e7133398dfc 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -60,7 +60,7 @@
   gtk3,
   dbus-glib,
   libXScrnSaver,
-  libXcursor,
+  libxcursor,
   libXtst,
   libxshmfence,
   libGLU,
@@ -358,7 +358,7 @@ let
       gtk3
       dbus-glib
       libXScrnSaver
-      libXcursor
+      libxcursor
       libXtst
       libxshmfence
       libGLU
@@ -418,7 +418,7 @@ let
       gtk3
       dbus-glib
       libXScrnSaver
-      libXcursor
+      libxcursor
       libXtst
       libxshmfence
       libGLU
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 96b1f3517638..8e73ad125483 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -35,7 +35,7 @@
   libx11,
   libXScrnSaver,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
       libunity
       libuuid
       libva
-      libXcursor
+      libxcursor
       libXdamage
       libXext
       libXfixes
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index 492045c81906..ff49e71e2436 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   dpkg,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   atk,
@@ -71,7 +72,7 @@ stdenv.mkDerivation (
     ];
     buildInputs = extraBuildInputs ++ [
       xorg.libXi
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXrandr
       libxcomposite
diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
index 3db0eabb9437..95a276848d96 100644
--- a/pkgs/applications/networking/instant-messengers/ripcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
@@ -14,6 +14,7 @@
   imagemagick,
   twemoji-color-font,
   xorg,
+  libxcursor,
   libx11,
   libsodium,
   libopus,
@@ -55,7 +56,7 @@ mkDerivation rec {
     qtimageformats
     libx11
     xorg.libXScrnSaver
-    xorg.libXcursor
+    libxcursor
     xorg.xkeyboardconfig
   ];
 
@@ -86,7 +87,7 @@ mkDerivation rec {
     makeQtWrapper $out/Ripcord $out/bin/ripcord \
       --chdir "$out" \
       --set FONTCONFIG_FILE "${fontsConf}" \
-      --prefix LD_LIBRARY_PATH ":" "${xorg.libXcursor}/lib" \
+      --prefix LD_LIBRARY_PATH ":" "${libxcursor}/lib" \
       --prefix QT_XKB_CONFIG_ROOT ":" "${xorg.xkeyboardconfig}/share/X11/xkb" \
       --set RIPCORD_ALLOW_UPDATES 0
 
diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
index a43b69f4b30d..3ee7aa78f9ab 100644
--- a/pkgs/applications/networking/netmaker/default.nix
+++ b/pkgs/applications/networking/netmaker/default.nix
@@ -9,6 +9,7 @@
     "netclient"
   ],
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -32,7 +33,7 @@ buildGoModule rec {
   buildInputs = [
     libglvnd
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index e8f22e41863c..bec9195fd5b0 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix
@@ -6,7 +6,7 @@
   makeDesktopItem,
   libXrender,
   libXrandr,
-  libXcursor,
+  libxcursor,
   libx11,
   libXext,
   libXi,
@@ -29,7 +29,7 @@ let
   libPath = lib.makeLibraryPath [
     libXrender
     libXrandr
-    libXcursor
+    libxcursor
     libx11
     libXext
     libXi
@@ -72,7 +72,7 @@ mkDerivation rec {
   buildInputs = [
     libXrender
     libXrandr
-    libXcursor
+    libxcursor
     libx11
     libXext
     libXi
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index 90e269149459..49fe9da53939 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -17,6 +17,7 @@
   unixODBC,
   xkeyboard_config,
   xorg,
+  libxcursor,
   libx11,
   libsm,
   libice,
@@ -74,7 +75,7 @@ stdenv.mkDerivation rec {
     xorg.libXmu
     xorg.libXrender
     libxcb
-    xorg.libXcursor
+    libxcursor
     xorg.libXfixes
     xorg.libXrandr
     libice
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index ebdd018d64ad..76545ef56dad 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -7,7 +7,7 @@
   gccForLibs,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXi,
@@ -49,7 +49,7 @@ let
       gccForLibs
       libx11
       libxcomposite
-      libXcursor
+      libxcursor
       libXdamage
       libXext
       libXi
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index e5db25f4a5f2..0fa5931a7987 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -78,7 +79,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcb
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index cf3fffe5602f..465fc7743911 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -13,7 +13,7 @@
   libx11,
   xorgproto,
   libXext,
-  libXcursor,
+  libxcursor,
   libXfixes,
   libXmu,
   SDL2,
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libx11
     libXext
-    libXcursor
+    libxcursor
     libcap
     glib
     lvm2
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
index 5d634aa64573..e548b96d69f2 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
@@ -6,7 +6,7 @@
   pam,
   libxslt,
   libXext,
-  libXcursor,
+  libxcursor,
   libXmu,
   glib,
   libXrandr,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libxslt
     libXext
-    libXcursor
+    libxcursor
     pam
     libXmu
     libXrandr
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 1d64b6b457f4..ef307466f4b5 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -6,6 +6,7 @@
   dbus,
   kmod,
   xorg,
+  libxcursor,
   zlib,
   patchelf,
   makeWrapper,
@@ -108,7 +109,7 @@ stdenv.mkDerivation {
             xorg.libXext
             xorg.libXmu
             xorg.libXfixes
-            xorg.libXcursor
+            libxcursor
           ]
         } $i
     done
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index a2bbf2477d6e..e09cc9c5faa7 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -161,7 +161,7 @@ rec {
 
         xorg.libXinerama
         xorg.libXdamage
-        xorg.libXcursor
+        libxcursor
         xorg.libXrender
         xorg.libXScrnSaver
         xorg.libXxf86vm
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index fed265fdcfc9..5479efab8129 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -94,6 +94,7 @@ in
   onnxruntime,
   pango,
   xorg,
+  libxcursor,
   libx11,
   xorgproto,
   pixman,
@@ -562,7 +563,7 @@ buildStdenv.mkDerivation {
       nspr
       pango
       libx11
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXft
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index 42f5d8a3d75c..f91afd8daf53 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -10,7 +10,7 @@
   godot3-headless,
   libGLU,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXfixes,
   libXi,
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     git
     libGLU
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index c2b465ab4481..9bd1550dfc28 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -11,7 +11,7 @@
   godot3-export-templates,
   godot3-headless,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index 5c6418b76ee8..8bf1876535ab 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -5,7 +5,7 @@
   alsa-lib,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -38,7 +38,7 @@ buildGoModule rec {
     alsa-lib
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
index cfca2e980e31..d62902647bcc 100644
--- a/pkgs/by-name/ad/adlplug/package.nix
+++ b/pkgs/by-name/ad/adlplug/package.nix
@@ -12,7 +12,7 @@
   libXrandr,
   libXinerama,
   libXext,
-  libXcursor,
+  libxcursor,
 
   # Enabling JACK requires a JACK server at runtime, no fallback mechanism
   withJack ? false,
@@ -98,7 +98,7 @@ stdenv.mkDerivation {
     libXrandr
     libXinerama
     libXext
-    libXcursor
+    libxcursor
   ]
   ++ lib.optionals withJack [ libjack2 ];
 
diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index fbff3c9fc3c1..2a0a038b1d4a 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libXrandr,
   libXi,
-  libXcursor,
+  libxcursor,
   udev,
   alsa-lib,
   stdenv,
@@ -37,7 +37,7 @@ let
         libxkbcommon
         libxcb
         libx11
-        libXcursor
+        libxcursor
         libXrandr
         libXi
         vulkan-loader
@@ -79,7 +79,7 @@ rustPlatform.buildRustPackage {
     libx11
     libXrandr
     libXi
-    libXcursor
+    libxcursor
   ];
   nativeBuildInputs = [
     cmake
@@ -108,7 +108,7 @@ rustPlatform.buildRustPackage {
         libx11
         libXrandr
         libXi
-        libXcursor
+        libxcursor
       ];
     in
     ''
diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 0c8e284816ca..b08d28fe71fc 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   alsa-lib,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   freetype,
@@ -102,7 +103,7 @@ stdenv.mkDerivation {
     alsa-lib
     libx11
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index 1a644b3b57e7..0acbe752d53f 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -18,6 +18,7 @@
   freetype,
   libGL,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   libxkbcommon,
@@ -37,7 +38,7 @@ let
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libGL
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXxf86vm
     libxcb
diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index 093a3b293447..e3201f2e65ca 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -18,7 +18,7 @@
   libx11,
   libXi,
   libXrandr,
-  libXcursor,
+  libxcursor,
   libdrm,
   libglvnd,
   libogg,
@@ -112,7 +112,7 @@ rustPlatform.buildRustPackage rec {
     jack2
     lame
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXrandr
     libdrm
diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 68a9d8cc9fcc..3575d84a2f5b 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -10,7 +10,7 @@
   libxkbcommon,
   libXrandr,
   libXi,
-  libXcursor,
+  libxcursor,
   nix-update-script,
 }:
 
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage rec {
     libxkbcommon
     libXrandr
     libXi
-    libXcursor
+    libxcursor
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
index 811fe5e253d9..5515ce0007c4 100644
--- a/pkgs/by-name/an/anarch/package.nix
+++ b/pkgs/by-name/an/anarch/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   SDL2,
   xorg,
+  libxcursor,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXfixes
     xorg.libXext
diff --git a/pkgs/by-name/an/anvil-editor/package.nix b/pkgs/by-name/an/anvil-editor/package.nix
index 318e16c13d3a..ac821156a757 100644
--- a/pkgs/by-name/an/anvil-editor/package.nix
+++ b/pkgs/by-name/an/anvil-editor/package.nix
@@ -12,6 +12,7 @@
   vulkan-headers,
   libGL,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
 }:
@@ -61,7 +62,7 @@ buildGoModule (finalAttrs: {
     libGL
     libx11
     libxcb
-    xorg.libXcursor
+    libxcursor
     xorg.libXfixes
   ];
 
diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index 4b09797fba01..6ffa363f5882 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -18,7 +18,7 @@
   libXrandr,
   libXext,
   libXfixes,
-  libXcursor,
+  libxcursor,
   libXi,
   libXScrnSaver,
   makeDesktopItem,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXext
     libXfixes
-    libXcursor
+    libxcursor
     libXi
     libXScrnSaver
   ];
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 12574b537f1b..5cb2fe947f46 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -76,7 +77,7 @@ let
     libx11
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
index 39dfe0b10194..b77954232492 100644
--- a/pkgs/by-name/ar/arrow/package.nix
+++ b/pkgs/by-name/ar/arrow/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libpulseaudio,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXrandr,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libpulseaudio
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXrandr
diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 3fdf893ceae2..44665811c608 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -17,7 +17,7 @@
   libpng,
   libwebp,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXxf86vm,
@@ -84,7 +84,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libpng
     libwebp
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXxf86vm
diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 20d073c9c7d5..b56e3a69f1f5 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -17,6 +17,7 @@
   libpulseaudio,
   udev,
   xorg,
+  libxcursor,
   libx11,
 }:
 let
@@ -65,7 +66,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         libpulseaudio
         udev
         libx11
-        xorg.libXcursor
+        libxcursor
         xorg.libXxf86vm
       ]
       ++ lib.optional gamemodeSupport gamemode.lib
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index f1f70dbe1b3b..b508ad8511cf 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -8,7 +8,7 @@
   libice,
   libsm,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXrandr,
@@ -86,7 +86,7 @@ stdenvNoCC.mkDerivation (
           --replace-fail '"libXrandr.so.2"' '"${lib.getLib libXrandr}/lib/libXrandr.so.2"' \
           --replace-fail '"libXext.so.6"' '"${lib.getLib libXext}/lib/libXext.so.6"' \
           --replace-fail '"libXi.so.6"' '"${lib.getLib libXi}/lib/libXi.so.6"' \
-          --replace-fail '"libXcursor.so.1"' '"${lib.getLib libXcursor}/lib/libXcursor.so.1"'
+          --replace-fail '"libXcursor.so.1"' '"${lib.getLib libxcursor}/lib/libXcursor.so.1"'
 
         # from RestoreAdditionalProjectSources, which isn't supported by nuget-to-json
         dotnet nuget add source https://pkgs.dev.azure.com/dnceng/public/_packaging/dotnet8-transport/nuget/v3/index.json
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index 2e9fae6a8329..612949c64703 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -69,7 +70,7 @@ stdenv.mkDerivation rec {
     libxshmfence
     libxkbcommon
     xorg.libXi
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXrandr
     libxcomposite
diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
index 16e2a51a756a..9a7723ae477a 100644
--- a/pkgs/by-name/az/azpainter/package.nix
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
   libiconv,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   freetype,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXi
     freetype
diff --git a/pkgs/by-name/be/bepass/package.nix b/pkgs/by-name/be/bepass/package.nix
index bdd19c2a9a1d..2b3245fea39e 100644
--- a/pkgs/by-name/be/bepass/package.nix
+++ b/pkgs/by-name/be/bepass/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   glfw,
   xorg,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXinerama,
   xinput,
@@ -34,7 +34,7 @@ buildGoModule rec {
   buildInputs = lib.optionals enableGUI [
     glfw
     xorg.libXft
-    libXcursor
+    libxcursor
     libXrandr
     libXinerama
     libXi
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index 35d57391b99a..4ca7d6e4571c 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -17,7 +17,7 @@
   libXrandr,
   libXinerama,
   libXext,
-  libXcursor,
+  libxcursor,
   libXScrnSaver,
   libGL,
   libxcb,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXinerama
     libXext
-    libXcursor
+    libxcursor
     libXScrnSaver
     curl
     gtk3
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       libXrandr
       libXinerama
       libXext
-      libXcursor
+      libxcursor
       libXScrnSaver
     ]
   }";
diff --git a/pkgs/by-name/bi/binocle/package.nix b/pkgs/by-name/bi/binocle/package.nix
index 42ad9af2f2f4..422ac8318ff6 100644
--- a/pkgs/by-name/bi/binocle/package.nix
+++ b/pkgs/by-name/bi/binocle/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   makeWrapper,
   xorg,
+  libxcursor,
   libx11,
   vulkan-loader,
 }:
@@ -31,7 +32,7 @@ rustPlatform.buildRustPackage rec {
       --suffix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           libx11
-          xorg.libXcursor
+          libxcursor
           xorg.libXi
           xorg.libXrandr
           vulkan-loader
diff --git a/pkgs/by-name/bi/bitwig-studio3/package.nix b/pkgs/by-name/bi/bitwig-studio3/package.nix
index 8ede870dbe0c..216e0364439c 100644
--- a/pkgs/by-name/bi/bitwig-studio3/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio3/package.nix
@@ -10,6 +10,7 @@
   gtk3,
   lib,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   libglvnd,
@@ -58,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
     libx11
     libglvnd
-    xorg.libXcursor
+    libxcursor
     (lib.getLib stdenv.cc.cc)
   ];
 
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index 054637f28abc..0c358cc61b2f 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -34,6 +34,7 @@
   unzip,
   xdg-utils,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxkbfile,
@@ -79,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/bo/boilr/package.nix b/pkgs/by-name/bo/boilr/package.nix
index 3656496b0bdc..9fc78df94290 100644
--- a/pkgs/by-name/bo/boilr/package.nix
+++ b/pkgs/by-name/bo/boilr/package.nix
@@ -6,6 +6,7 @@
   clangStdenv,
   gtk3,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   perl,
@@ -28,7 +29,7 @@ let
     wayland
 
     # WINIT_UNIX_BACKEND=x11
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXi
     libx11
diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index e1ee65d74f21..465935351b39 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -7,7 +7,7 @@
   alsa-lib,
   fontconfig,
   mesa_glu,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   xinput,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     fontconfig
     mesa_glu
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     xinput
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index d41aefe8f77d..6bf6ff42f1d3 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -34,7 +34,7 @@ let
             libxaw
             libxcb
             libxcomposite
-            xorg.libXcursor
+            libxcursor
             xorg.libXdmcp
             xorg.libXext
             xorg.libXi
diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
index 50d2554df766..39ad5d5ed3aa 100644
--- a/pkgs/by-name/bo/box2d/package.nix
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -14,7 +14,7 @@
   imgui,
   libGLU,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   libXinerama,
   libXrandr,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
     libGLU
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix
index 1ea5b310ce88..b3f9d6ae9810 100644
--- a/pkgs/by-name/bo/box2d_2/package.nix
+++ b/pkgs/by-name/bo/box2d_2/package.nix
@@ -11,7 +11,7 @@
   glfw3,
   libGLU,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   libXinerama,
   libXrandr,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     glfw3
     libGLU
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 4baa380e8d88..67120bde71b3 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -24,7 +24,7 @@
   libx11,
   libXScrnSaver,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -115,7 +115,7 @@ let
     libxkbcommon
     libXScrnSaver
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index a5ace39ef8df..7c102f2a6e6d 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -10,7 +10,7 @@
   lib,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrandr,
   libarchive,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     jansson
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXrandr
     libarchive
diff --git a/pkgs/by-name/ca/cargo-ui/package.nix b/pkgs/by-name/ca/cargo-ui/package.nix
index 6f0dfbedfa84..50749ac4b0e2 100644
--- a/pkgs/by-name/ca/cargo-ui/package.nix
+++ b/pkgs/by-name/ca/cargo-ui/package.nix
@@ -10,6 +10,7 @@
   fontconfig,
   libGL,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
 }:
@@ -38,7 +39,7 @@ rustPlatform.buildRustPackage rec {
     fontconfig
     libGL
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
     libxcb
diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
index f7390e3e673b..e6edbc9c5b28 100644
--- a/pkgs/by-name/ce/celeste64/package.nix
+++ b/pkgs/by-name/ce/celeste64/package.nix
@@ -13,6 +13,7 @@
   wayland,
   libdecor,
   xorg,
+  libxcursor,
   libx11,
   libxkbcommon,
   libdrm,
@@ -48,7 +49,7 @@ buildDotnetModule rec {
     libx11
     xorg.libXfixes
     xorg.libXext
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ]
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 46b026c9e14c..4e741c5406f6 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -138,7 +138,7 @@ buildFHSEnv {
       xorg.libXfixes
       xorg.libXext
       libxcb
-      xorg.libXcursor
+      libxcursor
       xorg.libXinerama
       xorg.libXi
       xorg.libXrandr
diff --git a/pkgs/by-name/ce/centerpiece/package.nix b/pkgs/by-name/ce/centerpiece/package.nix
index 182f33b4a67c..1cb966a9d099 100644
--- a/pkgs/by-name/ce/centerpiece/package.nix
+++ b/pkgs/by-name/ce/centerpiece/package.nix
@@ -11,6 +11,7 @@
   wayland,
   enableX11 ? true,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -37,7 +38,7 @@ rustPlatform.buildRustPackage rec {
   ]
   ++ lib.optionals enableX11 [
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/ch/chiptrack/package.nix b/pkgs/by-name/ch/chiptrack/package.nix
index 9be0aab808f0..704a8b01a7de 100644
--- a/pkgs/by-name/ch/chiptrack/package.nix
+++ b/pkgs/by-name/ch/chiptrack/package.nix
@@ -19,7 +19,7 @@
   libjpeg,
   libxkbcommon,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXrandr,
@@ -115,7 +115,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
             libglvnd
             libxkbcommon
             libx11
-            libXcursor
+            libxcursor
             libXext
             libXrandr
             libXi
diff --git a/pkgs/by-name/ch/chow-centaur/package.nix b/pkgs/by-name/ch/chow-centaur/package.nix
index 08aae7013add..6db5c95a84d5 100644
--- a/pkgs/by-name/ch/chow-centaur/package.nix
+++ b/pkgs/by-name/ch/chow-centaur/package.nix
@@ -11,7 +11,7 @@
   xcbutil,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   alsa-lib,
   libjack2,
   lv2,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutil
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     alsa-lib
     libjack2
     lv2
diff --git a/pkgs/by-name/ch/chow-kick/package.nix b/pkgs/by-name/ch/chow-kick/package.nix
index fb4716d53c96..fbad05555183 100644
--- a/pkgs/by-name/ch/chow-kick/package.nix
+++ b/pkgs/by-name/ch/chow-kick/package.nix
@@ -7,7 +7,7 @@
   freetype,
   lib,
   libGL,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     freetype
     libGL
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ch/chow-phaser/package.nix b/pkgs/by-name/ch/chow-phaser/package.nix
index d71c4124ad14..003074637f0a 100644
--- a/pkgs/by-name/ch/chow-phaser/package.nix
+++ b/pkgs/by-name/ch/chow-phaser/package.nix
@@ -12,7 +12,7 @@
   gtk3,
   lib,
   libGL,
-  libXcursor,
+  libxcursor,
   libXdmcp,
   libXext,
   libXinerama,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     gtk3
     libGL
-    libXcursor
+    libxcursor
     libXdmcp
     libXext
     libXinerama
diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index e61a13ab1618..2a795100bba5 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   lib,
   libGL,
-  libXcursor,
+  libxcursor,
   libXdmcp,
   libXext,
   libXinerama,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     gtk3
     libGL
-    libXcursor
+    libxcursor
     libXdmcp
     libXext
     libXinerama
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index 5c4678d1f41f..3131cb313320 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libsm,
@@ -87,7 +88,7 @@ let
       libx11
       xorg.libXScrnSaver
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/cl/clipqr/package.nix b/pkgs/by-name/cl/clipqr/package.nix
index 5bbcdb496bdf..08fd15248f39 100644
--- a/pkgs/by-name/cl/clipqr/package.nix
+++ b/pkgs/by-name/cl/clipqr/package.nix
@@ -5,7 +5,7 @@
   lib,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -38,7 +38,7 @@ buildGoModule rec {
   buildInputs = [
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index c1362d517a44..11bb3785a5a2 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -8,7 +8,7 @@
   alsa-lib,
   dbus,
   libGL,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Run-time libraries (loaded with dlopen)
     dbus
     libGL
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/co/coppwr/package.nix b/pkgs/by-name/co/coppwr/package.nix
index f9559b3ceca3..45a02892b7ab 100644
--- a/pkgs/by-name/co/coppwr/package.nix
+++ b/pkgs/by-name/co/coppwr/package.nix
@@ -9,6 +9,7 @@
   wayland,
   libGL,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -36,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     vulkan-loader
     wayland
     libGL
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     libx11
   ];
diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
index d4e46b39271a..2a7bf5313ae6 100644
--- a/pkgs/by-name/cr/crusader/package.nix
+++ b/pkgs/by-name/cr/crusader/package.nix
@@ -14,6 +14,7 @@
   libgcc,
   libxkbcommon,
   xorg,
+  libxcursor,
   libx11,
 
   libGL,
@@ -52,7 +53,7 @@ rustPlatform.buildRustPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
   ];
 
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index 4d308b84cfb1..ed7e45507553 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -9,7 +9,7 @@
   freetype,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdmcp,
   libXext,
   libXinerama,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXdmcp
     libXext
     libXinerama
diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index 687798b1610c..3148ca2ef1ac 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -13,6 +13,7 @@
   openexr,
   onetbb,
   xorg,
+  libxcursor,
   libx11,
   ilmbase,
   llvmPackages,
@@ -48,7 +49,7 @@ stdenv.mkDerivation {
     openexr
     onetbb
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXi
     xorg.libXinerama
diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 4e15a46526e2..ece9ca3c8756 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -7,7 +7,7 @@
   lib,
   libGL,
   libXScrnSaver,
-  libXcursor,
+  libxcursor,
   libXi,
   libXinerama,
   libXrandr,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libGL
     libXScrnSaver
-    libXcursor
+    libxcursor
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/da/darktile/package.nix b/pkgs/by-name/da/darktile/package.nix
index 152240113866..1c669200a262 100644
--- a/pkgs/by-name/da/darktile/package.nix
+++ b/pkgs/by-name/da/darktile/package.nix
@@ -3,7 +3,7 @@
   lib,
   pkg-config,
   libx11,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXinerama,
   libXi,
@@ -31,7 +31,7 @@ buildGoModule rec {
 
   buildInputs = [
     libx11
-    libXcursor
+    libxcursor
     libXrandr
     libXinerama
     libXi
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 76c3a9f55367..0e994dd2a415 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libsm,
@@ -230,7 +231,7 @@ buildFHSEnv {
       libsm
       libx11
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/de/delayarchitect/package.nix b/pkgs/by-name/de/delayarchitect/package.nix
index 5384b6cc3b14..1b099090713e 100644
--- a/pkgs/by-name/de/delayarchitect/package.nix
+++ b/pkgs/by-name/de/delayarchitect/package.nix
@@ -7,7 +7,7 @@
   libXext,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   freetype,
   alsa-lib,
   cmake,
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     libXext
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     freetype
     alsa-lib
   ];
diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
index df777dbeff3d..f3a8be7e097e 100644
--- a/pkgs/by-name/de/dexed/package.nix
+++ b/pkgs/by-name/de/dexed/package.nix
@@ -9,7 +9,7 @@
   libXrandr,
   libXinerama,
   libXext,
-  libXcursor,
+  libxcursor,
   freetype,
   alsa-lib,
   libjack2,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libXext
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     freetype
diff --git a/pkgs/by-name/di/diopser/package.nix b/pkgs/by-name/di/diopser/package.nix
index b545dcb920b7..e073343c5b5b 100644
--- a/pkgs/by-name/di/diopser/package.nix
+++ b/pkgs/by-name/di/diopser/package.nix
@@ -12,7 +12,7 @@
   libXrandr,
   libXinerama,
   libXext,
-  libXcursor,
+  libxcursor,
 }:
 
 let
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
     libXrandr
     libXinerama
     libXext
-    libXcursor
+    libxcursor
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index 1abb77a5d316..f9d27127503a 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -7,7 +7,7 @@
   freetype,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrender,
   meson,
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
     freetype
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXrender
   ];
diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index 7174c5be81c5..6a847d9e9618 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -20,7 +20,7 @@
   libsndfile,
   libsysprof-capture,
   libvorbis,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index dc145050eb90..07be9704f2f8 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -144,7 +144,7 @@ buildFHSEnv {
       libxshmfence
 
       # for running Electron before 11.0.0 inside
-      xorg.libXcursor
+      libxcursor
       xorg.libXi
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/by-name/em/emulsion/package.nix b/pkgs/by-name/em/emulsion/package.nix
index 691cb7630a88..2ad98596e347 100644
--- a/pkgs/by-name/em/emulsion/package.nix
+++ b/pkgs/by-name/em/emulsion/package.nix
@@ -9,7 +9,7 @@
   python3,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   libXrandr,
   libXxf86vm,
@@ -21,7 +21,7 @@ let
   rpathLibs = [
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/en/ensemble-chorus/package.nix b/pkgs/by-name/en/ensemble-chorus/package.nix
index 17668f30ced8..25fc6036e600 100644
--- a/pkgs/by-name/en/ensemble-chorus/package.nix
+++ b/pkgs/by-name/en/ensemble-chorus/package.nix
@@ -7,7 +7,7 @@
   freetype,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   lv2,
   libjack2,
   cmake,
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
     freetype
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     lv2
     libjack2
   ];
diff --git a/pkgs/by-name/ep/epick/package.nix b/pkgs/by-name/ep/epick/package.nix
index 12b7449b7e1e..82885b3dc22e 100644
--- a/pkgs/by-name/ep/epick/package.nix
+++ b/pkgs/by-name/ep/epick/package.nix
@@ -9,6 +9,7 @@
   freetype,
   libGL,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -35,7 +36,7 @@ rustPlatform.buildRustPackage rec {
     fontconfig
     freetype
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/ev/everspace/package.nix b/pkgs/by-name/ev/everspace/package.nix
index c0bbfc6423d0..9adda070ed6d 100644
--- a/pkgs/by-name/ev/everspace/package.nix
+++ b/pkgs/by-name/ev/everspace/package.nix
@@ -18,6 +18,7 @@
 
   # Unreal Engine 4 Dependencies
   xorg,
+  libxcursor,
   libxau,
   libx11,
   libxcb,
@@ -57,7 +58,7 @@ stdenv.mkDerivation rec {
     libx11
     xorg.libXScrnSaver
     libxau
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index 3da87d7a21d8..d653faa71dda 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -69,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
         libx11
         libxcb
         libxcomposite
-        xorg.libXcursor
+        libxcursor
         xorg.libXdamage
         xorg.libXext
         xorg.libXfixes
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 2bcec1be71ae..351aea6d397a 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -7,7 +7,7 @@
   libice,
   libsm,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -246,7 +246,7 @@ let
         libice
         libsm
         libx11
-        libXcursor
+        libxcursor
         libXext
         libXi
         libXinerama
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 5cc842f2d2ca..4b4cf49f13a6 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -23,7 +23,7 @@
   libx11,
   libXScrnSaver,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -98,7 +98,7 @@ let
     libx11
     libXScrnSaver
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index 94c8fc7145b1..772bad1a63a7 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -13,7 +13,7 @@
   libXrandr,
   libXinerama,
   libXext,
-  libXcursor,
+  libxcursor,
   freetype,
   alsa-lib,
 
@@ -73,7 +73,7 @@ let
     libXrandr
     libXinerama
     libXext
-    libXcursor
+    libxcursor
   ];
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
index c772e17bd6a2..18fe9cf158c0 100644
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ b/pkgs/by-name/fo/foxotron/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   libXi,
   libXext,
   libGLU,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libx11
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     libXi
     libXext
     alsa-lib
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index c97fd47a1ef5..fc26bffbceb5 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -20,7 +20,7 @@
   uriparser,
   zlib,
   libx11,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXdmcp,
   libXext,
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     icu
     libx11
-    libXcursor
+    libxcursor
     libXdamage
     libXdmcp
     libXext
diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
index 5cef168fcecf..bb7855e37be2 100644
--- a/pkgs/by-name/fu/furtherance/package.nix
+++ b/pkgs/by-name/fu/furtherance/package.nix
@@ -8,6 +8,7 @@
   openssl,
   pkg-config,
   xorg,
+  libxcursor,
   libx11,
   vulkan-loader,
   wayland,
@@ -35,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
     libx11
     xorg.libXScrnSaver
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     vulkan-loader
     wayland
diff --git a/pkgs/by-name/fv/fvwm2/package.nix b/pkgs/by-name/fv/fvwm2/package.nix
index 62413aaa4952..0da84971cda4 100644
--- a/pkgs/by-name/fv/fvwm2/package.nix
+++ b/pkgs/by-name/fv/fvwm2/package.nix
@@ -7,7 +7,7 @@
   fontconfig,
   freetype,
   fribidi,
-  libXcursor,
+  libxcursor,
   libXft,
   libXinerama,
   libXpm,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     fontconfig
     freetype
     fribidi
-    libXcursor
+    libxcursor
     libXft
     libXinerama
     libXpm
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 8d7d9c95ac2c..43c2d30de020 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -9,7 +9,7 @@
   fribidi,
   libsm,
   libx11,
-  libXcursor,
+  libxcursor,
   libXft,
   libXi,
   libXinerama,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     libsm
     libx11
-    libXcursor
+    libxcursor
     libXft
     libXi
     libXinerama
diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index 5be82a557a00..1f4bcee69954 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -5,7 +5,7 @@
 
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXi,
   libXrandr,
@@ -33,7 +33,7 @@ buildGoModule rec {
   buildInputs = [
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXinerama
     libXi
     libXrandr
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 9d2b64f40aba..7e9132c8994c 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   xwininfo,
@@ -147,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ [
       # gamescope uses a custom wlroots branch
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXi
diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index aba4f8524a02..9044abda532b 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXinerama,
   libXi,
@@ -43,7 +43,7 @@ buildGoModule rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXrandr
     libXinerama
     libXi
diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index 2b86f3ef5e54..fbc55f6866fc 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -8,6 +8,7 @@
   copyDesktopItems,
   autoPatchelfHook,
   xorg,
+  libxcursor,
   libx11,
   xrandr,
   libxcb,
@@ -75,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       libPath = lib.makeLibraryPath [
         libx11
         xorg.libXext
-        xorg.libXcursor
+        libxcursor
         xorg.libXrandr
         xorg.libXxf86vm
 
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 891f4f141601..558f7407ffd1 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -29,7 +29,7 @@
   libx11,
   libXScrnSaver,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -112,7 +112,7 @@ let
       udev
       libx11
       libXext
-      libXcursor
+      libxcursor
       libXi
       libxcb
       glib
diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index d6003982502d..56b5f34cf84b 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -12,7 +12,7 @@
   glib,
   gtk3,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXrandr,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
         glib
         gtk3
         libx11
-        libXcursor
+        libxcursor
         libXext
         libXi
         libXrandr
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index ddeb714c9733..736b3e04de1e 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -8,7 +8,7 @@
   vulkan-loader,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   libx11,
   libXi,
   libXext,
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     libx11
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     libXi
     libXext
     libXxf86vm
diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index ce3753ed51a2..18cb68d71ca3 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   libXi,
   libXext,
   libGLU,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libx11
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     libXi
     libXext
     libGLU
diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index 4a90bcb92d00..d12ef823856c 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -15,6 +15,7 @@
   libGL,
   libGLU,
   xorg,
+  libxcursor,
   libx11,
   libsm,
   libice,
@@ -57,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     xorg.libXrender
-    xorg.libXcursor
+    libxcursor
     xorg.libXfixes
     xorg.libXext
     xorg.libXft
diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
index f3d776d71fac..47af63889bc3 100644
--- a/pkgs/by-name/go/go-hass-agent/package.nix
+++ b/pkgs/by-name/go/go-hass-agent/package.nix
@@ -9,6 +9,7 @@
   writableTmpDirAsHomeHook,
   libglvnd,
   xorg,
+  libxcursor,
   go,
   nix-update-script,
 }:
@@ -52,7 +53,7 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [
     libglvnd
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/by-name/go/go2tv/package.nix b/pkgs/by-name/go/go2tv/package.nix
index e6507b6cc82b..d19652f5fbda 100644
--- a/pkgs/by-name/go/go2tv/package.nix
+++ b/pkgs/by-name/go/go2tv/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   xorg,
+  libxcursor,
   libx11,
   libglvnd,
   pkg-config,
@@ -26,7 +27,7 @@ buildGoModule rec {
 
   buildInputs = [
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXinerama
     xorg.libXi
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index a1127734cceb..5b0163612651 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -28,7 +28,7 @@
   libx11,
   libxcb,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -133,7 +133,7 @@ let
     libx11
     libxcb
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index f0b7f7f8678d..a95a7bd0882f 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -8,7 +8,7 @@
   bzip2,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libxkbcommon,
   libXi,
   moltenvk,
@@ -78,7 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # for X11
     libx11
-    libXcursor
+    libxcursor
     libXi
 
     # for wayland
diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index 6d70248a3206..5d37a9a13bf6 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -19,7 +19,7 @@
   nix-update-script,
   libx11,
   libxcb,
-  libXcursor,
+  libxcursor,
   libXi,
   libXrandr,
 }:
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage rec {
     wayland
     libx11
     libxcb
-    libXcursor
+    libxcursor
     libXi
     libXrandr
   ];
diff --git a/pkgs/by-name/go/gotraceui/package.nix b/pkgs/by-name/go/gotraceui/package.nix
index 8885c05521e4..0143db6b9d49 100644
--- a/pkgs/by-name/go/gotraceui/package.nix
+++ b/pkgs/by-name/go/gotraceui/package.nix
@@ -6,7 +6,7 @@
   libGL,
   libx11,
   libxcb,
-  libXcursor,
+  libxcursor,
   libXfixes,
   libxkbcommon,
   vulkan-headers,
@@ -44,7 +44,7 @@ buildGoModule rec {
     wayland
     libx11
     libxcb
-    libXcursor
+    libxcursor
     libXfixes
     libGL
   ];
diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
index d98e86704dd1..1c21ee37dbbe 100644
--- a/pkgs/by-name/gp/gpustat/package.nix
+++ b/pkgs/by-name/gp/gpustat/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   libXrandr,
   cmake,
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
     fontconfig
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXrandr
     libxkbcommon
diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index 7712045ffc2e..aec9910cbbc6 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -25,7 +25,7 @@
   vulkan-loader,
   libGL,
   libxkbcommon,
-  xorg,
+  libxcursor,
   libx11,
   libxcb,
 }:
@@ -125,7 +125,7 @@ let
     wayland
     openssl
     libxkbcommon
-    xorg.libXcursor
+    libxcursor
     libxcb
     libx11
   ];
diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 6eeefa85f8ae..7fc11a20bf97 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -13,6 +13,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   alsa-lib,
@@ -46,7 +47,7 @@ rustPlatform.buildRustPackage rec {
     vulkan-loader
     wayland
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     libxcb
   ];
diff --git a/pkgs/by-name/he/helio-workstation/package.nix b/pkgs/by-name/he/helio-workstation/package.nix
index 0ee78036b677..893f07e0eec0 100644
--- a/pkgs/by-name/he/helio-workstation/package.nix
+++ b/pkgs/by-name/he/helio-workstation/package.nix
@@ -5,6 +5,7 @@
   alsa-lib,
   freetype,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   curl,
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
     xorg.libXext
     xorg.libXinerama
     xorg.libXrandr
-    xorg.libXcursor
+    libxcursor
     libxcomposite
     curl
     libGL
diff --git a/pkgs/by-name/he/helm/package.nix b/pkgs/by-name/he/helm/package.nix
index ca20a5191160..ef7f34089f5c 100644
--- a/pkgs/by-name/he/helm/package.nix
+++ b/pkgs/by-name/he/helm/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   freetype,
@@ -30,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXinerama
     xorg.libXrender
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 0e3ec508f738..21b03836d0f8 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -31,6 +31,7 @@
   pango,
   cairo,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -68,7 +69,7 @@ let
     libxcb
     libx11
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index aced56f0c3d8..71fc673e1cf6 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -24,6 +24,7 @@
     jdk17
   ],
   xorg,
+  libxcursor,
   libx11,
   xrandr,
   glib,
@@ -143,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     xorg.libXxf86vm
     xorg.libXext
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXtst
     libpulseaudio
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 6781dedf7a03..2d72715dbd0b 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -50,7 +50,7 @@ buildFHSEnv {
       xorg.libXext
       libx11
       xorg.libXrender
-      xorg.libXcursor
+      libxcursor
       xorg.libXfixes
       xorg.libXrender
       libxcomposite
diff --git a/pkgs/by-name/ho/hover/package.nix b/pkgs/by-name/ho/hover/package.nix
index dd3f48e9cca9..5aed7390b7ba 100644
--- a/pkgs/by-name/ho/hover/package.nix
+++ b/pkgs/by-name/ho/hover/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   roboto,
   xorg,
+  libxcursor,
   libx11,
   xorgproto,
   libglvnd,
@@ -24,7 +25,7 @@ let
 
   libs = [
     libx11.dev
-    xorg.libXcursor.dev
+    libxcursor.dev
     xorg.libXext.dev
     xorg.libXi.dev
     xorg.libXinerama.dev
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index ae4b5cf66ce5..14f1b6254a65 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -14,7 +14,7 @@
   fontconfig,
   libXft,
   libXinerama,
-  libXcursor,
+  libxcursor,
   cairo,
   libXfixes,
   libXScrnSaver,
@@ -52,7 +52,7 @@ let
     curl
     libXfixes
     libXScrnSaver
-    libXcursor
+    libxcursor
     cairo
   ];
 
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 6d96eeb02156..75869c04bb44 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -13,7 +13,7 @@
   fontconfig,
   dbus,
   libXi,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXrandr,
   libxcomposite,
@@ -53,7 +53,7 @@ let
     fontconfig
     dbus
     libXi
-    libXcursor
+    libxcursor
     libXdamage
     libXrandr
     libxcomposite
diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
index b7b8aaf847a4..0df752c29360 100644
--- a/pkgs/by-name/hy/hyperspeedcube/package.nix
+++ b/pkgs/by-name/hy/hyperspeedcube/package.nix
@@ -16,7 +16,7 @@
   libGL,
   libx11,
   libxcb,
-  libXcursor,
+  libxcursor,
   libXi,
   libxkbcommon,
   libXrandr,
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage rec {
     wayland
 
     # WINIT_UNIX_BACKEND=x11
-    libXcursor
+    libxcursor
     libXrandr
     libXi
     libx11
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 5217644f202f..b5484317a4e3 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -40,6 +40,7 @@
   wayland-protocols,
   wayland-scanner,
   xorg,
+  libxcursor,
   libxcb,
   xwayland,
   debug ? false,
@@ -171,7 +172,7 @@ customStdenv.mkDerivation (finalAttrs: {
       tomlplusplus
       wayland
       wayland-protocols
-      xorg.libXcursor
+      libxcursor
     ]
     (optionals customStdenv.hostPlatform.isBSD [ epoll-shim ])
     (optionals customStdenv.hostPlatform.isMusl [ libexecinfo ])
diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
index 6043a5a57071..e9456f2d185b 100644
--- a/pkgs/by-name/in/inlyne/package.nix
+++ b/pkgs/by-name/in/inlyne/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   fontconfig,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   libxkbcommon,
@@ -37,7 +38,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     fontconfig
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
     libxcb
diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index 0f3e0de28c9b..f2a93fe5e056 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -11,6 +11,7 @@
 
   # Build Inputs
   xorg,
+  libxcursor,
   libx11,
   wayland,
   libxkbcommon,
@@ -70,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXfixes
     xorg.libXi
     xorg.libXinerama
-    xorg.libXcursor
+    libxcursor
     wayland
     libxkbcommon
     wayland-protocols
diff --git a/pkgs/by-name/jo/jogl/package.nix b/pkgs/by-name/jo/jogl/package.nix
index 52c18a2251b6..fe2cecb37ad7 100644
--- a/pkgs/by-name/jo/jogl/package.nix
+++ b/pkgs/by-name/jo/jogl/package.nix
@@ -10,6 +10,7 @@
   xcbuild,
   udev,
   xorg,
+  libxcursor,
   libx11,
   libgbm,
   coreutils,
@@ -80,7 +81,7 @@ stdenv.mkDerivation {
     udev
     libx11
     xorg.libXrandr
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXt
     xorg.libXxf86vm
diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
index 6e159866371d..2c21e3c3e0c2 100644
--- a/pkgs/by-name/ju/jumpy/package.nix
+++ b/pkgs/by-name/ju/jumpy/package.nix
@@ -13,6 +13,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -52,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     vulkan-loader
     wayland
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ]
diff --git a/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix b/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
index b4614c86e77d..e3bab4104002 100644
--- a/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
+++ b/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
@@ -6,6 +6,7 @@
   nssmdns,
   pkg-config,
   xorg,
+  libxcursor,
   libx11,
   xinput,
 }:
@@ -32,7 +33,7 @@ buildGoModule rec {
     nssmdns
     libx11
     libx11.dev
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXi
     xorg.libXinerama
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index 705e224085a4..e8e52fe4a369 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   libxkbcommon,
   libXi,
   libXext,
@@ -90,7 +90,7 @@ buildPythonApplication rec {
     libx11
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     libxkbcommon
     libXi
     libXext
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index 729d947ad0a5..931004408730 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -11,7 +11,7 @@
   gst_all_1,
   libxcb,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -28,7 +28,7 @@ let
     avahi
     libxcb
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/kr/krillinai/package.nix b/pkgs/by-name/kr/krillinai/package.nix
index 97d555bfa17d..9eec01802088 100644
--- a/pkgs/by-name/kr/krillinai/package.nix
+++ b/pkgs/by-name/kr/krillinai/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   xorg,
+  libxcursor,
   libx11,
   libGL,
   nix-update-script,
@@ -28,7 +29,7 @@ buildGoModule (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     xorg.libXinerama
     xorg.libXxf86vm
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     libx11
     xorg.libXi
diff --git a/pkgs/by-name/la/lapce/package.nix b/pkgs/by-name/la/lapce/package.nix
index c13777d4156b..b519e6d95c7c 100644
--- a/pkgs/by-name/la/lapce/package.nix
+++ b/pkgs/by-name/la/lapce/package.nix
@@ -18,6 +18,7 @@
   wayland,
   gobject-introspection,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
 }:
@@ -26,7 +27,7 @@ let
     libGL
     libxkbcommon
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
     xorg.libXxf86vm
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 80c7033c601d..cefa6dbf2ce3 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -28,6 +28,7 @@
   libasyncns,
   pango,
   xorg,
+  libxcursor,
   libxau,
   libx11,
   libxcb,
@@ -74,7 +75,7 @@ let
     libxau
     xorg.libXdmcp
     xorg.libXext
-    xorg.libXcursor
+    libxcursor
     xorg.libXrender
     xorg.libXfixes
     xorg.libXinerama
diff --git a/pkgs/by-name/li/liana/package.nix b/pkgs/by-name/li/liana/package.nix
index 107406cef729..48ffe6f4c257 100644
--- a/pkgs/by-name/li/liana/package.nix
+++ b/pkgs/by-name/li/liana/package.nix
@@ -17,6 +17,7 @@
   wayland,
   vulkan-loader,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -33,7 +34,7 @@ let
     libxkbcommon
     vulkan-loader
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 05fc502a2be5..92e5bb729750 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -8,6 +8,7 @@
   glew,
   gtk3,
   xorg,
+  libxcursor,
   nix-update-script,
 }:
 
@@ -49,7 +50,7 @@ buildDotnetModule rec {
     glew
     xorg.libXrandr
     xorg.libXi
-    xorg.libXcursor
+    libxcursor
     # For file dialogs
     gtk3
   ];
diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
index 193267748d66..e071859e4aba 100644
--- a/pkgs/by-name/li/libcosmicAppHook/package.nix
+++ b/pkgs/by-name/li/libcosmicAppHook/package.nix
@@ -16,6 +16,7 @@
   libGL,
   libxkbcommon,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   wayland,
@@ -39,7 +40,7 @@ makeSetupHook {
       libGL
       libxkbcommon
       libx11
-      xorg.libXcursor
+      libxcursor
       xorg.libXi
       libxcb
     ]
diff --git a/pkgs/by-name/li/librearp-lv2/package.nix b/pkgs/by-name/li/librearp-lv2/package.nix
index c1ee31ca9d1c..1f902b807ed6 100644
--- a/pkgs/by-name/li/librearp-lv2/package.nix
+++ b/pkgs/by-name/li/librearp-lv2/package.nix
@@ -11,7 +11,7 @@
   xcbutil,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   alsa-lib,
   libjack2,
   lv2,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutil
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     alsa-lib
     libjack2
     lv2
diff --git a/pkgs/by-name/li/librearp/package.nix b/pkgs/by-name/li/librearp/package.nix
index 72f167fbe727..541eaabb9294 100644
--- a/pkgs/by-name/li/librearp/package.nix
+++ b/pkgs/by-name/li/librearp/package.nix
@@ -11,7 +11,7 @@
   xcbutil,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   alsa-lib,
   libjack2,
   lv2,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutil
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     alsa-lib
     libjack2
     lv2
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 344fe2458a50..52d4588dedd2 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -21,7 +21,7 @@
   libXi,
   libXScrnSaver,
   libXinerama,
-  libXcursor,
+  libxcursor,
   libXpresent,
   libXdmcp,
 
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXi
     libXScrnSaver
     libXinerama
-    libXcursor
+    libxcursor
     libXpresent
     libXext
     libXrandr
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index be696ce060cb..b4b8472968ad 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -15,7 +15,7 @@
   libGLU,
   libpulseaudio,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXfixes,
   libXi,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libGL
     libGLU
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
index b975f2fd17e0..122e9bb7a5cc 100644
--- a/pkgs/by-name/lo/louvre/package.nix
+++ b/pkgs/by-name/lo/louvre/package.nix
@@ -11,7 +11,7 @@
   libGL,
   libinput,
   libx11,
-  libXcursor,
+  libxcursor,
   libxkbcommon,
   libgbm,
   pixman,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libinput
     libx11
-    libXcursor
+    libxcursor
     libxkbcommon
     libgbm
     pixman
diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 6114aaaed3b9..420ccd134815 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -13,7 +13,7 @@
   freetype,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXi,
   libxkbcommon,
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fontconfig
     freetype
     libx11
-    libXcursor
+    libxcursor
     libXrandr
     libXi
     cairo
@@ -94,7 +94,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         fontconfig
         freetype
         libx11
-        libXcursor
+        libxcursor
         libXrandr
         libXi
         libxkbcommon
diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
index 287e44ee2d6b..3a313604b531 100644
--- a/pkgs/by-name/lu/lunacy/package.nix
+++ b/pkgs/by-name/lu/lunacy/package.nix
@@ -12,7 +12,7 @@
   icu,
   libice,
   libsm,
-  libXcursor,
+  libxcursor,
   openssl,
   imagemagick,
   makeWrapper,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    libXcursor
+    libxcursor
   ];
 
   nativeBuildInputs = [
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    libXcursor
+    libxcursor
   ];
 
   dontBuild = true;
diff --git a/pkgs/by-name/lu/lutgen-studio/package.nix b/pkgs/by-name/lu/lutgen-studio/package.nix
index 782b8a9efc2b..c5980eed2bb0 100644
--- a/pkgs/by-name/lu/lutgen-studio/package.nix
+++ b/pkgs/by-name/lu/lutgen-studio/package.nix
@@ -10,6 +10,7 @@
   openssl,
   wayland,
   xorg,
+  libxcursor,
   libx11,
 
   nix-update-script,
@@ -48,7 +49,7 @@ rustPlatform.buildRustPackage rec {
         libxkbcommon
         openssl
         wayland
-        xorg.libXcursor
+        libxcursor
         xorg.libXrandr
         xorg.libXi
         libx11
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 2f3cb3b85bf8..529772bc7a77 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -40,7 +40,7 @@ let
       xorg.libXv
       libxaw
       xorg.libXi
-      xorg.libXcursor
+      libxcursor
       libxcomposite
       xorg.libXfixes
       xorg.libXtst
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 05d1811ccbb5..bc36bcd216db 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -6,7 +6,7 @@
   godot3-export-templates,
   libglvnd,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXfixes,
   libXi,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libglvnd
 
     libXinerama
-    libXcursor
+    libxcursor
     libXext
     libXrandr
     libXrender
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index a14eff8b3df5..ea74ee34092f 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libsm,
@@ -125,7 +126,7 @@ stdenv.mkDerivation {
     libx11
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 2fbd7b73f754..ce561857812e 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -28,7 +28,7 @@
   libx11,
   libxcb,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -125,7 +125,7 @@ let
     libx11
     libxcb
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/mi/midivisualizer/package.nix b/pkgs/by-name/mi/midivisualizer/package.nix
index 2a70c1563698..007a98bc76d5 100644
--- a/pkgs/by-name/mi/midivisualizer/package.nix
+++ b/pkgs/by-name/mi/midivisualizer/package.nix
@@ -10,7 +10,7 @@
   makeWrapper,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   gtk3,
   ffmpeg-full,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     gtk3
   ];
 
diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index a356092cd88d..69408070b803 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -26,6 +26,7 @@
   udev,
   wrapGAppsHook3,
   xorg,
+  libxcursor,
   libx11,
   xrandr,
 }:
@@ -55,7 +56,7 @@ symlinkJoin {
       # glfw
       libGL
       libx11
-      xorg.libXcursor
+      libxcursor
       xorg.libXext
       xorg.libXrandr
       xorg.libXxf86vm
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 48ce473c8ad7..9c3754ae7847 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -97,7 +98,7 @@ let
     libx11
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/mo/mousetweaks/package.nix b/pkgs/by-name/mo/mousetweaks/package.nix
index 43582118e417..bd0286882d00 100644
--- a/pkgs/by-name/mo/mousetweaks/package.nix
+++ b/pkgs/by-name/mo/mousetweaks/package.nix
@@ -9,6 +9,7 @@
   gsettings-desktop-schemas,
   wrapGAppsHook3,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
     libx11
     xorg.libXtst
     xorg.libXfixes
-    xorg.libXcursor
+    libxcursor
   ];
 
   passthru = {
diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
index 5602aa8e2c0e..87f369d63dd9 100644
--- a/pkgs/by-name/ms/mslicer/package.nix
+++ b/pkgs/by-name/ms/mslicer/package.nix
@@ -8,6 +8,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -29,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
     vulkan-loader
     wayland
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXi
     libx11
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 448e5e5c3090..92105b2d659c 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -56,7 +57,7 @@ let
     libx11
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index a3a019042bc5..84d30e9176df 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -21,7 +21,7 @@
   libGL,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index 0b55004923f0..70c20492cd0f 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -18,7 +18,7 @@
   libice,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 033b97b96d51..859db48a1ecc 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   vulkan-loader,
   xorg,
+  libxcursor,
   libx11,
 }:
 let
@@ -51,7 +52,7 @@ rustPlatform.buildRustPackage {
         libxkbcommon
         vulkan-loader
         libx11
-        xorg.libXcursor
+        libxcursor
         xorg.libXi
         xorg.libXrender
       ]
diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index 4a58e03ab0ef..996de6ca8b42 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -17,6 +17,7 @@
   SDL2,
   fontconfig,
   xorg,
+  libxcursor,
   libx11,
   stdenv,
   libglvnd,
@@ -89,7 +90,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
           libglvnd
           libxkbcommon
           libx11
-          xorg.libXcursor
+          libxcursor
           xorg.libXext
           xorg.libXrandr
           xorg.libXi
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index bedda23b4371..27b78a7f992a 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -10,7 +10,7 @@
   gtk3,
   libayatana-appindicator,
   libx11,
-  libXcursor,
+  libxcursor,
   libXxf86vm,
   versionCheckHook,
   netbird-management,
@@ -85,7 +85,7 @@ buildGoModule (finalAttrs: {
     gtk3
     libayatana-appindicator
     libx11
-    libXcursor
+    libxcursor
     libXxf86vm
   ];
 
diff --git a/pkgs/by-name/ne/netsurf-browser/package.nix b/pkgs/by-name/ne/netsurf-browser/package.nix
index 48529d3c09c1..8caed563c4bf 100644
--- a/pkgs/by-name/ne/netsurf-browser/package.nix
+++ b/pkgs/by-name/ne/netsurf-browser/package.nix
@@ -9,7 +9,7 @@
   gperf,
   gtk2,
   gtk3,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libidn,
   libjpeg,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     check
     curl
     gperf
-    libXcursor
+    libxcursor
     libXrandr
     libidn
     libjpeg
diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index b7bb58090985..e90622d5c894 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -9,6 +9,7 @@
   nss,
   cairo,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxkbcommon,
@@ -98,7 +99,7 @@ let
       xorg.libXdamage
       xorg.libXrandr
       xorg.libXfixes
-      xorg.libXcursor
+      libxcursor
     ];
 
     # Required to launch the application and proceed past the zygote_linux fork() process
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index a801a6fa3c6b..a9c326e91ef3 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libsm,
@@ -81,7 +82,7 @@ let
     libx11
     libxcb
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
index e84d6763b322..8034aca613f3 100644
--- a/pkgs/by-name/no/noriskclient-launcher/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher/package.nix
@@ -18,7 +18,7 @@
   libjack2,
   libpulseaudio,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrandr,
   libXxf86vm,
@@ -55,7 +55,7 @@ symlinkJoin {
       # glfw
       libGL
       libx11
-      libXcursor
+      libxcursor
       libXext
       libXrandr
       libXxf86vm
diff --git a/pkgs/by-name/nz/nzportable/fteqw.nix b/pkgs/by-name/nz/nzportable/fteqw.nix
index 9d296ac16e5d..e0cce63a09aa 100644
--- a/pkgs/by-name/nz/nzportable/fteqw.nix
+++ b/pkgs/by-name/nz/nzportable/fteqw.nix
@@ -15,6 +15,7 @@
   gnutls,
   libGL,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   alsa-lib,
@@ -66,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libx11
     xorg.libXrandr
-    xorg.libXcursor
+    libxcursor
     xorg.libXScrnSaver
     dbus
     fontconfig
@@ -121,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
         xorg.libXxf86vm
         xorg.libXxf86dga
         xorg.libXi
-        xorg.libXcursor
+        libxcursor
         libGL
 
         libvorbis
diff --git a/pkgs/by-name/oc/ocelot-desktop/package.nix b/pkgs/by-name/oc/ocelot-desktop/package.nix
index ca325ed82c98..58f9d8cac9c4 100644
--- a/pkgs/by-name/oc/ocelot-desktop/package.nix
+++ b/pkgs/by-name/oc/ocelot-desktop/package.nix
@@ -16,7 +16,7 @@
   pipewire,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrandr,
   libXxf86vm,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
         # lwjgl
         libGL
         libx11
-        libXcursor
+        libxcursor
         libXext
         libXrandr
         libXxf86vm
diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index 09dfabe2dffd..7bc1f85ab401 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   nasm,
   libx11,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXi,
   libGL,
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXrandr
     gtk3
diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index 89f72ec152c4..26ed48d00c3d 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -9,7 +9,7 @@
   libjack2,
   lv2,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
     lv2
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index 82c824df61b2..61894d51575f 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -12,7 +12,7 @@
   godot3-headless,
   libGLU,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXfixes,
   libXi,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     git
     libGLU
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 65ba89a86f1c..c898fd5b4a53 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -104,7 +104,7 @@ let
           omnissaHorizonClientFiles
           libx11
           libxau
-          xorg.libXcursor
+          libxcursor
           xorg.libXext
           xorg.libXi
           xorg.libXinerama
diff --git a/pkgs/by-name/on/onagre/package.nix b/pkgs/by-name/on/onagre/package.nix
index 469d2d3b91a8..17f0e2743a7f 100644
--- a/pkgs/by-name/on/onagre/package.nix
+++ b/pkgs/by-name/on/onagre/package.nix
@@ -9,6 +9,7 @@
   expat,
   wayland,
   xorg,
+  libxcursor,
   libx11,
   libxkbcommon,
   pop-launcher,
@@ -38,7 +39,7 @@ rustPlatform.buildRustPackage {
     expat
     freetype
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 8c559000f22d..9419395dbbd2 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -36,6 +36,7 @@
   wrapGAppsHook3,
   xkeyboard_config,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -112,7 +113,7 @@ let
       libx11
       libxcb
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index 6319df4e8418..b04777fbf282 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -8,7 +8,7 @@
   python3,
   libxml2,
   libXinerama,
-  libXcursor,
+  libxcursor,
   libxau,
   libXrandr,
   libice,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libxml2
     libXinerama
-    libXcursor
+    libxcursor
     libxau
     libXrandr
     libice
diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index 0e1d4ea2c502..7bc77c4b4865 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -5,7 +5,7 @@
   glslang,
   lib,
   libx11,
-  libXcursor,
+  libxcursor,
   libglvnd,
   makeWrapper,
   ninja,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libx11
-    libXcursor
+    libxcursor
     libglvnd
     vulkan-headers
     vulkan-loader
diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
index 687d01361083..8ce07d229204 100644
--- a/pkgs/by-name/op/openmeters/package.nix
+++ b/pkgs/by-name/op/openmeters/package.nix
@@ -11,6 +11,7 @@
   libglvnd,
   libxkbcommon,
   xorg,
+  libxcursor,
   libx11,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -45,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         libxkbcommon
         wayland
         libx11
-        xorg.libXcursor
+        libxcursor
         xorg.libXi
         xorg.libXrandr
       ]
diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index 95cc492e2f50..4404dff67da0 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -6,6 +6,7 @@
   cmake,
   pkg-config,
   xorg,
+  libxcursor,
   libx11,
   libGLU,
   libGL,
@@ -52,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       libx11
       xorg.libXrandr
       xorg.libXxf86vm
-      xorg.libXcursor
+      libxcursor
       xorg.libXinerama
       xorg.libXi
     ]
diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
index c296d015e928..77c4f3d9a03e 100644
--- a/pkgs/by-name/ou/outfly/package.nix
+++ b/pkgs/by-name/ou/outfly/package.nix
@@ -10,7 +10,7 @@
   vulkan-loader,
   wayland,
   libXrandr,
-  libXcursor,
+  libxcursor,
   libx11,
   libXi,
 }:
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     alsa-lib.dev
-    libXcursor
+    libxcursor
     libXi
     wayland
   ];
diff --git a/pkgs/by-name/pa/par-lang/package.nix b/pkgs/by-name/pa/par-lang/package.nix
index 58cc2a22342b..e2d45d67c083 100644
--- a/pkgs/by-name/pa/par-lang/package.nix
+++ b/pkgs/by-name/pa/par-lang/package.nix
@@ -9,6 +9,7 @@
   libxkbcommon,
   wayland,
   xorg,
+  libxcursor,
   libx11,
   makeDesktopItem,
   copyDesktopItems,
@@ -42,7 +43,7 @@ rustPlatform.buildRustPackage {
         libxkbcommon
         wayland
         libx11
-        xorg.libXcursor
+        libxcursor
         xorg.libXi
         xorg.libXrandr
       ];
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index 84fcaf52d7e5..41048c3cedb7 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -24,6 +24,7 @@
   nss,
   pango,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -54,7 +55,7 @@ let
     libxcb
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 03c056cdcbde..5d6392c348ab 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -17,7 +17,7 @@
   libice,
   libsm,
   libXi,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrandr,
 
@@ -106,7 +106,7 @@ buildDotnetModule (finalAttrs: {
     libice
     libsm
     libXi
-    libXcursor
+    libxcursor
     libXext
     libXrandr
   ];
diff --git a/pkgs/by-name/pl/planetary_annihilation/package.nix b/pkgs/by-name/pl/planetary_annihilation/package.nix
index 15f9e01f7fb2..6026df849ffd 100644
--- a/pkgs/by-name/pl/planetary_annihilation/package.nix
+++ b/pkgs/by-name/pl/planetary_annihilation/package.nix
@@ -19,6 +19,7 @@
   curl,
   systemd,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   requireFile,
@@ -82,7 +83,7 @@ stdenv.mkDerivation rec {
         stdenv.cc.cc
         stdenv.cc.libc
         libx11
-        xorg.libXcursor
+        libxcursor
         gtk2
         glib
         curl
@@ -97,7 +98,7 @@ stdenv.mkDerivation rec {
           curl
           libx11
           stdenv.cc.libc
-          xorg.libXcursor
+          libxcursor
           "$out"
         ]
       }:${lib.getLib stdenv.cc.cc}/lib64:${stdenv.cc.libc}/lib64" $f
diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
index 48ed6487e289..610da6fc0e9f 100644
--- a/pkgs/by-name/pl/plasticscm-client-gui/package.nix
+++ b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
@@ -53,7 +53,7 @@ buildFHSEnv {
       libice
       libsm
       libx11
-      xorg.libXcursor
+      libxcursor
       xorg.libXi
     ]
     ++ extraLibs pkgs;
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index a279d487fcea..72ce961f91c4 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -13,6 +13,7 @@
   zenity,
   curl,
   xorg,
+  libxcursor,
   libx11,
   xvfb,
   python3,
@@ -63,7 +64,7 @@ stdenv.mkDerivation {
     freetype
     webkitgtk_4_1
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXinerama
     xorg.libXrender
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index ee4654d74ce8..51fb091d43d0 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -9,7 +9,7 @@
   freetype,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdmcp,
   libXext,
   libXinerama,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXdmcp
     libXext
     libXinerama
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index 67a01093f683..d500b2ba5b45 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -17,7 +17,7 @@
   libx11,
   libxcb,
   libXi,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXrandr,
   libxcomposite,
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcb
     libXi
-    libXcursor
+    libxcursor
     libXdamage
     libXrandr
     libxcomposite
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index 5c60dfce51ba..a58cae2371d8 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -21,7 +21,7 @@
   libx11,
   libXScrnSaver,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     libx11
     libXScrnSaver
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/po/portablemc/package.nix b/pkgs/by-name/po/portablemc/package.nix
index 04116177f79c..5df11c6426a6 100644
--- a/pkgs/by-name/po/portablemc/package.nix
+++ b/pkgs/by-name/po/portablemc/package.nix
@@ -8,7 +8,7 @@
 
   libx11,
   libXext,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXxf86vm,
   libpulseaudio,
@@ -33,7 +33,7 @@ let
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libXext
-    libXcursor
+    libxcursor
     libXrandr
     libXxf86vm
 
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 5a16acec2702..042d4c9384cd 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -19,7 +19,7 @@
   gtk3,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -127,7 +127,7 @@ stdenv.mkDerivation {
           libuuid
           libx11
           libxcomposite
-          libXcursor
+          libxcursor
           libXdamage
           libXext
           libXfixes
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index c5c4bb444bac..21c62a86c6ac 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -27,7 +27,7 @@
   libx11,
   libXScrnSaver,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcomposite
     libuuid
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 61ef64197fd5..1116985dda95 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -11,7 +11,7 @@
   lib,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrandr,
   libXxf86vm,
@@ -90,7 +90,7 @@ symlinkJoin {
         ## glfw
         libGL
         libx11
-        libXcursor
+        libxcursor
         libXext
         libXrandr
         libXxf86vm
diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
index 9fafc46c3780..cc0388e69828 100644
--- a/pkgs/by-name/pr/proteus/package.nix
+++ b/pkgs/by-name/pr/proteus/package.nix
@@ -10,7 +10,7 @@
   libjack2,
   libx11,
   libXext,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXrender,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libjack2
     libx11
     libXext
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/pu/pugl/package.nix b/pkgs/by-name/pu/pugl/package.nix
index 3e5e85d43ccb..fef2840f4d0a 100644
--- a/pkgs/by-name/pu/pugl/package.nix
+++ b/pkgs/by-name/pu/pugl/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   xorg,
+  libxcursor,
   libx11,
   libGL,
   cairo,
@@ -47,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     libGL
     vulkan-loader
diff --git a/pkgs/by-name/pw/pw-viz/package.nix b/pkgs/by-name/pw/pw-viz/package.nix
index 824ced780804..9defd03df3a9 100644
--- a/pkgs/by-name/pw/pw-viz/package.nix
+++ b/pkgs/by-name/pw/pw-viz/package.nix
@@ -11,6 +11,7 @@
   pipewire,
   wayland,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -39,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     rustPlatform.bindgenHook
     wayland
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index b1201457e1e1..1c76c828e24c 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -9,7 +9,7 @@
   freetype,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdmcp,
   libXext,
   libXinerama,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXdmcp
     libXext
     libXinerama
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index cee37790fd72..1545805e8934 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,6 +28,7 @@
   pciutils,
   udev,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -75,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcb
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
index 8420d6e6eddd..ef38657dab9f 100644
--- a/pkgs/by-name/ra/raccoin/package.nix
+++ b/pkgs/by-name/ra/raccoin/package.nix
@@ -14,6 +14,7 @@
   alsa-lib,
   libGL,
   xorg,
+  libxcursor,
   libx11,
   openssl,
   nix-update-script,
@@ -53,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals withX11 [
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/ra/ragnarwm/package.nix b/pkgs/by-name/ra/ragnarwm/package.nix
index d2db66f4d2a1..d37329d78f70 100644
--- a/pkgs/by-name/ra/ragnarwm/package.nix
+++ b/pkgs/by-name/ra/ragnarwm/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   libx11,
   libXft,
-  libXcursor,
+  libxcursor,
   libxcomposite,
   conf ? null,
   nixosTests,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libx11
     libXft
-    libXcursor
+    libxcursor
     libxcomposite
   ];
 
diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 7293b36ef02e..97fb40e9a367 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -17,6 +17,7 @@
   cairo,
   pango,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   libxkbcommon,
@@ -81,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pango
     libx11
     xorg.libXi
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/rd/rdesktop/package.nix b/pkgs/by-name/rd/rdesktop/package.nix
index 9d4c18cd5e54..c50c8da55514 100644
--- a/pkgs/by-name/rd/rdesktop/package.nix
+++ b/pkgs/by-name/rd/rdesktop/package.nix
@@ -5,7 +5,7 @@
   openssl,
   libx11,
   krb5,
-  libXcursor,
+  libxcursor,
   libtasn1,
   nettle,
   gnutls,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openssl
     libx11
-    libXcursor
+    libxcursor
     libtasn1
     nettle
     gnutls
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index a94955a6ea41..03d5f96a786b 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -5,6 +5,7 @@
   unzip,
   cairo,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -56,7 +57,7 @@ let
     libgbm
 
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXtst
     libxcb
     xorg.libXext
diff --git a/pkgs/by-name/re/renoise/package.nix b/pkgs/by-name/re/renoise/package.nix
index 9d29cd898bdb..0440d4344eaf 100644
--- a/pkgs/by-name/re/renoise/package.nix
+++ b/pkgs/by-name/re/renoise/package.nix
@@ -6,7 +6,7 @@
   fetchurl,
   libjack2,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libjack2
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/re/restish/package.nix b/pkgs/by-name/re/restish/package.nix
index 6b69578a3c2e..d8adf205c63b 100644
--- a/pkgs/by-name/re/restish/package.nix
+++ b/pkgs/by-name/re/restish/package.nix
@@ -6,6 +6,7 @@
   restish,
   testers,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -24,7 +25,7 @@ buildGoModule rec {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
index d365f0fdacb0..979de318ab0b 100644
--- a/pkgs/by-name/ri/ringboard/package.nix
+++ b/pkgs/by-name/ri/ringboard/package.nix
@@ -7,6 +7,7 @@
   libGL,
   wayland,
   xorg,
+  libxcursor,
   libx11,
   makeWrapper,
   displayServer ? "x11",
@@ -43,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libGL
   ]
   ++ lib.optionals (displayServer == "x11") [
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXi
     libx11
diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 7c7cbbc69c4f..beb56a4ccd45 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -19,7 +19,7 @@
   libxkbcommon,
   withX11 ? !stdenv.hostPlatform.isDarwin,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   libXrandr,
   libxcb,
@@ -39,7 +39,7 @@ let
     ]
     ++ lib.optionals withX11 [
       libx11
-      libXcursor
+      libxcursor
       libXi
       libXrandr
       libxcb
diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
index 9752d2bc62f9..e2fe188335fc 100644
--- a/pkgs/by-name/ri/ripplerx/package.nix
+++ b/pkgs/by-name/ri/ripplerx/package.nix
@@ -10,7 +10,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index e2aa268bbee8..0ee8e3b6c69c 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -15,7 +15,7 @@
   libx11,
   libXScrnSaver,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -65,7 +65,7 @@ let
     pango
     stdenv.cc.cc
     libXScrnSaver
-    libXcursor
+    libxcursor
     libXrender
     libXtst
     libpulseaudio
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index bd321b0ef070..9f72344d00f1 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -8,7 +8,7 @@
   autoPatchelfHook,
   alsa-lib,
   wayland,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXi,
   libx11,
@@ -87,7 +87,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       openh264
     ]
     ++ lib.optionals withX11 [
-      libXcursor
+      libxcursor
       libXrandr
       libXi
       libx11
diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index f98a076c34b1..996a4e78e383 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -14,6 +14,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxcursor,
   libx11,
 }:
 rustPlatform.buildRustPackage rec {
@@ -68,7 +69,7 @@ rustPlatform.buildRustPackage rec {
           vulkan-loader
           wayland
           libx11
-          xorg.libXcursor
+          libxcursor
           xorg.libXi
         ]
       }
diff --git a/pkgs/by-name/ru/rusty-psn/package.nix b/pkgs/by-name/ru/rusty-psn/package.nix
index 303844295ca9..89746886c5ac 100644
--- a/pkgs/by-name/ru/rusty-psn/package.nix
+++ b/pkgs/by-name/ru/rusty-psn/package.nix
@@ -12,6 +12,7 @@
   freetype,
   openssl,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   libGL,
@@ -55,7 +56,7 @@ rustPlatform.buildRustPackage rec {
     openssl
     libxcb
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXi
     libxcb
diff --git a/pkgs/by-name/rx/rx/package.nix b/pkgs/by-name/rx/rx/package.nix
index 610acc0093b9..772af6ab124b 100644
--- a/pkgs/by-name/rx/rx/package.nix
+++ b/pkgs/by-name/rx/rx/package.nix
@@ -7,6 +7,7 @@
   cmake,
   pkg-config,
   xorg ? null,
+  libxcursor,
   libx11,
   libGL ? null,
 }:
@@ -35,7 +36,7 @@ rustPlatform.buildRustPackage rec {
     libx11
     xorg.libXrandr
     xorg.libXinerama
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXext
   ];
diff --git a/pkgs/by-name/ry/rymdport/package.nix b/pkgs/by-name/ry/rymdport/package.nix
index 9269a472eadf..69cac7f433ae 100644
--- a/pkgs/by-name/ry/rymdport/package.nix
+++ b/pkgs/by-name/ry/rymdport/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libGL,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -28,7 +29,7 @@ buildGoModule rec {
   buildInputs = [
     libGL
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXi
     xorg.libXinerama
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 31b87c6ea0a3..1e1891539e89 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -19,7 +19,7 @@
   libGL,
   libice,
   libsm,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXrandr,
@@ -72,7 +72,7 @@ buildDotnetModule rec {
     glew
     libice
     libsm
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXrandr
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index ac76a1b98570..90f7b0b7d898 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -44,7 +44,7 @@ appimageTools.wrapType2 {
       libx11
       libxcb
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 63119e59ab09..085fc71a75f4 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -23,7 +23,7 @@
   libx11,
   libXi,
   libXrandr,
-  libXcursor,
+  libxcursor,
   freetype,
   libXinerama,
   libxcb,
@@ -51,7 +51,7 @@ let
     libx11
     libXi
     libXrandr
-    libXcursor
+    libxcursor
     freetype
     libXinerama
     libxcb
diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index 896f998ea76a..4e76e786113e 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -8,6 +8,7 @@
   alsa-lib,
   ncurses5,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -90,7 +91,7 @@ let
       ncurses5
       stdenv.cc.cc
       libx11
-      xorg.libXcursor
+      libxcursor
       xorg.libXext
       xorg.libXft
       xorg.libXi
diff --git a/pkgs/by-name/sc/scrolls/package.nix b/pkgs/by-name/sc/scrolls/package.nix
index a37630a120b8..55aa321e83a9 100644
--- a/pkgs/by-name/sc/scrolls/package.nix
+++ b/pkgs/by-name/sc/scrolls/package.nix
@@ -6,7 +6,7 @@
   libGLU,
   libx11,
   libXext,
-  libXcursor,
+  libxcursor,
   libpulseaudio,
 }:
 stdenv.mkDerivation {
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     libGLU
     libx11
     libXext
-    libXcursor
+    libxcursor
     libpulseaudio
   ];
 
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 97d17f66218a..c12d23a5ef42 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -20,7 +20,7 @@
   libx11,
   libxcb,
   libXScrnSaver,
-  libXcursor,
+  libxcursor,
   libXext,
   libXfixes,
   libXi,
@@ -148,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       libx11
       libxcb
       libXScrnSaver
-      libXcursor
+      libxcursor
       libXext
       libXfixes
       libXi
diff --git a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
index aa439e3458bb..db98360910eb 100644
--- a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
+++ b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   fontconfig,
   xorg,
+  libxcursor,
   libx11,
   libsm,
   libice,
@@ -24,7 +25,7 @@ stdenv.mkDerivation {
     fontconfig
     xorg.libXrandr
     xorg.libXfixes
-    xorg.libXcursor
+    libxcursor
     libsm
     libice
     libx11
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index 700997874445..f1d3776b6443 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -9,7 +9,7 @@
   libice,
   libsm,
   libx11,
-  libXcursor,
+  libxcursor,
   libXfixes,
   libXrandr,
   libXrender,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    libXcursor
+    libxcursor
     libXfixes
     libXrandr
     libXrender
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 6657607228f6..13d5ca7605ed 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -35,6 +35,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   zlib,
@@ -54,7 +55,7 @@ let
   );
   runtimePaths = lib.makeLibraryPath (
     lib.optionals (stdenv.hostPlatform.isLinux) [
-      xorg.libXcursor
+      libxcursor
       xorg.libXrandr
       xorg.libXi
       libxkbcommon
diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index d08879c1aaf7..052c402eabd3 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -17,7 +17,7 @@
   udev,
   libXi,
   libx11,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXrender,
   xcbutilimage,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
     libXi
-    libXcursor
+    libxcursor
     libXrandr
     libXrender
     xcbutilimage
diff --git a/pkgs/by-name/sf/sfml_2/package.nix b/pkgs/by-name/sf/sfml_2/package.nix
index efe2d2d2ee78..089ef881f89d 100644
--- a/pkgs/by-name/sf/sfml_2/package.nix
+++ b/pkgs/by-name/sf/sfml_2/package.nix
@@ -15,7 +15,7 @@
   openal,
   udev,
   libx11,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libXrender,
   xcbutilimage,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isLinux udev
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
-    libXcursor
+    libxcursor
     libXrandr
     libXrender
     xcbutilimage
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index 0b4c693c2d1e..af6e658007dd 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -9,7 +9,7 @@
   freetype,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdmcp,
   libXext,
   libXinerama,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXdmcp
     libXext
     libXinerama
diff --git a/pkgs/by-name/sh/show-midi/package.nix b/pkgs/by-name/sh/show-midi/package.nix
index 219fc72020a8..89f411d73d8f 100644
--- a/pkgs/by-name/sh/show-midi/package.nix
+++ b/pkgs/by-name/sh/show-midi/package.nix
@@ -9,7 +9,7 @@
   libXrandr,
   libXinerama,
   libXext,
-  libXcursor,
+  libxcursor,
   makeDesktopItem,
   copyDesktopItems,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXinerama
     libXext
-    libXcursor
+    libxcursor
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/sh/shticker-book-unwritten/package.nix b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
index 6edbf345e1f2..fda41af4cd15 100644
--- a/pkgs/by-name/sh/shticker-book-unwritten/package.nix
+++ b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
@@ -18,7 +18,7 @@ buildFHSEnv {
       libpulseaudio
       shticker-book-unwritten-unwrapped
       libx11
-      xorg.libXcursor
+      libxcursor
       xorg.libXext
     ];
   runScript = "shticker_book_unwritten";
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 4c48699e56a5..c389bb55542b 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -26,7 +26,7 @@
   libxshmfence,
   libxcb,
   libXi,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXrandr,
   libxcomposite,
@@ -171,7 +171,7 @@ stdenv.mkDerivation rec {
     libx11
     libXScrnSaver
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
index 8c86689b5112..d7556d4d81d3 100644
--- a/pkgs/by-name/sk/skyemu/package.nix
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libx11,
   libXi,
-  libXcursor,
+  libxcursor,
   lua,
   makeDesktopItem,
   copyDesktopItems,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libXi
-    libXcursor
+    libxcursor
     lua
   ];
 
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index 39da6c6fe875..931e33a19c22 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
       libx11
       xorg.libXScrnSaver
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
index 9cebd3f390a0..08ef592aed84 100644
--- a/pkgs/by-name/sl/slint-lsp/package.nix
+++ b/pkgs/by-name/sl/slint-lsp/package.nix
@@ -8,6 +8,7 @@
   fontconfig,
   libGL,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   libxkbcommon,
@@ -31,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libGL
     libxcb
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 66427c8c5a84..0d149876c03a 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -22,7 +22,7 @@
   libx11,
   libXScrnSaver,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcomposite
     libxshmfence
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/sn/sniffnet/package.nix b/pkgs/by-name/sn/sniffnet/package.nix
index 83282b3cc397..7a9c32ca15c6 100644
--- a/pkgs/by-name/sn/sniffnet/package.nix
+++ b/pkgs/by-name/sn/sniffnet/package.nix
@@ -15,6 +15,7 @@
   fontconfig,
   vulkan-loader,
   xorg,
+  libxcursor,
   libx11,
 
   # wrapper
@@ -50,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fontconfig
     vulkan-loader
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXrandr
   ]
diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
index 155c674ced9d..5adfc731db81 100644
--- a/pkgs/by-name/sn/snowemu/package.nix
+++ b/pkgs/by-name/sn/snowemu/package.nix
@@ -7,6 +7,7 @@
   SDL2,
   pkg-config,
   xorg,
+  libxcursor,
   libx11,
   wayland,
   libxkbcommon,
@@ -34,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     SDL2.dev
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXi
   ];
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index 07bbd60bed69..f9654263d687 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -9,7 +9,7 @@
   makeDesktopItem,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXtst,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index 18582b4d6753..c088cc2941e9 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -9,7 +9,7 @@
   makeDesktopItem,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXtst,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index a7aa250231d4..ae85f204e52c 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -8,6 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   xvfb,
@@ -76,7 +77,7 @@ stdenv.mkDerivation {
     alsa-lib
     libx11
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXinerama
     xorg.libXrandr
     xorg.libXtst
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index d1efa19b2d3a..42367c870850 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -9,7 +9,7 @@
   makeDesktopItem,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXtst,
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
     alsa-lib
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index 40731e445944..a5ba7a53837c 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -9,7 +9,7 @@
   makeDesktopItem,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXtst,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
index 894ab285bf1e..03dc7e455ea4 100644
--- a/pkgs/by-name/so/sointu/package.nix
+++ b/pkgs/by-name/so/sointu/package.nix
@@ -11,6 +11,7 @@
   vulkan-headers,
   wayland,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -37,7 +38,7 @@ buildGoModule rec {
     vulkan-headers
     wayland
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXfixes
   ];
 
diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index 958f0c128fb3..af4981ec9d3c 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -9,7 +9,7 @@
   freetype,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   runtimeDependencies = [
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index b357dbd4dedf..8efc74d4e227 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -8,7 +8,7 @@
   makeDesktopItem,
   libicns,
 
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXrandr,
@@ -55,7 +55,7 @@ buildDotnetModule (finalAttrs: {
   # libXi is needed for right-click support
   # not sure about what the other ones are needed for, but I'll include them anyways
   runtimeDeps = [
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXrandr
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 140b4ad36047..18e11ba843b4 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -12,7 +12,7 @@
   libice,
   libsm,
   libXi,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrandr,
   libGL,
@@ -91,7 +91,7 @@ buildDotnetModule rec {
     libice
     libsm
     libXi
-    libXcursor
+    libxcursor
     libXext
     libXrandr
     at-spi2-atk
diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index 97e930bf1fc0..6ecb2f2034e7 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -5,7 +5,7 @@
   libbsd,
   pkg-config,
   libXrandr,
-  libXcursor,
+  libxcursor,
   libXft,
   libXt,
   xcbutil,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libXrandr
-    libXcursor
+    libxcursor
     libXft
     libXt
     xcbutil
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 915762f07662..b190341e7985 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libsm,
@@ -90,7 +91,7 @@ let
     libx11
     libxcb
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index 28fc37386036..bf5feece56c2 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -9,6 +9,7 @@
   glib,
   systemd,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -83,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
           libx11
           libxcb
           libxcomposite
-          xorg.libXcursor
+          libxcursor
           xorg.libXext
           xorg.libXfixes
           xorg.libXi
diff --git a/pkgs/by-name/st/stochas/package.nix b/pkgs/by-name/st/stochas/package.nix
index d136ec107d3c..a49f16d86047 100644
--- a/pkgs/by-name/st/stochas/package.nix
+++ b/pkgs/by-name/st/stochas/package.nix
@@ -8,7 +8,7 @@
   libXrandr,
   libXinerama,
   libXext,
-  libXcursor,
+  libxcursor,
   freetype,
   alsa-lib,
   libjack2,
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libXinerama
     libXext
-    libXcursor
+    libxcursor
     freetype
     alsa-lib
     libjack2
diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
index 411772789d9b..0b5dd5b2b9a8 100644
--- a/pkgs/by-name/st/styluslabs-write/package.nix
+++ b/pkgs/by-name/st/styluslabs-write/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   SDL2,
   xorg,
+  libxcursor,
   libx11,
   libGL,
   roboto,
@@ -60,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     libx11
     xorg.libXi
-    xorg.libXcursor
+    libxcursor
     libGL
   ];
 
diff --git a/pkgs/by-name/su/sumo/package.nix b/pkgs/by-name/su/sumo/package.nix
index 039bacb92258..0a89385cb77a 100644
--- a/pkgs/by-name/su/sumo/package.nix
+++ b/pkgs/by-name/su/sumo/package.nix
@@ -27,6 +27,7 @@
   swig,
   xercesc,
   xorg,
+  libxcursor,
   zlib,
 }:
 
@@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
     zlib
     python3
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXfixes
     xorg.libXft
diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index d2928f21d2af..3bff4a575705 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   desktopToDarwinBundle,
   xorg,
+  libxcursor,
   libx11,
   wayland,
   wayland-protocols,
@@ -52,7 +53,7 @@ buildGoModule rec {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && !waylandSupport) [
     xorg.libXrandr
     xorg.libXinerama
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXext
   ]
diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
index 7e482c63cd86..e1b573cf5be3 100644
--- a/pkgs/by-name/su/surfer/package.nix
+++ b/pkgs/by-name/su/surfer/package.nix
@@ -9,7 +9,7 @@
   libxkbcommon,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   stdenv,
   makeWrapper,
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXi
   ];
 
diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index 3a0f90ae6b08..c732dd06bca1 100644
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ b/pkgs/by-name/su/surge-XT/package.nix
@@ -10,7 +10,7 @@
   libjack2,
   lv2,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libjack2
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/sx/sxcs/package.nix b/pkgs/by-name/sx/sxcs/package.nix
index 9a735ef0a4c3..259a3a11bcea 100644
--- a/pkgs/by-name/sx/sxcs/package.nix
+++ b/pkgs/by-name/sx/sxcs/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitea,
-  xorg,
+  libxcursor,
   libx11,
   installShellFiles,
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    xorg.libXcursor
+    libxcursor
   ];
   nativeBuildInputs = [ installShellFiles ];
 
diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
index 4083b84c865f..a779185b98ca 100644
--- a/pkgs/by-name/ta/tableplus/linux.nix
+++ b/pkgs/by-name/ta/tableplus/linux.nix
@@ -12,6 +12,7 @@
   stdenv,
   wrapGAppsHook3,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
 }:
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libxkbcommon
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
     xorg.libXi
     xorg.libXrandr
diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 7a3a4902d640..63b3d9eee392 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -17,7 +17,7 @@
   librsvg,
   libsamplerate,
   libvorbis,
-  xorg,
+  libxcursor,
   mpg123,
   opusfile,
   pango,
@@ -139,7 +139,7 @@ python3Packages.buildPythonApplication rec {
           libopenmpt
           pulseaudio
         ]
-        ++ lib.optional stdenv.hostPlatform.isLinux xorg.libXcursor
+        ++ lib.optional stdenv.hostPlatform.isLinux libxcursor
       )
     }"
     "--prefix PYTHONPATH : $out/share/tauon"
diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
index a9cf9baf3808..3e0f3fa4bd72 100644
--- a/pkgs/by-name/te/tev/package.nix
+++ b/pkgs/by-name/te/tev/package.nix
@@ -16,6 +16,7 @@
   wayland-protocols,
   wayland-scanner,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -63,7 +64,7 @@ stdenv.mkDerivation rec {
     wayland-protocols
     wayland-scanner
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index fab61444da5b..6be9c894031b 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libice,
   libsm,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXrandr,
@@ -52,7 +52,7 @@ buildDotnetModule (finalAttrs: {
     glew
     libice
     libsm
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXrandr
diff --git a/pkgs/by-name/to/tonelib-gfx/package.nix b/pkgs/by-name/to/tonelib-gfx/package.nix
index cdd5f2ed209f..a9a12ef8880b 100644
--- a/pkgs/by-name/to/tonelib-gfx/package.nix
+++ b/pkgs/by-name/to/tonelib-gfx/package.nix
@@ -8,7 +8,7 @@
   freetype,
   libglvnd,
   curl,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXrender,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
 
   runtimeDependencies = map lib.getLib [
     curl
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/to/tonelib-jam/package.nix b/pkgs/by-name/to/tonelib-jam/package.nix
index d7b808e2ed81..b52974499e8b 100644
--- a/pkgs/by-name/to/tonelib-jam/package.nix
+++ b/pkgs/by-name/to/tonelib-jam/package.nix
@@ -8,7 +8,7 @@
   freetype,
   libglvnd,
   curl,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXrender,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   runtimeDependencies = map lib.getLib [
     curl
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/to/tonelib-metal/package.nix b/pkgs/by-name/to/tonelib-metal/package.nix
index 981774091780..af8c203a5089 100644
--- a/pkgs/by-name/to/tonelib-metal/package.nix
+++ b/pkgs/by-name/to/tonelib-metal/package.nix
@@ -9,7 +9,7 @@
   libglvnd,
   libgbm,
   curl,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXrender,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   runtimeDependencies = map lib.getLib [
     curl
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/to/tonelib-noisereducer/package.nix b/pkgs/by-name/to/tonelib-noisereducer/package.nix
index fc82137a34ad..c7315655f7df 100644
--- a/pkgs/by-name/to/tonelib-noisereducer/package.nix
+++ b/pkgs/by-name/to/tonelib-noisereducer/package.nix
@@ -9,7 +9,7 @@
   libglvnd,
   libgbm,
   curl,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXrender,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   runtimeDependencies = map lib.getLib [
     curl
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/to/tonelib-zoom/package.nix b/pkgs/by-name/to/tonelib-zoom/package.nix
index 69adb3fc012b..2397ce8ef529 100644
--- a/pkgs/by-name/to/tonelib-zoom/package.nix
+++ b/pkgs/by-name/to/tonelib-zoom/package.nix
@@ -8,7 +8,7 @@
   freetype,
   libglvnd,
   curl,
-  libXcursor,
+  libxcursor,
   libXinerama,
   libXrandr,
   libXrender,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   runtimeDependencies = map lib.getLib [
     curl
-    libXcursor
+    libxcursor
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index b3f8f4ce39f2..9e3063595870 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -11,7 +11,7 @@
   jack2,
   libxcb,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -29,7 +29,7 @@ let
     jack2
     libxcb
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
index 5177bda5cf65..c2894f001398 100644
--- a/pkgs/by-name/tr/transito/package.nix
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -8,6 +8,7 @@
   libxkbcommon,
   wayland,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   libGL,
@@ -32,7 +33,7 @@ buildGoModule rec {
     libxkbcommon
     wayland
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXfixes
     libxcb
     libGL
diff --git a/pkgs/by-name/tu/tunefish/package.nix b/pkgs/by-name/tu/tunefish/package.nix
index 542ae3c13bc1..e96678cf089a 100644
--- a/pkgs/by-name/tu/tunefish/package.nix
+++ b/pkgs/by-name/tu/tunefish/package.nix
@@ -9,7 +9,7 @@
   freetype,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index 2586ae466e64..bb7701bd3567 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -87,7 +87,7 @@ let
         expat
         libxkbcommon
         libx11
-        xorg.libXcursor
+        libxcursor
         xorg.libXrandr
         libxcomposite
         xorg.libXdamage
diff --git a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
index 71cb46c212b2..d91dc1e4191f 100644
--- a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
@@ -6,7 +6,7 @@
   freetype,
   lib,
   libGL,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     freetype
     libGL
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
index 62fdacd7c153..4532b1baacb5 100644
--- a/pkgs/by-name/uh/uhhyou-plugins/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins/package.nix
@@ -16,7 +16,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXcursor,
+  libxcursor,
   pango,
   gtkmm3,
   sqlite,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXrandr
     libXinerama
-    libXcursor
+    libxcursor
     pango
     gtkmm3
     sqlite
diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 87916155fe7f..af66d3731131 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -16,6 +16,7 @@
   libxkbcommon,
   wayland,
   xorg,
+  libxcursor,
   libx11,
   windowSupport ? false,
 
@@ -64,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         libxkbcommon
         wayland
         libx11
-        xorg.libXcursor
+        libxcursor
         xorg.libXi
         xorg.libXrandr
       ];
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 8bc475025a1d..77bc858bafcd 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
         # Unity Editor dependencies
         libglvnd # provides ligbl
         libx11
-        xorg.libXcursor
+        libxcursor
         glib
         gdk-pixbuf
         libxml2_13
diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
index 07caff0d071d..60d031834fbc 100644
--- a/pkgs/by-name/un/universal-android-debloater/package.nix
+++ b/pkgs/by-name/un/universal-android-debloater/package.nix
@@ -16,6 +16,7 @@
   wayland,
   writableTmpDirAsHomeHook,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -58,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         libxkbcommon
         wayland
         libx11
-        xorg.libXcursor
+        libxcursor
         xorg.libXi
         xorg.libXrandr
       ]
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 8653295496d9..843b4319146f 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -26,7 +26,7 @@
   libx11,
   libxcb,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcb
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
index 72008632b26a..bb7aadfe5760 100644
--- a/pkgs/by-name/ur/urdf-viz/package.nix
+++ b/pkgs/by-name/ur/urdf-viz/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   libGL,
   xorg,
+  libxcursor,
   libx11,
   lib,
 }:
@@ -41,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     stdenv.cc.cc.lib
     libGL
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXinerama
     xorg.libXi
@@ -51,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   runtimeDependencies = [
     libGL
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     xorg.libXinerama
     xorg.libXi
diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index 75fdb3a2e523..e9e01c18f5f7 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -15,6 +15,7 @@
   krb5,
   bash,
   xorg,
+  libxcursor,
   libx11,
   libsm,
   libice,
@@ -81,7 +82,7 @@ buildDotnetModule (finalAttrs: {
     xorg.libXi
     libice
     libsm
-    xorg.libXcursor
+    libxcursor
     xorg.libXext
   ];
 
diff --git a/pkgs/by-name/va/vaporizer2/package.nix b/pkgs/by-name/va/vaporizer2/package.nix
index 07672b359b52..2d4af2e1ed6f 100644
--- a/pkgs/by-name/va/vaporizer2/package.nix
+++ b/pkgs/by-name/va/vaporizer2/package.nix
@@ -11,7 +11,7 @@
   freetype,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index e918050b6532..30704c327fdf 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -10,7 +10,7 @@
   wayland,
   fontconfig,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   libXrandr,
   libXxf86vm,
@@ -24,7 +24,7 @@ let
     libxkbcommon
     wayland
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 4d518e838d95..12aa2cb7c0d9 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -12,7 +12,7 @@
   autoPatchelfHook,
   libx11,
   libXi,
-  libXcursor,
+  libxcursor,
   libXrandr,
   wayland,
   stdenv,
@@ -97,7 +97,7 @@ rustPlatform.buildRustPackage {
       [
         libx11
         libXi
-        libXcursor
+        libxcursor
         libXrandr
         vulkan-loader
       ]
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index 6ab1766df9cc..5b725c6d45e4 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libsm,
@@ -142,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index fc5d06bcb7c4..7a937a27e6e4 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -20,6 +20,7 @@
   wayland,
   winetricks,
   xorg,
+  libxcursor,
   libx11,
   symlinkJoin,
   nix-update-script,
@@ -93,7 +94,7 @@ buildGoModule (finalAttrs: {
     wine
     winetricks
     libx11
-    xorg.libXcursor
+    libxcursor
     xorg.libXfixes
   ];
 
diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 63216584ba01..4c8d185d1792 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -18,6 +18,7 @@
   dotnet-runtime_8,
   x11Support ? true,
   xorg ? null,
+  libxcursor,
   libx11,
   waylandSupport ? false,
   wayland ? null,
@@ -57,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals x11Support [
     libx11
     xorg.libXi
-    xorg.libXcursor
+    libxcursor
   ]
   ++ lib.optionals waylandSupport [
     wayland
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index b20be5ccc32e..25d7cb5f257e 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -13,7 +13,7 @@
   libXfixes,
   libXt,
   libXi,
-  libXcursor,
+  libxcursor,
   libXScrnSaver,
   libxcomposite,
   libXdamage,
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
     libxshmfence
     libXi
     libXft
-    libXcursor
+    libxcursor
     libXfixes
     libXScrnSaver
     libxcomposite
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 2e290a56ffd9..5d0608c990fe 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxcursor,
   libxcomposite,
   libxau,
   libx11,
@@ -112,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxau
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXdmcp
     xorg.libXext
diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
index 37aef2c294a2..ab97fb821c6d 100644
--- a/pkgs/by-name/vo/voxinput/package.nix
+++ b/pkgs/by-name/vo/voxinput/package.nix
@@ -7,6 +7,7 @@
   dotool,
   libGL,
   xorg,
+  libxcursor,
   libx11,
   libxkbcommon,
   wayland,
@@ -40,7 +41,7 @@ buildGoModule (finalAttrs: {
 
     libGL
     libx11.dev
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/by-name/wa/wallutils/package.nix b/pkgs/by-name/wa/wallutils/package.nix
index ee4d02efe2c7..7a55bd4e55df 100644
--- a/pkgs/by-name/wa/wallutils/package.nix
+++ b/pkgs/by-name/wa/wallutils/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   libx11,
-  libXcursor,
+  libxcursor,
   libXmu,
   libXpm,
   libheif,
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXcursor
+    libxcursor
     libXmu
     libXpm
     libheif
diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 113922379e55..f35c4780087c 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -15,6 +15,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxcursor,
   libx11,
   libxcb,
   zlib,
@@ -66,7 +67,7 @@ let
       xdg-utils
       libx11
       libxcb
-      xorg.libXcursor
+      libxcursor
       xorg.libXi
     ]
     ++ lib.optionals waylandSupport [ wayland ];
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index ef6e11936711..cbce518000d7 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -35,7 +35,7 @@
   zlib,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXext,
   libXfixes,
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
     libxcrypt-legacy
     libx11
     libxcomposite
-    libXcursor
+    libxcursor
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 7c5da28bddef..dac26a964aff 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libsm,
@@ -88,7 +89,7 @@ let
     libxshmfence
     xorg.libXi
     xorg.libXft
-    xorg.libXcursor
+    libxcursor
     xorg.libXfixes
     xorg.libXScrnSaver
     libxcomposite
diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
index 4096661b660f..463f54f21a43 100644
--- a/pkgs/by-name/we/weston/package.nix
+++ b/pkgs/by-name/we/weston/package.nix
@@ -43,7 +43,7 @@
   webpSupport ? true,
   libwebp,
   xwaylandSupport ? true,
-  libXcursor,
+  libxcursor,
   xwayland,
 }:
 
@@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional webpSupport libwebp
   ++ lib.optionals xwaylandSupport [
-    libXcursor
+    libxcursor
     xcbutilcursor
     xwayland
   ];
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index b4cb37780cfe..356dbfb5c1b1 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -10,6 +10,7 @@
   libva,
   gst_all_1,
   xorg,
+  libxcursor,
   libxcomposite,
   libdrm,
   pkg-config,
@@ -46,7 +47,7 @@ rustPlatform.buildRustPackage {
     xorg.libXext
     xorg.libXft
     xorg.libXinerama
-    xorg.libXcursor
+    libxcursor
     xorg.libXrender
     xorg.libXfixes
     xorg.libXtst
diff --git a/pkgs/by-name/wi/wiliwili/package.nix b/pkgs/by-name/wi/wiliwili/package.nix
index 80e1d835d39f..11d34a9505a8 100644
--- a/pkgs/by-name/wi/wiliwili/package.nix
+++ b/pkgs/by-name/wi/wiliwili/package.nix
@@ -14,6 +14,7 @@
   wayland,
   egl-wayland,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     xorg.libXrandr
     xorg.libXinerama
-    xorg.libXcursor
+    libxcursor
     xorg.libXi
   ];
 
diff --git a/pkgs/by-name/wi/wired/package.nix b/pkgs/by-name/wi/wired/package.nix
index ac290d1b5bcf..93e9cfbd5818 100644
--- a/pkgs/by-name/wi/wired/package.nix
+++ b/pkgs/by-name/wi/wired/package.nix
@@ -7,6 +7,7 @@
   pango,
   cairo,
   xorg,
+  libxcursor,
   libx11,
 }:
 
@@ -31,7 +32,7 @@ rustPlatform.buildRustPackage rec {
     pango
     cairo
     xorg.libXScrnSaver
-    xorg.libXcursor
+    libxcursor
     xorg.libXrandr
     libx11
     xorg.libXi
diff --git a/pkgs/by-name/wo/wolf-shaper/package.nix b/pkgs/by-name/wo/wolf-shaper/package.nix
index c51199dc68d2..1d46652af7ff 100644
--- a/pkgs/by-name/wo/wolf-shaper/package.nix
+++ b/pkgs/by-name/wo/wolf-shaper/package.nix
@@ -7,7 +7,7 @@
   libx11,
   liblo,
   libGL,
-  libXcursor,
+  libxcursor,
   pkg-config,
 }:
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     libx11
     liblo
     libGL
-    libXcursor
+    libxcursor
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/wo/wonderdraft/package.nix b/pkgs/by-name/wo/wonderdraft/package.nix
index 44c22a641bfe..b40fa1a4f17b 100644
--- a/pkgs/by-name/wo/wonderdraft/package.nix
+++ b/pkgs/by-name/wo/wonderdraft/package.nix
@@ -4,6 +4,7 @@
   requireFile,
   dpkg,
   xorg,
+  libxcursor,
   libx11,
   libGL,
   alsa-lib,
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
   preFixup =
     let
       libPath = lib.makeLibraryPath [
-        xorg.libXcursor
+        libxcursor
         xorg.libXinerama
         xorg.libXrandr
         libx11
diff --git a/pkgs/by-name/xc/xcolor/package.nix b/pkgs/by-name/xc/xcolor/package.nix
index 8ba2a217f5a8..1f30e53039b2 100644
--- a/pkgs/by-name/xc/xcolor/package.nix
+++ b/pkgs/by-name/xc/xcolor/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXcursor,
+  libxcursor,
   libxcb,
   python3,
   installShellFiles,
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libx11
-    libXcursor
+    libxcursor
     libxcb
   ];
 
diff --git a/pkgs/by-name/xc/xcur2png/package.nix b/pkgs/by-name/xc/xcur2png/package.nix
index 91f3b2f17932..863fd2ec4e32 100644
--- a/pkgs/by-name/xc/xcur2png/package.nix
+++ b/pkgs/by-name/xc/xcur2png/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   pkg-config,
   libpng,
-  xorg,
+  libxcursor,
   libx11,
   xorgproto,
 }:
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libpng
     libx11
-    xorg.libXcursor
+    libxcursor
     xorgproto
   ];
 
diff --git a/pkgs/by-name/xl/xlayoutdisplay/package.nix b/pkgs/by-name/xl/xlayoutdisplay/package.nix
index e962988c9e83..92f30bbf6eb0 100644
--- a/pkgs/by-name/xl/xlayoutdisplay/package.nix
+++ b/pkgs/by-name/xl/xlayoutdisplay/package.nix
@@ -5,6 +5,7 @@
   fetchpatch2,
   pkg-config,
   xorg,
+  libxcursor,
   libx11,
   boost,
   gtest,
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     xorg.libXrandr
-    xorg.libXcursor
+    libxcursor
     boost
   ];
   nativeCheckInputs = [ gtest ];
diff --git a/pkgs/by-name/xm/xmoji/package.nix b/pkgs/by-name/xm/xmoji/package.nix
index f1152d912ad8..e3634d966f55 100644
--- a/pkgs/by-name/xm/xmoji/package.nix
+++ b/pkgs/by-name/xm/xmoji/package.nix
@@ -7,7 +7,7 @@
   harfbuzz,
   libpng,
   xcbutil,
-  libXcursor,
+  libxcursor,
   xcbutilimage,
   libxkbcommon,
   xcb-util-cursor,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     harfbuzz
-    libXcursor
+    libxcursor
     libpng
     libxkbcommon
     xcb-util-cursor
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index 27c24a0b9909..b263d39408de 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -17,7 +17,7 @@
   libXfixes,
   libxcb,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXi,
   libXrender,
   libXtst,
@@ -77,7 +77,7 @@ stdenvNoCC.mkDerivation rec {
     libXfixes
     libxcb
     libxcomposite
-    libXcursor
+    libxcursor
     libXi
     libXrender
     libXtst
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 60e44afc72e9..1d88c69764d0 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -9,7 +9,7 @@
   dbus,
   hidapi,
   libGL,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXinerama,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     hidapi
     libGL
-    libXcursor
+    libxcursor
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
index a095c20c45e6..ddbfd27c8b9d 100644
--- a/pkgs/by-name/ys/ysfx/package.nix
+++ b/pkgs/by-name/ys/ysfx/package.nix
@@ -7,7 +7,7 @@
   freetype,
   juce,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     freetype
     juce
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
index 088bf529db6c..afba5903b74d 100644
--- a/pkgs/by-name/ze/zeroad-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
@@ -25,7 +25,7 @@
   libGL,
   xorgproto,
   libx11,
-  libXcursor,
+  libxcursor,
   nspr,
   SDL2,
   gloox,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     libGL
     xorgproto
     libx11
-    libXcursor
+    libxcursor
     nspr
     SDL2
     gloox
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = toString [
     "-I${xorgproto}/include"
     "-I${libx11.dev}/include"
-    "-I${libXcursor.dev}/include"
+    "-I${libxcursor.dev}/include"
     "-I${SDL2}/include/SDL2"
     "-I${fmt.dev}/include"
     "-I${nvidia-texture-tools.dev}/include"
diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index 27d13226efc9..b16eb1c18177 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -17,7 +17,7 @@
   fontconfig,
   freetype,
   libGL,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -57,7 +57,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     alsa-lib
     libGL
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
index c5b40446ea20..064cb4c5b635 100644
--- a/pkgs/by-name/zl/zlequalizer/package.nix
+++ b/pkgs/by-name/zl/zlequalizer/package.nix
@@ -17,7 +17,7 @@
   fontconfig,
   freetype,
   libGL,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -57,7 +57,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     alsa-lib
     libGL
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
index 31d1be13f68a..4b2abc63bdcf 100644
--- a/pkgs/by-name/zl/zlsplitter/package.nix
+++ b/pkgs/by-name/zl/zlsplitter/package.nix
@@ -17,7 +17,7 @@
   fontconfig,
   freetype,
   libGL,
-  libXcursor,
+  libxcursor,
   libXext,
   libXinerama,
   libXrandr,
@@ -57,7 +57,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     alsa-lib
     libGL
-    libXcursor
+    libxcursor
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 7b3ed8f6473b..3e5137ccacac 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -13,6 +13,7 @@
   gtk3,
   libGL,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -49,7 +50,7 @@ stdenv.mkDerivation rec {
       libGL
       libx11
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index 3d7fcc66f158..bc8564a5fcb2 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -16,6 +16,7 @@
   libGL,
   libva,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -56,7 +57,7 @@ stdenv.mkDerivation rec {
         libva
         libx11
         libxcomposite
-        xorg.libXcursor
+        libxcursor
         xorg.libXdamage
         xorg.libXext
         xorg.libXfixes
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index cacf7f8190cf..ccec0589bba0 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   xorgproto,
@@ -102,7 +103,7 @@ stdenv.mkDerivation rec {
     udev
     wayland-protocols
     libx11
-    xorg.libXcursor
+    libxcursor
     xorgproto
     zlib
     # still missing parent icon themes: RAVE-X, Faenza
diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
index 456166219671..2e78440a3dfa 100644
--- a/pkgs/desktops/lumina/lumina/default.nix
+++ b/pkgs/desktops/lumina/lumina/default.nix
@@ -13,6 +13,7 @@
   qttools,
   qtx11extras,
   xorg,
+  libxcursor,
   libxcb,
   xscreensaver,
   wrapGAppsHook3,
@@ -44,7 +45,7 @@ mkDerivation rec {
     qtmultimedia
     qtsvg
     qtx11extras
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     libxcb
     xorg.xcbutilimage
diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index 04fe02f7222f..fa22c3cb415d 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -6,7 +6,7 @@
   glib,
   kwindowsystem,
   libXScrnSaver,
-  libXcursor,
+  libxcursor,
   libXdmcp,
   libkscreen,
   liblxqt,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     glib.bin
     kwindowsystem
     libXScrnSaver
-    libXcursor
+    libxcursor
     libXdmcp
     libkscreen
     liblxqt
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index db423205133e..6326a73b376c 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -20,6 +20,7 @@
   gn,
   openbox,
   xorg,
+  libxcursor,
   libx11,
   xorgproto,
   libxcb,
@@ -119,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
               cairo
               libxcb
               libx11
-              xorg.libXcursor
+              libxcursor
               xorg.libXrandr
               xorg.libXrender
               xorg.libXinerama
diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
index 86bdf569ec21..c255f8080ee1 100644
--- a/pkgs/development/compilers/jetbrains-jdk/17.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/17.nix
@@ -16,7 +16,7 @@
   libXxf86vm,
   libXrandr,
   libXi,
-  libXcursor,
+  libxcursor,
   libXrender,
   libx11,
   libXext,
@@ -125,7 +125,7 @@ openjdk17.overrideAttrs (oldAttrs: rec {
         libXxf86vm
         libXrandr
         libXi
-        libXcursor
+        libxcursor
         libXrender
         libx11
         libXext
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index af64a6da70e3..9111b1eac09b 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -15,7 +15,7 @@
   libXxf86vm,
   libXrandr,
   libXi,
-  libXcursor,
+  libxcursor,
   libXrender,
   libx11,
   libXext,
@@ -139,7 +139,7 @@ jdk.overrideAttrs (oldAttrs: rec {
         libXxf86vm
         libXrandr
         libXi
-        libXcursor
+        libxcursor
         libXrender
         libx11
         libXext
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 68dacf0a7fe3..440da53c49df 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -37,7 +37,7 @@
   libXt,
   libXi,
   libXinerama,
-  libXcursor,
+  libxcursor,
   libXrandr,
   fontconfig,
 
@@ -284,7 +284,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXt
     libXi
     libXinerama
-    libXcursor
+    libxcursor
     libXrandr
     fontconfig
   ]
diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index f043d5887e51..14ea01875927 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -15,6 +15,7 @@
   ucx,
   wayland,
   xorg,
+  libxcursor,
 }:
 let
   # NOTE(@connorbaker): nsight_systems doesn't support Jetson, so no need for case splitting on aarch64-linux.
@@ -119,7 +120,7 @@ buildRedist (
       rdma-core
       ucx
       wayland
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXrandr
       xorg.libXtst
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index 80621eee2bd7..93c97092eb51 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -20,7 +20,7 @@
       xorg.libXrender
       xorg.libXrandr
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXtst
       xorg.libXScrnSaver
     ]
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index d2ed2edabb34..4e4b1db84c0d 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -20,7 +20,7 @@
   libvorbis,
   libwebp,
   libx11,
-  libXcursor,
+  libxcursor,
   libXdmcp,
   libXext,
   libXfixes,
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     libpthread-stubs
     libpulseaudio
     libx11
-    libXcursor
+    libxcursor
     libXdmcp
     libXext
     libXfixes
diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
index ae395a4e2398..bd0f616b1bf8 100644
--- a/pkgs/development/libraries/allegro/default.nix
+++ b/pkgs/development/libraries/allegro/default.nix
@@ -8,7 +8,7 @@
   libx11,
   libXpm,
   libXt,
-  libXcursor,
+  libxcursor,
   alsa-lib,
   cmake,
   pkg-config,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     libx11
     libXpm
     libXt
-    libXcursor
+    libxcursor
     alsa-lib
     zlib
     libpng
diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index 30e8fa7fb964..56ba4fb49545 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -13,7 +13,7 @@
   libXext,
   libXinerama,
   libXfixes,
-  libXcursor,
+  libxcursor,
   libXft,
   libXrender,
 
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libXinerama
     libXfixes
-    libXcursor
+    libxcursor
     libXft
     libXrender
   ]
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index 66a1dbe7c326..6316cd87497c 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -13,7 +13,7 @@
   libXext,
   libXinerama,
   libXfixes,
-  libXcursor,
+  libxcursor,
   libXft,
   libXrender,
 
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libXinerama
     libXfixes
-    libXcursor
+    libxcursor
     libXft
     libXrender
   ]
diff --git a/pkgs/development/libraries/fox/default.nix b/pkgs/development/libraries/fox/default.nix
index fe0464cdb291..b56a92bfc41a 100644
--- a/pkgs/development/libraries/fox/default.nix
+++ b/pkgs/development/libraries/fox/default.nix
@@ -8,7 +8,7 @@
   zlib,
   bzip2,
   mesa_glu,
-  libXcursor,
+  libxcursor,
   libXext,
   libXrandr,
   libXft,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     zlib
     bzip2
     mesa_glu
-    libXcursor
+    libxcursor
     libXext
     libXrandr
     libXft
diff --git a/pkgs/development/libraries/fox/fox-1.6.nix b/pkgs/development/libraries/fox/fox-1.6.nix
index 24b81816aeaf..35674c44fec4 100644
--- a/pkgs/development/libraries/fox/fox-1.6.nix
+++ b/pkgs/development/libraries/fox/fox-1.6.nix
@@ -7,7 +7,7 @@
   libtiff,
   zlib,
   bzip2,
-  libXcursor,
+  libxcursor,
   libXrandr,
   libGLU,
   libGL,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     libtiff
     zlib
     bzip2
-    libXcursor
+    libxcursor
     libXrandr
     libXext
     libXft
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index af187922aff9..e7ab3bd6fcee 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -13,7 +13,7 @@
   glib,
   gobject-introspection,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXdamage,
   libXi,
   libXinerama,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) [
     libxcomposite
-    libXcursor
+    libxcursor
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 8aaddbcc940c..84a4e2134c15 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -30,6 +30,7 @@
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
   xorg,
+  libxcursor,
   libxcomposite,
   libsm,
   libice,
@@ -168,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 5999b1f5bac5..6a77f39ec9a3 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -25,6 +25,7 @@
   fribidi,
   harfbuzz,
   xorg,
+  libxcursor,
   libsm,
   libice,
   libepoxy,
@@ -145,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
     libice
     libsm
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXi
     xorg.libXrandr
diff --git a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
index 0fd204a75c70..bda5fe20d868 100644
--- a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
+++ b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
@@ -12,7 +12,7 @@
   knotifications,
   kpackage,
   kwidgetsaddons,
-  libXcursor,
+  libxcursor,
   qtx11extras,
 }:
 
@@ -29,7 +29,7 @@ mkDerivation {
     knotifications
     kpackage
     kwidgetsaddons
-    libXcursor
+    libxcursor
     qtx11extras
   ];
   propagatedBuildInputs = [
diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
index 971a075804e7..c9bbd07e8df6 100644
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ b/pkgs/development/libraries/libopenshot-audio/default.nix
@@ -6,7 +6,7 @@
   cmake,
   doxygen,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXft,
   libXinerama,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       else
         [
           libx11
-          libXcursor
+          libxcursor
           libXext
           libXft
           libXinerama
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 679691d23975..7bbab9f69ef7 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -28,7 +28,7 @@
   libdrm,
   libx11,
   libxcomposite,
-  libXcursor,
+  libxcursor,
   libXext,
   libXi,
   libXrender,
@@ -320,7 +320,7 @@ stdenv.mkDerivation (
           ++ [
             ''-DNIXPKGS_QTCOMPOSE="${libx11.out}/share/X11/locale"''
             ''-DLIBRESOLV_SO="${stdenv.cc.libc.out}/lib/libresolv"''
-            ''-DNIXPKGS_LIBXCURSOR="${libXcursor.out}/lib/libXcursor"''
+            ''-DNIXPKGS_LIBXCURSOR="${libxcursor.out}/lib/libXcursor"''
           ]
           ++ lib.optional libGLSupported ''-DNIXPKGS_MESA_GL="${libGL.out}/lib/libGL"''
           ++ lib.optional stdenv.hostPlatform.isLinux "-DUSE_X11"
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index b6023b700ec5..12dbd99a86f9 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -25,7 +25,7 @@
   xrandr,
   libxkbfile,
   libpciaccess,
-  libXcursor,
+  libxcursor,
   libXScrnSaver,
   libXrandr,
   libXtst,
@@ -383,7 +383,7 @@ qtModule (
       # X11 libs
       xrandr
       libXScrnSaver
-      libXcursor
+      libxcursor
       libXrandr
       libpciaccess
       libXtst
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index ca0531cc8839..2e4f748ca0cd 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -20,7 +20,7 @@
   xrandr,
   libxkbfile,
   libpciaccess,
-  libXcursor,
+  libxcursor,
   libXScrnSaver,
   libXrandr,
   libXtst,
@@ -260,7 +260,7 @@ qtModule {
     # X11 libs
     xrandr
     libXScrnSaver
-    libXcursor
+    libxcursor
     libXrandr
     libpciaccess
     libXtst
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 019d505ce41d..055434b0aee7 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -77,7 +77,7 @@
   libx11,
   libXfixes,
   libXrender,
-  libXcursor,
+  libxcursor,
   gl2ps,
   libGL,
   qt6,
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libXfixes
     libXrender
-    libXcursor
+    libxcursor
   ]
   ++ lib.optional withQt6 qt6.qttools
   ++ lib.optional mpiSupport mpi
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index d5c327f8efd0..c7e8f17607fc 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -46,7 +46,7 @@ deployAndroidPackage {
       xorg.libXfixes
       libxcb
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXi
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
index 500bb949a65a..7119a660328b 100644
--- a/pkgs/development/ocaml-modules/raylib/default.nix
+++ b/pkgs/development/ocaml-modules/raylib/default.nix
@@ -9,7 +9,7 @@
   patch,
   libGL,
   libx11,
-  libXcursor,
+  libxcursor,
   libXi,
   libXinerama,
   libXrandr,
@@ -46,7 +46,7 @@ buildDunePackage rec {
     integers
     libGL
     libx11
-    libXcursor
+    libxcursor
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 6afc3a3eafde..14204b83851b 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -10,7 +10,7 @@
   libGLU,
   libpulseaudio,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXfixes,
   libXi,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (self: {
     libGLU
     libpulseaudio
     libx11
-    libXcursor
+    libxcursor
     libXext
     libXfixes
     libXi
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index b0a846dc5ad5..e4682195149b 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -27,7 +27,7 @@
   libtheora,
   libwebp,
   libx11,
-  libXcursor,
+  libxcursor,
   libXext,
   libXfixes,
   libXi,
@@ -294,7 +294,7 @@ let
                         alsa-lib
                         libpulseaudio
                         libx11
-                        libXcursor
+                        libxcursor
                         libXext
                         libXi
                         libXrandr
@@ -496,7 +496,7 @@ let
         ++ lib.optional (withX11 || withWayland) libxkbcommon
         ++ lib.optionals withX11 [
           libx11
-          libXcursor
+          libxcursor
           libXext
           libXfixes
           libXi
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 558e4db06af7..65c019b22c98 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -35,6 +35,7 @@
   systemd,
   udev,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -70,7 +71,7 @@ let
       libx11
       xorg.libXScrnSaver
       libxcomposite
-      xorg.libXcursor
+      libxcursor
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
index b6e6415e057e..597a2eeeaaa6 100644
--- a/pkgs/games/fteqw/default.nix
+++ b/pkgs/games/fteqw/default.nix
@@ -17,6 +17,7 @@
   speex,
   libopus,
   xorg,
+  libxcursor,
   libGL,
 }@attrs:
 {
@@ -45,7 +46,7 @@
         speex
         libopus
         xorg.libXrandr
-        xorg.libXcursor
+        libxcursor
         xorg.libXScrnSaver
       ];
 
diff --git a/pkgs/games/stuntrally/default.nix b/pkgs/games/stuntrally/default.nix
index c2d3bc99eb0b..088c0fb3eb49 100644
--- a/pkgs/games/stuntrally/default.nix
+++ b/pkgs/games/stuntrally/default.nix
@@ -13,7 +13,7 @@
   pkg-config,
   makeWrapper,
   enet,
-  libXcursor,
+  libxcursor,
   bullet,
   openal,
   tinyxml,
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     libx11
     libvorbis
     enet
-    libXcursor
+    libxcursor
     bullet
     openal
     tinyxml
diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
index 2260feeac62c..70433f128e2e 100644
--- a/pkgs/kde/gear/kio-extras/default.nix
+++ b/pkgs/kde/gear/kio-extras/default.nix
@@ -13,7 +13,7 @@
   taglib,
   shared-mime-info,
   libappimage,
-  xorg,
+  libxcursor,
   kio,
 }:
 mkKdeDerivation {
@@ -37,7 +37,7 @@ mkKdeDerivation {
     openexr
     taglib
     libappimage
-    xorg.libXcursor
+    libxcursor
   ];
 
   postInstall = ''
diff --git a/pkgs/kde/plasma/plasma-desktop/default.nix b/pkgs/kde/plasma/plasma-desktop/default.nix
index 4401a99d7a48..e7b506e12a32 100644
--- a/pkgs/kde/plasma/plasma-desktop/default.nix
+++ b/pkgs/kde/plasma/plasma-desktop/default.nix
@@ -14,6 +14,7 @@
   SDL2,
   xkeyboard_config,
   xorg,
+  libxcursor,
   libcanberra,
   libwacom,
   libxkbfile,
@@ -55,7 +56,7 @@ mkKdeDerivation {
     libxkbfile
     xkeyboard_config
 
-    xorg.libXcursor
+    libxcursor
     xorg.libXft
     xorg.xf86inputlibinput
     xorg.xf86inputevdev
diff --git a/pkgs/kde/plasma/plasma-integration/default.nix b/pkgs/kde/plasma/plasma-integration/default.nix
index 55c1bb7ee10a..1de1631826fe 100644
--- a/pkgs/kde/plasma/plasma-integration/default.nix
+++ b/pkgs/kde/plasma/plasma-integration/default.nix
@@ -3,7 +3,7 @@
   qtbase,
   qtwayland,
   libsForQt5,
-  xorg,
+  libxcursor,
 }:
 mkKdeDerivation {
   pname = "plasma-integration";
@@ -63,7 +63,7 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     qtwayland
-    xorg.libXcursor
+    libxcursor
   ];
 
   # Move Qt5 plugin to Qt5 plugin path
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index 8acc070439ca..101033e8637c 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -4,6 +4,7 @@
   replaceVars,
   fontconfig,
   xorg,
+  libxcursor,
   libsm,
   xrdb,
   xmessage,
@@ -58,7 +59,7 @@ mkKdeDerivation {
     pipewire
 
     libsm
-    xorg.libXcursor
+    libxcursor
     xorg.libXtst
     xorg.libXft
 
diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 54d57e599f1c..fa19b6d35f01 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -38,7 +38,7 @@
   udev,
   wayland,
   wayland-scanner,
-  xorg,
+  libxcursor,
   libx11,
   xorgproto,
   xwayland,
@@ -144,7 +144,7 @@ stdenv.mkDerivation (
       udev
       wayland
       libx11
-      xorg.libXcursor
+      libxcursor
       xorgproto
       xwayland
     ]
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index d493612377bf..f0f9d6fe66ad 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -23,6 +23,7 @@
   pango,
   systemd,
   xorg,
+  libxcursor,
   libxcomposite,
   libx11,
   libxcb,
@@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
     libx11
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXcursor
+    libxcursor
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
