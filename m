From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] treewide: rename all references to xorg.libXi to libxi
Date: Sat, 10 Jan 2026 21:52:31 +0000
Message-ID: <478832.patch.24b231c22e3f@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/24b231c22e3fd12019ab259dddedf644751f0962
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../editors/android-studio-for-platform/common.nix        | 4 ++--
 pkgs/applications/editors/android-studio/common.nix       | 4 ++--
 pkgs/applications/editors/emacs/make-emacs.nix            | 4 ++--
 pkgs/applications/emulators/libretro/cores/dolphin.nix    | 3 ++-
 pkgs/applications/emulators/mame/default.nix              | 4 ++--
 pkgs/applications/emulators/wine/base.nix                 | 2 +-
 .../graphics/unigine-superposition/default.nix            | 6 +++---
 pkgs/applications/misc/avalonia-ilspy/default.nix         | 4 ++--
 pkgs/applications/misc/googleearth-pro/default.nix        | 4 ++--
 pkgs/applications/misc/parsec/bin.nix                     | 4 ++--
 .../networking/instant-messengers/discord/linux.nix       | 4 ++--
 .../networking/instant-messengers/franz/generic.nix       | 3 ++-
 .../telegram/telegram-desktop/tg_owt.nix                  | 4 ++--
 pkgs/applications/networking/netmaker/default.nix         | 3 ++-
 pkgs/applications/office/libreoffice/default.nix          | 3 ++-
 pkgs/applications/science/electronics/eagle/eagle.nix     | 6 +++---
 pkgs/applications/science/math/wolfram-engine/default.nix | 3 ++-
 pkgs/applications/version-management/p4v/linux.nix        | 4 ++--
 .../video/obs-studio/plugins/input-overlay.nix            | 3 ++-
 pkgs/applications/video/streamlink-twitch-gui/bin.nix     | 3 ++-
 pkgs/build-support/appimage/default.nix                   | 2 +-
 pkgs/build-support/build-mozilla-mach/default.nix         | 3 ++-
 pkgs/by-name/_1/_1fps/package.nix                         | 3 ++-
 pkgs/by-name/_4/_4d-minesweeper/package.nix               | 4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix                   | 4 ++--
 pkgs/by-name/aa/aaaaxy/package.nix                        | 4 ++--
 pkgs/by-name/ac/activate-linux/package.nix                | 3 ++-
 pkgs/by-name/ai/airshipper/package.nix                    | 8 ++++----
 pkgs/by-name/al/alacritty/package.nix                     | 3 ++-
 pkgs/by-name/al/alttpr-opentracker/package.nix            | 4 ++--
 pkgs/by-name/al/alvr/package.nix                          | 4 ++--
 pkgs/by-name/am/amdgpu_top/package.nix                    | 4 ++--
 pkgs/by-name/an/anarch/package.nix                        | 3 ++-
 pkgs/by-name/an/angle/package.nix                         | 4 ++--
 pkgs/by-name/an/anydesk/package.nix                       | 3 ++-
 pkgs/by-name/ap/apotris/package.nix                       | 4 ++--
 pkgs/by-name/ap/appgate-sdp/package.nix                   | 3 ++-
 pkgs/by-name/ar/arrow/package.nix                         | 4 ++--
 pkgs/by-name/as/aseprite/package.nix                      | 4 ++--
 pkgs/by-name/at/at-spi2-core/package.nix                  | 6 +++---
 pkgs/by-name/av/avalonia/package.nix                      | 4 ++--
 pkgs/by-name/av/avocode/package.nix                       | 3 ++-
 pkgs/by-name/az/azpainter/package.nix                     | 4 ++--
 pkgs/by-name/be/bepass/package.nix                        | 4 ++--
 pkgs/by-name/bi/binocle/package.nix                       | 3 ++-
 pkgs/by-name/bl/blender/package.nix                       | 4 ++--
 pkgs/by-name/bl/bloodhound/package.nix                    | 3 ++-
 pkgs/by-name/bo/boilr/package.nix                         | 3 ++-
 pkgs/by-name/bo/boinc/package.nix                         | 4 ++--
 pkgs/by-name/bo/bolt-launcher/package.nix                 | 3 ++-
 pkgs/by-name/bo/bonzomatic/package.nix                    | 4 ++--
 pkgs/by-name/bo/bottles/package.nix                       | 2 +-
 pkgs/by-name/bo/box2d/package.nix                         | 4 ++--
 pkgs/by-name/bo/box2d_2/package.nix                       | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                      | 4 ++--
 pkgs/by-name/br/brlcad/package.nix                        | 4 ++--
 pkgs/by-name/ca/cargo-ui/package.nix                      | 3 ++-
 pkgs/by-name/ce/celeste64/package.nix                     | 3 ++-
 pkgs/by-name/ce/celestegame/package.nix                   | 2 +-
 pkgs/by-name/ce/centerpiece/package.nix                   | 3 ++-
 pkgs/by-name/ch/chipmunk/package.nix                      | 4 ++--
 pkgs/by-name/ch/chiptrack/package.nix                     | 4 ++--
 pkgs/by-name/ci/cinelerra/package.nix                     | 4 ++--
 pkgs/by-name/ci/cinnamon-control-center/package.nix       | 4 ++--
 pkgs/by-name/ci/cinnamon-settings-daemon/package.nix      | 4 ++--
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix            | 3 ++-
 pkgs/by-name/cl/classicube/package.nix                    | 4 ++--
 pkgs/by-name/cl/clipqr/package.nix                        | 4 ++--
 pkgs/by-name/cl/clonehero/package.nix                     | 4 ++--
 pkgs/by-name/cl/clutter/package.nix                       | 4 ++--
 pkgs/by-name/co/codeql/package.nix                        | 3 ++-
 pkgs/by-name/co/conda/package.nix                         | 3 ++-
 pkgs/by-name/co/coppwr/package.nix                        | 4 ++--
 pkgs/by-name/cr/crusader/package.nix                      | 4 ++--
 pkgs/by-name/cu/curv/package.nix                          | 3 ++-
 pkgs/by-name/da/daggerfall-unity/package.nix              | 4 ++--
 pkgs/by-name/da/daktilo/package.nix                       | 3 ++-
 pkgs/by-name/da/darktile/package.nix                      | 4 ++--
 pkgs/by-name/da/davinci-resolve/package.nix               | 3 ++-
 pkgs/by-name/de/deadpixi-sam-unstable/package.nix         | 4 ++--
 pkgs/by-name/de/deskflow/package.nix                      | 4 ++--
 pkgs/by-name/ea/easyrpg-player/package.nix                | 4 ++--
 pkgs/by-name/el/electron-fiddle/package.nix               | 2 +-
 pkgs/by-name/em/emulsion/package.nix                      | 4 ++--
 pkgs/by-name/en/enpass/package.nix                        | 3 ++-
 pkgs/by-name/ep/epick/package.nix                         | 3 ++-
 pkgs/by-name/es/espanso/package.nix                       | 4 ++--
 pkgs/by-name/ev/everspace/package.nix                     | 3 ++-
 pkgs/by-name/ex/exodus/package.nix                        | 3 ++-
 pkgs/by-name/ex/extremetuxracer/package.nix               | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                      | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                        | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                    | 4 ++--
 pkgs/by-name/fo/foxotron/package.nix                      | 4 ++--
 pkgs/by-name/fr/frame/package.nix                         | 3 ++-
 pkgs/by-name/fr/freeglut/package.nix                      | 4 ++--
 pkgs/by-name/fr/freenect/package.nix                      | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                       | 4 ++--
 pkgs/by-name/fu/furtherance/package.nix                   | 3 ++-
 pkgs/by-name/fv/fvwm3/package.nix                         | 4 ++--
 pkgs/by-name/fy/fyne/package.nix                          | 4 ++--
 pkgs/by-name/ga/gamescope/package.nix                     | 3 ++-
 pkgs/by-name/gc/gcs/package.nix                           | 4 ++--
 pkgs/by-name/ge/geis/package.nix                          | 3 ++-
 pkgs/by-name/ge/genymotion/package.nix                    | 4 ++--
 pkgs/by-name/gi/gimx/package.nix                          | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                     | 4 ++--
 pkgs/by-name/gl/glamoroustoolkit/package.nix              | 4 ++--
 pkgs/by-name/gl/gle/package.nix                           | 4 ++--
 pkgs/by-name/gl/glfw3/package.nix                         | 4 ++--
 pkgs/by-name/gl/glslviewer/package.nix                    | 4 ++--
 pkgs/by-name/gl/glui/package.nix                          | 4 ++--
 pkgs/by-name/gn/gnome-shell/package.nix                   | 4 ++--
 pkgs/by-name/go/go-hass-agent/package.nix                 | 3 ++-
 pkgs/by-name/go/go2tv/package.nix                         | 3 ++-
 pkgs/by-name/go/google-chrome/package.nix                 | 4 ++--
 pkgs/by-name/go/gopher64/package.nix                      | 4 ++--
 pkgs/by-name/go/gossip/package.nix                        | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix           | 4 ++--
 pkgs/by-name/gp/gpustat/package.nix                       | 4 ++--
 pkgs/by-name/gr/grail/package.nix                         | 3 ++-
 pkgs/by-name/ha/halloy/package.nix                        | 4 ++--
 pkgs/by-name/he/hey-mail/package.nix                      | 3 ++-
 pkgs/by-name/hi/highlight-pointer/package.nix             | 4 ++--
 pkgs/by-name/ho/houdini/package.nix                       | 2 +-
 pkgs/by-name/ho/hover/package.nix                         | 3 ++-
 pkgs/by-name/hu/hugin/package.nix                         | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                         | 4 ++--
 pkgs/by-name/hy/hyperspeedcube/package.nix                | 4 ++--
 pkgs/by-name/ic/icesl/package.nix                         | 4 ++--
 pkgs/by-name/id/ida-free/package.nix                      | 3 ++-
 pkgs/by-name/im/imwheel/package.nix                       | 4 ++--
 pkgs/by-name/in/inlyne/package.nix                        | 3 ++-
 pkgs/by-name/ip/ipmiview/package.nix                      | 3 ++-
 pkgs/by-name/is/isle-portable/package.nix                 | 3 ++-
 pkgs/by-name/ji/jitsi-meet-electron/package.nix           | 4 ++--
 pkgs/by-name/jo/jogl/package.nix                          | 3 ++-
 pkgs/by-name/ju/jumpy/package.nix                         | 3 ++-
 pkgs/by-name/ka/kando/package.nix                         | 4 ++--
 pkgs/by-name/ka/katawa-shoujo/package.nix                 | 4 ++--
 pkgs/by-name/ke/keepassxc/package.nix                     | 4 ++--
 pkgs/by-name/ke/keyleds/package.nix                       | 4 ++--
 .../ke/keylight-controller-mschneider82/package.nix       | 3 ++-
 pkgs/by-name/ke/keym/package.nix                          | 4 ++--
 pkgs/by-name/ke/keynav/package.nix                        | 4 ++--
 pkgs/by-name/ki/kingstvis/package.nix                     | 3 ++-
 pkgs/by-name/ki/kitty/package.nix                         | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                      | 4 ++--
 pkgs/by-name/kr/krillinai/package.nix                     | 3 ++-
 pkgs/by-name/ks/ksuperkey/package.nix                     | 4 ++--
 pkgs/by-name/la/lapce/package.nix                         | 3 ++-
 pkgs/by-name/le/legends-of-equestria/package.nix          | 3 ++-
 pkgs/by-name/li/liana/package.nix                         | 3 ++-
 pkgs/by-name/li/libation/package.nix                      | 3 ++-
 pkgs/by-name/li/libcosmicAppHook/package.nix              | 4 ++--
 pkgs/by-name/li/libfakekey/package.nix                    | 4 ++--
 pkgs/by-name/li/libresprite/package.nix                   | 4 ++--
 pkgs/by-name/li/libtas/package.nix                        | 4 ++--
 pkgs/by-name/li/libuiohook/package.nix                    | 3 ++-
 pkgs/by-name/li/libxklavier/package.nix                   | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix          | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                        | 4 ++--
 pkgs/by-name/lu/luanti/package.nix                        | 4 ++--
 pkgs/by-name/lu/ludusavi/package.nix                      | 6 +++---
 pkgs/by-name/lu/lutgen-studio/package.nix                 | 3 ++-
 pkgs/by-name/lu/lutris/package.nix                        | 2 +-
 pkgs/by-name/ma/marvin/package.nix                        | 4 ++--
 pkgs/by-name/ma/material-maker/package.nix                | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                   | 3 ++-
 pkgs/by-name/mc/mcpelauncher-client/package.nix           | 3 ++-
 pkgs/by-name/mi/microsoft-edge/package.nix                | 4 ++--
 pkgs/by-name/mi/mid2key/package.nix                       | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix               | 3 ++-
 pkgs/by-name/mo/mouse-actions/package.nix                 | 4 ++--
 pkgs/by-name/ms/mslicer/package.nix                       | 3 ++-
 pkgs/by-name/mu/mullvad-vpn/package.nix                   | 3 ++-
 pkgs/by-name/mu/mupdf/package.nix                         | 4 ++--
 pkgs/by-name/mu/muse-sounds-manager/package.nix           | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                        | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                      | 4 ++--
 pkgs/by-name/ne/neothesia/package.nix                     | 3 ++-
 pkgs/by-name/ne/neovide/package.nix                       | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                      | 3 ++-
 pkgs/by-name/nz/nzportable/fteqw.nix                      | 3 ++-
 pkgs/by-name/oc/oculante/package.nix                      | 4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                     | 4 ++--
 pkgs/by-name/ol/olvid/package.nix                         | 4 ++--
 pkgs/by-name/om/omnissa-horizon-client/package.nix        | 2 +-
 pkgs/by-name/on/onagre/package.nix                        | 3 ++-
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix     | 3 ++-
 pkgs/by-name/op/open-vm-tools/package.nix                 | 4 ++--
 pkgs/by-name/op/opencascade-occt/package.nix              | 4 ++--
 pkgs/by-name/op/openmeters/package.nix                    | 3 ++-
 pkgs/by-name/op/opensubdiv/package.nix                    | 3 ++-
 pkgs/by-name/op/openutau/package.nix                      | 4 ++--
 pkgs/by-name/os/osu-lazer/package.nix                     | 4 ++--
 pkgs/by-name/ou/outfly/package.nix                        | 4 ++--
 pkgs/by-name/pa/par-lang/package.nix                      | 3 ++-
 pkgs/by-name/pa/partio/package.nix                        | 3 ++-
 pkgs/by-name/pe/pencil/package.nix                        | 3 ++-
 pkgs/by-name/pi/pixieditor/package.nix                    | 4 ++--
 pkgs/by-name/pl/plank/package.nix                         | 4 ++--
 pkgs/by-name/pl/plasticscm-client-gui/package.nix         | 2 +-
 pkgs/by-name/pl/plib/package.nix                          | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix               | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix              | 4 ++--
 pkgs/by-name/po/postman/linux.nix                         | 4 ++--
 pkgs/by-name/pr/premid/package.nix                        | 4 ++--
 pkgs/by-name/pr/prl-tools/package.nix                     | 3 ++-
 pkgs/by-name/pw/pw-viz/package.nix                        | 3 ++-
 pkgs/by-name/pw/pwsafe/package.nix                        | 4 ++--
 pkgs/by-name/qq/qqmusic/package.nix                       | 3 ++-
 pkgs/by-name/qu/quartus-prime-lite/package.nix            | 2 +-
 pkgs/by-name/ra/raccoin/package.nix                       | 3 ++-
 pkgs/by-name/ra/rapidraw/package.nix                      | 3 ++-
 pkgs/by-name/ra/ratpoison/package.nix                     | 4 ++--
 pkgs/by-name/re/react-native-debugger/package.nix         | 3 ++-
 pkgs/by-name/re/remote-touchpad/package.nix               | 4 ++--
 pkgs/by-name/re/restish/package.nix                       | 3 ++-
 pkgs/by-name/ri/ringboard/package.nix                     | 3 ++-
 pkgs/by-name/ri/rio/package.nix                           | 4 ++--
 pkgs/by-name/ro/roam-research/linux.nix                   | 4 ++--
 pkgs/by-name/ro/robo3t/package.nix                        | 3 ++-
 pkgs/by-name/ru/ruffle/package.nix                        | 4 ++--
 pkgs/by-name/ru/rusty-path-of-building/package.nix        | 4 ++--
 pkgs/by-name/ru/rusty-psn/package.nix                     | 3 ++-
 pkgs/by-name/rx/rx/package.nix                            | 3 ++-
 pkgs/by-name/ry/rymdport/package.nix                      | 3 ++-
 pkgs/by-name/ry/ryubing/package.nix                       | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                | 2 +-
 pkgs/by-name/sa/saleae-logic/package.nix                  | 4 ++--
 pkgs/by-name/sc/scilab-bin/package.nix                    | 3 ++-
 pkgs/by-name/sd/sdl3/package.nix                          | 4 ++--
 pkgs/by-name/se/seamly2d/package.nix                      | 3 ++-
 pkgs/by-name/se/servo/package.nix                         | 3 ++-
 pkgs/by-name/sf/sfml/package.nix                          | 4 ++--
 pkgs/by-name/sh/shadps4/package.nix                       | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix            | 4 ++--
 pkgs/by-name/si/simgear/package.nix                       | 4 ++--
 pkgs/by-name/sk/skyemu/package.nix                        | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                           | 3 ++-
 pkgs/by-name/sl/slint-lsp/package.nix                     | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix               | 4 ++--
 pkgs/by-name/sn/sndpeek/package.nix                       | 4 ++--
 pkgs/by-name/sn/sniffnet/package.nix                      | 3 ++-
 pkgs/by-name/sn/snowemu/package.nix                       | 3 ++-
 pkgs/by-name/so/sourcegit/package.nix                     | 4 ++--
 pkgs/by-name/sp/space-station-14-launcher/package.nix     | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                         | 3 ++-
 pkgs/by-name/st/stardust/package.nix                      | 4 ++--
 pkgs/by-name/st/staruml/package.nix                       | 3 ++-
 pkgs/by-name/st/styluslabs-write-bin/package.nix          | 4 ++--
 pkgs/by-name/st/styluslabs-write/package.nix              | 4 ++--
 pkgs/by-name/su/sunshine/package.nix                      | 3 ++-
 pkgs/by-name/su/sunvox/package.nix                        | 4 ++--
 pkgs/by-name/su/supersonic/package.nix                    | 3 ++-
 pkgs/by-name/su/surfer/package.nix                        | 4 ++--
 pkgs/by-name/sv/svkbd/package.nix                         | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                       | 4 ++--
 pkgs/by-name/ta/tableplus/linux.nix                       | 3 ++-
 pkgs/by-name/te/tev/package.nix                           | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix                      | 3 ++-
 pkgs/by-name/tk/tkmm/package.nix                          | 4 ++--
 pkgs/by-name/to/todesk/package.nix                        | 4 ++--
 pkgs/by-name/to/torcs/package.nix                         | 4 ++--
 pkgs/by-name/to/touchegg/package.nix                      | 3 ++-
 pkgs/by-name/to/touchosc/package.nix                      | 4 ++--
 pkgs/by-name/ui/uiua/package.nix                          | 3 ++-
 pkgs/by-name/un/unclutter-xfixes/package.nix              | 4 ++--
 pkgs/by-name/un/universal-android-debloater/package.nix   | 3 ++-
 pkgs/by-name/up/upwork/package.nix                        | 4 ++--
 pkgs/by-name/ur/urdf-viz/package.nix                      | 5 +++--
 pkgs/by-name/v2/v2rayn/package.nix                        | 3 ++-
 pkgs/by-name/va/vatprism/package.nix                      | 4 ++--
 pkgs/by-name/ve/veloren/package.nix                       | 4 ++--
 pkgs/by-name/vi/viber/package.nix                         | 3 ++-
 pkgs/by-name/vi/vintagestory/package.nix                  | 4 ++--
 pkgs/by-name/vi/virtual-ans/package.nix                   | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                       | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix            | 5 +++--
 pkgs/by-name/vo/voxinput/package.nix                      | 3 ++-
 pkgs/by-name/wa/warp-terminal/package.nix                 | 4 ++--
 pkgs/by-name/wa/warpd/package.nix                         | 4 ++--
 pkgs/by-name/we/webex/package.nix                         | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                    | 3 ++-
 pkgs/by-name/we/weylus/package.nix                        | 3 ++-
 pkgs/by-name/wi/wiliwili/package.nix                      | 3 ++-
 pkgs/by-name/wi/wired/package.nix                         | 3 ++-
 pkgs/by-name/wo/wonderdraft/package.nix                   | 3 ++-
 pkgs/by-name/x1/x11vnc/package.nix                        | 3 ++-
 pkgs/by-name/x2/x2x/package.nix                           | 4 ++--
 pkgs/by-name/xa/xautocfg/package.nix                      | 4 ++--
 pkgs/by-name/xa/xautomation/package.nix                   | 4 ++--
 pkgs/by-name/xb/xbanish/package.nix                       | 4 ++--
 pkgs/by-name/xc/xcape/package.nix                         | 4 ++--
 pkgs/by-name/xd/xdotool/package.nix                       | 4 ++--
 pkgs/by-name/xf/xf86-input-wacom/package.nix              | 4 ++--
 pkgs/by-name/xf/xfce4-docklike-plugin/package.nix         | 4 ++--
 pkgs/by-name/xf/xfig/package.nix                          | 4 ++--
 pkgs/by-name/xi/xine-ui/package.nix                       | 4 ++--
 pkgs/by-name/xi/xinput-calibrator/package.nix             | 3 ++-
 pkgs/by-name/xk/xkbd/package.nix                          | 4 ++--
 pkgs/by-name/xl/xlibinput-calibrator/package.nix          | 4 ++--
 pkgs/by-name/xm/xmacro/package.nix                        | 4 ++--
 pkgs/by-name/xm/xmousepasteblock/package.nix              | 4 ++--
 pkgs/by-name/xn/xnee/package.nix                          | 4 ++--
 pkgs/by-name/xn/xneur/package.nix                         | 3 ++-
 pkgs/by-name/xp/xpipe/package.nix                         | 4 ++--
 pkgs/by-name/xp/xplugd/package.nix                        | 3 ++-
 pkgs/by-name/xp/xpra/package.nix                          | 3 ++-
 pkgs/by-name/xs/xscreensaver/package.nix                  | 4 ++--
 pkgs/by-name/xv/xvkbd/package.nix                         | 4 ++--
 pkgs/by-name/ya/yarg/package.nix                          | 4 ++--
 pkgs/by-name/zo/zotero-beta/package.nix                   | 3 ++-
 pkgs/by-name/zo/zotero/linux.nix                          | 3 ++-
 pkgs/desktops/enlightenment/efl/default.nix               | 3 ++-
 .../pantheon/apps/switchboard-plugs/wacom/default.nix     | 4 ++--
 pkgs/development/compilers/flutter/engine/package.nix     | 3 ++-
 pkgs/development/compilers/fpc/lazarus.nix                | 4 ++--
 pkgs/development/compilers/gcl/default.nix                | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/17.nix           | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix      | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix            | 4 ++--
 pkgs/development/compilers/temurin-bin/jdk-linux-base.nix | 3 ++-
 pkgs/development/compilers/zulu/common.nix                | 3 ++-
 pkgs/development/interpreters/python/conda/default.nix    | 2 +-
 pkgs/development/libraries/allegro/5.nix                  | 4 ++--
 pkgs/development/libraries/glew/1.10.nix                  | 4 ++--
 pkgs/development/libraries/glew/default.nix               | 4 ++--
 pkgs/development/libraries/gstreamer/base/default.nix     | 4 ++--
 pkgs/development/libraries/gstreamer/good/default.nix     | 3 ++-
 pkgs/development/libraries/gtk/2.x.nix                    | 4 ++--
 pkgs/development/libraries/gtk/3.x.nix                    | 3 ++-
 pkgs/development/libraries/gtk/4.x.nix                    | 3 ++-
 pkgs/development/libraries/libwnck/default.nix            | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix        | 4 ++--
 .../development/libraries/qt-6/modules/qtbase/default.nix | 4 ++--
 .../libraries/qt-6/modules/qtwebengine/default.nix        | 4 ++--
 pkgs/development/mobile/androidenv/emulator.nix           | 2 +-
 pkgs/development/ocaml-modules/raylib/default.nix         | 4 ++--
 pkgs/development/python-modules/pyglet/default.nix        | 3 ++-
 pkgs/development/tools/godot/3/default.nix                | 4 ++--
 pkgs/development/tools/godot/common.nix                   | 6 +++---
 pkgs/development/tools/nwjs/default.nix                   | 3 ++-
 pkgs/development/tools/rgp/default.nix                    | 4 ++--
 pkgs/games/speed-dreams/default.nix                       | 4 ++--
 .../linux/xp-pen-drivers/deco-01-v2/default.nix           | 4 ++--
 pkgs/servers/pulseaudio/default.nix                       | 3 ++-
 pkgs/tools/X11/virtualgl/lib.nix                          | 4 ++--
 pkgs/tools/admin/turbovnc/default.nix                     | 3 ++-
 pkgs/tools/security/keybase/gui.nix                       | 3 ++-
 pkgs/tools/typesetting/tex/texlive/bin.nix                | 3 ++-
 pkgs/top-level/perl-packages.nix                          | 6 +++---
 353 files changed, 703 insertions(+), 573 deletions(-)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 2252d7f6034b..2f33490dd9ee 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -27,7 +27,7 @@
   freetype,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -108,7 +108,7 @@ let
             fontconfig
             freetype
             libxext
-            libXi
+            libxi
             libXrender
             libXtst
             libx11
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index f33168fe7e49..dfca7306fff1 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -49,7 +49,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -142,7 +142,7 @@ let
             fontconfig
             freetype
             libxext
-            libXi
+            libxi
             libXrender
             libXtst
             libsecret
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index d386c88eee60..f3a593c9d576 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -33,7 +33,7 @@
   libxaw,
   libxcursor,
   libxft,
-  libXi,
+  libxi,
   libXpm,
   libXrandr,
   libgccjit,
@@ -350,7 +350,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
   ]
   ++ lib.optionals withXinput2 [
-    libXi
+    libxi
   ]
   ++ lib.optionals withWebkitgtk [
     webkitgtk_4_1
diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index 68f65d1657ad..640759db78c4 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -14,6 +14,7 @@
   sfml,
   udev,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libx11,
@@ -49,7 +50,7 @@ mkLibretroCore {
     libsm
     libx11
     libxext
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index 550c3cbf9cb5..43abd6c29150 100644
--- a/pkgs/applications/emulators/mame/default.nix
+++ b/pkgs/applications/emulators/mame/default.nix
@@ -12,7 +12,7 @@
   fontconfig,
   glm,
   installShellFiles,
-  libXi,
+  libxi,
   libxinerama,
   libjpeg,
   libpcap,
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libpulseaudio
     libxinerama
-    libXi
+    libxi
     fontconfig
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index c6ee7f83ce96..770e6a92f36f 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -170,7 +170,7 @@ stdenv.mkDerivation (
             libxcursor
             libxext
             libxfixes
-            xorg.libXi
+            libxi
             xorg.libXrandr
             xorg.libXrender
             xorg.libXxf86vm
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 2ab6bbe24d77..da0ec00ff4eb 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -10,7 +10,7 @@
   libxinerama,
   libxcb,
   libsm,
-  libXi,
+  libxi,
   libglvnd,
   libxext,
   libXrandr,
@@ -56,7 +56,7 @@ let
       libxinerama
       libxcb
       libsm
-      libXi
+      libxi
       libglvnd
       libxext
       libXrandr
@@ -113,7 +113,7 @@ buildFHSEnv {
     libxinerama
     libxcb
     libsm
-    libXi
+    libxi
     libglvnd
     libxext
     libXrandr
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 4b73463bb8a7..1073707ae782 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -7,7 +7,7 @@
   libx11,
   libice,
   libsm,
-  libXi,
+  libxi,
   libxcursor,
   libxext,
   libXrandr,
@@ -62,7 +62,7 @@ buildDotnetModule rec {
     libx11
     libice
     libsm
-    libXi
+    libxi
     libxcursor
     libxext
     libXrandr
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index a54257cc18e3..8db40a13fc58 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -10,7 +10,7 @@
   libsm,
 
   libxcomposite,
-  libXi,
+  libxi,
   libXrender,
   libx11,
 
@@ -66,7 +66,7 @@ mkDerivation rec {
     libsm
     libx11
     libxcomposite
-    libXi
+    libxi
     libXrender
     libproxy
     libxcb
diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index 8ff5df10ebd1..b08b5a0e421e 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -12,7 +12,7 @@
   libglvnd,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libxfixes,
   libpulseaudio,
@@ -60,7 +60,7 @@ stdenvNoCC.mkDerivation {
     curl
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libxfixes
     vulkan-loader
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index a692c232e595..c34aed69453d 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -39,7 +39,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxdamage
       libxext
       libxfixes
-      libXi
+      libxi
       libXrandr
       libXrender
       libXtst
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index 68464aa7c311..7652dc670062 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   dpkg,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -74,7 +75,7 @@ stdenv.mkDerivation (
       dpkg
     ];
     buildInputs = extraBuildInputs ++ [
-      xorg.libXi
+      libxi
       libxcursor
       libxdamage
       xorg.libXrandr
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index a5ee9bf178be..c2ae9e02c3a2 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -20,7 +20,7 @@
   libxext,
   libXrender,
   libXrandr,
-  libXi,
+  libxi,
   glib,
   abseil-cpp,
   pipewire,
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
     libxext
     libXrender
     libXrandr
-    libXi
+    libxi
     glib
     pipewire
     libgbm
diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
index 3b5db46b2d8f..65dbcaa9a259 100644
--- a/pkgs/applications/networking/netmaker/default.nix
+++ b/pkgs/applications/networking/netmaker/default.nix
@@ -9,6 +9,7 @@
     "netclient"
   ],
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -35,7 +36,7 @@ buildGoModule rec {
     libglvnd
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
   ];
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 865272e7480f..3859c174875f 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -39,6 +39,7 @@
   ant,
   cups,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxdmcp,
@@ -444,7 +445,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxaw
       libxdmcp
       libxext
-      xorg.libXi
+      libxi
       libxinerama
       xorg.libXtst
       libabw
diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index 330ceff8337d..dab41d920b69 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix
@@ -9,7 +9,7 @@
   libxcursor,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libxcb,
   libGL,
   glib,
@@ -32,7 +32,7 @@ let
     libxcursor
     libx11
     libxext
-    libXi
+    libxi
     libxcb
     libGL
     glib
@@ -75,7 +75,7 @@ mkDerivation rec {
     libxcursor
     libx11
     libxext
-    libXi
+    libxi
     libxcb
     libGL
     glib
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index f4482d962a1b..8d3f0f4cbc12 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -17,6 +17,7 @@
   unixODBC,
   xkeyboard_config,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxcursor,
@@ -73,7 +74,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     xorg.libXtst
-    xorg.libXi
+    libxi
     xorg.libXmu
     xorg.libXrender
     libxcb
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 760cfaf474a1..9b2936fa30f4 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -52,7 +52,7 @@ let
       libxcursor
       libxdamage
       libxext
-      libXi
+      libxi
       libXrandr
       libXrender
       libXtst
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index 0fb7d200fe1a..e4b297123c02 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -8,6 +8,7 @@
   obs-studio,
   qtbase,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxdmcp,
@@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     xorg.libXtst
     libxext
-    xorg.libXi
+    libxi
     xorg.libXt
     libxinerama
     libxkbcommon
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 43b7dc3c0845..e1fa2df2cd2c 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -86,7 +87,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXScrnSaver
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 0aa8f0fb8d5c..7b40646f1e86 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -165,7 +165,7 @@ rec {
         xorg.libXrender
         xorg.libXScrnSaver
         xorg.libXxf86vm
-        xorg.libXi
+        libxi
         libsm
         libice
         freetype
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index ab9cc237765f..e329a3c4422b 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -94,6 +94,7 @@ in
   onnxruntime,
   pango,
   xorg,
+  libxi,
   libxft,
   libxext,
   libxdamage,
@@ -570,7 +571,7 @@ buildStdenv.mkDerivation {
       libxdamage
       libxext
       libxft
-      xorg.libXi
+      libxi
       xorg.libXrender
       xorg.libXt
       xorg.libXtst
diff --git a/pkgs/by-name/_1/_1fps/package.nix b/pkgs/by-name/_1/_1fps/package.nix
index 89d41f3f9858..9c95f6eac0fa 100644
--- a/pkgs/by-name/_1/_1fps/package.nix
+++ b/pkgs/by-name/_1/_1fps/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   xorg,
+  libxi,
   libx11,
   stdenv,
 }:
@@ -24,7 +25,7 @@ buildGoModule rec {
   buildInputs = [
     libx11
     xorg.libXtst
-    xorg.libXi
+    libxi
   ];
 
   meta = {
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index 6d4108851d8a..95b03166aaf4 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     libxcursor
     libxext
     libxfixes
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index 2257c25fb4ae..7af90227fa5a 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index c55ac1ef6f54..5231fb8b8643 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXxf86vm,
@@ -40,7 +40,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/ac/activate-linux/package.nix b/pkgs/by-name/ac/activate-linux/package.nix
index f4181cd56452..2e31c0eedeb0 100644
--- a/pkgs/by-name/ac/activate-linux/package.nix
+++ b/pkgs/by-name/ac/activate-linux/package.nix
@@ -4,6 +4,7 @@
   lib,
   pkg-config,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
     xorg.libXt
diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index 2a0a038b1d4a..72a9be72bd28 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -10,7 +10,7 @@
   libxkbcommon,
   libx11,
   libXrandr,
-  libXi,
+  libxi,
   libxcursor,
   udev,
   alsa-lib,
@@ -39,7 +39,7 @@ let
         libx11
         libxcursor
         libXrandr
-        libXi
+        libxi
         vulkan-loader
         libGL
       ];
@@ -78,7 +78,7 @@ rustPlatform.buildRustPackage {
     libxkbcommon
     libx11
     libXrandr
-    libXi
+    libxi
     libxcursor
   ];
   nativeBuildInputs = [
@@ -107,7 +107,7 @@ rustPlatform.buildRustPackage {
         libxkbcommon
         libx11
         libXrandr
-        libXi
+        libxi
         libxcursor
       ];
     in
diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index 0acbe752d53f..3a99acb78ec1 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -18,6 +18,7 @@
   freetype,
   libGL,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -39,7 +40,7 @@ let
     libGL
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXxf86vm
     libxcb
     libxkbcommon
diff --git a/pkgs/by-name/al/alttpr-opentracker/package.nix b/pkgs/by-name/al/alttpr-opentracker/package.nix
index 04308d6e7900..377cff32bf46 100644
--- a/pkgs/by-name/al/alttpr-opentracker/package.nix
+++ b/pkgs/by-name/al/alttpr-opentracker/package.nix
@@ -13,7 +13,7 @@
   libunwind,
   openssl,
   xinput,
-  xorg,
+  libxi,
   libx11,
   libsm,
   libice,
@@ -58,7 +58,7 @@ buildDotnetModule rec {
     libice
     libsm
     libx11
-    xorg.libXi
+    libxi
   ];
 
   autoPatchelfIgnoreMissingDeps = [
diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index e3201f2e65ca..ad2947e704ca 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -16,7 +16,7 @@
   jack2,
   lame,
   libx11,
-  libXi,
+  libxi,
   libXrandr,
   libxcursor,
   libdrm,
@@ -113,7 +113,7 @@ rustPlatform.buildRustPackage rec {
     lame
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libdrm
     libglvnd
diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 3575d84a2f5b..a8195f9d5f68 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -9,7 +9,7 @@
   wayland-protocols,
   libxkbcommon,
   libXrandr,
-  libXi,
+  libxi,
   libxcursor,
   nix-update-script,
 }:
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
     wayland-protocols
     libxkbcommon
     libXrandr
-    libXi
+    libxi
     libxcursor
   ];
 
diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
index 405d4b6da8b2..b6f65baed335 100644
--- a/pkgs/by-name/an/anarch/package.nix
+++ b/pkgs/by-name/an/anarch/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   SDL2,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxcursor,
@@ -26,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrandr
     libxfixes
     libxext
-    xorg.libXi
+    libxi
     xorg.libXScrnSaver
   ];
 
diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index b9ba3c96cc93..597c7e41ad1f 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -9,7 +9,7 @@
   python3,
   symlinkJoin,
   lib,
-  xorg,
+  libxi,
   libxext,
   libx11,
   libxcb,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcb.dev
       libx11.dev
       libxext.dev
-      xorg.libXi
+      libxi
       wayland.dev
       pciutils
       libGL
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 310bc1e91203..f9323fa6fc02 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -77,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXmu
     xorg.libXrandr
     xorg.libXtst
diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index a35e02ea26da..7f354504d549 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -19,7 +19,7 @@
   libxext,
   libxfixes,
   libxcursor,
-  libXi,
+  libxi,
   libXScrnSaver,
   makeDesktopItem,
 }:
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxcursor
-    libXi
+    libxi
     libXScrnSaver
   ];
 
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index d4c534441b6e..8157f20d090a 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -84,7 +85,7 @@ let
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
index 97c6fb2bb25f..9ba0a442876c 100644
--- a/pkgs/by-name/ar/arrow/package.nix
+++ b/pkgs/by-name/ar/arrow/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   udev,
   vulkan-loader,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libXrandr
     udev
     vulkan-loader
diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 798eab625b6f..f6183b60a4db 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -19,7 +19,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXxf86vm,
   libxcb,
   libXrandr,
@@ -86,7 +86,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libXxf86vm
     libxcb
     libXrandr
diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index d6b3f6714435..4928b9753fca 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -20,7 +20,7 @@
   libx11,
   libxml2,
   libXtst,
-  libXi,
+  libxi,
   libxext,
   gnome,
   systemdLibs,
@@ -59,8 +59,8 @@ stdenv.mkDerivation rec {
     libxml2
     # at-spi2-core can be build without X support, but due it is a client-side library, GUI-less usage is a very rare case
     libXtst
-    libXi
-    # libXext is a transitive dependency of libXi
+    libxi
+    # libXext is a transitive dependency of libxi
     libxext
   ]
   ++ lib.optionals systemdSupport [
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index 6a60acf2ac86..9fa9c7f27cf0 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   liberation_ttf,
   makeFontsConf,
@@ -85,7 +85,7 @@ stdenvNoCC.mkDerivation (
           --replace-fail '"libX11.so.6"' '"${lib.getLib libx11}/lib/libX11.so.6"' \
           --replace-fail '"libXrandr.so.2"' '"${lib.getLib libXrandr}/lib/libXrandr.so.2"' \
           --replace-fail '"libXext.so.6"' '"${lib.getLib libxext}/lib/libXext.so.6"' \
-          --replace-fail '"libXi.so.6"' '"${lib.getLib libXi}/lib/libXi.so.6"' \
+          --replace-fail '"libXi.so.6"' '"${lib.getLib libxi}/lib/libXi.so.6"' \
           --replace-fail '"libXcursor.so.1"' '"${lib.getLib libxcursor}/lib/libXcursor.so.1"'
 
         # from RestoreAdditionalProjectSources, which isn't supported by nuget-to-json
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index b1ca765c2549..6ac0791b9185 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxshmfence
     libxkbcommon
-    xorg.libXi
+    libxi
     libxcursor
     libxdamage
     xorg.libXrandr
diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
index 6f41606fa8ee..52f176e56747 100644
--- a/pkgs/by-name/az/azpainter/package.nix
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   freetype,
   fontconfig,
   libjpeg,
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     freetype
     fontconfig
     libjpeg
diff --git a/pkgs/by-name/be/bepass/package.nix b/pkgs/by-name/be/bepass/package.nix
index 34cdbc1aa151..53c4e136aa97 100644
--- a/pkgs/by-name/be/bepass/package.nix
+++ b/pkgs/by-name/be/bepass/package.nix
@@ -10,7 +10,7 @@
   libXrandr,
   libxinerama,
   xinput,
-  libXi,
+  libxi,
   libXxf86vm,
 }:
 buildGoModule rec {
@@ -37,7 +37,7 @@ buildGoModule rec {
     libxcursor
     libXrandr
     libxinerama
-    libXi
+    libxi
     xinput
     libXxf86vm
   ];
diff --git a/pkgs/by-name/bi/binocle/package.nix b/pkgs/by-name/bi/binocle/package.nix
index 422ac8318ff6..4f9c9e41bf6e 100644
--- a/pkgs/by-name/bi/binocle/package.nix
+++ b/pkgs/by-name/bi/binocle/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   makeWrapper,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   vulkan-loader,
@@ -33,7 +34,7 @@ rustPlatform.buildRustPackage rec {
         lib.makeLibraryPath [
           libx11
           libxcursor
-          xorg.libXi
+          libxi
           xorg.libXrandr
           vulkan-loader
         ]
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 702034b8664d..f7b772a5b4b3 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -30,7 +30,7 @@
   libGLU,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXrender,
   libXxf86vm,
   libdecor,
@@ -279,7 +279,7 @@ stdenv'.mkDerivation (finalAttrs: {
         libGLU
         libx11
         libxext
-        libXi
+        libxi
         libXrender
         libXxf86vm
         openal
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index cdd3bc9203af..8f04c6c60a39 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -34,6 +34,7 @@
   unzip,
   xdg-utils,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -87,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/by-name/bo/boilr/package.nix b/pkgs/by-name/bo/boilr/package.nix
index 9fc78df94290..e40eef50b0c6 100644
--- a/pkgs/by-name/bo/boilr/package.nix
+++ b/pkgs/by-name/bo/boilr/package.nix
@@ -6,6 +6,7 @@
   clangStdenv,
   gtk3,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -31,7 +32,7 @@ let
     # WINIT_UNIX_BACKEND=x11
     libxcursor
     xorg.libXrandr
-    xorg.libXi
+    libxi
     libx11
     libxcb
   ];
diff --git a/pkgs/by-name/bo/boinc/package.nix b/pkgs/by-name/bo/boinc/package.nix
index 523ccf537080..10be8887cbaf 100644
--- a/pkgs/by-name/bo/boinc/package.nix
+++ b/pkgs/by-name/bo/boinc/package.nix
@@ -10,7 +10,7 @@
   libGLU,
   libGL,
   libXmu,
-  libXi,
+  libxi,
   libglut,
   libjpeg,
   libtool,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libGLU
     libGL
     libXmu
-    libXi
+    libxi
     libglut
     libjpeg
     wxGTK32
diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index d376c869657b..ad21fd29c2a7 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -10,6 +10,7 @@
   cef-binary,
   luajit,
   xorg,
+  libxi,
   libxext,
   libx11,
   libsm,
@@ -117,7 +118,7 @@ buildFHSEnv {
       libsm
       xorg.libXxf86vm
       libx11
-      xorg.libXi
+      libxi
       libxext
       glib
       pango
diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index 0407de609770..3e7a6e7e39dc 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -11,7 +11,7 @@
   libxinerama,
   libXrandr,
   xinput,
-  libXi,
+  libxi,
   libxext,
 }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libXrandr
     xinput
-    libXi
+    libxi
     libxext
   ];
 
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index bd3740f5bfb6..87ae118280b0 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -37,7 +37,7 @@ let
             libxcursor
             libxdmcp
             libxext
-            xorg.libXi
+            libxi
             libxinerama
             xorg.libXmu
             xorg.libXrandr
diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
index 69c9ae68d4e9..c44160067b15 100644
--- a/pkgs/by-name/bo/box2d/package.nix
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -15,7 +15,7 @@
   libGLU,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libglut,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libx11
     libxcursor
-    libXi
+    libxi
     libxinerama
     libXrandr
     libglut
diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix
index 878be659a2b2..0e5c2c3436fa 100644
--- a/pkgs/by-name/bo/box2d_2/package.nix
+++ b/pkgs/by-name/bo/box2d_2/package.nix
@@ -12,7 +12,7 @@
   libGLU,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libglut,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libx11
     libxcursor
-    libXi
+    libxi
     libxinerama
     libXrandr
     libglut
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 8d8285a3c745..1129cf8fa353 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -28,7 +28,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -119,7 +119,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libxshmfence
diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
index f9875507e16f..d0a34d10a305 100644
--- a/pkgs/by-name/br/brlcad/package.nix
+++ b/pkgs/by-name/br/brlcad/package.nix
@@ -6,7 +6,7 @@
   cmake,
   fontconfig,
   libx11,
-  libXi,
+  libxi,
   freetype,
   libgbm,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     fontconfig
     libx11
-    libXi
+    libxi
     freetype
     libgbm
   ];
diff --git a/pkgs/by-name/ca/cargo-ui/package.nix b/pkgs/by-name/ca/cargo-ui/package.nix
index 50749ac4b0e2..6b197f660a9a 100644
--- a/pkgs/by-name/ca/cargo-ui/package.nix
+++ b/pkgs/by-name/ca/cargo-ui/package.nix
@@ -10,6 +10,7 @@
   fontconfig,
   libGL,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -40,7 +41,7 @@ rustPlatform.buildRustPackage rec {
     libGL
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
     libxcb
   ];
diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
index ce98f43c3efc..3f3b7cabc085 100644
--- a/pkgs/by-name/ce/celeste64/package.nix
+++ b/pkgs/by-name/ce/celeste64/package.nix
@@ -13,6 +13,7 @@
   wayland,
   libdecor,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxcursor,
@@ -52,7 +53,7 @@ buildDotnetModule rec {
     libxfixes
     libxext
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ]
   ++ lib.optionals withSELinux [ libselinux ];
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index b1a1eed19ee1..3d482bf139d7 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -140,7 +140,7 @@ buildFHSEnv {
       libxcb
       libxcursor
       libxinerama
-      xorg.libXi
+      libxi
       xorg.libXrandr
       xorg.libXScrnSaver
       xorg.libXxf86vm
diff --git a/pkgs/by-name/ce/centerpiece/package.nix b/pkgs/by-name/ce/centerpiece/package.nix
index 1cb966a9d099..1e0e0ca3bf37 100644
--- a/pkgs/by-name/ce/centerpiece/package.nix
+++ b/pkgs/by-name/ce/centerpiece/package.nix
@@ -11,6 +11,7 @@
   wayland,
   enableX11 ? true,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -39,7 +40,7 @@ rustPlatform.buildRustPackage rec {
   ++ lib.optionals enableX11 [
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/ch/chipmunk/package.nix b/pkgs/by-name/ch/chipmunk/package.nix
index 6fb68da850fb..cd0c388155f3 100644
--- a/pkgs/by-name/ch/chipmunk/package.nix
+++ b/pkgs/by-name/ch/chipmunk/package.nix
@@ -10,7 +10,7 @@
   glew,
   libx11,
   xorgproto,
-  libXi,
+  libxi,
   libXmu,
   fetchpatch,
   libXrandr,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     glew
     libx11
     xorgproto
-    libXi
+    libxi
     libXmu
     libXrandr
   ];
diff --git a/pkgs/by-name/ch/chiptrack/package.nix b/pkgs/by-name/ch/chiptrack/package.nix
index e0da5980af35..1c2974761da0 100644
--- a/pkgs/by-name/ch/chiptrack/package.nix
+++ b/pkgs/by-name/ch/chiptrack/package.nix
@@ -21,7 +21,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   makeWrapper,
   ninja,
@@ -118,7 +118,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
             libxcursor
             libxext
             libXrandr
-            libXi
+            libxi
             wayland
           ]
         )
diff --git a/pkgs/by-name/ci/cinelerra/package.nix b/pkgs/by-name/ci/cinelerra/package.nix
index b6f1f9d1fc39..e6139855351a 100644
--- a/pkgs/by-name/ci/cinelerra/package.nix
+++ b/pkgs/by-name/ci/cinelerra/package.nix
@@ -28,7 +28,7 @@
   libxext,
   libXxf86vm,
   libXv,
-  libXi,
+  libxi,
   libx11,
   libxft,
   xorgproto,
@@ -99,7 +99,7 @@ stdenv.mkDerivation {
     libxext
     libXxf86vm
     libXv
-    libXi
+    libxi
     libx11
     libxft
     xorgproto
diff --git a/pkgs/by-name/ci/cinnamon-control-center/package.nix b/pkgs/by-name/ci/cinnamon-control-center/package.nix
index 9cb9a33c8ad6..08c178c2fffd 100644
--- a/pkgs/by-name/ci/cinnamon-control-center/package.nix
+++ b/pkgs/by-name/ci/cinnamon-control-center/package.nix
@@ -18,7 +18,7 @@
   libwacom,
   wrapGAppsHook3,
   libnma,
-  libXi,
+  libxi,
   modemmanager,
   xorgproto,
   meson,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libwacom
     networkmanager
     libnma
-    libXi
+    libxi
     modemmanager
     xorgproto
     upower
diff --git a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
index 347b1ea07057..8238c58ccbf1 100644
--- a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
+++ b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
@@ -19,7 +19,7 @@
   polkit,
   librsvg,
   libwacom,
-  xorg,
+  libxi,
   libxext,
   libx11,
   fontconfig,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     libwacom
     libxext
     libx11
-    xorg.libXi
+    libxi
     fontconfig
     nss
     libgudev
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index ab46e16efaae..aafdf51e2b1b 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -95,7 +96,7 @@ let
       libxdamage
       libxext
       libxfixes
-      xorg.libXi
+      libxi
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix
index 4a963ba3b276..4076d261d389 100644
--- a/pkgs/by-name/cl/classicube/package.nix
+++ b/pkgs/by-name/cl/classicube/package.nix
@@ -7,7 +7,7 @@
   makeDesktopItem,
   copyDesktopItems,
   libx11,
-  libXi,
+  libxi,
   libGL,
   curl,
   openal,
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libGL
     curl
     openal
diff --git a/pkgs/by-name/cl/clipqr/package.nix b/pkgs/by-name/cl/clipqr/package.nix
index 507e34c7377a..ede717885203 100644
--- a/pkgs/by-name/cl/clipqr/package.nix
+++ b/pkgs/by-name/cl/clipqr/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXxf86vm,
@@ -40,7 +40,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index e7988c2e8932..425be8cb30fb 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libxkbcommon,
   libXrandr,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libxkbcommon
     libXrandr
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index 1fd2f097132c..1c2c1ed2876f 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -10,7 +10,7 @@
   libxfixes,
   libxdamage,
   libxcomposite,
-  libXi,
+  libxi,
   libxcb,
   cogl,
   pango,
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     libxfixes
     libxdamage
     libxcomposite
-    libXi
+    libxi
     libxcb
     libinput
     libgudev
diff --git a/pkgs/by-name/co/codeql/package.nix b/pkgs/by-name/co/codeql/package.nix
index 6876bb6b607b..013fca385287 100644
--- a/pkgs/by-name/co/codeql/package.nix
+++ b/pkgs/by-name/co/codeql/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   zlib,
   xorg,
+  libxi,
   libxext,
   libx11,
   freetype,
@@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
     zlib
     libx11
     libxext
-    xorg.libXi
+    libxi
     xorg.libXtst
     xorg.libXrender
     freetype
diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index bc18b4f44f17..ca67cf1a4fba 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -9,6 +9,7 @@
   libarchive,
   libGL,
   xorg,
+  libxi,
   libxau,
   libx11,
   libsm,
@@ -23,7 +24,7 @@
     libice
     libx11
     libxau
-    xorg.libXi
+    libxi
     xorg.libXrender
     libselinux
     libGL
diff --git a/pkgs/by-name/co/coppwr/package.nix b/pkgs/by-name/co/coppwr/package.nix
index 45a02892b7ab..a7fdf7563cb8 100644
--- a/pkgs/by-name/co/coppwr/package.nix
+++ b/pkgs/by-name/co/coppwr/package.nix
@@ -8,7 +8,7 @@
   vulkan-loader,
   wayland,
   libGL,
-  xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
     libGL
     libxcursor
-    xorg.libXi
+    libxi
     libx11
   ];
 
diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
index 2a7bf5313ae6..6a988c1e3631 100644
--- a/pkgs/by-name/cr/crusader/package.nix
+++ b/pkgs/by-name/cr/crusader/package.nix
@@ -13,7 +13,7 @@
   fontconfig,
   libgcc,
   libxkbcommon,
-  xorg,
+  libxi,
   libxcursor,
   libx11,
 
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxcursor
-    xorg.libXi
+    libxi
   ];
 
   # required for crusader-gui
diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index 3d485f9c4160..b6054574fc79 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -13,6 +13,7 @@
   openexr,
   onetbb,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxcursor,
@@ -53,7 +54,7 @@ stdenv.mkDerivation {
     libx11
     libxcursor
     libxext
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
   ]
diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index db7903e01906..0a08294e8c87 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -8,7 +8,7 @@
   libGL,
   libXScrnSaver,
   libxcursor,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXxf86vm,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libXScrnSaver
     libxcursor
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/da/daktilo/package.nix b/pkgs/by-name/da/daktilo/package.nix
index eb82ab5360a1..7f2ee68a3621 100644
--- a/pkgs/by-name/da/daktilo/package.nix
+++ b/pkgs/by-name/da/daktilo/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   alsa-lib,
   xorg,
+  libxi,
   libx11,
 }:
 
@@ -31,7 +32,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     alsa-lib
     libx11
-    xorg.libXi
+    libxi
     xorg.libXtst
   ];
 
diff --git a/pkgs/by-name/da/darktile/package.nix b/pkgs/by-name/da/darktile/package.nix
index cd2c650a398f..eb03224df9eb 100644
--- a/pkgs/by-name/da/darktile/package.nix
+++ b/pkgs/by-name/da/darktile/package.nix
@@ -6,7 +6,7 @@
   libxcursor,
   libXrandr,
   libxinerama,
-  libXi,
+  libxi,
   libxext,
   libXxf86vm,
   libGL,
@@ -34,7 +34,7 @@ buildGoModule rec {
     libxcursor
     libXrandr
     libxinerama
-    libXi
+    libxi
     libxext
     libXxf86vm
     libGL
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index afcca3b0f827..58ad48c5fcf8 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -239,7 +240,7 @@ buildFHSEnv {
       libxdamage
       libxext
       libxfixes
-      xorg.libXi
+      libxi
       libxinerama
       xorg.libXrandr
       xorg.libXrender
diff --git a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
index e6139cade224..2fa162340ee2 100644
--- a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
+++ b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   freetype,
   libx11,
-  libXi,
+  libxi,
   libXt,
   libxft,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   makeFlags = [ "DESTDIR=$(out)" ];
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXt
     libxft
   ];
diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index f58e1c76d674..ac6fad358838 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -12,7 +12,7 @@
   libxkbfile,
   libXtst,
   libxinerama,
-  libXi,
+  libxi,
   libXrandr,
   libxkbcommon,
   pugixml,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxkbfile
     libxinerama
-    libXi
+    libxi
     libXrandr
     libXtst
     libxkbcommon
diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index af35532475ed..82868048e502 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -22,7 +22,7 @@
   libvorbis,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libxmp,
   libXrandr,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXScrnSaver
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index cbb5de1512c5..447fd3359cfb 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -145,7 +145,7 @@ buildFHSEnv {
 
       # for running Electron before 11.0.0 inside
       libxcursor
-      xorg.libXi
+      libxi
       xorg.libXrender
       xorg.libXtst
 
diff --git a/pkgs/by-name/em/emulsion/package.nix b/pkgs/by-name/em/emulsion/package.nix
index 2ad98596e347..d1283a16c706 100644
--- a/pkgs/by-name/em/emulsion/package.nix
+++ b/pkgs/by-name/em/emulsion/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libXxf86vm,
   libxcb,
@@ -22,7 +22,7 @@ let
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libXxf86vm
     libxcb
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index c51d291bd195..6e51f21f8e8c 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   dpkg,
   xorg,
+  libxi,
   libx11,
   libsm,
   libice,
@@ -55,7 +56,7 @@ let
     zlib
     dbus
     libx11
-    xorg.libXi
+    libxi
     libsm
     libice
     xorg.libXrender
diff --git a/pkgs/by-name/ep/epick/package.nix b/pkgs/by-name/ep/epick/package.nix
index 82885b3dc22e..49f796d5002e 100644
--- a/pkgs/by-name/ep/epick/package.nix
+++ b/pkgs/by-name/ep/epick/package.nix
@@ -9,6 +9,7 @@
   freetype,
   libGL,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -37,7 +38,7 @@ rustPlatform.buildRustPackage rec {
     freetype
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 5bda9dc369a4..7c694518394a 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -8,7 +8,7 @@
   dbus,
   libx11,
   libxcb,
-  libXi,
+  libxi,
   libXtst,
   libnotify,
   libxkbcommon,
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wl-clipboard
   ]
   ++ lib.optionals x11Support [
-    libXi
+    libxi
     libXtst
     libx11
     libxcb
diff --git a/pkgs/by-name/ev/everspace/package.nix b/pkgs/by-name/ev/everspace/package.nix
index ac4124cb6971..1db911793fcf 100644
--- a/pkgs/by-name/ev/everspace/package.nix
+++ b/pkgs/by-name/ev/everspace/package.nix
@@ -18,6 +18,7 @@
 
   # Unreal Engine 4 Dependencies
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxcursor,
@@ -63,7 +64,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXxf86vm
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index 3ba89e3b7e51..72ffa61b7c67 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -77,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxdamage
         libxext
         libxfixes
-        xorg.libXi
+        libxi
         xorg.libXrender
         libxshmfence
         xorg.libXtst
diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index 5fd3c1af1e4c..f281a820726b 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -10,7 +10,7 @@
   libglut,
   freetype,
   sfml_2,
-  libXi,
+  libxi,
   libXmu,
   libxext,
   libXt,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libglut
     freetype
     sfml_2
-    libXi
+    libxi
     libXmu
     libxext
     libXt
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 7fcd253e1565..92a876053d72 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libpulseaudio,
@@ -248,7 +248,7 @@ let
         libx11
         libxcursor
         libxext
-        libXi
+        libxi
         libxinerama
         libXrandr
         libpulseaudio
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index e05827820a87..0c05bd886d7d 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -27,7 +27,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -102,7 +102,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 77d92e4300a2..d728e47c37d4 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -16,7 +16,7 @@
   libx11,
   xorgproto,
   libxext,
-  libXi,
+  libxi,
   libXmu,
   libXt,
   simgear,
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     libx11
     xorgproto
     libxext
-    libXi
+    libxi
     libXmu
     libXt
     (simgear.override { openscenegraph = openscenegraph; })
diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
index d67f54e42c76..e5147d1b55bd 100644
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ b/pkgs/by-name/fo/foxotron/package.nix
@@ -12,7 +12,7 @@
   libXrandr,
   libxinerama,
   libxcursor,
-  libXi,
+  libxi,
   libxext,
   libGLU,
   alsa-lib,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libxinerama
     libxcursor
-    libXi
+    libxi
     libxext
     alsa-lib
     fontconfig
diff --git a/pkgs/by-name/fr/frame/package.nix b/pkgs/by-name/fr/frame/package.nix
index 9d7cc928e6f1..24e849eaac70 100644
--- a/pkgs/by-name/fr/frame/package.nix
+++ b/pkgs/by-name/fr/frame/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   pkg-config,
   xorg,
+  libxi,
   libxext,
   libx11,
 }:
@@ -25,7 +26,7 @@ stdenv.mkDerivation rec {
     xorg.xorgserver
     libx11
     libxext
-    xorg.libXi
+    libxi
   ];
 
   configureFlags = lib.optional enableX11 "--with-x11";
diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 84f48f3f2f1f..3a29fcf0a770 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libice,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libXxf86vm,
   libGLX,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libice
     libxext
-    libXi
+    libxi
     libXrandr
     libXxf86vm
     libGLU
diff --git a/pkgs/by-name/fr/freenect/package.nix b/pkgs/by-name/fr/freenect/package.nix
index 165d914c9ebd..f762cd65bca1 100644
--- a/pkgs/by-name/fr/freenect/package.nix
+++ b/pkgs/by-name/fr/freenect/package.nix
@@ -8,7 +8,7 @@
   libglut,
   libGLU,
   libGL,
-  libXi,
+  libxi,
   libXmu,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libglut
     libGLU
     libGL
-    libXi
+    libxi
     libXmu
   ];
 
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index bcd13eda042a..5d1ace3a0543 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -24,7 +24,7 @@
   libxdamage,
   libxdmcp,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxdmcp
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
index bb7855e37be2..f6b921815ce2 100644
--- a/pkgs/by-name/fu/furtherance/package.nix
+++ b/pkgs/by-name/fu/furtherance/package.nix
@@ -8,6 +8,7 @@
   openssl,
   pkg-config,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   vulkan-loader,
@@ -37,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libx11
     xorg.libXScrnSaver
     libxcursor
-    xorg.libXi
+    libxi
     vulkan-loader
     wayland
   ];
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 26c87cd68843..26044c18dcf1 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxft,
-  libXi,
+  libxi,
   libxinerama,
   libXpm,
   libXrandr,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxft
-    libXi
+    libxi
     libxinerama
     libXpm
     libXrandr
diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index 77257bc426ae..8d1382cdd1ea 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcursor,
   libxinerama,
-  libXi,
+  libxi,
   libXrandr,
   libXxf86vm,
   pkg-config,
@@ -35,7 +35,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libxinerama
-    libXi
+    libxi
     libXrandr
     libXxf86vm
   ];
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index c25c1bcecf90..0af9d92d65c1 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxi,
   libxext,
   libxdamage,
   libxcursor,
@@ -153,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcursor
       libxdamage
       libxext
-      xorg.libXi
+      libxi
       xorg.libXmu
       xorg.libXrender
       xorg.libXres
diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 45d0bfb129db..9cddf5427778 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libXrandr,
   libxinerama,
-  libXi,
+  libxi,
   libXxf86vm,
   mupdf,
   fontconfig,
@@ -46,7 +46,7 @@ buildGoModule rec {
     libxcursor
     libXrandr
     libxinerama
-    libXi
+    libxi
     libXxf86vm
     fontconfig
     freetype
diff --git a/pkgs/by-name/ge/geis/package.nix b/pkgs/by-name/ge/geis/package.nix
index 59c2cd05c23e..5381c13dcf8f 100644
--- a/pkgs/by-name/ge/geis/package.nix
+++ b/pkgs/by-name/ge/geis/package.nix
@@ -14,6 +14,7 @@
   grail,
   gtk3,
   xorg,
+  libxi,
   libxext,
   libx11,
   pango,
@@ -55,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libx11
     libxext
-    xorg.libXi
+    libxi
     xorg.libXtst
     pango
     python3Packages.python
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 5e8f24ed50a1..2b012a017140 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -21,7 +21,7 @@
   pixman,
   # For glewinfo
   libXmu,
-  libXi,
+  libxi,
   libxext,
 }:
 
@@ -33,7 +33,7 @@ let
     libx11
     libxkbcommon
     libXmu
-    libXi
+    libxi
     libxext
     libGL
     libXrender
diff --git a/pkgs/by-name/gi/gimx/package.nix b/pkgs/by-name/gi/gimx/package.nix
index a71bc812e924..5b7be0af6a25 100644
--- a/pkgs/by-name/gi/gimx/package.nix
+++ b/pkgs/by-name/gi/gimx/package.nix
@@ -9,7 +9,7 @@
   libxml2,
   ncurses5,
   libmhash,
-  xorg,
+  libxi,
   libx11,
 }:
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     ncurses5
     libmhash
     libx11
-    xorg.libXi
+    libxi
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index db6e953e4c7a..bb156277a1e9 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -33,7 +33,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -113,7 +113,7 @@ let
       libx11
       libxext
       libxcursor
-      libXi
+      libxi
       libxcb
       glib
       libXScrnSaver
diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index 1cb619a36003..f7410c68d020 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libxkbcommon,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
         libx11
         libxcursor
         libxext
-        libXi
+        libxi
         libXrandr
         libXrender
         libxkbcommon
diff --git a/pkgs/by-name/gl/gle/package.nix b/pkgs/by-name/gl/gle/package.nix
index 1a2dc6680b55..f3b79f7f0f38 100644
--- a/pkgs/by-name/gl/gle/package.nix
+++ b/pkgs/by-name/gl/gle/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libXt,
   libXmu,
-  libXi,
+  libxi,
   libxext,
   libGL,
   libGLU,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     libx11
     libXt
     libXmu
-    libXi
+    libxi
     libxext
   ];
 
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index c6a28aeddf1d..48b7022b3993 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -10,7 +10,7 @@
   libxinerama,
   libxcursor,
   libx11,
-  libXi,
+  libxi,
   libxext,
   libXxf86vm,
   fixDarwinDylibNames,
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
     libXrandr
     libxinerama
     libxcursor
-    libXi
+    libxi
     libxext
     libXxf86vm
   ];
diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index 11ce258c0497..cf91970fa908 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -9,7 +9,7 @@
   libXrandr,
   libxinerama,
   libxcursor,
-  libXi,
+  libxi,
   libxext,
   libGLU,
   ffmpeg_7,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libxinerama
     libxcursor
-    libXi
+    libxi
     libxext
     libGLU
     ncurses
diff --git a/pkgs/by-name/gl/glui/package.nix b/pkgs/by-name/gl/glui/package.nix
index 2f75abae634f..bf9c0a8254c3 100644
--- a/pkgs/by-name/gl/glui/package.nix
+++ b/pkgs/by-name/gl/glui/package.nix
@@ -7,7 +7,7 @@
   libGLU,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXmu,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     libXmu
     libxext
     libx11
-    libXi
+    libxi
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index 42cd794dadac..bc853c7b8481 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -61,7 +61,7 @@
   lcms2,
   libgbm,
   libGL,
-  libXi,
+  libxi,
   libx11,
   libxkbcommon,
   libsoup_3,
@@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     lcms2 # required by mutter-clutter
     libgbm
     libGL # for egl, required by mutter-clutter
-    libXi # required by libmutter
+    libxi # required by libmutter
     libx11
     libxkbcommon
     libsoup_3
diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
index fa0e98148525..c67b8f7db674 100644
--- a/pkgs/by-name/go/go-hass-agent/package.nix
+++ b/pkgs/by-name/go/go-hass-agent/package.nix
@@ -9,6 +9,7 @@
   writableTmpDirAsHomeHook,
   libglvnd,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   go,
@@ -55,7 +56,7 @@ buildGoModule (finalAttrs: {
   buildInputs = [
     libglvnd
     libxcursor
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
diff --git a/pkgs/by-name/go/go2tv/package.nix b/pkgs/by-name/go/go2tv/package.nix
index ef56dd4d5960..16264616941d 100644
--- a/pkgs/by-name/go/go2tv/package.nix
+++ b/pkgs/by-name/go/go2tv/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxcursor,
@@ -32,7 +33,7 @@ buildGoModule rec {
     libxcursor
     xorg.libXrandr
     libxinerama
-    xorg.libXi
+    libxi
     libxext
     xorg.libXxf86vm
     libglvnd
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 7dd490d9ba48..da7c4d76d6f3 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -32,7 +32,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxkbcommon,
   libXrandr,
   libXrender,
@@ -137,7 +137,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libxkbcommon
     libXrandr
     libXrender
diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index a95a7bd0882f..77353e284318 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcursor,
   libxkbcommon,
-  libXi,
+  libxi,
   moltenvk,
   sdl3,
   wayland,
@@ -79,7 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # for X11
     libx11
     libxcursor
-    libXi
+    libxi
 
     # for wayland
     wayland
diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index 5d37a9a13bf6..b4be0164798c 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -20,7 +20,7 @@
   libx11,
   libxcb,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
 }:
 
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
     libx11
     libxcb
     libxcursor
-    libXi
+    libxi
     libXrandr
   ];
 
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 9e7f9c9f335a..39fb5ba0ef05 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -19,7 +19,7 @@
   libva,
   libglvnd,
   libxdamage,
-  libXi,
+  libxi,
   libXrandr,
   libxfixes,
   wrapperDir ? "/run/wrappers/bin",
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libdrm
     libva
     libxdamage
-    libXi
+    libxi
     libXrandr
     libxfixes
   ];
diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
index 1c21ee37dbbe..b297fccacd28 100644
--- a/pkgs/by-name/gp/gpustat/package.nix
+++ b/pkgs/by-name/gp/gpustat/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   cmake,
   libxkbcommon,
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage rec {
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libxkbcommon
     wayland
diff --git a/pkgs/by-name/gr/grail/package.nix b/pkgs/by-name/gr/grail/package.nix
index 52accdcb94a3..59b7487b4d60 100644
--- a/pkgs/by-name/gr/grail/package.nix
+++ b/pkgs/by-name/gr/grail/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   pkg-config,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libx11,
@@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
     libx11
     xorg.libXtst
     libxext
-    xorg.libXi
+    libxi
     libxfixes
   ];
 
diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 7fc11a20bf97..fe83b4407346 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -12,7 +12,7 @@
   rustPlatform,
   vulkan-loader,
   wayland,
-  xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     wayland
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     libxcb
   ];
 
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 50d9a745173d..7c1e1cf0c858 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -31,6 +31,7 @@
   pango,
   cairo,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -76,7 +77,7 @@ let
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrender
     xorg.libXtst
     xorg.libXrandr
diff --git a/pkgs/by-name/hi/highlight-pointer/package.nix b/pkgs/by-name/hi/highlight-pointer/package.nix
index aa58ae952686..8a6bcb591d60 100644
--- a/pkgs/by-name/hi/highlight-pointer/package.nix
+++ b/pkgs/by-name/hi/highlight-pointer/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  xorg,
+  libxi,
   libxfixes,
   libxext,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    xorg.libXi
+    libxi
     libxfixes
   ];
 
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 6021a67c3a8d..f16c7fd7f53b 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -45,7 +45,7 @@ buildFHSEnv {
       libice
       libsm
       xorg.libXmu
-      xorg.libXi
+      libxi
       xorg.libXt
       libxext
       libx11
diff --git a/pkgs/by-name/ho/hover/package.nix b/pkgs/by-name/ho/hover/package.nix
index d67dac84a9a2..cc66664e5ce4 100644
--- a/pkgs/by-name/ho/hover/package.nix
+++ b/pkgs/by-name/ho/hover/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   roboto,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -30,7 +31,7 @@ let
     libx11.dev
     libxcursor.dev
     libxext.dev
-    xorg.libXi.dev
+    libxi.dev
     libxinerama.dev
     xorg.libXrandr.dev
     xorg.libXrender.dev
diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
index d646074d3e46..3dee35f6f94c 100644
--- a/pkgs/by-name/hu/hugin/package.nix
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -20,7 +20,7 @@
   libpng,
   libtiff,
   libx11,
-  libXi,
+  libxi,
   libXmu,
   libGLU,
   libGL,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libpng
     libtiff
     libx11
-    libXi
+    libxi
     libXmu
     libGLU
     libGL
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index cb82cb1aefa8..512222e8781d 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -12,7 +12,7 @@
   freetype,
   fontconfig,
   dbus,
-  libXi,
+  libxi,
   libxcursor,
   libxdamage,
   libXrandr,
@@ -52,7 +52,7 @@ let
     freetype
     fontconfig
     dbus
-    libXi
+    libxi
     libxcursor
     libxdamage
     libXrandr
diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
index 0df752c29360..9e6e6f2c3828 100644
--- a/pkgs/by-name/hy/hyperspeedcube/package.nix
+++ b/pkgs/by-name/hy/hyperspeedcube/package.nix
@@ -17,7 +17,7 @@
   libx11,
   libxcb,
   libxcursor,
-  libXi,
+  libxi,
   libxkbcommon,
   libXrandr,
   makeWrapper,
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage rec {
     # WINIT_UNIX_BACKEND=x11
     libxcursor
     libXrandr
-    libXi
+    libxi
     libx11
 
     vulkan-headers
diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index 152881e22c37..f4d4e0a9d2fa 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   libglut,
   libXmu,
-  libXi,
+  libxi,
   libx11,
   libice,
   libGLU,
@@ -22,7 +22,7 @@
 let
   lpath = lib.makeLibraryPath [
     libXmu
-    libXi
+    libxi
     libx11
     libglut
     libice
diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index e5cec67a6c1e..79d0b01843da 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -18,6 +18,7 @@
   openssl,
   stdenv,
   xorg,
+  libxi,
   libxext,
   libxau,
   libx11,
@@ -66,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     libxau
     libxcb
     libxext
-    xorg.libXi
+    libxi
     xorg.libXrender
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
diff --git a/pkgs/by-name/im/imwheel/package.nix b/pkgs/by-name/im/imwheel/package.nix
index e2b8892f279f..f6ee2effd96e 100644
--- a/pkgs/by-name/im/imwheel/package.nix
+++ b/pkgs/by-name/im/imwheel/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXmu,
   libXt,
   libXtst,
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    libXi
+    libxi
     libXmu
     libXt
     libXtst
diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
index e9456f2d185b..adb32879e0f0 100644
--- a/pkgs/by-name/in/inlyne/package.nix
+++ b/pkgs/by-name/in/inlyne/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   fontconfig,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -39,7 +40,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     fontconfig
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
     libxcb
     wayland
diff --git a/pkgs/by-name/ip/ipmiview/package.nix b/pkgs/by-name/ip/ipmiview/package.nix
index 0204a10ee76b..25ec3b86d121 100644
--- a/pkgs/by-name/ip/ipmiview/package.nix
+++ b/pkgs/by-name/ip/ipmiview/package.nix
@@ -12,6 +12,7 @@
   iputils,
   psmisc,
   xorg,
+  libxi,
   libxext,
   libx11,
 }:
@@ -49,7 +50,7 @@ stdenv.mkDerivation rec {
           libxext
           xorg.libXrender
           xorg.libXtst
-          xorg.libXi
+          libxi
         ]
       }" ./jre/lib/libawt_xawt.so
       patchelf --set-rpath "${lib.makeLibraryPath [ freetype ]}" ./jre/lib/libfontmanager.so
diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index 821c9eb132ba..ecffd78b5291 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -11,6 +11,7 @@
 
   # Build Inputs
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -72,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrandr
     xorg.libXrender
     libxfixes
-    xorg.libXi
+    libxi
     libxinerama
     libxcursor
     wayland
diff --git a/pkgs/by-name/ji/jitsi-meet-electron/package.nix b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
index bcf4968724ed..0864647b7fd0 100644
--- a/pkgs/by-name/ji/jitsi-meet-electron/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
@@ -8,7 +8,7 @@
   makeWrapper,
   libpng,
   libx11,
-  libXi,
+  libxi,
   libXtst,
   zlib,
   electron,
@@ -36,7 +36,7 @@ buildNpmPackage rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libpng
     libx11
-    libXi
+    libxi
     libXtst
     zlib
   ];
diff --git a/pkgs/by-name/jo/jogl/package.nix b/pkgs/by-name/jo/jogl/package.nix
index fe2cecb37ad7..f8340cf840bd 100644
--- a/pkgs/by-name/jo/jogl/package.nix
+++ b/pkgs/by-name/jo/jogl/package.nix
@@ -10,6 +10,7 @@
   xcbuild,
   udev,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libgbm,
@@ -82,7 +83,7 @@ stdenv.mkDerivation {
     libx11
     xorg.libXrandr
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXt
     xorg.libXxf86vm
     xorg.libXrender
diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
index 2c21e3c3e0c2..5f2d39198d77 100644
--- a/pkgs/by-name/ju/jumpy/package.nix
+++ b/pkgs/by-name/ju/jumpy/package.nix
@@ -13,6 +13,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -54,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index 37caa8678b5b..7e1fed14bfe9 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -17,7 +17,7 @@
   libxkbcommon,
   libx11,
   libXtst,
-  libXi,
+  libxi,
   wayland,
 }:
 
@@ -55,7 +55,7 @@ buildNpmPackage.override { inherit nodejs; } rec {
     libxkbcommon
     libx11
     libXtst
-    libXi
+    libxi
     wayland
   ];
 
diff --git a/pkgs/by-name/ka/katawa-shoujo/package.nix b/pkgs/by-name/ka/katawa-shoujo/package.nix
index bd6983b525e1..f669d589d874 100644
--- a/pkgs/by-name/ka/katawa-shoujo/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo/package.nix
@@ -17,7 +17,7 @@
   libpng12,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXmu,
   runtimeShell,
   SDL_compat,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxext
-    libXi
+    libxi
     libXmu
     libGL
     libGLU
diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 7e839cfc5d01..c311424b2ca3 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -10,7 +10,7 @@
   botan3,
   curl,
   darwinMinVersionHook,
-  libXi,
+  libxi,
   libXtst,
   libargon2,
   libusb1,
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     botan3
     curl
-    libXi
+    libxi
     libXtst
     libargon2
     libsForQt5.qtbase
diff --git a/pkgs/by-name/ke/keyleds/package.nix b/pkgs/by-name/ke/keyleds/package.nix
index 6c8f1ea00311..f330f549b258 100644
--- a/pkgs/by-name/ke/keyleds/package.nix
+++ b/pkgs/by-name/ke/keyleds/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libuv,
   libx11,
-  libXi,
+  libxi,
   libyaml,
   luajit,
   udev,
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libuv
     libx11
-    libXi
+    libxi
     libyaml
     luajit
     udev
diff --git a/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix b/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
index 50d267225619..69fc84ecefd1 100644
--- a/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
+++ b/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
@@ -6,6 +6,7 @@
   nssmdns,
   pkg-config,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxcursor,
@@ -37,7 +38,7 @@ buildGoModule rec {
     libx11.dev
     libxcursor
     libxext
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
diff --git a/pkgs/by-name/ke/keym/package.nix b/pkgs/by-name/ke/keym/package.nix
index d7f383bcc93c..604d6208e2c6 100644
--- a/pkgs/by-name/ke/keym/package.nix
+++ b/pkgs/by-name/ke/keym/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libXtst,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation {
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libXtst
-    libXi
+    libxi
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/ke/keynav/package.nix b/pkgs/by-name/ke/keynav/package.nix
index ece20451c09d..5ca1f3f4733e 100644
--- a/pkgs/by-name/ke/keynav/package.nix
+++ b/pkgs/by-name/ke/keynav/package.nix
@@ -6,7 +6,7 @@
   libx11,
   xorgproto,
   libXtst,
-  libXi,
+  libxi,
   libxext,
   libxinerama,
   libXrandr,
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
     libx11
     xorgproto
     libXtst
-    libXi
+    libxi
     libxext
     libxinerama
     libXrandr
diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index 0bb7a2537477..6ebbfd199522 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -9,6 +9,7 @@
   libGL,
   xkeyboard_config,
   xorg,
+  libxi,
   libxext,
   libx11,
   libsm,
@@ -40,7 +41,7 @@ buildFHSEnv {
     libsm
     libx11
     libxext
-    xorg.libXi
+    libxi
     xorg.libXrender
     libxcb
     zlib
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index cddbd33ae2b3..6b81e3c1d0a3 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -16,7 +16,7 @@
   libxinerama,
   libxcursor,
   libxkbcommon,
-  libXi,
+  libxi,
   libxext,
   wayland-protocols,
   wayland,
@@ -92,7 +92,7 @@ buildPythonApplication rec {
     libxinerama
     libxcursor
     libxkbcommon
-    libXi
+    libxi
     libxext
     wayland-protocols
     wayland
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index cd8f98c6c616..52c27346048c 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -30,7 +30,7 @@ let
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/kr/krillinai/package.nix b/pkgs/by-name/kr/krillinai/package.nix
index 9d5d526998fd..2ae567b98fc6 100644
--- a/pkgs/by-name/kr/krillinai/package.nix
+++ b/pkgs/by-name/kr/krillinai/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -33,7 +34,7 @@ buildGoModule (finalAttrs: {
     libxcursor
     xorg.libXrandr
     libx11
-    xorg.libXi
+    libxi
     libGL
   ];
 
diff --git a/pkgs/by-name/ks/ksuperkey/package.nix b/pkgs/by-name/ks/ksuperkey/package.nix
index 77994999a80f..67f10a48f21f 100644
--- a/pkgs/by-name/ks/ksuperkey/package.nix
+++ b/pkgs/by-name/ks/ksuperkey/package.nix
@@ -6,7 +6,7 @@
   libXtst,
   pkg-config,
   xorgproto,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     libx11
     libXtst
     xorgproto
-    libXi
+    libxi
   ];
 
   meta = {
diff --git a/pkgs/by-name/la/lapce/package.nix b/pkgs/by-name/la/lapce/package.nix
index b519e6d95c7c..b5bb53e99c25 100644
--- a/pkgs/by-name/la/lapce/package.nix
+++ b/pkgs/by-name/la/lapce/package.nix
@@ -18,6 +18,7 @@
   wayland,
   gobject-introspection,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -28,7 +29,7 @@ let
     libxkbcommon
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXxf86vm
     libxcb
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 14e07f76f862..49efd0178ce5 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -28,6 +28,7 @@
   libasyncns,
   pango,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -83,7 +84,7 @@ let
     xorg.libXrender
     libxfixes
     libxinerama
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXScrnSaver
   ];
diff --git a/pkgs/by-name/li/liana/package.nix b/pkgs/by-name/li/liana/package.nix
index 48ffe6f4c257..d0b7a354410e 100644
--- a/pkgs/by-name/li/liana/package.nix
+++ b/pkgs/by-name/li/liana/package.nix
@@ -17,6 +17,7 @@
   wayland,
   vulkan-loader,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -35,7 +36,7 @@ let
     vulkan-loader
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ];
 in
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 92e5bb729750..e4226a8456f1 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -8,6 +8,7 @@
   glew,
   gtk3,
   xorg,
+  libxi,
   libxcursor,
   nix-update-script,
 }:
@@ -49,7 +50,7 @@ buildDotnetModule rec {
     # For Avalonia UI
     glew
     xorg.libXrandr
-    xorg.libXi
+    libxi
     libxcursor
     # For file dialogs
     gtk3
diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
index e071859e4aba..7ea4f42df493 100644
--- a/pkgs/by-name/li/libcosmicAppHook/package.nix
+++ b/pkgs/by-name/li/libcosmicAppHook/package.nix
@@ -15,7 +15,7 @@
   cosmic-settings,
   libGL,
   libxkbcommon,
-  xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -41,7 +41,7 @@ makeSetupHook {
       libxkbcommon
       libx11
       libxcursor
-      xorg.libXi
+      libxi
       libxcb
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
diff --git a/pkgs/by-name/li/libfakekey/package.nix b/pkgs/by-name/li/libfakekey/package.nix
index 5eb76618e38c..75da08ddfd3c 100644
--- a/pkgs/by-name/li/libfakekey/package.nix
+++ b/pkgs/by-name/li/libfakekey/package.nix
@@ -6,7 +6,7 @@
   autoconf,
   libtool,
   libx11,
-  libXi,
+  libxi,
   libXtst,
   pkg-config,
   xorgproto,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXtst
     xorgproto
   ];
diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
index 1328749c3133..f3a635d2779a 100644
--- a/pkgs/by-name/li/libresprite/package.nix
+++ b/pkgs/by-name/li/libresprite/package.nix
@@ -17,7 +17,7 @@
   libx11,
   pixman,
   tinyxml-2,
-  xorg,
+  libxi,
   zlib,
   SDL2,
   SDL2_image,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     # no v8 due to missing libplatform and libbase
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    xorg.libXi
+    libxi
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index f40f06ea4777..f200e7a760e8 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -10,7 +10,7 @@
   ffmpeg,
   lua5_4,
   qt5,
-  xorg,
+  libxi,
   file,
   binutils,
   makeDesktopItem,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
       } \
       --suffix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
-          xorg.libXi
+          libxi
           ffmpeg.lib
         ]
       } \
diff --git a/pkgs/by-name/li/libuiohook/package.nix b/pkgs/by-name/li/libuiohook/package.nix
index 04a7e7fd53cd..ee67ea5f43d7 100644
--- a/pkgs/by-name/li/libuiohook/package.nix
+++ b/pkgs/by-name/li/libuiohook/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   xinput,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxdmcp,
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
     xinput
     libxau
     libxdmcp
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXt
     xorg.libXtst
diff --git a/pkgs/by-name/li/libxklavier/package.nix b/pkgs/by-name/li/libxklavier/package.nix
index 304e4d33955d..2c0dff5adffb 100644
--- a/pkgs/by-name/li/libxklavier/package.nix
+++ b/pkgs/by-name/li/libxklavier/package.nix
@@ -8,7 +8,7 @@
   gtk-doc,
   xkeyboard_config,
   libxml2,
-  xorg,
+  libxi,
   libx11,
   libice,
   xkbcomp,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   # TODO: enable xmodmap support, needs xmodmap DB
   propagatedBuildInputs = [
     libx11
-    xorg.libXi
+    libxi
     xkeyboard_config
     libxml2
     libice
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 7722ad7d788b..5479b58ae71f 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -18,7 +18,7 @@
   libxkbcommon,
   libxext,
   libXrandr,
-  libXi,
+  libxi,
   libXScrnSaver,
   libxinerama,
   libxcursor,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals xorgSupport [
     libxkbcommon
-    libXi
+    libxi
     libXScrnSaver
     libxinerama
     libxcursor
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index 7aa7554180b2..15f5c3ec0f49 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -18,7 +18,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libxfixes
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index d6e5ff739a7d..8dec622bbe5c 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -21,7 +21,7 @@
   doxygen,
   ncurses,
   graphviz,
-  xorg,
+  libxi,
   libx11,
   gmp,
   libspatialindex,
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (buildClient && !stdenv.hostPlatform.isDarwin) [
     libx11
-    xorg.libXi
+    libxi
   ]
   ++ lib.optionals buildServer [
     leveldb
diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 420ccd134815..02433c8169ac 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -15,7 +15,7 @@
   libx11,
   libxcursor,
   libXrandr,
-  libXi,
+  libxi,
   libxkbcommon,
   vulkan-loader,
   wayland,
@@ -60,7 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libx11
     libxcursor
     libXrandr
-    libXi
+    libxi
     cairo
     pango
     atkmm
@@ -96,7 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         libx11
         libxcursor
         libXrandr
-        libXi
+        libxi
         libxkbcommon
         vulkan-loader
         wayland
diff --git a/pkgs/by-name/lu/lutgen-studio/package.nix b/pkgs/by-name/lu/lutgen-studio/package.nix
index c5980eed2bb0..8a082a69f250 100644
--- a/pkgs/by-name/lu/lutgen-studio/package.nix
+++ b/pkgs/by-name/lu/lutgen-studio/package.nix
@@ -10,6 +10,7 @@
   openssl,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 
@@ -51,7 +52,7 @@ rustPlatform.buildRustPackage rec {
         wayland
         libxcursor
         xorg.libXrandr
-        xorg.libXi
+        libxi
         libx11
       ];
     in
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index a573b9fcbf0c..98e15903cfeb 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -39,7 +39,7 @@ let
       libsm
       xorg.libXv
       libxaw
-      xorg.libXi
+      libxi
       libxcursor
       libxcomposite
       libxfixes
diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index 8c08ff00f37e..181f1fee8f28 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -11,7 +11,7 @@
   openjdk17,
   freetype,
   fontconfig,
-  libXi,
+  libxi,
   libx11,
   libxext,
   libXtst,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     freetype
     fontconfig
-    libXi
+    libxi
     libx11
     libxext
     libXtst
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index f7bdc8626a77..a0180caf5f99 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -9,7 +9,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXrender
     libx11
-    libXi
+    libxi
     libxfixes
   ];
 
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index e3d9015620f1..00c93615bf79 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -134,7 +135,7 @@ stdenv.mkDerivation {
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXmu
     xorg.libXrandr
diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index 352678eddcbd..3d2ac4f777e2 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -10,6 +10,7 @@
   libpng,
   libglvnd,
   xorg,
+  libxi,
   libx11,
   libevdev,
   curl,
@@ -70,7 +71,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libpng
     libglvnd
     libx11
-    xorg.libXi
+    libxi
     xorg.libXtst
     libevdev
     curl
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 6c05337a474a..c9cc1b314f72 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -32,7 +32,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxkbcommon,
   libXrandr,
   libXrender,
@@ -129,7 +129,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libxkbcommon
     libXrandr
     libXrender
diff --git a/pkgs/by-name/mi/mid2key/package.nix b/pkgs/by-name/mi/mid2key/package.nix
index b48d44218151..669d903f9ef0 100644
--- a/pkgs/by-name/mi/mid2key/package.nix
+++ b/pkgs/by-name/mi/mid2key/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   alsa-lib,
   libx11,
-  libXi,
+  libxi,
   libXtst,
   xorgproto,
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     alsa-lib
     libx11
-    libXi
+    libxi
     libXtst
     xorgproto
   ];
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index a4883ad18361..11079ed64d8a 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -105,7 +106,7 @@ let
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
index f8548d3c12fe..9c506da79844 100644
--- a/pkgs/by-name/mo/mouse-actions/package.nix
+++ b/pkgs/by-name/mo/mouse-actions/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   pkg-config,
   libx11,
-  libXi,
+  libxi,
   libXtst,
   libevdev,
   udevCheckHook,
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXtst
     libevdev
   ];
diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
index 87f369d63dd9..3d65c6e3a4c1 100644
--- a/pkgs/by-name/ms/mslicer/package.nix
+++ b/pkgs/by-name/ms/mslicer/package.nix
@@ -8,6 +8,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -32,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
     libxcursor
     xorg.libXrandr
-    xorg.libXi
+    libxi
     libx11
   ];
 
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 97bef294e280..74edf988d197 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -64,7 +65,7 @@ let
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index b6c1f9c075ba..5635bcea3d3a 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -19,7 +19,7 @@
   enableX11 ? (!stdenv.hostPlatform.isDarwin),
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   enableCurl ? true,
   curl,
@@ -162,7 +162,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals enableX11 [
     libx11
     libxext
-    libXi
+    libxi
     libXrandr
   ]
   ++ lib.optionals enableCurl [
diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 337919c4954a..8c77ba1bb529 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -8,7 +8,7 @@
   icu,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libice,
   libsm,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     icu
     libx11
     libxext
-    libXi
+    libxi
     libXrandr
     libice
     libsm
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 51af75bd22f1..8b764e3eb9f4 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -25,7 +25,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   xkeyboard_config,
   libxkbcommon,
   libxcb,
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     xkeyboard_config
     libxkbcommon
     libxcb
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index db1443b8156f..fb7ce55248ba 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -22,7 +22,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXtst,
   libxkbfile,
   xkeyboard_config,
@@ -157,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXtst
     libxkbfile
     xkeyboard_config
diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 859db48a1ecc..cd5b067c8d9d 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   vulkan-loader,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -53,7 +54,7 @@ rustPlatform.buildRustPackage {
         vulkan-loader
         libx11
         libxcursor
-        xorg.libXi
+        libxi
         xorg.libXrender
       ]
     }"
diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index 5ad3b5459e18..9d526f41822a 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -17,6 +17,7 @@
   SDL2,
   fontconfig,
   xorg,
+  libxi,
   libxext,
   libxcursor,
   libx11,
@@ -94,7 +95,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
           libxcursor
           libxext
           xorg.libXrandr
-          xorg.libXi
+          libxi
         ]
         ++ lib.optionals enableWayland [ wayland ]
       );
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 607273359946..f6e1bbc2f33c 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -89,7 +90,7 @@ let
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/nz/nzportable/fteqw.nix b/pkgs/by-name/nz/nzportable/fteqw.nix
index e0cce63a09aa..5017d3711595 100644
--- a/pkgs/by-name/nz/nzportable/fteqw.nix
+++ b/pkgs/by-name/nz/nzportable/fteqw.nix
@@ -15,6 +15,7 @@
   gnutls,
   libGL,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -121,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
         xorg.libXrandr
         xorg.libXxf86vm
         xorg.libXxf86dga
-        xorg.libXi
+        libxi
         libxcursor
         libGL
 
diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index 7bc1f85ab401..675f0effcca4 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcursor,
   libXrandr,
-  libXi,
+  libxi,
   libGL,
   libxkbcommon,
   wayland,
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage rec {
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     gtk3
     libxkbcommon
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index c50b388fdfbb..cc22251fe297 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -15,7 +15,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libxfixes
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index 9f8dfa19665d..49e2c24c0529 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libXrender,
   libXtst,
-  libXi,
+  libxi,
   freetype,
   alsa-lib,
   jdk21,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXrender
     libXtst
-    libXi
+    libxi
     freetype
     alsa-lib
   ];
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index cd58b8735cd9..b69a70cc5f26 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -106,7 +106,7 @@ let
           libxau
           libxcursor
           libxext
-          xorg.libXi
+          libxi
           libxinerama
           libxkbfile
           xorg.libXrandr
diff --git a/pkgs/by-name/on/onagre/package.nix b/pkgs/by-name/on/onagre/package.nix
index 17f0e2743a7f..73df898c50f2 100644
--- a/pkgs/by-name/on/onagre/package.nix
+++ b/pkgs/by-name/on/onagre/package.nix
@@ -9,6 +9,7 @@
   expat,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxkbcommon,
@@ -40,7 +41,7 @@ rustPlatform.buildRustPackage {
     freetype
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 293c97b010ec..92b07afdcbf7 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -36,6 +36,7 @@
   wrapGAppsHook3,
   xkeyboard_config,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -120,7 +121,7 @@ let
       libxdamage
       libxext
       libxfixes
-      xorg.libXi
+      libxi
       xorg.libXrandr
       xorg.libXrender
       xorg.libXScrnSaver
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 8e2c15cd0515..efa52abc7a2d 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -19,7 +19,7 @@
   libx11,
   libxext,
   libxinerama,
-  libXi,
+  libxi,
   libXrender,
   libXrandr,
   libXtst,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxinerama
-    libXi
+    libxi
     libXrender
     libXrandr
     libXtst
diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 716ed5c3e22a..1b7a098ece01 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -12,7 +12,7 @@
   libGLU,
   libxext,
   libXmu,
-  libXi,
+  libxi,
   vtk,
   withVtk ? false,
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libGLU
     libxext
     libXmu
-    libXi
+    libxi
     rapidjson
   ]
   ++ lib.optional withVtk vtk;
diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
index 8ce07d229204..b15c886a996c 100644
--- a/pkgs/by-name/op/openmeters/package.nix
+++ b/pkgs/by-name/op/openmeters/package.nix
@@ -11,6 +11,7 @@
   libglvnd,
   libxkbcommon,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -47,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         wayland
         libx11
         libxcursor
-        xorg.libXi
+        libxi
         xorg.libXrandr
       ]
     }' $out/bin/openmeters
diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index 591781980a48..d6635860de60 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -6,6 +6,7 @@
   cmake,
   pkg-config,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -56,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXxf86vm
       libxcursor
       libxinerama
-      xorg.libXi
+      libxi
     ]
     ++ lib.optionals (openclSupport && stdenv.hostPlatform.isLinux) [
       ocl-icd
diff --git a/pkgs/by-name/op/openutau/package.nix b/pkgs/by-name/op/openutau/package.nix
index f4d23ff32d6e..c6cd7004a650 100644
--- a/pkgs/by-name/op/openutau/package.nix
+++ b/pkgs/by-name/op/openutau/package.nix
@@ -8,7 +8,7 @@
   dbus,
   fontconfig,
   portaudio,
-  libXi,
+  libxi,
   copyDesktopItems,
   makeDesktopItem,
 }:
@@ -61,7 +61,7 @@ buildDotnetModule rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     fontconfig
-    libXi
+    libxi
   ];
 
   dotnetInstallFlags = [ "-p:PublishReadyToRun=false" ];
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 6bfa14ea5e86..ef255662aa12 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -13,7 +13,7 @@
   lttng-ust,
   numactl,
   libglvnd,
-  xorg,
+  libxi,
   udev,
   vulkan-loader,
   nix-update-script,
@@ -54,7 +54,7 @@ buildDotnetModule rec {
     libglvnd
 
     # needed for the window to actually appear
-    xorg.libXi
+    libxi
 
     # needed to avoid in runtime.log:
     # [verbose]: SDL error log [debug]: Failed loading udev_device_get_action: /nix/store/*-osu-lazer-*/lib/osu-lazer/runtimes/linux-x64/native/libSDL2.so: undefined symbol: _udev_device_get_action
diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
index 77c4f3d9a03e..a47035d624ef 100644
--- a/pkgs/by-name/ou/outfly/package.nix
+++ b/pkgs/by-name/ou/outfly/package.nix
@@ -12,7 +12,7 @@
   libXrandr,
   libxcursor,
   libx11,
-  libXi,
+  libxi,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     alsa-lib.dev
     libxcursor
-    libXi
+    libxi
     wayland
   ];
 
diff --git a/pkgs/by-name/pa/par-lang/package.nix b/pkgs/by-name/pa/par-lang/package.nix
index e2d45d67c083..0b9cc44b702a 100644
--- a/pkgs/by-name/pa/par-lang/package.nix
+++ b/pkgs/by-name/pa/par-lang/package.nix
@@ -9,6 +9,7 @@
   libxkbcommon,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   makeDesktopItem,
@@ -44,7 +45,7 @@ rustPlatform.buildRustPackage {
         wayland
         libx11
         libxcursor
-        xorg.libXi
+        libxi
         xorg.libXrandr
       ];
     in
diff --git a/pkgs/by-name/pa/partio/package.nix b/pkgs/by-name/pa/partio/package.nix
index 6175342bda90..5d17fdf929ba 100644
--- a/pkgs/by-name/pa/partio/package.nix
+++ b/pkgs/by-name/pa/partio/package.nix
@@ -11,6 +11,7 @@
   swig,
   doxygen,
   xorg,
+  libxi,
   python3,
 }:
 
@@ -41,7 +42,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     zlib
     swig
-    xorg.libXi
+    libxi
     xorg.libXmu
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index 113add677a0c..5620b10fa3a1 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -24,6 +24,7 @@
   nss,
   pango,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -62,7 +63,7 @@ let
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 5f33e77fcd62..3733269c46b7 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -16,7 +16,7 @@
   libx11,
   libice,
   libsm,
-  libXi,
+  libxi,
   libxcursor,
   libxext,
   libXrandr,
@@ -105,7 +105,7 @@ buildDotnetModule (finalAttrs: {
     libx11
     libice
     libsm
-    libXi
+    libxi
     libxcursor
     libxext
     libXrandr
diff --git a/pkgs/by-name/pl/plank/package.nix b/pkgs/by-name/pl/plank/package.nix
index c2642442861c..73f2d0b5f4ff 100644
--- a/pkgs/by-name/pl/plank/package.nix
+++ b/pkgs/by-name/pl/plank/package.nix
@@ -12,7 +12,7 @@
   libwnck,
   libx11,
   libxfixes,
-  libXi,
+  libxi,
   pango,
   gettext,
   pkg-config,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     gtk3
     libx11
     libxfixes
-    libXi
+    libxi
     libdbusmenu-gtk3
     libgee
     libwnck
diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
index 610da6fc0e9f..8e3a57b9e488 100644
--- a/pkgs/by-name/pl/plasticscm-client-gui/package.nix
+++ b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
@@ -54,7 +54,7 @@ buildFHSEnv {
       libsm
       libx11
       libxcursor
-      xorg.libXi
+      libxi
     ]
     ++ extraLibs pkgs;
 
diff --git a/pkgs/by-name/pl/plib/package.nix b/pkgs/by-name/pl/plib/package.nix
index 84ceaecabe94..64f23b92657a 100644
--- a/pkgs/by-name/pl/plib/package.nix
+++ b/pkgs/by-name/pl/plib/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libglut,
   SDL,
-  libXi,
+  libxi,
   libsm,
   libXmu,
   libxext,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     SDL
 
     # The following libs ought to be propagated build inputs of Mesa.
-    libXi
+    libxi
     libsm
     libXmu
     libxext
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index a72d03cf1eea..76f3688857d1 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -16,7 +16,7 @@
   dbus,
   libx11,
   libxcb,
-  libXi,
+  libxi,
   libxcursor,
   libxdamage,
   libXrandr,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     dbus
     libx11
     libxcb
-    libXi
+    libxi
     libxcursor
     libxdamage
     libXrandr
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index 6a28a45d9310..0c326f16f500 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -25,7 +25,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 8ca7c81c5a43..f8b0933b81ec 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -23,7 +23,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXScrnSaver,
@@ -131,7 +131,7 @@ stdenv.mkDerivation {
           libxdamage
           libxext
           libxfixes
-          libXi
+          libxi
           libXrandr
           libXrender
           libXScrnSaver
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index cff2d302b84a..fe136977a426 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -31,7 +31,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
index 377f1a9ac97f..c0e365f6965b 100644
--- a/pkgs/by-name/pr/prl-tools/package.nix
+++ b/pkgs/by-name/pr/prl-tools/package.nix
@@ -20,6 +20,7 @@
   util-linux,
   wayland,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxcomposite,
@@ -74,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxext
     xorg.libXrandr
-    xorg.libXi
+    libxi
     libxinerama
   ];
 
diff --git a/pkgs/by-name/pw/pw-viz/package.nix b/pkgs/by-name/pw/pw-viz/package.nix
index 9defd03df3a9..ad2df928138d 100644
--- a/pkgs/by-name/pw/pw-viz/package.nix
+++ b/pkgs/by-name/pw/pw-viz/package.nix
@@ -11,6 +11,7 @@
   pipewire,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -41,7 +42,7 @@ rustPlatform.buildRustPackage rec {
     wayland
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index 28055ab4967c..09566de8ac25 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -9,7 +9,7 @@
   perl,
   wxGTK32,
   libxext,
-  libXi,
+  libxi,
   libXt,
   libXtst,
   xercesc,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libxext
-    libXi
+    libxi
     libXt
     libXtst
     libuuid
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index a3c110d7bd74..25666c5eee5c 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,6 +28,7 @@
   pciutils,
   udev,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -83,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 403ba63ce9db..9c9ed2a3e508 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -62,7 +62,7 @@ buildFHSEnv rec {
       dbus
       # qsys requirements
       xorg.libXtst
-      xorg.libXi
+      libxi
       dejavu_fonts
       gnumake
     ];
diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
index ef38657dab9f..5dd4cdf649a7 100644
--- a/pkgs/by-name/ra/raccoin/package.nix
+++ b/pkgs/by-name/ra/raccoin/package.nix
@@ -14,6 +14,7 @@
   alsa-lib,
   libGL,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   openssl,
@@ -55,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals withX11 [
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 784bebf27bff..327111de196e 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -17,6 +17,7 @@
   cairo,
   pango,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxcursor,
@@ -83,7 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cairo
     pango
     libx11
-    xorg.libXi
+    libxi
     libxcursor
     libxext
     xorg.libXrandr
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index ff4e5572b2a4..0eda1872de03 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -7,7 +7,7 @@
   freetype,
   libx11,
   libxft,
-  libXi,
+  libxi,
   libXpm,
   libXrandr,
   libXt,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libx11
     libxft
-    libXi
+    libxi
     libXpm
     libXrandr
     libXt
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index ad0146b52106..e8ecb761c878 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -5,6 +5,7 @@
   unzip,
   cairo,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -64,7 +65,7 @@ let
     xorg.libXtst
     libxcb
     libxext
-    xorg.libXi
+    libxi
     libxdamage
     xorg.libXrandr
     libxcomposite
diff --git a/pkgs/by-name/re/remote-touchpad/package.nix b/pkgs/by-name/re/remote-touchpad/package.nix
index 5bc82b6f3844..c9075e53b0fa 100644
--- a/pkgs/by-name/re/remote-touchpad/package.nix
+++ b/pkgs/by-name/re/remote-touchpad/package.nix
@@ -2,7 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
-  libXi,
+  libxi,
   libXrandr,
   libXt,
   libXtst,
@@ -20,7 +20,7 @@ buildGoModule rec {
   };
 
   buildInputs = [
-    libXi
+    libxi
     libXrandr
     libXt
     libXtst
diff --git a/pkgs/by-name/re/restish/package.nix b/pkgs/by-name/re/restish/package.nix
index 692a862e0a1f..0ca1a14223fc 100644
--- a/pkgs/by-name/re/restish/package.nix
+++ b/pkgs/by-name/re/restish/package.nix
@@ -6,6 +6,7 @@
   restish,
   testers,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -27,7 +28,7 @@ buildGoModule rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
index 979de318ab0b..3120f0f1f2d8 100644
--- a/pkgs/by-name/ri/ringboard/package.nix
+++ b/pkgs/by-name/ri/ringboard/package.nix
@@ -7,6 +7,7 @@
   libGL,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   makeWrapper,
@@ -46,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals (displayServer == "x11") [
     libxcursor
     xorg.libXrandr
-    xorg.libXi
+    libxi
     libx11
   ]
   ++ lib.optionals (displayServer == "wayland") [
diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index beb56a4ccd45..3317bc65ebee 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -20,7 +20,7 @@
   withX11 ? !stdenv.hostPlatform.isDarwin,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libxcb,
   withWayland ? !stdenv.hostPlatform.isDarwin,
@@ -40,7 +40,7 @@ let
     ++ lib.optionals withX11 [
       libx11
       libxcursor
-      libXi
+      libxi
       libXrandr
       libxcb
     ]
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index febb165c4ff1..733056ae9f1d 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -19,7 +19,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -53,7 +53,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libdrm
     libxcb
diff --git a/pkgs/by-name/ro/robo3t/package.nix b/pkgs/by-name/ro/robo3t/package.nix
index 989510e14bf4..1ca797780d53 100644
--- a/pkgs/by-name/ro/robo3t/package.nix
+++ b/pkgs/by-name/ro/robo3t/package.nix
@@ -6,6 +6,7 @@
   zlib,
   glib,
   xorg,
+  libxi,
   libxext,
   libx11,
   libsm,
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
     stdenv.cc.cc
     zlib
     glib
-    xorg.libXi
+    libxi
     libxcb
     xorg.libXrender
     libx11
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 9f72344d00f1..6c1f74d40f5d 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -10,7 +10,7 @@
   wayland,
   libxcursor,
   libXrandr,
-  libXi,
+  libxi,
   libx11,
   libxcb,
   vulkan-loader,
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ++ lib.optionals withX11 [
       libxcursor
       libXrandr
-      libXi
+      libxi
       libx11
       libxcb
     ]
diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index 996a4e78e383..4da250b7f62c 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -13,7 +13,7 @@
   libxkbcommon,
   vulkan-loader,
   wayland,
-  xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
           wayland
           libx11
           libxcursor
-          xorg.libXi
+          libxi
         ]
       }
 
diff --git a/pkgs/by-name/ru/rusty-psn/package.nix b/pkgs/by-name/ru/rusty-psn/package.nix
index 89746886c5ac..2aa19be487b8 100644
--- a/pkgs/by-name/ru/rusty-psn/package.nix
+++ b/pkgs/by-name/ru/rusty-psn/package.nix
@@ -12,6 +12,7 @@
   freetype,
   openssl,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -58,7 +59,7 @@ rustPlatform.buildRustPackage rec {
     libx11
     libxcursor
     xorg.libXrandr
-    xorg.libXi
+    libxi
     libxcb
     libGL
     libxkbcommon
diff --git a/pkgs/by-name/rx/rx/package.nix b/pkgs/by-name/rx/rx/package.nix
index 4c1c8484cdb6..ac34414d34cc 100644
--- a/pkgs/by-name/rx/rx/package.nix
+++ b/pkgs/by-name/rx/rx/package.nix
@@ -7,6 +7,7 @@
   cmake,
   pkg-config,
   xorg ? null,
+  libxi,
   libxinerama,
   libxext,
   libxcursor,
@@ -39,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     xorg.libXrandr
     libxinerama
     libxcursor
-    xorg.libXi
+    libxi
     libxext
   ];
 
diff --git a/pkgs/by-name/ry/rymdport/package.nix b/pkgs/by-name/ry/rymdport/package.nix
index b2c7a8a45339..bad475c01bae 100644
--- a/pkgs/by-name/ry/rymdport/package.nix
+++ b/pkgs/by-name/ry/rymdport/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libGL,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxcursor,
@@ -33,7 +34,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libxext
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 2608c9b511a9..7e71a5f6bb3a 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -21,7 +21,7 @@
   libsm,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   udev,
   SDL2,
@@ -74,7 +74,7 @@ buildDotnetModule rec {
     libsm
     libxcursor
     libxext
-    libXi
+    libxi
     libXrandr
     gtk3
 
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index ccf82e265b59..1913e68e52ca 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -48,7 +48,7 @@ appimageTools.wrapType2 {
       libxdamage
       libxext
       libxfixes
-      xorg.libXi
+      libxi
       xorg.libXrender
       xorg.libXtst
       nss
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 1953c6f27a77..0f3dff72b110 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -21,7 +21,7 @@
   libXrender,
   libxfixes,
   libx11,
-  libXi,
+  libxi,
   libXrandr,
   libxcursor,
   freetype,
@@ -49,7 +49,7 @@ let
     libXrender
     libxfixes
     libx11
-    libXi
+    libxi
     libXrandr
     libxcursor
     freetype
diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index 3af34bcfcc63..f617d3559717 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -8,6 +8,7 @@
   alsa-lib,
   ncurses5,
   xorg,
+  libxi,
   libxft,
   libxext,
   libxcursor,
@@ -96,7 +97,7 @@ let
       libxcursor
       libxext
       libxft
-      xorg.libXi
+      libxi
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index e1746f41aef7..26be0e3aacfa 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -23,7 +23,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libxtst,
   ninja,
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcursor
       libxext
       libxfixes
-      libXi
+      libxi
       libXrandr
       libxtst
     ]
diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
index 93cc8bc3deee..2ef696729aff 100644
--- a/pkgs/by-name/se/seamly2d/package.nix
+++ b/pkgs/by-name/se/seamly2d/package.nix
@@ -10,6 +10,7 @@
   fontconfig,
   freetype,
   xorg,
+  libxi,
   libxcb,
   python3,
   git,
@@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
     libsForQt5.qtsvg
     libgbm
     freetype
-    xorg.libXi
+    libxi
     xorg.libXrender
     libxcb
   ];
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 13d5ca7605ed..d7fe937f8599 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -35,6 +35,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -57,7 +58,7 @@ let
     lib.optionals (stdenv.hostPlatform.isLinux) [
       libxcursor
       xorg.libXrandr
-      xorg.libXi
+      libxi
       libxkbcommon
       vulkan-loader
       wayland
diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index 052c402eabd3..febf64e3a260 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -15,7 +15,7 @@
   libvorbis,
   miniaudio,
   udev,
-  libXi,
+  libxi,
   libx11,
   libxcursor,
   libXrandr,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isLinux udev
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
-    libXi
+    libxi
     libxcursor
     libXrandr
     libXrender
diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index d92bfd7b99d5..6ff40cf72ff8 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -33,7 +33,7 @@
   vulkan-loader,
   vulkan-memory-allocator,
   xbyak,
-  xorg,
+  libxi,
   libxext,
   libx11,
   xxHash,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   runtimeDependencies = [
     vulkan-loader
-    xorg.libXi
+    libxi
   ];
 
   passthru = {
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 85d6a88908dc..9d07e508f5c0 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -25,7 +25,7 @@
   libx11,
   libxshmfence,
   libxcb,
-  libXi,
+  libxi,
   libxcursor,
   libxdamage,
   libXrandr,
@@ -175,7 +175,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 17efdb7e01fa..e1a9796eecbb 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -7,7 +7,7 @@
   xorgproto,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libice,
   libsm,
   libXt,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libx11
     libxext
-    libXi
+    libxi
     libice
     libsm
     libXt
diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
index d7556d4d81d3..e4d13f1a453b 100644
--- a/pkgs/by-name/sk/skyemu/package.nix
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -12,7 +12,7 @@
   libGL,
   libGLU,
   libx11,
-  libXi,
+  libxi,
   libxcursor,
   lua,
   makeDesktopItem,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXi
+    libxi
     libxcursor
     lua
   ];
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index e77791a588cb..5441211b18a7 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -98,7 +99,7 @@ stdenv.mkDerivation rec {
       libxdamage
       libxext
       libxfixes
-      xorg.libXi
+      libxi
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
index 08ef592aed84..f149fc0cd211 100644
--- a/pkgs/by-name/sl/slint-lsp/package.nix
+++ b/pkgs/by-name/sl/slint-lsp/package.nix
@@ -7,7 +7,7 @@
   cmake,
   fontconfig,
   libGL,
-  xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxcb
     libx11
     libxcursor
-    xorg.libXi
+    libxi
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libxkbcommon
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 45f0860dc75f..17999c81a52e 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -26,7 +26,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/sn/sndpeek/package.nix b/pkgs/by-name/sn/sndpeek/package.nix
index dcd4e9278403..4374471c83b6 100644
--- a/pkgs/by-name/sn/sndpeek/package.nix
+++ b/pkgs/by-name/sn/sndpeek/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libXmu,
   libxext,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation rec {
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libx11
     libXmu
     libxext
-    libXi
+    libxi
   ];
   buildFlags = [ "linux-alsa" ];
 
diff --git a/pkgs/by-name/sn/sniffnet/package.nix b/pkgs/by-name/sn/sniffnet/package.nix
index 7a9c32ca15c6..66dd4b59ea7b 100644
--- a/pkgs/by-name/sn/sniffnet/package.nix
+++ b/pkgs/by-name/sn/sniffnet/package.nix
@@ -15,6 +15,7 @@
   fontconfig,
   vulkan-loader,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 
@@ -52,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     vulkan-loader
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
index 5adfc731db81..17e1d19a68d8 100644
--- a/pkgs/by-name/sn/snowemu/package.nix
+++ b/pkgs/by-name/sn/snowemu/package.nix
@@ -7,6 +7,7 @@
   SDL2,
   pkg-config,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   wayland,
@@ -37,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libx11
     libxcursor
     xorg.libXrandr
-    xorg.libXi
+    libxi
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index 9a255e6527c5..fde9a28cf768 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -10,7 +10,7 @@
 
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
 
   git,
@@ -57,7 +57,7 @@ buildDotnetModule (finalAttrs: {
   runtimeDeps = [
     libxcursor
     libxext
-    libXi
+    libxi
     libXrandr
   ];
 
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 46eba7d2f6d8..18da9f0f4dbd 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libice,
   libsm,
-  libXi,
+  libxi,
   libxcursor,
   libxext,
   libXrandr,
@@ -90,7 +90,7 @@ buildDotnetModule rec {
     libx11
     libice
     libsm
-    libXi
+    libxi
     libxcursor
     libxext
     libXrandr
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 93556c17cf57..f42547aff521 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -98,7 +99,7 @@ let
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index 5ac77cf02e46..bdd705804248 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -7,7 +7,7 @@
   libxml2,
   SDL_compat,
   libx11,
-  libXi,
+  libxi,
   libXmu,
   libxext,
   libGLU,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     SDL_compat
     libx11
-    libXi
+    libxi
     libXmu
     libxext
     libGLU
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index cdd2dd8a885c..eb5fe998335b 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -9,6 +9,7 @@
   glib,
   systemd,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -90,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
           libxcursor
           libxext
           libxfixes
-          xorg.libXi
+          libxi
           xorg.libXrender
           xorg.libXtst
           libxshmfence
diff --git a/pkgs/by-name/st/styluslabs-write-bin/package.nix b/pkgs/by-name/st/styluslabs-write-bin/package.nix
index 59d701e7945b..f54141952fe9 100644
--- a/pkgs/by-name/st/styluslabs-write-bin/package.nix
+++ b/pkgs/by-name/st/styluslabs-write-bin/package.nix
@@ -4,7 +4,7 @@
   libsForQt5,
   libglvnd,
   libx11,
-  libXi,
+  libxi,
   fetchurl,
   makeDesktopItem,
 }:
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
         (lib.getLib stdenv.cc.cc) # libstdc++.so.6
         libglvnd # libGL.so.1
         libx11 # libX11.so.6
-        libXi # libXi.so.6
+        libxi # libXi.so.6
       ];
     in
     ''
diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
index 0b5dd5b2b9a8..8449e563bd33 100644
--- a/pkgs/by-name/st/styluslabs-write/package.nix
+++ b/pkgs/by-name/st/styluslabs-write/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   pkg-config,
   SDL2,
-  xorg,
+  libxi,
   libxcursor,
   libx11,
   libGL,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     libx11
-    xorg.libXi
+    libxi
     libxcursor
     libGL
   ];
diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index e7d1a48ee5ea..39447df64f62 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -12,6 +12,7 @@
   libevdev,
   libpulseaudio,
   xorg,
+  libxi,
   libxfixes,
   libxdmcp,
   libx11,
@@ -138,7 +139,7 @@ stdenv'.mkDerivation (finalAttrs: {
     libxfixes
     xorg.libXrandr
     xorg.libXtst
-    xorg.libXi
+    libxi
     openssl
     libopus
     boost
diff --git a/pkgs/by-name/su/sunvox/package.nix b/pkgs/by-name/su/sunvox/package.nix
index 46b91a8d121a..56168f88a970 100644
--- a/pkgs/by-name/su/sunvox/package.nix
+++ b/pkgs/by-name/su/sunvox/package.nix
@@ -8,7 +8,7 @@
   libglvnd,
   libjack2,
   libx11,
-  libXi,
+  libxi,
   makeDesktopItem,
   makeWrapper,
   SDL2,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libglvnd
     libx11
-    libXi
+    libxi
     SDL2
   ];
 
diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index 583476394174..a0c3f21f1049 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   desktopToDarwinBundle,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libxcursor,
@@ -56,7 +57,7 @@ buildGoModule rec {
     xorg.libXrandr
     libxinerama
     libxcursor
-    xorg.libXi
+    libxi
     libxext
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && waylandSupport) [
diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
index e1b573cf5be3..85cc79dfe20b 100644
--- a/pkgs/by-name/su/surfer/package.nix
+++ b/pkgs/by-name/su/surfer/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   stdenv,
   makeWrapper,
   zenity,
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
   ];
 
   cargoHash = "sha256-E+9u7t6bLzORL2HiG4iT5pT4nGftyOgO2/eXHuQK4pQ=";
diff --git a/pkgs/by-name/sv/svkbd/package.nix b/pkgs/by-name/sv/svkbd/package.nix
index 7292d9f97a88..9aad04b1c49d 100644
--- a/pkgs/by-name/sv/svkbd/package.nix
+++ b/pkgs/by-name/sv/svkbd/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libx11,
   libxft,
-  libXi,
+  libxi,
   libxinerama,
   libXtst,
   layout ? "mobile-intl",
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxft
-    libXi
+    libxi
     libxinerama
     libXtst
   ];
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 105149ca733f..c565379b0c89 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -17,7 +17,7 @@
   libsm,
   libx11,
   libxkbfile,
-  libXi,
+  libxi,
   libXtst,
   libXrandr,
   libxinerama,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     libice
     libsm
     libx11
-    libXi
+    libxi
     libXtst
     libXrandr
     libxinerama
diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
index 7e82ae55aa0b..7f0564dacf2c 100644
--- a/pkgs/by-name/ta/tableplus/linux.nix
+++ b/pkgs/by-name/ta/tableplus/linux.nix
@@ -12,6 +12,7 @@
   stdenv,
   wrapGAppsHook3,
   xorg,
+  libxi,
   libxext,
   libxcursor,
   libx11,
@@ -43,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     libxcb
diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
index 4c167230772f..1356c76d17a1 100644
--- a/pkgs/by-name/te/tev/package.nix
+++ b/pkgs/by-name/te/tev/package.nix
@@ -16,6 +16,7 @@
   wayland-protocols,
   wayland-scanner,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -66,7 +67,7 @@ stdenv.mkDerivation rec {
     wayland-scanner
     libx11
     libxcursor
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 1f1a2f55fa2d..4985f24034c9 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxi,
   libxft,
   libxfont_2,
   libxext,
@@ -156,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
       libx11
       libxext
       libice
-      xorg.libXi
+      libxi
       libsm
       libxft
       libxkbfile
diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index 11a07d01a78a..def3a55abc33 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -12,7 +12,7 @@
   libsm,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
 }:
 buildDotnetModule (finalAttrs: {
@@ -54,7 +54,7 @@ buildDotnetModule (finalAttrs: {
     libsm
     libxcursor
     libxext
-    libXi
+    libxi
     libXrandr
   ];
 
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 67bf667a555b..8543629d7ee1 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -19,7 +19,7 @@
   libva,
   libdrm,
   coreutils,
-  libXi,
+  libxi,
   libGL,
   bash,
   libxcomposite,
@@ -78,7 +78,7 @@ buildFHSEnv {
     pulseaudio
     nspr
     kmod
-    libXi
+    libxi
     systemdMinimal
     glib
     libz
diff --git a/pkgs/by-name/to/torcs/package.nix b/pkgs/by-name/to/torcs/package.nix
index a04dc45d71e5..17f11a633775 100644
--- a/pkgs/by-name/to/torcs/package.nix
+++ b/pkgs/by-name/to/torcs/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libsm,
   libice,
-  libXi,
+  libxi,
   libXt,
   libXrender,
   libXxf86vm,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     libxext
     libsm
     libice
-    libXi
+    libxi
     libXt
     libXrender
     libXxf86vm
diff --git a/pkgs/by-name/to/touchegg/package.nix b/pkgs/by-name/to/touchegg/package.nix
index b42c71493794..da0c90416e2d 100644
--- a/pkgs/by-name/to/touchegg/package.nix
+++ b/pkgs/by-name/to/touchegg/package.nix
@@ -9,6 +9,7 @@
   pugixml,
   cairo,
   xorg,
+  libxi,
   libxdmcp,
   libx11,
   libpthread-stubs,
@@ -67,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     xorg.libXtst
     xorg.libXrandr
-    xorg.libXi
+    libxi
     libxdmcp
     libpthread-stubs
     libxcb
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index 14933aa23ccb..2053040793a5 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -31,7 +31,7 @@ let
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index af66d3731131..3d4b63fbdfa3 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -16,6 +16,7 @@
   libxkbcommon,
   wayland,
   xorg,
+  libxi,
   libxcursor,
   libx11,
   windowSupport ? false,
@@ -66,7 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         wayland
         libx11
         libxcursor
-        xorg.libXi
+        libxi
         xorg.libXrandr
       ];
     in
diff --git a/pkgs/by-name/un/unclutter-xfixes/package.nix b/pkgs/by-name/un/unclutter-xfixes/package.nix
index 72d1e5ad137e..7d8940ef8154 100644
--- a/pkgs/by-name/un/unclutter-xfixes/package.nix
+++ b/pkgs/by-name/un/unclutter-xfixes/package.nix
@@ -5,7 +5,7 @@
   libev,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libxfixes,
   pkg-config,
   asciidoc,
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     libev
     libx11
     libxext
-    libXi
+    libxi
     libxfixes
   ];
 
diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
index 60d031834fbc..1c976f789a7c 100644
--- a/pkgs/by-name/un/universal-android-debloater/package.nix
+++ b/pkgs/by-name/un/universal-android-debloater/package.nix
@@ -16,6 +16,7 @@
   wayland,
   writableTmpDirAsHomeHook,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -60,7 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         wayland
         libx11
         libxcursor
-        xorg.libXi
+        libxi
         xorg.libXrandr
       ]
     } --suffix PATH : ${lib.makeBinPath [ android-tools ]}
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index e4548aef02c9..4a6746231dd4 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -30,7 +30,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXScrnSaver,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXScrnSaver
diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
index bea2a3b65921..aeb55769eb29 100644
--- a/pkgs/by-name/ur/urdf-viz/package.nix
+++ b/pkgs/by-name/ur/urdf-viz/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   libGL,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -46,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxcursor
     xorg.libXrandr
     libxinerama
-    xorg.libXi
+    libxi
   ];
 
   # Tell autopatchelf about the dependency that is linked through dlopen
@@ -56,7 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxcursor
     xorg.libXrandr
     libxinerama
-    xorg.libXi
+    libxi
   ];
 
   meta = {
diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index cbb89c090de4..92c3ad498465 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -15,6 +15,7 @@
   krb5,
   bash,
   xorg,
+  libxi,
   libxext,
   libxcursor,
   libx11,
@@ -80,7 +81,7 @@ buildDotnetModule (finalAttrs: {
   runtimeDeps = [
     libx11
     xorg.libXrandr
-    xorg.libXi
+    libxi
     libice
     libsm
     libxcursor
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 30704c327fdf..6a8c67d8b99f 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -11,7 +11,7 @@
   fontconfig,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libXxf86vm,
   libXtst,
@@ -25,7 +25,7 @@ let
     wayland
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libXxf86vm
     libXtst
diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 12aa2cb7c0d9..ffc47e3715f4 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -11,7 +11,7 @@
   libxkbcommon,
   autoPatchelfHook,
   libx11,
-  libXi,
+  libxi,
   libxcursor,
   libXrandr,
   wayland,
@@ -96,7 +96,7 @@ rustPlatform.buildRustPackage {
     (lib.makeLibraryPath (
       [
         libx11
-        libXi
+        libxi
         libxcursor
         libXrandr
         vulkan-loader
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index c9ea851c0f5a..c616d79d24a4 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -150,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 4c8d185d1792..5d71254e704e 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -17,7 +17,7 @@
   libpulseaudio,
   dotnet-runtime_8,
   x11Support ? true,
-  xorg ? null,
+  libxi,
   libxcursor,
   libx11,
   waylandSupport ? false,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals x11Support [
     libx11
-    xorg.libXi
+    libxi
     libxcursor
   ]
   ++ lib.optionals waylandSupport [
diff --git a/pkgs/by-name/vi/virtual-ans/package.nix b/pkgs/by-name/vi/virtual-ans/package.nix
index f473b179609b..4bf5860f28b2 100644
--- a/pkgs/by-name/vi/virtual-ans/package.nix
+++ b/pkgs/by-name/vi/virtual-ans/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchzip,
   libx11,
-  libXi,
+  libxi,
   libGL,
   alsa-lib,
   SDL2,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     (lib.getLib stdenv.cc.cc)
     libx11
-    libXi
+    libxi
     libGL
     alsa-lib
     SDL2
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index aa9616c8cbe7..b933a4def0f8 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -12,7 +12,7 @@
   libxshmfence,
   libxfixes,
   libXt,
-  libXi,
+  libxi,
   libxcursor,
   libXScrnSaver,
   libxcomposite,
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxkbcommon
     libxshmfence
-    libXi
+    libxi
     libxft
     libxcursor
     libxfixes
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index e6eaef29eb46..29f2614644e0 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxi,
   libxinerama,
   libxft,
   libxfixes,
@@ -126,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxft
     libxinerama
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXScrnSaver
@@ -240,7 +241,7 @@ stdenv.mkDerivation (finalAttrs: {
         --add-needed ${libGL}/lib/libEGL.so.1 \
         --add-needed ${numactl}/lib/libnuma.so.1 \
         --add-needed ${libx11}/lib/libX11.so.6 \
-        --add-needed ${xorg.libXi}/lib/libXi.so.6 \
+        --add-needed ${libxi}/lib/libXi.so.6 \
         --add-needed ${libGL}/lib/libGL.so.1 \
         $out/lib/vmware/bin/$binary
     done
diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
index 85f1fe5c32c3..74377c9ce90e 100644
--- a/pkgs/by-name/vo/voxinput/package.nix
+++ b/pkgs/by-name/vo/voxinput/package.nix
@@ -7,6 +7,7 @@
   dotool,
   libGL,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -43,7 +44,7 @@ buildGoModule (finalAttrs: {
     libGL
     libx11.dev
     libxcursor
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index f35c4780087c..85574bd97d63 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -14,7 +14,7 @@
   vulkan-loader,
   wayland,
   xdg-utils,
-  xorg,
+  libxi,
   libxcursor,
   libx11,
   libxcb,
@@ -68,7 +68,7 @@ let
       libx11
       libxcb
       libxcursor
-      xorg.libXi
+      libxi
     ]
     ++ lib.optionals waylandSupport [ wayland ];
 
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index d197ee7e9821..29999e07545d 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -8,7 +8,7 @@
   libxkbcommon,
   wayland,
   withX ? true,
-  libXi,
+  libxi,
   libxinerama,
   libxft,
   libxfixes,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
       wayland
     ]
     ++ lib.optionals withX [
-      libXi
+      libxi
       libxinerama
       libxft
       libxfixes
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 4fabed7ce1b2..c192fc243f60 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -39,7 +39,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index bc3e0d9a89fa..8692192d4269 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxi,
   libxft,
   libxfixes,
   libxext,
@@ -91,7 +92,7 @@ let
     libxcb
     libxkbcommon
     libxshmfence
-    xorg.libXi
+    libxi
     libxft
     libxcursor
     libxfixes
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index e18c7ac78505..c06e40a22a9c 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -10,6 +10,7 @@
   libva,
   gst_all_1,
   xorg,
+  libxi,
   libxinerama,
   libxft,
   libxfixes,
@@ -57,7 +58,7 @@ rustPlatform.buildRustPackage {
     xorg.libXtst
     xorg.libXrandr
     libxcomposite
-    xorg.libXi
+    libxi
     xorg.libXv
     pango
     libdrm
diff --git a/pkgs/by-name/wi/wiliwili/package.nix b/pkgs/by-name/wi/wiliwili/package.nix
index 02f7994ab7b5..6b02a227db9e 100644
--- a/pkgs/by-name/wi/wiliwili/package.nix
+++ b/pkgs/by-name/wi/wiliwili/package.nix
@@ -14,6 +14,7 @@
   wayland,
   egl-wayland,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -54,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrandr
     libxinerama
     libxcursor
-    xorg.libXi
+    libxi
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/wi/wired/package.nix b/pkgs/by-name/wi/wired/package.nix
index 93e9cfbd5818..dba41097eda1 100644
--- a/pkgs/by-name/wi/wired/package.nix
+++ b/pkgs/by-name/wi/wired/package.nix
@@ -7,6 +7,7 @@
   pango,
   cairo,
   xorg,
+  libxi,
   libxcursor,
   libx11,
 }:
@@ -35,7 +36,7 @@ rustPlatform.buildRustPackage rec {
     libxcursor
     xorg.libXrandr
     libx11
-    xorg.libXi
+    libxi
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/wo/wonderdraft/package.nix b/pkgs/by-name/wo/wonderdraft/package.nix
index 378f674113c5..f107d09f3184 100644
--- a/pkgs/by-name/wo/wonderdraft/package.nix
+++ b/pkgs/by-name/wo/wonderdraft/package.nix
@@ -4,6 +4,7 @@
   requireFile,
   dpkg,
   xorg,
+  libxi,
   libxinerama,
   libxcursor,
   libx11,
@@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
         libxinerama
         xorg.libXrandr
         libx11
-        xorg.libXi
+        libxi
         libGL
         alsa-lib
         pulseaudio
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index e17174af3560..57fbe155cac5 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -6,6 +6,7 @@
   zlib,
   libjpeg,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     xorg.libXrandr
     libxext
-    xorg.libXi
+    libxi
     xorg.libXrender
     libvncserver
   ];
diff --git a/pkgs/by-name/x2/x2x/package.nix b/pkgs/by-name/x2/x2x/package.nix
index a8703d09ba4f..ef1106953510 100644
--- a/pkgs/by-name/x2/x2x/package.nix
+++ b/pkgs/by-name/x2/x2x/package.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation {
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     libx11
     libXtst
     libxext
-    libXi
+    libxi
   ];
 
   meta = {
diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
index a0d8551ba0d3..836bcd4bafff 100644
--- a/pkgs/by-name/xa/xautocfg/package.nix
+++ b/pkgs/by-name/xa/xautocfg/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xa/xautomation/package.nix b/pkgs/by-name/xa/xautomation/package.nix
index 9a34a36c69ac..a0a7d7869284 100644
--- a/pkgs/by-name/xa/xautomation/package.nix
+++ b/pkgs/by-name/xa/xautomation/package.nix
@@ -6,7 +6,7 @@
   libpng,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXtst,
 }:
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libpng
     libx11
     libxext
-    libXi
+    libxi
     libXtst
   ];
 
diff --git a/pkgs/by-name/xb/xbanish/package.nix b/pkgs/by-name/xb/xbanish/package.nix
index f8cdaa223d10..70fc54cff03c 100644
--- a/pkgs/by-name/xb/xbanish/package.nix
+++ b/pkgs/by-name/xb/xbanish/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXi,
+  libxi,
   libXt,
   libxfixes,
   libxext,
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXt
     libxfixes
     libxext
diff --git a/pkgs/by-name/xc/xcape/package.nix b/pkgs/by-name/xc/xcape/package.nix
index c48ca3521ff8..c7262f88b4b6 100644
--- a/pkgs/by-name/xc/xcape/package.nix
+++ b/pkgs/by-name/xc/xcape/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libXtst,
   xorgproto,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation {
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     libx11
     libXtst
     xorgproto
-    libXi
+    libxi
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index 0f578e90b825..fe202ecfc5fd 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -7,7 +7,7 @@
   perl,
   libXtst,
   xorgproto,
-  libXi,
+  libxi,
   libxinerama,
   libxkbcommon,
   libxext,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     libx11
     libXtst
     xorgproto
-    libXi
+    libxi
     libxinerama
     libxkbcommon
     libxext
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index 02976ec3c7a7..5e59eb737b59 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -6,7 +6,7 @@
   xorgproto,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
index 107bcb575ee7..f4b41cf177fc 100644
--- a/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   gtk-layer-shell,
   libx11,
-  libXi,
+  libxi,
   libxfce4ui,
   libxfce4util,
   libxfce4windowing,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     gtk-layer-shell
     libx11
-    libXi
+    libxi
     libxfce4ui
     libxfce4util
     libxfce4windowing
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index 7e929641c408..eee5f458b65a 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -7,7 +7,7 @@
   imagemagick,
   libXpm,
   libXmu,
-  libXi,
+  libxi,
   libXp,
   Xaw3d,
   libxaw,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libXpm
     libXmu
-    libXi
+    libxi
     libXp
     Xaw3d
     libxaw
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index bd214133fb3a..f47901b93d75 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -5,7 +5,7 @@
   fetchhg,
   libxext,
   libxft,
-  libXi,
+  libxi,
   libxinerama,
   libXtst,
   libXv,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     libxext
     libxft
-    libXi
+    libxi
     libxinerama
     libXtst
     libXv
diff --git a/pkgs/by-name/xi/xinput-calibrator/package.nix b/pkgs/by-name/xi/xinput-calibrator/package.nix
index be981d0e87f0..4a62dcb539f2 100644
--- a/pkgs/by-name/xi/xinput-calibrator/package.nix
+++ b/pkgs/by-name/xi/xinput-calibrator/package.nix
@@ -7,6 +7,7 @@
   meson,
   ninja,
   xorg,
+  libxi,
   libx11,
 }:
 
@@ -31,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    xorg.libXi
+    libxi
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index 1a40a98111b8..2933c4913fc2 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -7,7 +7,7 @@
   libxft,
   xorgproto,
   xinput,
-  libXi,
+  libxi,
   libxext,
   libXtst,
   libXpm,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libXtst
     libXpm
     libx11
-    libXi
+    libxi
     xorgproto
     xinput
   ];
diff --git a/pkgs/by-name/xl/xlibinput-calibrator/package.nix b/pkgs/by-name/xl/xlibinput-calibrator/package.nix
index b3ad8fb7895b..3969970983bc 100644
--- a/pkgs/by-name/xl/xlibinput-calibrator/package.nix
+++ b/pkgs/by-name/xl/xlibinput-calibrator/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXi,
+  libxi,
   libXrandr,
   txt2man,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXrandr
   ];
 
diff --git a/pkgs/by-name/xm/xmacro/package.nix b/pkgs/by-name/xm/xmacro/package.nix
index 5d18575756e5..638972c7dc99 100644
--- a/pkgs/by-name/xm/xmacro/package.nix
+++ b/pkgs/by-name/xm/xmacro/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXtst,
   xorgproto,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libx11
     libXtst
     xorgproto
-    libXi
+    libxi
   ];
 
   meta = {
diff --git a/pkgs/by-name/xm/xmousepasteblock/package.nix b/pkgs/by-name/xm/xmousepasteblock/package.nix
index 1c0517f67ab9..4304632e50e6 100644
--- a/pkgs/by-name/xm/xmousepasteblock/package.nix
+++ b/pkgs/by-name/xm/xmousepasteblock/package.nix
@@ -1,5 +1,5 @@
 {
-  xorg,
+  libxi,
   libxext,
   libx11,
   lib,
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    xorg.libXi
+    libxi
     libev
   ];
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/xn/xnee/package.nix b/pkgs/by-name/xn/xnee/package.nix
index cfe6cccd0ae6..57f4c2fec9e8 100644
--- a/pkgs/by-name/xn/xnee/package.nix
+++ b/pkgs/by-name/xn/xnee/package.nix
@@ -9,7 +9,7 @@
   gtk2,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXtst,
   texinfo,
   xorgproto,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk2
     libx11
     libxext
-    libXi
+    libxi
     libXtst
     texinfo
     xorgproto
diff --git a/pkgs/by-name/xn/xneur/package.nix b/pkgs/by-name/xn/xneur/package.nix
index abdfd345b9c0..77bea02bb484 100644
--- a/pkgs/by-name/xn/xneur/package.nix
+++ b/pkgs/by-name/xn/xneur/package.nix
@@ -14,6 +14,7 @@
   libnotify,
   pcre,
   xorg,
+  libxi,
   libxext,
   libx11,
   xosd,
@@ -46,7 +47,7 @@ stdenv.mkDerivation {
     pcre
     libx11
     libxext
-    xorg.libXi
+    libxi
     xorg.libXtst
     xosd
   ];
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index ef9bc2f3f53b..a68c74c43b9d 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -18,7 +18,7 @@
   libxcb,
   libxcomposite,
   libxcursor,
-  libXi,
+  libxi,
   libXrender,
   libXtst,
   libXxf86vm,
@@ -78,7 +78,7 @@ stdenvNoCC.mkDerivation rec {
     libxcb
     libxcomposite
     libxcursor
-    libXi
+    libxi
     libXrender
     libXtst
     libXxf86vm
diff --git a/pkgs/by-name/xp/xplugd/package.nix b/pkgs/by-name/xp/xplugd/package.nix
index 6f2ebc422eaa..2ddb9feab1f7 100644
--- a/pkgs/by-name/xp/xplugd/package.nix
+++ b/pkgs/by-name/xp/xplugd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   xorg,
+  libxi,
   libxext,
   libx11,
   pkg-config,
@@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    xorg.libXi
+    libxi
     xorg.libXrandr
     libxext
   ];
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 60d27a4e14a0..0e5b0f6417d6 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  libxi,
   libxfixes,
   libxdamage,
   libxcomposite,
@@ -138,7 +139,7 @@ effectiveBuildPythonApplication rec {
     libxcomposite
     libxdamage
     libxfixes
-    xorg.libXi
+    libxi
     libxkbfile
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index ad905b5405c8..75128bf257ec 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxext,
   libxft,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXt,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxft
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXt
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index 3bcb7ce672ed..7f62faae8a84 100644
--- a/pkgs/by-name/xv/xvkbd/package.nix
+++ b/pkgs/by-name/xv/xvkbd/package.nix
@@ -5,7 +5,7 @@
   libXt,
   libxaw,
   libXtst,
-  libXi,
+  libxi,
   libXpm,
   pkg-config,
   xorgproto,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     libxaw
     libXtst
     xorgproto
-    libXi
+    libxi
     Xaw3d
     libXpm
   ];
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index a26c8fd374f6..97cb5b23e587 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -11,7 +11,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libxkbcommon,
   libXrandr,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libxkbcommon
     libXrandr
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 83f22d15c9bb..ad8d97c4a16a 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -13,6 +13,7 @@
   gtk3,
   libGL,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -57,7 +58,7 @@ stdenv.mkDerivation rec {
       libxdamage
       libxext
       libxfixes
-      xorg.libXi
+      libxi
       xorg.libXrandr
       xorg.libXtst
       libxcb
diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index ae5723146f04..7bf7677669fc 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -16,6 +16,7 @@
   libGL,
   libva,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -64,7 +65,7 @@ stdenv.mkDerivation rec {
         libxdamage
         libxext
         libxfixes
-        xorg.libXi
+        libxi
         xorg.libXrandr
         xorg.libXtst
         libxcb
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index ded6099a1780..cdf004f7782b 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -147,7 +148,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     libxinerama
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/wacom/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/wacom/default.nix
index c1ce4cc6a2d0..27587ee2caf5 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/wacom/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/wacom/default.nix
@@ -16,7 +16,7 @@
   libgudev,
   libwacom,
   switchboard,
-  xorg,
+  libxi,
   libx11,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libwacom
     switchboard
     libx11
-    xorg.libXi
+    libxi
   ];
 
   passthru = {
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index f94b0aff6e89..ec3126858980 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -20,6 +20,7 @@
   gn,
   openbox,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxext,
@@ -127,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
               xorg.libXrandr
               xorg.libXrender
               libxinerama
-              xorg.libXi
+              libxi
               libxext
               libxfixes
               xorg.libXxf86vm
diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 7e13cc65e3a9..f9ddb5dfffff 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -10,7 +10,7 @@
   pango,
   atk,
   gdk-pixbuf,
-  libXi,
+  libxi,
   xorgproto,
   libx11,
   libxext,
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     fpc
     gtk2
     glib
-    libXi
+    libxi
     xorgproto
     libx11
     libxext
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 3af68edc7466..46e36ce591e5 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -11,7 +11,7 @@
   texinfo,
   libx11,
   xorgproto,
-  libXi,
+  libxi,
   gmp,
   libxext,
   libXt,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     gmp
     libx11
     xorgproto
-    libXi
+    libxi
     libxext
     libXt
     libxaw
diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
index 5fba5bd9f05c..cea5f1eca49a 100644
--- a/pkgs/development/compilers/jetbrains-jdk/17.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/17.nix
@@ -15,7 +15,7 @@
   libxdamage,
   libXxf86vm,
   libXrandr,
-  libXi,
+  libxi,
   libxcursor,
   libXrender,
   libx11,
@@ -124,7 +124,7 @@ openjdk17.overrideAttrs (oldAttrs: rec {
         libxdamage
         libXxf86vm
         libXrandr
-        libXi
+        libxi
         libxcursor
         libXrender
         libx11
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 7cd0d4cc210f..5637e9ef8b5e 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -14,7 +14,7 @@
   libxdamage,
   libXxf86vm,
   libXrandr,
-  libXi,
+  libxi,
   libxcursor,
   libXrender,
   libx11,
@@ -138,7 +138,7 @@ jdk.overrideAttrs (oldAttrs: rec {
         libxdamage
         libXxf86vm
         libXrandr
-        libXi
+        libxi
         libxcursor
         libXrender
         libx11
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 3298d1d947e0..8318e81b52e3 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -35,7 +35,7 @@
   libXrender,
   libXtst,
   libXt,
-  libXi,
+  libxi,
   libxinerama,
   libxcursor,
   libXrandr,
@@ -282,7 +282,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrender
     libXtst
     libXt
-    libXi
+    libxi
     libxinerama
     libxcursor
     libXrandr
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 1e7b7cbbc71f..b4c999c15bad 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -18,6 +18,7 @@
   freetype,
   libffi,
   xorg,
+  libxi,
   libxext,
   libx11,
   zlib,
@@ -67,7 +68,7 @@ let
       (lib.getLib stdenv.cc.cc) # libstdc++.so.6
       libx11
       libxext
-      xorg.libXi
+      libxi
       xorg.libXrender
       xorg.libXtst
       zlib
diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index 74ac56bf0ec9..8ff6405e7d36 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -15,6 +15,7 @@
   freetype,
   zlib,
   xorg,
+  libxi,
   libxext,
   libx11,
   # runtime dependencies
@@ -100,7 +101,7 @@ let
         stdenv.cc.cc # libstdc++.so.6
         libx11
         libxext
-        xorg.libXi
+        libxi
         xorg.libXrender
         xorg.libXtst
         xorg.libXxf86vm
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index e32d7e935487..79507d20cd00 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -16,7 +16,7 @@
       libx11
       libxau
       libxdamage
-      xorg.libXi
+      libxi
       xorg.libXrender
       xorg.libXrandr
       libxcomposite
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index bb9d411a3f80..7981e61b65c0 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -24,7 +24,7 @@
   libxdmcp,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXpm,
   libXt,
   libXxf86dga,
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     libxdmcp
     libxext
     libxfixes
-    libXi
+    libxi
     libXpm
     libXt
     libXxf86dga
diff --git a/pkgs/development/libraries/glew/1.10.nix b/pkgs/development/libraries/glew/1.10.nix
index 72fe881ac853..5f768ef4c161 100644
--- a/pkgs/development/libraries/glew/1.10.nix
+++ b/pkgs/development/libraries/glew/1.10.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libGLU,
   libXmu,
-  libXi,
+  libxi,
   libxext,
   testers,
   mesa,
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libXmu
-    libXi
+    libxi
     libxext
   ];
   propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
index 2d8751fd64d6..834b6f739755 100644
--- a/pkgs/development/libraries/glew/default.nix
+++ b/pkgs/development/libraries/glew/default.nix
@@ -6,7 +6,7 @@
   cmake,
   libGLU,
   libXmu,
-  libXi,
+  libxi,
   libxext,
   enableEGL ? (!stdenv.hostPlatform.isDarwin),
   testers,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libXmu
-    libXi
+    libxi
     libxext
   ];
   propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index a4195bcff7ff..d1e731bd882e 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -26,7 +26,7 @@
   gobject-introspection,
   enableX11 ? stdenv.hostPlatform.isLinux,
   libxext,
-  libXi,
+  libxi,
   libXv,
   libdrm,
   enableWayland ? stdenv.hostPlatform.isLinux,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableX11 [
     libxext
-    libXi
+    libxi
     libXv
   ]
   ++ lib.optionals enableWayland [
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 96fffb38c9e1..d5e23b1eb624 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -48,6 +48,7 @@
   libjack2,
   enableX11 ? stdenv.hostPlatform.isLinux,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -165,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxdamage
     xorg.libXtst
-    xorg.libXi
+    libxi
   ]
   ++ lib.optionals gtkSupport [
     # for gtksink
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 7d531176d3a9..112ab5dc6e98 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -15,7 +15,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) [
     libxcomposite
     libxcursor
-    libXi
+    libxi
     libXrandr
     libXrender
   ]
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 8932b1d97f71..f38809a442df 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -30,6 +30,7 @@
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
   xorg,
+  libxi,
   libxinerama,
   libxfixes,
   libxdamage,
@@ -175,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
   ]
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 2f119e460e25..2942569b9665 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -25,6 +25,7 @@
   fribidi,
   harfbuzz,
   xorg,
+  libxi,
   libxinerama,
   libxdamage,
   libxcursor,
@@ -150,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxcursor
     libxdamage
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
   ]
diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
index e63825d016f0..8a246a8ac033 100644
--- a/pkgs/development/libraries/libwnck/default.nix
+++ b/pkgs/development/libraries/libwnck/default.nix
@@ -15,7 +15,7 @@
   pango,
   cairo,
   libXres,
-  libXi,
+  libxi,
   libstartup_notification,
   gettext,
   gobject-introspection,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     pango
     cairo
     libXres
-    libXi
+    libxi
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 1c60478d57b6..bf71cf098daf 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -30,7 +30,7 @@
   libxcomposite,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrender,
   libjpeg,
   libpng,
@@ -127,7 +127,7 @@ stdenv.mkDerivation (
           libx11
           libxcomposite
           libxext
-          libXi
+          libxi
           libXrender
           libxcb
           libxkbcommon
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 01cdabc56cc8..291bb60c148a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -43,7 +43,7 @@
   libx11,
   libxcomposite,
   libxext,
-  libXi,
+  libxi,
   libXrender,
   libjpeg,
   libpng,
@@ -148,7 +148,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcomposite
     libxext
-    libXi
+    libxi
     libXrender
     libxcb
     libxkbcommon
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index e00cdce5e186..58dda899d098 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -26,7 +26,7 @@
   libXrandr,
   libXtst,
   libxshmfence,
-  libXi,
+  libxi,
   cups,
   fontconfig,
   freetype,
@@ -270,7 +270,7 @@ qtModule {
     libdrm
     libxkbfile
     libxshmfence
-    libXi
+    libxi
     libxext
 
     # Pipewire
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index d1c9b86dcf91..a5b03eaac7e4 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -47,7 +47,7 @@ deployAndroidPackage {
       libxcb
       libxcomposite
       libxcursor
-      xorg.libXi
+      libxi
       xorg.libXrender
       xorg.libXtst
       libice
diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
index fdef8003c22b..e6bf450474b1 100644
--- a/pkgs/development/ocaml-modules/raylib/default.nix
+++ b/pkgs/development/ocaml-modules/raylib/default.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
 }:
@@ -47,7 +47,7 @@ buildDunePackage rec {
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
     libxinerama
     libXrandr
   ];
diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index d8cdbfa4e6b0..25279b115c12 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -7,6 +7,7 @@
   libGL,
   libGLU,
   xorg,
+  libxi,
   libxinerama,
   libxext,
   libx11,
@@ -76,7 +77,7 @@ buildPythonPackage rec {
               elif name == 'pulse':
                   path = '${libpulseaudio}/lib/libpulse${ext}'
               elif name == 'Xi':
-                  path = '${xorg.libXi}/lib/libXi${ext}'
+                  path = '${libxi}/lib/libXi${ext}'
               elif name == 'Xinerama':
                   path = '${libxinerama}/lib/libXinerama${ext}'
               elif name == 'Xrandr':
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index dc6d7b4149c0..14243ea904b9 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (self: {
     libxcursor
     libxext
     libxfixes
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 5b772565e7d2..c9c7a4bc5f03 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -30,7 +30,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libxkbcommon,
   libXrandr,
@@ -296,7 +296,7 @@ let
                         libx11
                         libxcursor
                         libxext
-                        libXi
+                        libxi
                         libXrandr
                         udev
                         vulkan-loader
@@ -499,7 +499,7 @@ let
           libxcursor
           libxext
           libxfixes
-          libXi
+          libxi
           libxinerama
           libXrandr
           libXrender
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index e5deba66dd2d..906ec5764d8a 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -35,6 +35,7 @@
   systemd,
   udev,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -78,7 +79,7 @@ let
       libxdamage
       libxext
       libxfixes
-      xorg.libXi
+      libxi
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index 101f6f66c805..1897576f3c7b 100644
--- a/pkgs/development/tools/rgp/default.nix
+++ b/pkgs/development/tools/rgp/default.nix
@@ -17,7 +17,7 @@
   libsm,
   libx11,
   libxcb,
-  libXi,
+  libxi,
   libxkbcommon,
   libxml2_13,
   ncurses,
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
     libsm
     libx11
     libxcb
-    libXi
+    libxi
     libxkbcommon
     libxml2_13
     ncurses
diff --git a/pkgs/games/speed-dreams/default.nix b/pkgs/games/speed-dreams/default.nix
index 5d43226abeec..786623cd03f5 100644
--- a/pkgs/games/speed-dreams/default.nix
+++ b/pkgs/games/speed-dreams/default.nix
@@ -14,7 +14,7 @@
   libxext,
   libsm,
   libice,
-  libXi,
+  libxi,
   libXt,
   libXrender,
   libXxf86vm,
@@ -130,7 +130,7 @@ stdenv.mkDerivation rec {
     libxext
     libsm
     libice
-    libXi
+    libxi
     libXt
     libXrender
     libXxf86vm
diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
index a984c3fbfded..237d64499a27 100644
--- a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
+++ b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
@@ -12,7 +12,7 @@
   autoPatchelfHook,
   libx11,
   libXtst,
-  libXi,
+  libxi,
   libXrandr,
   libxinerama,
 }:
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     libusb1
     libx11
     libXtst
-    libXi
+    libxi
     libXrandr
     libxinerama
     glibc
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 57937892318e..d5d2eb7b2776 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   perlPackages,
   xorg,
+  libxi,
   libx11,
   libsm,
   libice,
@@ -146,7 +147,7 @@ stdenv.mkDerivation rec {
       libice
       libsm
       libx11
-      xorg.libXi
+      libxi
       xorg.libXtst
     ]
     ++ lib.optional useSystemd systemd
diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
index e5de61e4d2b0..4b1ca10a4349 100644
--- a/pkgs/tools/X11/virtualgl/lib.nix
+++ b/pkgs/tools/X11/virtualgl/lib.nix
@@ -7,7 +7,7 @@
   libGLU,
   libXv,
   libXtst,
-  libXi,
+  libxi,
   libjpeg_turbo,
   fltk,
   xorg,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     fltk
     libXv
     libXtst
-    libXi
+    libxi
     xorg.xcbutilkeysyms
     opencl-headers
     opencl-clhpp
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 9069eb31ed58..df0e50228481 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  libxi,
   libxfont_2,
   libxext,
   libxdmcp,
@@ -96,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfont_2 # for -DTVNC_SYSTEMX11=1
     libxkbfile # for -DTVNC_SYSTEMX11=1
     libxshmfence
-    xorg.libXi
+    libxi
     mesa-gl-headers # for -DTVNC_SYSTEMX11=1
     pixman # for -DTVNC_SYSTEMX11=1
     xorgproto
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index f4f842688e5d..2d3e96f6ad57 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -23,6 +23,7 @@
   pango,
   systemd,
   xorg,
+  libxi,
   libxfixes,
   libxext,
   libxdamage,
@@ -80,7 +81,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    xorg.libXi
+    libxi
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 549c9bb307b8..928c15f2d374 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -38,6 +38,7 @@
   cairo,
   pixman,
   xorg,
+  libxi,
   libxfixes,
   clisp,
   biber,
@@ -754,7 +755,7 @@ rec {
       ghostscript
       libx11
       libxaw
-      xorg.libXi
+      libxi
       xorg.libXpm
       xorg.libXmu
       libxaw
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9b0ab142f1d4..6085648f2071 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26580,7 +26580,7 @@ with self;
       pkgs.libGLU
       pkgs.libglut
       pkgs.libx11
-      pkgs.xorg.libXi
+      pkgs.libxi
       pkgs.xorg.libXmu
       pkgs.libxext
       pkgs.xdummy
@@ -27548,7 +27548,7 @@ with self;
       gsl
       libglut
       xorg.libXmu
-      xorg.libXi
+      libxi
     ]);
 
     propagatedBuildInputs = [
@@ -38237,7 +38237,7 @@ with self;
     };
     buildInputs = [
       pkgs.libx11
-      pkgs.xorg.libXi
+      pkgs.libxi
       pkgs.xorg.libXt
       pkgs.xorg.libXtst
     ];
