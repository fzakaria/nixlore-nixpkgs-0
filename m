From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] various: rename references from libXext to libxext
Date: Thu, 05 Feb 2026 21:16:03 +0000
Message-ID: <487427.patch.f67b5966bb00@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/f67b5966bb007a163263a645e779734af8776412
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../audio/open-music-kontrollers/generic.nix         |  4 ++--
 .../editors/android-studio-for-platform/common.nix   |  4 ++--
 pkgs/applications/editors/android-studio/common.nix  |  4 ++--
 pkgs/applications/editors/vim/full.nix               |  4 ++--
 .../graphics/unigine-sanctuary/default.nix           |  4 ++--
 .../graphics/unigine-superposition/default.nix       |  6 +++---
 .../graphics/unigine-tropics/default.nix             |  4 ++--
 pkgs/applications/misc/avalonia-ilspy/default.nix    |  4 ++--
 pkgs/applications/misc/rescuetime/default.nix        |  4 ++--
 .../networking/instant-messengers/discord/linux.nix  |  4 ++--
 .../linphone/mediastreamer2/default.nix              |  4 ++--
 .../networking/instant-messengers/pidgin/default.nix |  4 ++--
 .../telegram/telegram-desktop/tg_owt.nix             |  4 ++--
 .../networking/remote/teamviewer/default.nix         |  4 ++--
 pkgs/applications/office/softmaker/generic.nix       |  4 ++--
 .../applications/science/electronics/eagle/eagle.nix |  6 +++---
 .../terminal-emulators/rxvt-unicode/default.nix      |  4 ++--
 pkgs/applications/version-management/p4v/linux.nix   |  4 ++--
 pkgs/applications/video/kodi/unwrapped.nix           |  4 ++--
 pkgs/applications/video/mplayer/default.nix          |  4 ++--
 .../video/simplescreenrecorder/default.nix           |  4 ++--
 .../applications/video/vdr/xineliboutput/default.nix |  4 ++--
 .../virtualization/virtualbox/default.nix            |  4 ++--
 .../virtualbox/guest-additions/builder.nix           |  4 ++--
 pkgs/applications/window-managers/evilwm/default.nix |  4 ++--
 pkgs/applications/window-managers/ion-3/default.nix  |  4 ++--
 pkgs/applications/window-managers/jwm/default.nix    |  4 ++--
 pkgs/by-name/_1/_1password-gui/linux.nix             |  4 ++--
 pkgs/by-name/_4/_4d-minesweeper/package.nix          |  4 ++--
 pkgs/by-name/_9/_9menu/package.nix                   |  4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix              |  4 ++--
 pkgs/by-name/aa/aaaaxy/package.nix                   |  4 ++--
 pkgs/by-name/ad/adlplug/package.nix                  |  4 ++--
 pkgs/by-name/ap/apotris/package.nix                  |  4 ++--
 pkgs/by-name/ap/applewin/package.nix                 |  4 ++--
 pkgs/by-name/ar/argyllcms/package.nix                |  4 ++--
 pkgs/by-name/ar/arrow/package.nix                    |  4 ++--
 pkgs/by-name/as/aseprite/package.nix                 |  4 ++--
 pkgs/by-name/at/at-spi2-core/package.nix             |  6 +++---
 pkgs/by-name/at/ataripp/package.nix                  |  4 ++--
 pkgs/by-name/av/avalonia/package.nix                 |  4 ++--
 pkgs/by-name/av/avidemux/package.nix                 |  6 +++---
 pkgs/by-name/az/azpainter/package.nix                |  4 ++--
 pkgs/by-name/ba/baudline/package.nix                 |  4 ++--
 pkgs/by-name/be/berry/package.nix                    |  4 ++--
 pkgs/by-name/be/bespokesynth/package.nix             |  6 +++---
 pkgs/by-name/bl/blender/package.nix                  |  4 ++--
 pkgs/by-name/bo/bonzomatic/package.nix               |  4 ++--
 pkgs/by-name/br/brave/make-brave.nix                 |  4 ++--
 pkgs/by-name/br/bristol/package.nix                  |  4 ++--
 pkgs/by-name/ca/cairo/package.nix                    |  4 ++--
 pkgs/by-name/ca/cardinal/package.nix                 |  4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix              |  4 ++--
 pkgs/by-name/ch/chiptrack/package.nix                |  4 ++--
 pkgs/by-name/ch/chow-kick/package.nix                |  4 ++--
 pkgs/by-name/ch/chow-phaser/package.nix              |  4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix          |  4 ++--
 pkgs/by-name/ci/cinelerra/package.nix                |  4 ++--
 pkgs/by-name/cl/clightd/package.nix                  |  4 ++--
 pkgs/by-name/cl/clipqr/package.nix                   |  4 ++--
 pkgs/by-name/cl/clonehero/package.nix                |  4 ++--
 pkgs/by-name/cl/clutter/package.nix                  |  4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                  |  4 ++--
 pkgs/by-name/da/darcnes/package.nix                  |  4 ++--
 pkgs/by-name/da/darktile/package.nix                 |  4 ++--
 pkgs/by-name/de/delayarchitect/package.nix           |  4 ++--
 pkgs/by-name/de/dexed/package.nix                    |  4 ++--
 pkgs/by-name/di/diopser/package.nix                  |  4 ++--
 pkgs/by-name/di/distrho-ports/package.nix            |  4 ++--
 pkgs/by-name/do/dolphin-emu-primehack/package.nix    |  4 ++--
 pkgs/by-name/do/dolphin-emu/package.nix              |  4 ++--
 pkgs/by-name/dr/dreamchess/package.nix               |  4 ++--
 pkgs/by-name/dr/drumgizmo/package.nix                |  4 ++--
 pkgs/by-name/e1/e16/package.nix                      |  4 ++--
 pkgs/by-name/ea/eaglemode/package.nix                |  4 ++--
 pkgs/by-name/ea/easyrpg-player/package.nix           |  4 ++--
 pkgs/by-name/eu/eudic/package.nix                    |  4 ++--
 pkgs/by-name/ex/extremetuxracer/package.nix          |  4 ++--
 pkgs/by-name/fa/factorio/package.nix                 |  4 ++--
 pkgs/by-name/fe/feishu/package.nix                   |  4 ++--
 pkgs/by-name/fi/filtr/package.nix                    |  4 ++--
 pkgs/by-name/fi/find-cursor/package.nix              |  4 ++--
 pkgs/by-name/fi/fire/package.nix                     |  4 ++--
 pkgs/by-name/fl/flightgear/package.nix               |  4 ++--
 pkgs/by-name/fl/fltk_1_3/package.nix                 |  4 ++--
 pkgs/by-name/fl/fltk_1_4/package.nix                 |  4 ++--
 pkgs/by-name/fl/fluxbox/package.nix                  |  4 ++--
 pkgs/by-name/fo/fox/package.nix                      |  4 ++--
 pkgs/by-name/fo/fox_1_6/package.nix                  |  4 ++--
 pkgs/by-name/fo/foxotron/package.nix                 |  4 ++--
 pkgs/by-name/fr/freeglut/package.nix                 |  4 ++--
 pkgs/by-name/fr/freerdp/package.nix                  |  4 ++--
 pkgs/by-name/ga/gate12/package.nix                   |  4 ++--
 pkgs/by-name/ge/geant4/package.nix                   |  4 ++--
 pkgs/by-name/ge/genymotion/package.nix               |  4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                |  4 ++--
 pkgs/by-name/gl/gl-gsync-demo/package.nix            |  4 ++--
 pkgs/by-name/gl/glamoroustoolkit/package.nix         |  4 ++--
 pkgs/by-name/gl/glava/package.nix                    |  4 ++--
 pkgs/by-name/gl/gle/package.nix                      |  4 ++--
 pkgs/by-name/gl/glew/package.nix                     |  4 ++--
 pkgs/by-name/gl/glew_1_10/package.nix                |  4 ++--
 pkgs/by-name/gl/glfw2/package.nix                    |  4 ++--
 pkgs/by-name/gl/glfw3/package.nix                    |  4 ++--
 pkgs/by-name/gl/glslviewer/package.nix               |  4 ++--
 pkgs/by-name/gl/glui/package.nix                     |  4 ++--
 pkgs/by-name/gm/gmic/package.nix                     |  4 ++--
 pkgs/by-name/go/google-chrome/package.nix            |  4 ++--
 pkgs/by-name/go/gorilla-bin/package.nix              |  4 ++--
 pkgs/by-name/gp/gpsd/package.nix                     |  4 ++--
 pkgs/by-name/gu/gummy/package.nix                    |  4 ++--
 pkgs/by-name/gv/gv/package.nix                       |  4 ++--
 pkgs/by-name/ha/hackedbox/package.nix                |  4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix             |  4 ++--
 pkgs/by-name/hi/highlight-pointer/package.nix        |  4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                 |  4 ++--
 pkgs/by-name/hy/hyper/package.nix                    |  4 ++--
 pkgs/by-name/ic/icesl/package.nix                    |  4 ++--
 pkgs/by-name/ic/icewm/package.nix                    |  4 ++--
 pkgs/by-name/im/imwheel/package.nix                  |  4 ++--
 pkgs/by-name/in/input-leap/package.nix               |  4 ++--
 pkgs/by-name/in/intel-gpu-tools/package.nix          |  4 ++--
 pkgs/by-name/in/intel-vaapi-driver/package.nix       |  4 ++--
 pkgs/by-name/je/jed/package.nix                      |  4 ++--
 pkgs/by-name/ka/katawa-shoujo/package.nix            |  4 ++--
 pkgs/by-name/ke/keeweb/package.nix                   |  4 ++--
 pkgs/by-name/ke/keybinder3/package.nix               |  4 ++--
 pkgs/by-name/ke/keynav/package.nix                   |  4 ++--
 pkgs/by-name/ki/kitty/package.nix                    |  4 ++--
 pkgs/by-name/ko/kodelife/package.nix                 |  4 ++--
 pkgs/by-name/ko/koules/package.nix                   |  4 ++--
 pkgs/by-name/la/larswm/package.nix                   |  4 ++--
 pkgs/by-name/li/libapplewm/package.nix               |  4 ++--
 pkgs/by-name/li/libglvnd/package.nix                 |  4 ++--
 pkgs/by-name/li/libmatchbox/package.nix              |  4 ++--
 pkgs/by-name/li/libngspice/package.nix               |  4 ++--
 pkgs/by-name/li/libvdpau-va-gl/package.nix           |  4 ++--
 pkgs/by-name/li/libxv/package.nix                    |  4 ++--
 pkgs/by-name/li/libxvmc/package.nix                  |  4 ++--
 pkgs/by-name/li/libxxf86dga/package.nix              |  4 ++--
 pkgs/by-name/li/libxxf86vm/package.nix               |  4 ++--
 pkgs/by-name/li/lightdm-slick-greeter/package.nix    |  4 ++--
 pkgs/by-name/li/lightlocker/package.nix              |  4 ++--
 pkgs/by-name/li/lightum/package.nix                  |  4 ++--
 pkgs/by-name/li/lincity/package.nix                  |  4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix     |  4 ++--
 pkgs/by-name/lo/lorien/package.nix                   |  4 ++--
 pkgs/by-name/lu/lukesmithxyz-st/package.nix          |  4 ++--
 pkgs/by-name/lw/lwm/package.nix                      |  4 ++--
 pkgs/by-name/ma/maim/package.nix                     |  4 ++--
 pkgs/by-name/ma/marvin/package.nix                   |  4 ++--
 pkgs/by-name/ma/master_me/package.nix                |  4 ++--
 pkgs/by-name/ma/matchbox/package.nix                 |  4 ++--
 pkgs/by-name/ma/material-maker/package.nix           |  4 ++--
 pkgs/by-name/mc/mcaimi-st/package.nix                |  4 ++--
 pkgs/by-name/me/meh/package.nix                      |  4 ++--
 pkgs/by-name/me/mesa-demos/package.nix               |  4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix           |  4 ++--
 pkgs/by-name/mi/minilibx/package.nix                 |  4 ++--
 pkgs/by-name/mi/minimacy/package.nix                 |  4 ++--
 pkgs/by-name/ml/mlvwm/package.nix                    |  4 ++--
 pkgs/by-name/mo/monado/package.nix                   |  4 ++--
 pkgs/by-name/mo/motif/package.nix                    |  4 ++--
 pkgs/by-name/mp/mpv-unwrapped/package.nix            |  4 ++--
 pkgs/by-name/mr/mrtrix/package.nix                   |  4 ++--
 pkgs/by-name/mu/mullvad-browser/package.nix          |  4 ++--
 pkgs/by-name/mu/mupdf/package.nix                    |  4 ++--
 pkgs/by-name/mu/muse-sounds-manager/package.nix      |  4 ++--
 pkgs/by-name/mu/mutter/package.nix                   |  4 ++--
 pkgs/by-name/mu/mutter48/package.nix                 |  4 ++--
 pkgs/by-name/na/nas/package.nix                      |  4 ++--
 pkgs/by-name/ne/nethack/package.nix                  |  4 ++--
 pkgs/by-name/ne/nexuiz/package.nix                   |  4 ++--
 pkgs/by-name/no/noriskclient-launcher/package.nix    |  4 ++--
 pkgs/by-name/no/notion/package.nix                   |  4 ++--
 pkgs/by-name/nu/numlockx/package.nix                 |  4 ++--
 pkgs/by-name/oc/ocelot-desktop/package.nix           |  4 ++--
 pkgs/by-name/od/odin2/package.nix                    |  4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                |  4 ++--
 pkgs/by-name/oi/oilrush/package.nix                  | 12 ++++++------
 pkgs/by-name/ol/olvid/package.nix                    |  4 ++--
 pkgs/by-name/on/oneko/package.nix                    |  4 ++--
 pkgs/by-name/op/open-vm-tools/package.nix            |  4 ++--
 pkgs/by-name/op/openboard/package.nix                |  4 ++--
 pkgs/by-name/op/opencascade-occt/package.nix         |  4 ++--
 pkgs/by-name/op/opencsg/package.nix                  |  4 ++--
 pkgs/by-name/op/openspades/package.nix               |  4 ++--
 pkgs/by-name/pe/pekwm/package.nix                    |  4 ++--
 pkgs/by-name/pi/picom/package.nix                    |  4 ++--
 pkgs/by-name/pi/pixieditor/package.nix               |  4 ++--
 pkgs/by-name/pl/plib/package.nix                     |  4 ++--
 pkgs/by-name/pl/plugdata/package.nix                 |  4 ++--
 pkgs/by-name/pl/pluginval/package.nix                |  4 ++--
 pkgs/by-name/pm/pmenu/package.nix                    |  4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix          |  4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix         |  4 ++--
 pkgs/by-name/po/portablemc/package.nix               |  4 ++--
 pkgs/by-name/po/postman/linux.nix                    |  4 ++--
 pkgs/by-name/pr/premid/package.nix                   |  4 ++--
 pkgs/by-name/pr/prismlauncher/package.nix            |  4 ++--
 pkgs/by-name/pr/proteus/package.nix                  |  4 ++--
 pkgs/by-name/pw/pwsafe/package.nix                   |  4 ++--
 pkgs/by-name/qd/qdelay/package.nix                   |  4 ++--
 pkgs/by-name/qe/qemacs/package.nix                   |  4 ++--
 pkgs/by-name/qu/quake3e/package.nix                  |  4 ++--
 pkgs/by-name/qu/quartz-wm/package.nix                |  4 ++--
 pkgs/by-name/ra/radiance-vj/package.nix              |  6 +++---
 pkgs/by-name/re/realvnc-vnc-viewer/linux.nix         |  4 ++--
 pkgs/by-name/re/redux/package.nix                    |  4 ++--
 pkgs/by-name/re/reevr/package.nix                    |  4 ++--
 pkgs/by-name/re/renoise/package.nix                  |  4 ++--
 pkgs/by-name/re/retroarch-bare/package.nix           |  4 ++--
 pkgs/by-name/ri/ripplerx/package.nix                 |  4 ++--
 pkgs/by-name/ro/roam-research/linux.nix              |  4 ++--
 pkgs/by-name/rs/rss-glx/package.nix                  |  4 ++--
 pkgs/by-name/rv/rvvm/package.nix                     |  4 ++--
 pkgs/by-name/ry/ryubing/package.nix                  |  4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix             |  4 ++--
 pkgs/by-name/sc/sc-controller/package.nix            |  4 ++--
 pkgs/by-name/sc/schismtracker/package.nix            |  4 ++--
 pkgs/by-name/sc/scrolls/package.nix                  |  4 ++--
 pkgs/by-name/sc/scrot/package.nix                    |  4 ++--
 pkgs/by-name/sd/sdl3/package.nix                     |  4 ++--
 pkgs/by-name/sg/sg-323/package.nix                   |  4 ++--
 pkgs/by-name/sh/show-midi/package.nix                |  4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix       |  4 ++--
 pkgs/by-name/si/sil/package.nix                      |  4 ++--
 pkgs/by-name/si/simgear/package.nix                  |  4 ++--
 pkgs/by-name/sk/skippy-xd/package.nix                |  4 ++--
 pkgs/by-name/sl/slock/package.nix                    |  4 ++--
 pkgs/by-name/sl/slop/package.nix                     |  4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix          |  4 ++--
 pkgs/by-name/sn/sndpeek/package.nix                  |  4 ++--
 pkgs/by-name/sn/snes9x/package.nix                   |  4 ++--
 pkgs/by-name/so/socalabs-papu/package.nix            |  4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix          |  4 ++--
 pkgs/by-name/so/socalabs-sn76489/package.nix         |  4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix             |  4 ++--
 pkgs/by-name/so/sonobus/package.nix                  |  4 ++--
 pkgs/by-name/so/sourcegit/package.nix                |  4 ++--
 pkgs/by-name/so/soxt/package.nix                     |  4 ++--
 .../by-name/sp/space-station-14-launcher/package.nix |  4 ++--
 pkgs/by-name/sp/spacenavd/package.nix                |  4 ++--
 pkgs/by-name/sp/speed-dreams/package.nix             |  6 +++---
 pkgs/by-name/sp/spice/package.nix                    |  4 ++--
 pkgs/by-name/sp/spideroak/package.nix                |  4 ++--
 pkgs/by-name/st/stardust/package.nix                 |  4 ++--
 pkgs/by-name/st/stochas/package.nix                  |  4 ++--
 pkgs/by-name/su/superTux/package.nix                 |  4 ++--
 pkgs/by-name/su/surge-XT/package.nix                 |  4 ++--
 pkgs/by-name/sw/swi-prolog/package.nix               |  4 ++--
 pkgs/by-name/ta/tana/package.nix                     |  4 ++--
 pkgs/by-name/ti/tidal-hifi/package.nix               |  4 ++--
 pkgs/by-name/ti/time12/package.nix                   |  4 ++--
 pkgs/by-name/tk/tkmm/package.nix                     |  4 ++--
 pkgs/by-name/to/todesk/package.nix                   |  4 ++--
 pkgs/by-name/to/tor-browser/package.nix              |  4 ++--
 pkgs/by-name/to/touchosc/package.nix                 |  4 ++--
 pkgs/by-name/tu/tunefish/package.nix                 |  4 ++--
 pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix |  4 ++--
 pkgs/by-name/uh/uhhyou-plugins-juce/package.nix      |  4 ++--
 pkgs/by-name/un/unclutter-xfixes/package.nix         |  4 ++--
 pkgs/by-name/un/unigine-heaven/package.nix           |  4 ++--
 pkgs/by-name/un/unigine-valley/package.nix           |  4 ++--
 pkgs/by-name/up/upwork/package.nix                   |  4 ++--
 pkgs/by-name/ut/utox/package.nix                     |  4 ++--
 pkgs/by-name/va/vaporizer2/package.nix               |  4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                  |  4 ++--
 pkgs/by-name/vl/vlc/package.nix                      |  4 ++--
 pkgs/by-name/vn/vncrec/package.nix                   |  4 ++--
 pkgs/by-name/wa/warpd/package.nix                    |  4 ++--
 pkgs/by-name/wa/waveterm/package.nix                 |  4 ++--
 pkgs/by-name/wa/wayvr/package.nix                    |  4 ++--
 pkgs/by-name/we/webex/package.nix                    |  4 ++--
 pkgs/by-name/wi/widelands/package.nix                |  4 ++--
 pkgs/by-name/wi/windowlab/package.nix                |  4 ++--
 .../wi/windowmaker/dockapps/AlsaMixer-app.nix        |  4 ++--
 pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix     |  8 ++++----
 pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix  |  4 ++--
 pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix  |  8 ++++----
 pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix      |  8 ++++----
 pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix    |  4 ++--
 .../by-name/wi/windowmaker/dockapps/wmsystemtray.nix |  4 ++--
 pkgs/by-name/wi/windowmaker/package.nix              |  4 ++--
 pkgs/by-name/wm/wmii/package.nix                     |  4 ++--
 pkgs/by-name/x2/x2x/package.nix                      |  4 ++--
 pkgs/by-name/xa/Xaw3d/package.nix                    |  4 ++--
 pkgs/by-name/xa/xautolock/package.nix                |  4 ++--
 pkgs/by-name/xa/xautomation/package.nix              |  4 ++--
 pkgs/by-name/xa/xawtv/package.nix                    |  4 ++--
 pkgs/by-name/xb/xbanish/package.nix                  |  4 ++--
 pkgs/by-name/xb/xboard/package.nix                   |  4 ++--
 pkgs/by-name/xc/xconq/package.nix                    |  4 ++--
 pkgs/by-name/xc/xcruiser/package.nix                 |  4 ++--
 pkgs/by-name/xd/xdotool/package.nix                  |  4 ++--
 pkgs/by-name/xe/xearth/package.nix                   |  4 ++--
 pkgs/by-name/xf/xf86-input-wacom/package.nix         |  4 ++--
 pkgs/by-name/xf/xfce4-screenshooter/package.nix      |  4 ++--
 pkgs/by-name/xf/xfce4-sensors-plugin/package.nix     |  4 ++--
 pkgs/by-name/xf/xfce4-settings/package.nix           |  4 ++--
 pkgs/by-name/xi/xine-lib/package.nix                 |  6 +++---
 pkgs/by-name/xi/xine-ui/package.nix                  |  4 ++--
 pkgs/by-name/xk/xkbd/package.nix                     |  4 ++--
 pkgs/by-name/xl/xlockmore/package.nix                |  4 ++--
 pkgs/by-name/xn/xnee/package.nix                     |  4 ++--
 pkgs/by-name/xo/xosd/package.nix                     |  4 ++--
 pkgs/by-name/xp/xpilot-ng/package.nix                |  4 ++--
 pkgs/by-name/xp/xpipe/package.nix                    |  4 ++--
 pkgs/by-name/xp/xprintidle-ng/package.nix            |  4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix             |  4 ++--
 pkgs/by-name/xs/xsecurelock/package.nix              |  4 ++--
 pkgs/by-name/xs/xsok/package.nix                     |  4 ++--
 pkgs/by-name/xs/xst/package.nix                      |  4 ++--
 pkgs/by-name/xw/xwayland/package.nix                 |  4 ++--
 pkgs/by-name/xx/xxkb/package.nix                     |  4 ++--
 pkgs/by-name/xz/xzoom/package.nix                    |  4 ++--
 pkgs/by-name/ya/yarg/package.nix                     |  4 ++--
 pkgs/by-name/ys/ysfx/package.nix                     |  4 ++--
 pkgs/by-name/ze/zed-editor/package.nix               |  4 ++--
 pkgs/by-name/ze/zesarux/package.nix                  |  4 ++--
 pkgs/by-name/zl/zlcompressor/package.nix             |  4 ++--
 pkgs/by-name/zl/zlequalizer/package.nix              |  4 ++--
 pkgs/by-name/zl/zlsplitter/package.nix               |  4 ++--
 pkgs/development/compilers/fbc/default.nix           |  4 ++--
 pkgs/development/compilers/fpc/lazarus.nix           |  4 ++--
 pkgs/development/compilers/gcl/default.nix           |  4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix |  4 ++--
 pkgs/development/compilers/openjdk/generic.nix       |  4 ++--
 pkgs/development/interpreters/clisp/default.nix      |  6 +++---
 pkgs/development/libraries/allegro/5.nix             |  4 ++--
 pkgs/development/libraries/allegro/default.nix       |  4 ++--
 pkgs/development/libraries/ffmpeg/generic.nix        |  4 ++--
 .../development/libraries/gstreamer/base/default.nix |  4 ++--
 .../libraries/libopenshot-audio/default.nix          |  4 ++--
 pkgs/development/libraries/libva/1.nix               |  4 ++--
 pkgs/development/libraries/libva/default.nix         |  4 ++--
 pkgs/development/libraries/libva/utils.nix           |  4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix   |  8 ++++----
 .../libraries/qt-6/modules/qtbase/default.nix        |  4 ++--
 .../libraries/qtstyleplugin-kvantum/default.nix      |  4 ++--
 pkgs/development/tools/godot/3/default.nix           |  4 ++--
 pkgs/development/tools/godot/common.nix              |  6 +++---
 pkgs/games/xonotic/default.nix                       |  4 ++--
 pkgs/os-specific/linux/nvidia-x11/settings.nix       |  6 +++---
 pkgs/tools/misc/nvfancontrol/default.nix             |  6 +++---
 pkgs/tools/system/plan9port/default.nix              |  4 ++--
 346 files changed, 716 insertions(+), 716 deletions(-)

diff --git a/pkgs/applications/audio/open-music-kontrollers/generic.nix b/pkgs/applications/audio/open-music-kontrollers/generic.nix
index 0199c3f90ce8..3a632d0fb340 100644
--- a/pkgs/applications/audio/open-music-kontrollers/generic.nix
+++ b/pkgs/applications/audio/open-music-kontrollers/generic.nix
@@ -8,7 +8,7 @@
   lv2,
   sord,
   libx11,
-  libXext,
+  libxext,
   glew,
   lv2lint,
   pname,
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     lv2
     sord
     libx11
-    libXext
+    libxext
     glew
     lv2lint
   ]
diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 46383e4bf92b..11afce81796c 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -26,7 +26,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   libXrender,
@@ -107,7 +107,7 @@ let
             # Crash at startup without these
             fontconfig
             freetype
-            libXext
+            libxext
             libXi
             libXrender
             libXtst
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 3b02cb75b291..cbd76d39e1c1 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -47,7 +47,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -141,7 +141,7 @@ let
             # Crash at startup without these
             fontconfig
             freetype
-            libXext
+            libxext
             libXi
             libXrender
             libXtst
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index 38663a7debf2..e0816aa5e4c6 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -17,7 +17,7 @@
   tcl,
   ruby,
   libx11,
-  libXext,
+  libxext,
   libsm,
   libXpm,
   libXt,
@@ -180,7 +180,7 @@ stdenv.mkDerivation {
     libsm
     libice
     libx11
-    libXext
+    libxext
     libXpm
     libXt
     libxaw
diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
index b2b4cf1163be..c55dd35d8c7c 100644
--- a/pkgs/applications/graphics/unigine-sanctuary/default.nix
+++ b/pkgs/applications/graphics/unigine-sanctuary/default.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   autoPatchelfHook,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   libXinerama,
   libglvnd,
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     stdenv.cc.cc
     libx11
-    libXext
+    libxext
     libXrandr
     libXinerama
   ];
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 683e836c73a7..06528e92d8cd 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -12,7 +12,7 @@
   libsm,
   libXi,
   libglvnd,
-  libXext,
+  libxext,
   libXrandr,
   mailspring,
   libx11,
@@ -57,7 +57,7 @@ let
       libsm
       libXi
       libglvnd
-      libXext
+      libxext
       libXrandr
       mailspring
       libx11
@@ -114,7 +114,7 @@ buildFHSEnv {
     libsm
     libXi
     libglvnd
-    libXext
+    libxext
     libXrandr
     mailspring
     libx11
diff --git a/pkgs/applications/graphics/unigine-tropics/default.nix b/pkgs/applications/graphics/unigine-tropics/default.nix
index 0f96ac36450e..d9438288c3d3 100644
--- a/pkgs/applications/graphics/unigine-tropics/default.nix
+++ b/pkgs/applications/graphics/unigine-tropics/default.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   autoPatchelfHook,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   libXinerama,
   libglvnd,
@@ -79,7 +79,7 @@ stdenv.mkDerivation {
   buildInputs = [
     stdenv.cc.cc
     libx11
-    libXext
+    libxext
     libXrandr
     libXinerama
   ];
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index a5009b5fa9a2..4b73463bb8a7 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -9,7 +9,7 @@
   libsm,
   libXi,
   libxcursor,
-  libXext,
+  libxext,
   libXrandr,
   fontconfig,
   glew,
@@ -64,7 +64,7 @@ buildDotnetModule rec {
     libsm
     libXi
     libxcursor
-    libXext
+    libxext
     libXrandr
     fontconfig
     glew
diff --git a/pkgs/applications/misc/rescuetime/default.nix b/pkgs/applications/misc/rescuetime/default.nix
index 44a35dfa6239..d53e613a7694 100644
--- a/pkgs/applications/misc/rescuetime/default.nix
+++ b/pkgs/applications/misc/rescuetime/default.nix
@@ -7,7 +7,7 @@
   patchelf,
   qt5,
   libXtst,
-  libXext,
+  libxext,
   libx11,
   libXScrnSaver,
   writeScript,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
         lib.makeLibraryPath [
           qt5.qtbase
           libXtst
-          libXext
+          libxext
           libx11
           libXScrnSaver
         ]
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 9789894ac06b..f8b86a985762 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -37,7 +37,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
       libva
       libxcursor
       libxdamage
-      libXext
+      libxext
       libXfixes
       libXi
       libXrandr
diff --git a/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
index 316aaeedbe1b..4f8affb14418 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
@@ -6,7 +6,7 @@
   gsm,
   lib,
   libx11,
-  libXext,
+  libxext,
   libopus,
   libpulseaudio,
   libsForQt5,
@@ -48,7 +48,7 @@ mkLinphoneDerivation (finalAttrs: {
     ffmpeg_4
     glew
     libx11
-    libXext
+    libxext
     libpulseaudio
     libv4l
     speex
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index 9d4903adc988..d55c5b6e703f 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -19,7 +19,7 @@
   libice,
   libsm,
   libXScrnSaver,
-  libXext,
+  libxext,
   libgcrypt,
   libgnt,
   libidn,
@@ -77,7 +77,7 @@ let
         libice
         libsm
         libXScrnSaver
-        libXext
+        libxext
         libgnt
         libidn
         libstartup_notification
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index 9d5bf433da9e..a5ee9bf178be 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -17,7 +17,7 @@
   libXtst,
   libxcomposite,
   libxdamage,
-  libXext,
+  libxext,
   libXrender,
   libXrandr,
   libXi,
@@ -84,7 +84,7 @@ stdenv.mkDerivation {
     libXtst
     libxcomposite
     libxdamage
-    libXext
+    libxext
     libXrender
     libXrandr
     libXi
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index ec12859911e6..78ecbd3848aa 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -10,7 +10,7 @@
   glibc,
   libXrandr,
   libx11,
-  libXext,
+  libxext,
   libxdamage,
   libXtst,
   libsm,
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
       lib.makeLibraryPath [
         libXrandr
         libx11
-        libXext
+        libxext
         libxdamage
         libXtst
         libsm
diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index 22521ef23256..ba2e7f4a5eef 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -12,7 +12,7 @@
   gst_all_1,
   libGL,
   libx11,
-  libXext,
+  libxext,
   libXmu,
   libXrandr,
   libXrender,
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     gst_all_1.gst-plugins-base
     libGL
     libx11
-    libXext
+    libxext
     libXmu
     libXrandr
     libXrender
diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index 9062b76dae7a..0e01354c5418 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix
@@ -8,7 +8,7 @@
   libXrandr,
   libxcursor,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libxcb,
   libGL,
@@ -31,7 +31,7 @@ let
     libXrandr
     libxcursor
     libx11
-    libXext
+    libxext
     libXi
     libxcb
     libGL
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libxcursor
     libx11
-    libXext
+    libxext
     libXi
     libxcb
     libGL
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index edad4eeb1003..e35d12018500 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -8,7 +8,7 @@
   libXt,
   libXft,
   libXrender,
-  libXext,
+  libxext,
   ncurses,
   fontconfig,
   freetype,
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals perlSupport [
     perl
-    libXext
+    libxext
   ]
   ++ lib.optional gdkPixbufSupport gdk-pixbuf;
 
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index bd0fe99f7223..00bacaafea34 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -9,7 +9,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   libXrender,
@@ -51,7 +51,7 @@ let
       libxcomposite
       libxcursor
       libxdamage
-      libXext
+      libxext
       libXi
       libXrandr
       libXrender
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index f68b53e7ed03..7c087892673c 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -96,7 +96,7 @@
   xorgproto,
   libXt,
   libXmu,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -354,7 +354,7 @@ stdenv.mkDerivation (
       xorgproto
       libXt
       libXmu
-      libXext.dev
+      libxext.dev
       libxdmcp
       libXinerama
       libXrandr.dev
diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index 6b9f79468b36..68c978b8d912 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -17,7 +17,7 @@
   fribidi,
   x11Support ? true,
   libx11,
-  libXext,
+  libxext,
   libGLU,
   libGL,
   xineramaSupport ? true,
@@ -147,7 +147,7 @@ stdenv.mkDerivation {
   ++ lib.optional fribidiSupport fribidi
   ++ lib.optionals x11Support [
     libx11
-    libXext
+    libxext
     libGLU
     libGL
   ]
diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index b38ae721ab4d..9253f6b37ba1 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -6,7 +6,7 @@
   ffmpeg,
   libjack2,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   qtx11extras,
   libXfixes,
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     ffmpeg
     libjack2
     libx11
-    libXext
+    libxext
     libXfixes
     libXinerama
     libGLU
diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
index 9f449a03e065..27fb4e4b87e7 100644
--- a/pkgs/applications/video/vdr/xineliboutput/default.nix
+++ b/pkgs/applications/video/vdr/xineliboutput/default.nix
@@ -11,7 +11,7 @@
   libglvnd,
   libGLU,
   libx11,
-  libXext,
+  libxext,
   libXrender,
   libXrandr,
   ffmpeg,
@@ -71,7 +71,7 @@ let
       libglvnd
       libGLU
       libvdpau
-      libXext
+      libxext
       libXrandr
       libXrender
       libx11
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index f832c82ab327..0947551a9a7b 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -12,7 +12,7 @@
   libxml2,
   libx11,
   xorgproto,
-  libXext,
+  libxext,
   libxcursor,
   libXfixes,
   libXmu,
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     xorgproto
     libx11
-    libXext
+    libxext
     libxcursor
     libcap
     glib
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
index a0a1419b439e..5a212867b23f 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
@@ -5,7 +5,7 @@
   lib,
   pam,
   libxslt,
-  libXext,
+  libxext,
   libxcursor,
   libXmu,
   glib,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     dbus
     libxslt
-    libXext
+    libxext
     libxcursor
     pam
     libXmu
diff --git a/pkgs/applications/window-managers/evilwm/default.nix b/pkgs/applications/window-managers/evilwm/default.nix
index 298d5d3fd524..58e414b278a5 100644
--- a/pkgs/applications/window-managers/evilwm/default.nix
+++ b/pkgs/applications/window-managers/evilwm/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   libXrender,
   xorgproto,
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXrandr
     libXrender
     xorgproto
diff --git a/pkgs/applications/window-managers/ion-3/default.nix b/pkgs/applications/window-managers/ion-3/default.nix
index f4142a4157e4..2ecbea730741 100644
--- a/pkgs/applications/window-managers/ion-3/default.nix
+++ b/pkgs/applications/window-managers/ion-3/default.nix
@@ -8,7 +8,7 @@
   libice,
   libsm,
   libx11,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     libice
     libsm
     libx11
-    libXext
+    libxext
     lua
     gettext
     groff
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index cbcffa77d5ff..a833c10f7531 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -11,7 +11,7 @@
   libx11,
   libxau,
   libxdmcp,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libXmu,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     libx11
     libxau
     libxdmcp
-    libXext
+    libxext
     libXft
     libXinerama
     libXmu
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index d49e14163fad..41edeba5a869 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -21,7 +21,7 @@
   libx11,
   libxcomposite,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXrandr,
   libdrm,
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
           libx11
           libxcomposite
           libxdamage
-          libXext
+          libxext
           libXfixes
           libXrandr
           libdrm
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index f91afd8daf53..c6a09f56f360 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -11,7 +11,7 @@
   libGLU,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXinerama,
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     libGLU
     libx11
     libxcursor
-    libXext
+    libxext
     libXfixes
     libXi
     libXinerama
diff --git a/pkgs/by-name/_9/_9menu/package.nix b/pkgs/by-name/_9/_9menu/package.nix
index d43ee12de730..7e29940cca1e 100644
--- a/pkgs/by-name/_9/_9menu/package.nix
+++ b/pkgs/by-name/_9/_9menu/package.nix
@@ -7,7 +7,7 @@
   meson,
   ninja,
   libx11,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXext
+    libxext
   ];
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index 9bd1550dfc28..f6bd3ba94a7b 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -12,7 +12,7 @@
   godot3-headless,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libXrandr,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxcursor
-    libXext
+    libxext
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index 8bf1876535ab..9becde3bf4d3 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -6,7 +6,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libXrandr,
@@ -39,7 +39,7 @@ buildGoModule rec {
     libGL
     libx11
     libxcursor
-    libXext
+    libxext
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
index 737479269356..195dad880243 100644
--- a/pkgs/by-name/ad/adlplug/package.nix
+++ b/pkgs/by-name/ad/adlplug/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXext,
+  libxext,
   libxcursor,
 
   # Enabling JACK requires a JACK server at runtime, no fallback mechanism
@@ -98,7 +98,7 @@ stdenv.mkDerivation {
     libx11
     libXrandr
     libXinerama
-    libXext
+    libxext
     libxcursor
   ]
   ++ lib.optionals withJack [ libjack2 ];
diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index 6ffa363f5882..7da71c2e3aca 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -16,7 +16,7 @@
   SDL2_mixer,
   libopenmpt,
   libXrandr,
-  libXext,
+  libxext,
   libXfixes,
   libxcursor,
   libXi,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libopenmpt
     SDL2
     libXrandr
-    libXext
+    libxext
     libXfixes
     libxcursor
     libXi
diff --git a/pkgs/by-name/ap/applewin/package.nix b/pkgs/by-name/ap/applewin/package.nix
index 5b7ff8f21c7a..2ee654c6b34c 100644
--- a/pkgs/by-name/ap/applewin/package.nix
+++ b/pkgs/by-name/ap/applewin/package.nix
@@ -25,7 +25,7 @@
   libsysprof-capture,
   lerc,
   libx11,
-  libXext,
+  libxext,
   qt6Packages,
   qt6,
   enableQt6 ? true,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libwebp
     libpng
     libx11
-    libXext
+    libxext
   ]
   ++ lib.optionals enableQt6 [
     qt6Packages.qtbase
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index ba366abe9a84..c09f93636af6 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -8,7 +8,7 @@
   libXrandr,
   libXinerama,
   libXrender,
-  libXext,
+  libxext,
   libtiff,
   libjpeg,
   libpng,
@@ -140,7 +140,7 @@ stdenv.mkDerivation rec {
     libXxf86vm
     libXrandr
     libXinerama
-    libXext
+    libxext
     libXrender
     libXScrnSaver
     libxdmcp
diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
index b77954232492..97c6fb2bb25f 100644
--- a/pkgs/by-name/ar/arrow/package.nix
+++ b/pkgs/by-name/ar/arrow/package.nix
@@ -8,7 +8,7 @@
   libpulseaudio,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   udev,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libx11
     libxcursor
-    libXext
+    libxext
     libXi
     libXrandr
     udev
diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 38b4e27317e4..26eaf55ebc5c 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -19,7 +19,7 @@
   libwebp,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXxf86vm,
   libxcb,
@@ -89,7 +89,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libwebp
     libx11
     libxcursor
-    libXext
+    libxext
     libXi
     libXxf86vm
     libxcb
diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 4ee60200e011..99855e5f469e 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -21,7 +21,7 @@
   libxml2,
   libXtst,
   libXi,
-  libXext,
+  libxext,
   gnome,
   systemdLibs,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
@@ -60,8 +60,8 @@ stdenv.mkDerivation rec {
     # at-spi2-core can be build without X support, but due it is a client-side library, GUI-less usage is a very rare case
     libXtst
     libXi
-    # libXext is a transitive dependency of libXi
-    libXext
+    # libxext is a transitive dependency of libXi
+    libxext
   ]
   ++ lib.optionals systemdSupport [
     # libsystemd is a needed for dbus-broker support
diff --git a/pkgs/by-name/at/ataripp/package.nix b/pkgs/by-name/at/ataripp/package.nix
index 8c0d8e909163..fde9cae8f43a 100644
--- a/pkgs/by-name/at/ataripp/package.nix
+++ b/pkgs/by-name/at/ataripp/package.nix
@@ -8,7 +8,7 @@
   libice,
   libsm,
   libx11,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    libXext
+    libxext
   ];
 
   postFixup = ''
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index 1e1f4c1956a1..192f1c482e7b 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -9,7 +9,7 @@
   libsm,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   liberation_ttf,
@@ -87,7 +87,7 @@ stdenvNoCC.mkDerivation (
         substituteInPlace src/Avalonia.X11/XLib.cs \
           --replace-fail '"libX11.so.6"' '"${lib.getLib libx11}/lib/libX11.so.6"' \
           --replace-fail '"libXrandr.so.2"' '"${lib.getLib libXrandr}/lib/libXrandr.so.2"' \
-          --replace-fail '"libXext.so.6"' '"${lib.getLib libXext}/lib/libXext.so.6"' \
+          --replace-fail '"libXext.so.6"' '"${lib.getLib libxext}/lib/libXext.so.6"' \
           --replace-fail '"libXi.so.6"' '"${lib.getLib libXi}/lib/libXi.so.6"' \
           --replace-fail '"libXcursor.so.1"' '"${lib.getLib libxcursor}/lib/libXcursor.so.1"'
 
diff --git a/pkgs/by-name/av/avidemux/package.nix b/pkgs/by-name/av/avidemux/package.nix
index de00a6caac59..8257e6696dca 100644
--- a/pkgs/by-name/av/avidemux/package.nix
+++ b/pkgs/by-name/av/avidemux/package.nix
@@ -16,7 +16,7 @@
   fontconfig,
   fribidi,
   makeWrapper,
-  libXext,
+  libxext,
   libGLU,
   alsa-lib,
   withX265 ? true,
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     alsa-lib
-    libXext
+    libxext
     libGLU
   ]
   ++ lib.optional withX264 x264
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       wrapWith =
         makeWrapper: filename:
-        "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libXext}/lib";
+        "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libxext}/lib";
       wrapQtApp = wrapWith "wrapQtApp";
       wrapProgram = wrapWith "wrapProgram";
     in
diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
index 860c878bf349..da3094160309 100644
--- a/pkgs/by-name/az/azpainter/package.nix
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -10,7 +10,7 @@
   libiconv,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   freetype,
   fontconfig,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxcursor
-    libXext
+    libxext
     libXi
     freetype
     fontconfig
diff --git a/pkgs/by-name/ba/baudline/package.nix b/pkgs/by-name/ba/baudline/package.nix
index 68fb8f20669c..6afbb33538a8 100644
--- a/pkgs/by-name/ba/baudline/package.nix
+++ b/pkgs/by-name/ba/baudline/package.nix
@@ -5,7 +5,7 @@
   libXmu,
   libXt,
   libx11,
-  libXext,
+  libxext,
   libXxf86vm,
   libjack2,
   makeWrapper,
@@ -16,7 +16,7 @@ let
     libXmu
     libXt
     libx11
-    libXext
+    libxext
     libXxf86vm
     libjack2
   ];
diff --git a/pkgs/by-name/be/berry/package.nix b/pkgs/by-name/be/berry/package.nix
index f96557016086..dc0e86a7d428 100644
--- a/pkgs/by-name/be/berry/package.nix
+++ b/pkgs/by-name/be/berry/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   makeDesktopItem,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXft
     libXinerama
     fontconfig
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index ba8ee650bf24..57af6305783d 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -16,7 +16,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXext,
+  libxext,
   libxcursor,
   libXScrnSaver,
   libGL,
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXrandr
     libXinerama
-    libXext
+    libxext
     libxcursor
     libXScrnSaver
     curl
@@ -148,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       libx11
       libXrandr
       libXinerama
-      libXext
+      libxext
       libxcursor
       libXScrnSaver
     ]
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index a645a9705e5d..071d30213483 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -29,7 +29,7 @@
   libGL,
   libGLU,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXrender,
   libXxf86vm,
@@ -281,7 +281,7 @@ stdenv'.mkDerivation (finalAttrs: {
         libGL
         libGLU
         libx11
-        libXext
+        libxext
         libXi
         libXrender
         libXxf86vm
diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index 465935351b39..a6a705cf1f97 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -12,7 +12,7 @@
   libXrandr,
   xinput,
   libXi,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     xinput
     libXi
-    libXext
+    libxext
   ];
 
   postFixup = ''
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 0326efd60dca..afa613a450e2 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -26,7 +26,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -117,7 +117,7 @@ let
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/br/bristol/package.nix b/pkgs/by-name/br/bristol/package.nix
index 6ccda1e64f9b..c805e8465906 100644
--- a/pkgs/by-name/br/bristol/package.nix
+++ b/pkgs/by-name/br/bristol/package.nix
@@ -6,7 +6,7 @@
   libjack2,
   pkg-config,
   libx11,
-  libXext,
+  libxext,
   xorgproto,
   libpulseaudio,
   copyDesktopItems,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     libjack2
     libpulseaudio
     libx11
-    libXext
+    libxext
     xorgproto
   ];
 
diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 73120b1031aa..66319571eb38 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -15,7 +15,7 @@
   pixman,
   zlib,
   x11Support ? !stdenv.hostPlatform.isDarwin || true,
-  libXext,
+  libxext,
   libXrender,
   gobjectSupport ? true,
   glib,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (
       zlib
     ]
     ++ optionals x11Support [
-      libXext
+      libxext
       libXrender
     ]
     ++ optionals xcbSupport [ libxcb ]
diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index b7a5fa277b10..6810f9535943 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -11,7 +11,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXrandr,
   libarchive,
   libjack2,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     libxcursor
-    libXext
+    libxext
     libXrandr
     libarchive
     liblo
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 74c1817f8c2f..c95f0b419b20 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -8,7 +8,7 @@
   perl,
   libXinerama,
   libXt,
-  libXext,
+  libxext,
   libtirpc,
   motif,
   libXft,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXinerama
     libXt
-    libXext
+    libxext
     libtirpc
     motif
     libXft
diff --git a/pkgs/by-name/ch/chiptrack/package.nix b/pkgs/by-name/ch/chiptrack/package.nix
index 3f31c9a718c8..3ce5d0137325 100644
--- a/pkgs/by-name/ch/chiptrack/package.nix
+++ b/pkgs/by-name/ch/chiptrack/package.nix
@@ -20,7 +20,7 @@
   libxkbcommon,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   makeWrapper,
@@ -116,7 +116,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
             libxkbcommon
             libx11
             libxcursor
-            libXext
+            libxext
             libXrandr
             libXi
             wayland
diff --git a/pkgs/by-name/ch/chow-kick/package.nix b/pkgs/by-name/ch/chow-kick/package.nix
index fbad05555183..61665cf08624 100644
--- a/pkgs/by-name/ch/chow-kick/package.nix
+++ b/pkgs/by-name/ch/chow-kick/package.nix
@@ -8,7 +8,7 @@
   lib,
   libGL,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libjack2,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libGL
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libjack2
diff --git a/pkgs/by-name/ch/chow-phaser/package.nix b/pkgs/by-name/ch/chow-phaser/package.nix
index 1c9629bbc1a2..9984c142abf0 100644
--- a/pkgs/by-name/ch/chow-phaser/package.nix
+++ b/pkgs/by-name/ch/chow-phaser/package.nix
@@ -14,7 +14,7 @@
   libGL,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index a549100a8a0f..80e63086325d 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -13,7 +13,7 @@
   libGL,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/ci/cinelerra/package.nix b/pkgs/by-name/ci/cinelerra/package.nix
index a5a228bcced9..e7c010260fe2 100644
--- a/pkgs/by-name/ci/cinelerra/package.nix
+++ b/pkgs/by-name/ci/cinelerra/package.nix
@@ -25,7 +25,7 @@
   x264,
   gettext,
   openexr,
-  libXext,
+  libxext,
   libXxf86vm,
   libXv,
   libXi,
@@ -96,7 +96,7 @@ stdenv.mkDerivation {
     x264
     gettext
     openexr
-    libXext
+    libxext
     libXxf86vm
     libXv
     libXi
diff --git a/pkgs/by-name/cl/clightd/package.nix b/pkgs/by-name/cl/clightd/package.nix
index b135c8e0a661..5d3d627a2ed7 100644
--- a/pkgs/by-name/cl/clightd/package.nix
+++ b/pkgs/by-name/cl/clightd/package.nix
@@ -18,7 +18,7 @@
   enableDdc ? true,
   ddcutil,
   enableDpms ? true,
-  libXext,
+  libxext,
   enableGamma ? true,
   libdrm,
   libXrandr,
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpthread-stubs
   ]
   ++ lib.optionals enableDdc [ ddcutil ]
-  ++ lib.optionals enableDpms [ libXext ]
+  ++ lib.optionals enableDpms [ libxext ]
   ++ lib.optionals enableGamma [ libXrandr ]
   ++ lib.optionals (enableDpms || enableGamma || enableScreen) [
     libdrm
diff --git a/pkgs/by-name/cl/clipqr/package.nix b/pkgs/by-name/cl/clipqr/package.nix
index 08fd15248f39..1b8a8a0818bc 100644
--- a/pkgs/by-name/cl/clipqr/package.nix
+++ b/pkgs/by-name/cl/clipqr/package.nix
@@ -6,7 +6,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libXrandr,
@@ -39,7 +39,7 @@ buildGoModule rec {
     libGL
     libx11
     libxcursor
-    libXext
+    libxext
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 11bb3785a5a2..34e7c22e772d 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -9,7 +9,7 @@
   dbus,
   libGL,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libxkbcommon,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libGL
     libxcursor
-    libXext
+    libxext
     libXi
     libXinerama
     libxkbcommon
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index 99bf09fafdbe..d1ec6082a63a 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -6,7 +6,7 @@
   libGLU,
   libGL,
   libx11,
-  libXext,
+  libxext,
   libXfixes,
   libxdamage,
   libxcomposite,
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
     libx11
     libGL
     libGLU
-    libXext
+    libxext
     libXfixes
     libxdamage
     libxcomposite
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index 003df3512169..96caa2586f95 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/da/darcnes/package.nix b/pkgs/by-name/da/darcnes/package.nix
index 893552456ab8..af126c236ca6 100644
--- a/pkgs/by-name/da/darcnes/package.nix
+++ b/pkgs/by-name/da/darcnes/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libXt,
-  libXext,
+  libxext,
   libxaw,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libXt
-    libXext
+    libxext
     libxaw
   ];
   installPhase = "install -Dt $out/bin darcnes";
diff --git a/pkgs/by-name/da/darktile/package.nix b/pkgs/by-name/da/darktile/package.nix
index 1c669200a262..e86f15b2492d 100644
--- a/pkgs/by-name/da/darktile/package.nix
+++ b/pkgs/by-name/da/darktile/package.nix
@@ -7,7 +7,7 @@
   libXrandr,
   libXinerama,
   libXi,
-  libXext,
+  libxext,
   libXxf86vm,
   libGL,
   nixosTests,
@@ -35,7 +35,7 @@ buildGoModule rec {
     libXrandr
     libXinerama
     libXi
-    libXext
+    libxext
     libXxf86vm
     libGL
   ];
diff --git a/pkgs/by-name/de/delayarchitect/package.nix b/pkgs/by-name/de/delayarchitect/package.nix
index 1b099090713e..d13028d7d78c 100644
--- a/pkgs/by-name/de/delayarchitect/package.nix
+++ b/pkgs/by-name/de/delayarchitect/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libGL,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   libXinerama,
   libxcursor,
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libGL
     libx11
-    libXext
+    libxext
     libXrandr
     libXinerama
     libxcursor
diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
index f3a8be7e097e..03e6a9167c11 100644
--- a/pkgs/by-name/de/dexed/package.nix
+++ b/pkgs/by-name/de/dexed/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXext,
+  libxext,
   libxcursor,
   freetype,
   alsa-lib,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXext
+    libxext
     libxcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/di/diopser/package.nix b/pkgs/by-name/di/diopser/package.nix
index e073343c5b5b..ade8ae19d28a 100644
--- a/pkgs/by-name/di/diopser/package.nix
+++ b/pkgs/by-name/di/diopser/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXext,
+  libxext,
   libxcursor,
 }:
 
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
     libx11
     libXrandr
     libXinerama
-    libXext
+    libxext
     libxcursor
   ];
 
diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index f9d27127503a..afb07bf88757 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -8,7 +8,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXrender,
   meson,
   ninja,
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     libGL
     libx11
     libxcursor
-    libXext
+    libxext
     libXrender
   ];
 
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index de7b8e9790a5..c305f712deec 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -18,7 +18,7 @@
   libGLU,
   libsm,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXxf86vm,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libsm
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 1243a9a420d9..db018ac33d34 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -40,7 +40,7 @@
   alsa-lib,
   bluez,
   libGL,
-  libXext,
+  libxext,
   libXrandr,
   libevdev,
   udev,
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     bluez
     libGL
-    libXext
+    libxext
     libXrandr
     libevdev
     # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
diff --git a/pkgs/by-name/dr/dreamchess/package.nix b/pkgs/by-name/dr/dreamchess/package.nix
index dca3b4a027d8..5842d7894c0b 100644
--- a/pkgs/by-name/dr/dreamchess/package.nix
+++ b/pkgs/by-name/dr/dreamchess/package.nix
@@ -14,7 +14,7 @@
   glew,
   freetype,
   libsm,
-  libXext,
+  libxext,
   libGL,
   libGLU,
   libx11,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     glew
     freetype
     libsm
-    libXext
+    libxext
     libGL
     libGLU
     libxcb
diff --git a/pkgs/by-name/dr/drumgizmo/package.nix b/pkgs/by-name/dr/drumgizmo/package.nix
index 7830ffcdeb6f..cee0419ad314 100644
--- a/pkgs/by-name/dr/drumgizmo/package.nix
+++ b/pkgs/by-name/dr/drumgizmo/package.nix
@@ -7,7 +7,7 @@
   expat,
   glib,
   libjack2,
-  libXext,
+  libxext,
   libx11,
   libpng,
   libpthread-stubs,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     expat
     glib
     libjack2
-    libXext
+    libxext
     libx11
     libpng
     libpthread-stubs
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 705e0b253353..fc7239e4378b 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -8,7 +8,7 @@
   libsm,
   libxcomposite,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXft,
   libXinerama,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxcomposite
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXft
     libXinerama
diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
index a96c417094de..d614820614fa 100644
--- a/pkgs/by-name/ea/eaglemode/package.nix
+++ b/pkgs/by-name/ea/eaglemode/package.nix
@@ -13,7 +13,7 @@
   librsvg,
   glib,
   gtk3,
-  libXext,
+  libxext,
   libXxf86vm,
   poppler,
   vlc,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libXxf86vm
-    libXext
+    libxext
     poppler
     vlc
     ghostscript
diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index 1e1ab546d5bd..f52f5dba09bf 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -21,7 +21,7 @@
   libsysprof-capture,
   libvorbis,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libxmp,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libxcursor
-    libXext
+    libxext
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
index 9d1ee50aa8fc..047e65dbeadc 100644
--- a/pkgs/by-name/eu/eudic/package.nix
+++ b/pkgs/by-name/eu/eudic/package.nix
@@ -9,7 +9,7 @@
   libnotify,
   libx11,
   libXScrnSaver,
-  libXext,
+  libxext,
   libXtst,
   libuuid,
   libsecret,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     libx11
     libXScrnSaver
-    libXext
+    libxext
     libXtst
     libuuid
     libsecret
diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index e02452fbdf49..5fd3c1af1e4c 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -12,7 +12,7 @@
   sfml_2,
   libXi,
   libXmu,
-  libXext,
+  libxext,
   libXt,
   libsm,
   libice,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     sfml_2
     libXi
     libXmu
-    libXext
+    libxext
     libXt
     libsm
     libice
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 40a6e4acc663..a58dadc89ad6 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -8,7 +8,7 @@
   libsm,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libXrandr,
@@ -246,7 +246,7 @@ let
         libsm
         libx11
         libxcursor
-        libXext
+        libxext
         libXi
         libXinerama
         libXrandr
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index f8d778e76810..3aa053973db2 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -25,7 +25,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -100,7 +100,7 @@ let
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/fi/filtr/package.nix b/pkgs/by-name/fi/filtr/package.nix
index b5d7cabf3377..d7584971a6e5 100644
--- a/pkgs/by-name/fi/filtr/package.nix
+++ b/pkgs/by-name/fi/filtr/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/fi/find-cursor/package.nix b/pkgs/by-name/fi/find-cursor/package.nix
index 55dd8ea134a8..f1c899c3b66e 100644
--- a/pkgs/by-name/fi/find-cursor/package.nix
+++ b/pkgs/by-name/fi/find-cursor/package.nix
@@ -6,7 +6,7 @@
   libxdamage,
   libXrender,
   libxcomposite,
-  libXext,
+  libxext,
   installShellFiles,
   git,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libXrender
     libxcomposite
-    libXext
+    libxext
   ];
   preInstall = "mkdir -p $out/share/man/man1";
   installFlags = [ "PREFIX=${placeholder "out"}" ];
diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index 772bad1a63a7..585f8dd326d7 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXext,
+  libxext,
   libxcursor,
   freetype,
   alsa-lib,
@@ -72,7 +72,7 @@ let
     libx11
     libXrandr
     libXinerama
-    libXext
+    libxext
     libxcursor
   ];
 in
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index e3436553097b..9fc36f07778d 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -15,7 +15,7 @@
   libunwind,
   libx11,
   xorgproto,
-  libXext,
+  libxext,
   libXi,
   libXmu,
   libXt,
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     libunwind
     libx11
     xorgproto
-    libXext
+    libxext
     libXi
     libXmu
     libXt
diff --git a/pkgs/by-name/fl/fltk_1_3/package.nix b/pkgs/by-name/fl/fltk_1_3/package.nix
index 6316cd87497c..d1f987b05e94 100644
--- a/pkgs/by-name/fl/fltk_1_3/package.nix
+++ b/pkgs/by-name/fl/fltk_1_3/package.nix
@@ -10,7 +10,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   libXfixes,
   libxcursor,
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withXorg [
     libx11
-    libXext
+    libxext
     libXinerama
     libXfixes
     libxcursor
diff --git a/pkgs/by-name/fl/fltk_1_4/package.nix b/pkgs/by-name/fl/fltk_1_4/package.nix
index 56ba4fb49545..4ffa378b35f0 100644
--- a/pkgs/by-name/fl/fltk_1_4/package.nix
+++ b/pkgs/by-name/fl/fltk_1_4/package.nix
@@ -10,7 +10,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   libXfixes,
   libxcursor,
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withXorg [
     libx11
-    libXext
+    libxext
     libXinerama
     libXfixes
     libxcursor
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index 9f4f74085a5a..87c992b60031 100644
--- a/pkgs/by-name/fl/fluxbox/package.nix
+++ b/pkgs/by-name/fl/fluxbox/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   freetype,
   fribidi,
-  libXext,
+  libxext,
   libXft,
   libXpm,
   libXrandr,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     freetype
     fribidi
-    libXext
+    libxext
     libXft
     libXpm
     libXrandr
diff --git a/pkgs/by-name/fo/fox/package.nix b/pkgs/by-name/fo/fox/package.nix
index b4c685b74dba..4c50d8f77669 100644
--- a/pkgs/by-name/fo/fox/package.nix
+++ b/pkgs/by-name/fo/fox/package.nix
@@ -9,7 +9,7 @@
   bzip2,
   mesa_glu,
   libxcursor,
-  libXext,
+  libxext,
   libXrandr,
   libXft,
   cups,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     bzip2
     mesa_glu
     libxcursor
-    libXext
+    libxext
     libXrandr
     libXft
   ]
diff --git a/pkgs/by-name/fo/fox_1_6/package.nix b/pkgs/by-name/fo/fox_1_6/package.nix
index dbd65ef0fbbd..5685f05a1eee 100644
--- a/pkgs/by-name/fo/fox_1_6/package.nix
+++ b/pkgs/by-name/fo/fox_1_6/package.nix
@@ -11,7 +11,7 @@
   libXrandr,
   libGLU,
   libGL,
-  libXext,
+  libxext,
   libXft,
   libXfixes,
   mesa,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     bzip2
     libxcursor
     libXrandr
-    libXext
+    libxext
     libXft
     libGLU
     libGL
diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
index 2cae594a39a6..6116699ef714 100644
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ b/pkgs/by-name/fo/foxotron/package.nix
@@ -13,7 +13,7 @@
   libXinerama,
   libxcursor,
   libXi,
-  libXext,
+  libxext,
   libGLU,
   alsa-lib,
   fontconfig,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libxcursor
     libXi
-    libXext
+    libxext
     alsa-lib
     fontconfig
     libGLU
diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 028bb23b892a..84f48f3f2f1f 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libice,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   libXxf86vm,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libice
-    libXext
+    libxext
     libXi
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 73f16e2b915a..44ae53aed972 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -23,7 +23,7 @@
   libxcursor,
   libxdamage,
   libxdmcp,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libXrandr,
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxdmcp
-    libXext
+    libxext
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
index 2c8554fc3792..e9d07e87e394 100644
--- a/pkgs/by-name/ga/gate12/package.nix
+++ b/pkgs/by-name/ga/gate12/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/ge/geant4/package.nix b/pkgs/by-name/ge/geant4/package.nix
index 9b40203e7cb8..acec7a602a47 100644
--- a/pkgs/by-name/ge/geant4/package.nix
+++ b/pkgs/by-name/ge/geant4/package.nix
@@ -12,7 +12,7 @@
   libGLU,
   libGLX,
   libx11,
-  libXext,
+  libxext,
   libXmu,
   libXpm,
   motif,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optionals enableOpenGLX11 [
       libGLU
-      libXext
+      libxext
       libXmu
     ]
     ++ lib.optionals enableInventor [
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 1cfe08fb9dd7..5e8f24ed50a1 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -22,7 +22,7 @@
   # For glewinfo
   libXmu,
   libXi,
-  libXext,
+  libxext,
 }:
 
 let
@@ -34,7 +34,7 @@ let
     libxkbcommon
     libXmu
     libXi
-    libXext
+    libxext
     libGL
     libXrender
     fontconfig
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 040f33644c97..92b92c9bb953 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -31,7 +31,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -111,7 +111,7 @@ let
       curlWithGnuTls
       udev
       libx11
-      libXext
+      libxext
       libxcursor
       libXi
       libxcb
diff --git a/pkgs/by-name/gl/gl-gsync-demo/package.nix b/pkgs/by-name/gl/gl-gsync-demo/package.nix
index a246f1acf11f..b1cd39c7faa8 100644
--- a/pkgs/by-name/gl/gl-gsync-demo/package.nix
+++ b/pkgs/by-name/gl/gl-gsync-demo/package.nix
@@ -4,7 +4,7 @@
   libx11,
   libglut,
   glew,
-  libXext,
+  libxext,
   linuxPackages,
   lib,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     libglut
     glew
     libXNVCtrl
-    libXext
+    libxext
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index 56b5f34cf84b..1cb619a36003 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -13,7 +13,7 @@
   gtk3,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   libXrender,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
         gtk3
         libx11
         libxcursor
-        libXext
+        libxext
         libXi
         libXrandr
         libXrender
diff --git a/pkgs/by-name/gl/glava/package.nix b/pkgs/by-name/gl/glava/package.nix
index c564ca63b11e..77f1669dac6d 100644
--- a/pkgs/by-name/gl/glava/package.nix
+++ b/pkgs/by-name/gl/glava/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   libGL,
   libx11,
-  libXext,
+  libxext,
   python3,
   libXrandr,
   libXrender,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXrandr
     libXrender
     libpulseaudio
diff --git a/pkgs/by-name/gl/gle/package.nix b/pkgs/by-name/gl/gle/package.nix
index 54519f7a4796..eed8f87bcb2a 100644
--- a/pkgs/by-name/gl/gle/package.nix
+++ b/pkgs/by-name/gl/gle/package.nix
@@ -8,7 +8,7 @@
   libXt,
   libXmu,
   libXi,
-  libXext,
+  libxext,
   libGL,
   libGLU,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     libXt
     libXmu
     libXi
-    libXext
+    libxext
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gl/glew/package.nix b/pkgs/by-name/gl/glew/package.nix
index 5efd402f1f02..2d8751fd64d6 100644
--- a/pkgs/by-name/gl/glew/package.nix
+++ b/pkgs/by-name/gl/glew/package.nix
@@ -7,7 +7,7 @@
   libGLU,
   libXmu,
   libXi,
-  libXext,
+  libxext,
   enableEGL ? (!stdenv.hostPlatform.isDarwin),
   testers,
   mesa,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libXmu
     libXi
-    libXext
+    libxext
   ];
   propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
 
diff --git a/pkgs/by-name/gl/glew_1_10/package.nix b/pkgs/by-name/gl/glew_1_10/package.nix
index 9a9489e1065c..72fe881ac853 100644
--- a/pkgs/by-name/gl/glew_1_10/package.nix
+++ b/pkgs/by-name/gl/glew_1_10/package.nix
@@ -5,7 +5,7 @@
   libGLU,
   libXmu,
   libXi,
-  libXext,
+  libxext,
   testers,
   mesa,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libXmu
     libXi
-    libXext
+    libxext
   ];
   propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
 
diff --git a/pkgs/by-name/gl/glfw2/package.nix b/pkgs/by-name/gl/glfw2/package.nix
index 0a649e532816..fb59752adba1 100644
--- a/pkgs/by-name/gl/glfw2/package.nix
+++ b/pkgs/by-name/gl/glfw2/package.nix
@@ -5,7 +5,7 @@
   libGLU,
   libGL,
   libx11,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     libx11
-    libXext
+    libxext
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 736b3e04de1e..ec2737b17575 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libx11,
   libXi,
-  libXext,
+  libxext,
   libXxf86vm,
   fixDarwinDylibNames,
   wayland,
@@ -65,7 +65,7 @@ stdenv.mkDerivation {
     libXinerama
     libxcursor
     libXi
-    libXext
+    libxext
     libXxf86vm
   ];
 
diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index be34bb7832ca..e6b7ae61f257 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -10,7 +10,7 @@
   libXinerama,
   libxcursor,
   libXi,
-  libXext,
+  libxext,
   libGLU,
   ffmpeg_7,
   ncurses,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libxcursor
     libXi
-    libXext
+    libxext
     libGLU
     ncurses
     ffmpeg_7
diff --git a/pkgs/by-name/gl/glui/package.nix b/pkgs/by-name/gl/glui/package.nix
index 04e32e2cf110..b1230061975b 100644
--- a/pkgs/by-name/gl/glui/package.nix
+++ b/pkgs/by-name/gl/glui/package.nix
@@ -6,7 +6,7 @@
   libGL,
   libGLU,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXmu,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     libXmu
-    libXext
+    libxext
     libx11
     libXi
   ];
diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index 8ae8094a46a6..02d74a40179b 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -16,7 +16,7 @@
   graphicsmagick,
   jq,
   libx11,
-  libXext,
+  libxext,
   libjpeg,
   libpng,
   libtiff,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftw
     graphicsmagick
     libx11
-    libXext
+    libxext
     libjpeg
     libpng
     libtiff
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 7432bdfb3403..565c5e6eb764 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -30,7 +30,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libxkbcommon,
@@ -140,7 +140,7 @@ let
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libxkbcommon
diff --git a/pkgs/by-name/go/gorilla-bin/package.nix b/pkgs/by-name/go/gorilla-bin/package.nix
index 6be51417bfd1..7e8def209314 100644
--- a/pkgs/by-name/go/gorilla-bin/package.nix
+++ b/pkgs/by-name/go/gorilla-bin/package.nix
@@ -10,7 +10,7 @@
   fontconfig,
   libXrender,
   libXScrnSaver,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
         fontconfig
         libXrender
         libXScrnSaver
-        libXext
+        libxext
       ];
     in
     ''
diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 360d18767ad7..8d59ff686e07 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -22,7 +22,7 @@
   libXt,
   libXpm,
   libxaw,
-  libXext,
+  libxext,
   gobject-introspection,
   pango,
   gdk-pixbuf,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     libx11
     libxaw
-    libXext
+    libxext
     libXpm
     libXt
     pango
diff --git a/pkgs/by-name/gu/gummy/package.nix b/pkgs/by-name/gu/gummy/package.nix
index 0b5ba1a633b3..9bd5b6abb824 100644
--- a/pkgs/by-name/gu/gummy/package.nix
+++ b/pkgs/by-name/gu/gummy/package.nix
@@ -5,7 +5,7 @@
   testers,
   cmake,
   libx11,
-  libXext,
+  libxext,
   sdbus-cpp,
   udev,
   libxcb-image,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     ddcutil
     fmt
     libx11
-    libXext
+    libxext
     nlohmann_json
     sdbus-cpp
     spdlog
diff --git a/pkgs/by-name/gv/gv/package.nix b/pkgs/by-name/gv/gv/package.nix
index 5efb38dbda01..ba93f4ac7d45 100644
--- a/pkgs/by-name/gv/gv/package.nix
+++ b/pkgs/by-name/gv/gv/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  libXext,
+  libxext,
   Xaw3d,
   ghostscriptX,
   perl,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    libXext
+    libxext
     Xaw3d
     ghostscriptX
     perl
diff --git a/pkgs/by-name/ha/hackedbox/package.nix b/pkgs/by-name/ha/hackedbox/package.nix
index 173cef50f160..2a6ceeebe81a 100644
--- a/pkgs/by-name/ha/hackedbox/package.nix
+++ b/pkgs/by-name/ha/hackedbox/package.nix
@@ -7,7 +7,7 @@
   fribidi,
   imlib2,
   libx11,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libXpm,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     imlib2
     libx11
-    libXext
+    libxext
     libXft
     libXinerama
     libXpm
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index 7e44b660749a..dddfe645eead 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   python3,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXft,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXft
diff --git a/pkgs/by-name/hi/highlight-pointer/package.nix b/pkgs/by-name/hi/highlight-pointer/package.nix
index c0e2918ec9ef..8a6bcb591d60 100644
--- a/pkgs/by-name/hi/highlight-pointer/package.nix
+++ b/pkgs/by-name/hi/highlight-pointer/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libxi,
   libxfixes,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libxi
     libxfixes
   ];
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index a63dc68f9b60..006f63b4d803 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -8,7 +8,7 @@
   zlib,
   libsm,
   libice,
-  libXext,
+  libxext,
   freetype,
   libXrender,
   fontconfig,
@@ -40,7 +40,7 @@ let
     zlib
     libsm
     libice
-    libXext
+    libxext
     freetype
     libXrender
     fontconfig
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 3c4cbb4c23f8..1e09c94dbec8 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -17,7 +17,7 @@
   libxdamage,
   libXrandr,
   libxcomposite,
-  libXext,
+  libxext,
   libXfixes,
   libXrender,
   libx11,
@@ -57,7 +57,7 @@ let
     libxdamage
     libXrandr
     libxcomposite
-    libXext
+    libxext
     libXfixes
     libxcb
     libXrender
diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index 6916fed544c5..152881e22c37 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -10,7 +10,7 @@
   libGLU,
   libGL,
   libsm,
-  libXext,
+  libxext,
   glibc,
   lua,
   luabind,
@@ -29,7 +29,7 @@ let
     libGLU
     libGL
     libsm
-    libXext
+    libxext
     glibc
     lua
     glfw
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index bce37bd2e442..085412a2b59f 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -20,7 +20,7 @@
   libxcomposite,
   libxdamage,
   libxdmcp,
-  libXext,
+  libxext,
   libXfixes,
   libXft,
   libXinerama,
@@ -77,7 +77,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxdamage
     libxdmcp
-    libXext
+    libxext
     libXfixes
     libXft
     libXinerama
diff --git a/pkgs/by-name/im/imwheel/package.nix b/pkgs/by-name/im/imwheel/package.nix
index 956e89be9769..10418ac8a57d 100644
--- a/pkgs/by-name/im/imwheel/package.nix
+++ b/pkgs/by-name/im/imwheel/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXmu,
   libXt,
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXi
     libXmu
     libXt
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
index d9b36108d320..0d79e113edd8 100644
--- a/pkgs/by-name/in/input-leap/package.nix
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -8,7 +8,7 @@
   libsm,
   libx11,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     avahi'
     libx11
-    libXext
+    libxext
     libXtst
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/in/intel-gpu-tools/package.nix b/pkgs/by-name/in/intel-gpu-tools/package.nix
index af3d19b271c4..bb08bf4a1242 100644
--- a/pkgs/by-name/in/intel-gpu-tools/package.nix
+++ b/pkgs/by-name/in/intel-gpu-tools/package.nix
@@ -28,7 +28,7 @@
   libpciaccess,
   libunwind,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   libXv,
   openssl,
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpciaccess
     libunwind
     libx11
-    libXext
+    libxext
     libXrandr
     libXv
     openssl
diff --git a/pkgs/by-name/in/intel-vaapi-driver/package.nix b/pkgs/by-name/in/intel-vaapi-driver/package.nix
index 35385b616bb4..b461933e2d85 100644
--- a/pkgs/by-name/in/intel-vaapi-driver/package.nix
+++ b/pkgs/by-name/in/intel-vaapi-driver/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libGL,
   wayland,
-  libXext,
+  libxext,
   enableHybridCodec ? false,
   vaapi-intel-hybrid,
   enableGui ? true,
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals enableGui [
     libx11
-    libXext
+    libxext
     libGL
     wayland
   ]
diff --git a/pkgs/by-name/je/jed/package.nix b/pkgs/by-name/je/jed/package.nix
index bb04f21a1131..147f823182b9 100644
--- a/pkgs/by-name/je/jed/package.nix
+++ b/pkgs/by-name/je/jed/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   pkg-config,
   gpm,
-  libXext,
+  libxext,
   libXft,
   libXt,
   ncurses5,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     gpm
-    libXext
+    libxext
     libXft
     libXt
     ncurses5
diff --git a/pkgs/by-name/ka/katawa-shoujo/package.nix b/pkgs/by-name/ka/katawa-shoujo/package.nix
index f15d59e247d4..bd6983b525e1 100644
--- a/pkgs/by-name/ka/katawa-shoujo/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo/package.nix
@@ -16,7 +16,7 @@
   libjpeg,
   libpng12,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXmu,
   runtimeShell,
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXext
+    libxext
     libXi
     libXmu
     libGL
diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index e33bbbbe447c..6020dd99bec9 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -21,7 +21,7 @@
   xdotool,
   libx11,
   libxcomposite,
-  libXext,
+  libxext,
   libXrandr,
   libXScrnSaver,
   libXtst,
@@ -57,7 +57,7 @@ let
     udev
     libx11
     libxcomposite
-    libXext
+    libxext
     libXrandr
     libXScrnSaver
     libXtst
diff --git a/pkgs/by-name/ke/keybinder3/package.nix b/pkgs/by-name/ke/keybinder3/package.nix
index e084d3fadeb9..52abac25e287 100644
--- a/pkgs/by-name/ke/keybinder3/package.nix
+++ b/pkgs/by-name/ke/keybinder3/package.nix
@@ -12,7 +12,7 @@
   gtk3-x11,
   gtk3' ? (if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3),
   libx11,
-  libXext,
+  libxext,
   libXrender,
   gobject-introspection,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3'
     libx11
-    libXext
+    libxext
     libXrender
   ];
 
diff --git a/pkgs/by-name/ke/keynav/package.nix b/pkgs/by-name/ke/keynav/package.nix
index 78acfe845041..d4f3b027d61e 100644
--- a/pkgs/by-name/ke/keynav/package.nix
+++ b/pkgs/by-name/ke/keynav/package.nix
@@ -7,7 +7,7 @@
   xorgproto,
   libXtst,
   libXi,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   glib,
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     xorgproto
     libXtst
     libXi
-    libXext
+    libxext
     libXinerama
     libXrandr
     glib
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index ed5cb6a0a85e..2f0d3d61226b 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -17,7 +17,7 @@
   libxcursor,
   libxkbcommon,
   libXi,
-  libXext,
+  libxext,
   wayland-protocols,
   wayland,
   xxHash,
@@ -93,7 +93,7 @@ buildPythonApplication rec {
     libxcursor
     libxkbcommon
     libXi
-    libXext
+    libxext
     wayland-protocols
     wayland
     dbus
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index 931004408730..8b18829f1f88 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -12,7 +12,7 @@
   libxcb,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libXrandr,
@@ -29,7 +29,7 @@ let
     libxcb
     libx11
     libxcursor
-    libXext
+    libxext
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ko/koules/package.nix b/pkgs/by-name/ko/koules/package.nix
index 1bd936cecd1a..f289b63cbe45 100644
--- a/pkgs/by-name/ko/koules/package.nix
+++ b/pkgs/by-name/ko/koules/package.nix
@@ -8,7 +8,7 @@
   imake,
   installShellFiles,
   libx11,
-  libXext,
+  libxext,
   makeDesktopItem,
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXext
+    libxext
   ];
 
   # Debian maintains lots of patches for koules. Let's include all of them.
diff --git a/pkgs/by-name/la/larswm/package.nix b/pkgs/by-name/la/larswm/package.nix
index 9e84f7aa3ec4..d0bcf3108027 100644
--- a/pkgs/by-name/la/larswm/package.nix
+++ b/pkgs/by-name/la/larswm/package.nix
@@ -5,7 +5,7 @@
   imake,
   gccmakedep,
   libx11,
-  libXext,
+  libxext,
   libXmu,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXmu
   ];
 
diff --git a/pkgs/by-name/li/libapplewm/package.nix b/pkgs/by-name/li/libapplewm/package.nix
index 9467cc354125..0150a23b88f9 100644
--- a/pkgs/by-name/li/libapplewm/package.nix
+++ b/pkgs/by-name/li/libapplewm/package.nix
@@ -7,7 +7,7 @@
   util-macros,
   xorgproto,
   libx11,
-  libXext,
+  libxext,
   testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorgproto
     libx11
-    libXext
+    libxext
   ];
 
   passthru = {
diff --git a/pkgs/by-name/li/libglvnd/package.nix b/pkgs/by-name/li/libglvnd/package.nix
index 27d6de74d5ca..dafa348a8c2c 100644
--- a/pkgs/by-name/li/libglvnd/package.nix
+++ b/pkgs/by-name/li/libglvnd/package.nix
@@ -8,7 +8,7 @@
   python3,
   addDriverRunpath,
   libx11,
-  libXext,
+  libxext,
   xorgproto,
 }:
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXext
+    libxext
     xorgproto
   ];
 
diff --git a/pkgs/by-name/li/libmatchbox/package.nix b/pkgs/by-name/li/libmatchbox/package.nix
index 2f85d4fd083f..3a0829f7c7db 100644
--- a/pkgs/by-name/li/libmatchbox/package.nix
+++ b/pkgs/by-name/li/libmatchbox/package.nix
@@ -7,7 +7,7 @@
   libjpeg,
   libpng,
   libx11,
-  libXext,
+  libxext,
   libXft,
   pango,
   pkg-config,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libpng
     libx11
-    libXext
+    libxext
     libXft
     pango
   ];
diff --git a/pkgs/by-name/li/libngspice/package.nix b/pkgs/by-name/li/libngspice/package.nix
index 6adca2c57c8c..54f3548d1ebc 100644
--- a/pkgs/by-name/li/libngspice/package.nix
+++ b/pkgs/by-name/li/libngspice/package.nix
@@ -7,7 +7,7 @@
   fftw,
   withNgshared ? true,
   libxaw,
-  libXext,
+  libxext,
   llvmPackages,
   readline,
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!withNgshared) [
     libxaw
-    libXext
+    libxext
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     llvmPackages.openmp
diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index eee184294228..3cf6844260b3 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -8,7 +8,7 @@
   libpthread-stubs,
   libxau,
   libxdmcp,
-  libXext,
+  libxext,
   libvdpau,
   glib,
   libva,
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     libpthread-stubs
     libxau
     libxdmcp
-    libXext
+    libxext
     libvdpau
     glib
     libva
diff --git a/pkgs/by-name/li/libxv/package.nix b/pkgs/by-name/li/libxv/package.nix
index 5cb97b524c0a..2694b2266ed8 100644
--- a/pkgs/by-name/li/libxv/package.nix
+++ b/pkgs/by-name/li/libxv/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   xorgproto,
   libx11,
-  libXext,
+  libxext,
   writeScript,
   testers,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorgproto
     libx11
-    libXext
+    libxext
   ];
 
   configureFlags = lib.optional (
diff --git a/pkgs/by-name/li/libxvmc/package.nix b/pkgs/by-name/li/libxvmc/package.nix
index 68c56cd7a3e0..e651a3e46f4b 100644
--- a/pkgs/by-name/li/libxvmc/package.nix
+++ b/pkgs/by-name/li/libxvmc/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   xorgproto,
   libx11,
-  libXext,
+  libxext,
   libXv,
   writeScript,
   testers,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorgproto
     libx11
-    libXext
+    libxext
     libXv
   ];
 
diff --git a/pkgs/by-name/li/libxxf86dga/package.nix b/pkgs/by-name/li/libxxf86dga/package.nix
index 8b6d0e583627..20fa91a5f2af 100644
--- a/pkgs/by-name/li/libxxf86dga/package.nix
+++ b/pkgs/by-name/li/libxxf86dga/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXext,
+  libxext,
   xorgproto,
   writeScript,
   testers,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     xorgproto
   ];
 
diff --git a/pkgs/by-name/li/libxxf86vm/package.nix b/pkgs/by-name/li/libxxf86vm/package.nix
index 514d31109b4f..c3e6cf66883e 100644
--- a/pkgs/by-name/li/libxxf86vm/package.nix
+++ b/pkgs/by-name/li/libxxf86vm/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXext,
+  libxext,
   xorgproto,
   writeScript,
   testers,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     xorgproto
   ];
 
diff --git a/pkgs/by-name/li/lightdm-slick-greeter/package.nix b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
index b63d9bf6fc51..364cf7824910 100644
--- a/pkgs/by-name/li/lightdm-slick-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
@@ -14,7 +14,7 @@
   libcanberra,
   libgnomekbd,
   libx11,
-  libXext,
+  libxext,
   linkFarm,
   lightdm-slick-greeter,
   numlockx,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcanberra
     libgnomekbd # needed by XApp.KbdLayoutController
     libx11
-    libXext
+    libxext
   ];
 
   pythonPath = [
diff --git a/pkgs/by-name/li/lightlocker/package.nix b/pkgs/by-name/li/lightlocker/package.nix
index c23a01c72c6d..a0a0d9412a18 100644
--- a/pkgs/by-name/li/lightlocker/package.nix
+++ b/pkgs/by-name/li/lightlocker/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libXScrnSaver,
   libXxf86vm,
-  libXext,
+  libxext,
   systemd,
   pantheon,
   wrapGAppsHook3,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     gtk3
     libx11
     libXScrnSaver
-    libXext
+    libxext
     libXxf86vm
     systemd
   ];
diff --git a/pkgs/by-name/li/lightum/package.nix b/pkgs/by-name/li/lightum/package.nix
index 1f86b4140f6b..3dfa1bc312eb 100644
--- a/pkgs/by-name/li/lightum/package.nix
+++ b/pkgs/by-name/li/lightum/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libXScrnSaver,
-  libXext,
+  libxext,
   glib,
   dbus,
   pkg-config,
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     glib
     libx11
     libXScrnSaver
-    libXext
+    libxext
     systemd
   ];
 
diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
index a16de39f8e2d..bb3cd8da3b08 100644
--- a/pkgs/by-name/li/lincity/package.nix
+++ b/pkgs/by-name/li/lincity/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   gettext,
   libx11,
-  libXext,
+  libxext,
   xorgproto,
   libice,
   libsm,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng12
     libsm
     libx11
-    libXext
+    libxext
     xorgproto
     zlib
   ];
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index cb8f4cade421..b5e59d621c8d 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -16,7 +16,7 @@
 
   libx11,
   libxkbcommon,
-  libXext,
+  libxext,
   libXrandr,
   libXi,
   libXScrnSaver,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libxcursor
     libXpresent
-    libXext
+    libxext
     libXrandr
     libxdmcp
   ]
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index b4b8472968ad..a1748f58acdc 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -16,7 +16,7 @@
   libpulseaudio,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXinerama,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libGLU
     libx11
     libxcursor
-    libXext
+    libxext
     libXfixes
     libXi
     libXinerama
diff --git a/pkgs/by-name/lu/lukesmithxyz-st/package.nix b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
index 1a125b15531d..807ab46c66b2 100644
--- a/pkgs/by-name/lu/lukesmithxyz-st/package.nix
+++ b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   harfbuzz,
   libx11,
-  libXext,
+  libxext,
   libXft,
   ncurses,
   pkg-config,
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     fontconfig
     harfbuzz
     libx11
-    libXext
+    libxext
     libXft
     ncurses
   ];
diff --git a/pkgs/by-name/lw/lwm/package.nix b/pkgs/by-name/lw/lwm/package.nix
index a70057d1a6d0..27278afd0a63 100644
--- a/pkgs/by-name/lw/lwm/package.nix
+++ b/pkgs/by-name/lw/lwm/package.nix
@@ -5,7 +5,7 @@
   imake,
   libx11,
   libsm,
-  libXext,
+  libxext,
   libice,
 }:
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libsm
-    libXext
+    libxext
     libice
   ];
 
diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index bbbf7b8952e9..7dc498b681b4 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -12,7 +12,7 @@
   libGL,
   glm,
   libx11,
-  libXext,
+  libxext,
   libXfixes,
   libXrandr,
   libxcomposite,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     libGL
     glm
     libx11
-    libXext
+    libxext
     libXfixes
     libXrandr
     libxcomposite
diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index e76c3e10ce49..8c08ff00f37e 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -13,7 +13,7 @@
   fontconfig,
   libXi,
   libx11,
-  libXext,
+  libxext,
   libXtst,
   libXrender,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libXi
     libx11
-    libXext
+    libxext
     libXtst
     libXrender
   ];
diff --git a/pkgs/by-name/ma/master_me/package.nix b/pkgs/by-name/ma/master_me/package.nix
index fb384987f96e..6f53302ee3eb 100644
--- a/pkgs/by-name/ma/master_me/package.nix
+++ b/pkgs/by-name/ma/master_me/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libGL,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   pkg-config,
   python3,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXext
+    libxext
     libXrandr
   ];
 
diff --git a/pkgs/by-name/ma/matchbox/package.nix b/pkgs/by-name/ma/matchbox/package.nix
index 35fdc167092d..24a20f657b60 100644
--- a/pkgs/by-name/ma/matchbox/package.nix
+++ b/pkgs/by-name/ma/matchbox/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libmatchbox,
   libx11,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libmatchbox ];
-  NIX_LDFLAGS = "-lX11 -L${libx11}/lib -lXext -L${libXext}/lib";
+  NIX_LDFLAGS = "-lX11 -L${libx11}/lib -lXext -L${libxext}/lib";
 
   src = fetchurl {
     url = "https://downloads.yoctoproject.org/releases/matchbox/matchbox-window-manager/${finalAttrs.version}/matchbox-window-manager-${finalAttrs.version}.tar.bz2";
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index bc36bcd216db..99ef05526b6d 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -7,7 +7,7 @@
   libglvnd,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXinerama,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     libXinerama
     libxcursor
-    libXext
+    libxext
     libXrandr
     libXrender
     libx11
diff --git a/pkgs/by-name/mc/mcaimi-st/package.nix b/pkgs/by-name/mc/mcaimi-st/package.nix
index a3f5370a2223..5408c46f5440 100644
--- a/pkgs/by-name/mc/mcaimi-st/package.nix
+++ b/pkgs/by-name/mc/mcaimi-st/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fontconfig,
   libx11,
-  libXext,
+  libxext,
   libXft,
   ncurses,
   pkg-config,
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
   buildInputs = [
     fontconfig
     libx11
-    libXext
+    libxext
     libXft
     ncurses
   ];
diff --git a/pkgs/by-name/me/meh/package.nix b/pkgs/by-name/me/meh/package.nix
index 6f00bc0bbb12..e3b3e0e54b78 100644
--- a/pkgs/by-name/me/meh/package.nix
+++ b/pkgs/by-name/me/meh/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXext,
+  libxext,
   libjpeg,
   libpng,
   giflib,
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    libXext
+    libxext
     libx11
     libjpeg
     libpng
diff --git a/pkgs/by-name/me/mesa-demos/package.nix b/pkgs/by-name/me/mesa-demos/package.nix
index d26014efdab6..7600b3c29fe2 100644
--- a/pkgs/by-name/me/mesa-demos/package.nix
+++ b/pkgs/by-name/me/mesa-demos/package.nix
@@ -7,7 +7,7 @@
   libGLU,
   libx11,
   libxcb,
-  libXext,
+  libxext,
   libgbm,
   mesa,
   meson,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     libglut
     libx11
     libxcb
-    libXext
+    libxext
     libGL
     libGLU
     libgbm
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 3b7701d2b795..f3bca9cdb446 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -30,7 +30,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libxkbcommon,
@@ -127,7 +127,7 @@ let
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libxkbcommon
diff --git a/pkgs/by-name/mi/minilibx/package.nix b/pkgs/by-name/mi/minilibx/package.nix
index 7f83db1cfee1..2014f4b70b59 100644
--- a/pkgs/by-name/mi/minilibx/package.nix
+++ b/pkgs/by-name/mi/minilibx/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   libx11,
-  libXext,
+  libxext,
   unstableGitUpdater,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
   ];
 
   dontConfigure = true;
diff --git a/pkgs/by-name/mi/minimacy/package.nix b/pkgs/by-name/mi/minimacy/package.nix
index eb49e43d1e33..d1e640ac43bb 100644
--- a/pkgs/by-name/mi/minimacy/package.nix
+++ b/pkgs/by-name/mi/minimacy/package.nix
@@ -6,7 +6,7 @@
   libGL,
   libGLU,
   libx11,
-  libXext,
+  libxext,
   makeBinaryWrapper,
 }:
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libx11
-    libXext
+    libxext
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/ml/mlvwm/package.nix b/pkgs/by-name/ml/mlvwm/package.nix
index 4c8d83a422c1..f64bb0bb4e65 100644
--- a/pkgs/by-name/ml/mlvwm/package.nix
+++ b/pkgs/by-name/ml/mlvwm/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   gccmakedep,
   libx11,
-  libXext,
+  libxext,
   libXpm,
   imake,
   installShellFiles,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gccmakedep
     libx11
-    libXext
+    libxext
     libXpm
     imake
   ];
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index c4338bc69bdf..67e3c11e6ba2 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -29,7 +29,7 @@
   libxau,
   libxcb,
   libxdmcp,
-  libXext,
+  libxext,
   libXrandr,
   nix-update-script,
   onnxruntime,
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxau
     libxcb
     libxdmcp
-    libXext
+    libxext
     libXrandr
     onnxruntime
     opencv4
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 9fb937335b9e..4aa13c7e7b03 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libtool,
   xbitmaps,
-  libXext,
+  libxext,
   libXft,
   libXrender,
   libXmu,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     flex
     libtool
     xbitmaps
-    libXext
+    libxext
     libXft
     libXrender
     libXmu
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index e6708975abbe..72d35e3ea7f8 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -15,7 +15,7 @@
   libGL,
   libx11,
   libXScrnSaver,
-  libXext,
+  libxext,
   libXpresent,
   libXrandr,
   libarchive,
@@ -218,7 +218,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals x11Support [
     libx11
-    libXext
+    libxext
     libGL
     libXrandr
     libXpresent
diff --git a/pkgs/by-name/mr/mrtrix/package.nix b/pkgs/by-name/mr/mrtrix/package.nix
index 571b91101215..1936641b9e44 100644
--- a/pkgs/by-name/mr/mrtrix/package.nix
+++ b/pkgs/by-name/mr/mrtrix/package.nix
@@ -15,7 +15,7 @@
   libGL,
   libGLU,
   libx11,
-  libXext,
+  libxext,
   less,
   withGui ? true,
 }:
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libx11
-    libXext
+    libxext
     qt5.qtbase
     qt5.qtsvg
   ];
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index e984f4859c87..601d0491bfe9 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -22,7 +22,7 @@
   gtk3,
   libxcb,
   libx11,
-  libXext,
+  libxext,
   libXrender,
   libXt,
   libXtst,
@@ -74,7 +74,7 @@ let
       gtk3
       libxcb
       libx11
-      libXext
+      libxext
       libXrender
       libXt
       libXtst
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 8395091763b5..b6c1f9c075ba 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -18,7 +18,7 @@
   gumbo,
   enableX11 ? (!stdenv.hostPlatform.isDarwin),
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   enableCurl ? true,
@@ -161,7 +161,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals enableX11 [
     libx11
-    libXext
+    libxext
     libXi
     libXrandr
   ]
diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 4f488a4afbf8..337919c4954a 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -7,7 +7,7 @@
   zlib,
   icu,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   libice,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   runtimeDependencies = map lib.getLib [
     icu
     libx11
-    libXext
+    libxext
     libXi
     libXrandr
     libice
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 0470fe321a0c..a591fb01a421 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -23,7 +23,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   xkeyboard_config,
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     xkeyboard_config
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index ff9e84ddd5d4..df14bc66f058 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -23,7 +23,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXtst,
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXtst
diff --git a/pkgs/by-name/na/nas/package.nix b/pkgs/by-name/na/nas/package.nix
index 81b4db71b868..878d2b3fa830 100644
--- a/pkgs/by-name/na/nas/package.nix
+++ b/pkgs/by-name/na/nas/package.nix
@@ -8,7 +8,7 @@
   imake,
   libxau,
   libxaw,
-  libXext,
+  libxext,
   libXpm,
   libXt,
   xorg-cf-files,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxau
     libxaw
-    libXext
+    libxext
     libXpm
     libXt
     xorgproto
diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index 8c8434847394..3c1a06c5f39b 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -13,7 +13,7 @@
   x11Mode ? false,
   qtMode ? false,
   libxaw,
-  libXext,
+  libxext,
   libXpm,
   bdftopcf,
   mkfontdir,
@@ -77,7 +77,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals x11Mode [
     libxaw
-    libXext
+    libxext
     libXpm
   ]
   ++ lib.optionals qtMode [
diff --git a/pkgs/by-name/ne/nexuiz/package.nix b/pkgs/by-name/ne/nexuiz/package.nix
index d78fd8f03c7f..2139013ed92d 100644
--- a/pkgs/by-name/ne/nexuiz/package.nix
+++ b/pkgs/by-name/ne/nexuiz/package.nix
@@ -17,7 +17,7 @@
   libGLU,
   libGL,
   libXpm,
-  libXext,
+  libxext,
   libXxf86vm,
   libXxf86dga,
   alsa-lib,
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     libGLU
     libGL
     libXpm
-    libXext
+    libxext
     libXxf86vm
     libXxf86dga
     alsa-lib
diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
index 8034aca613f3..3d9bc7f50a1a 100644
--- a/pkgs/by-name/no/noriskclient-launcher/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher/package.nix
@@ -19,7 +19,7 @@
   libpulseaudio,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXrandr,
   libXxf86vm,
   noriskclient-launcher-unwrapped,
@@ -56,7 +56,7 @@ symlinkJoin {
       libGL
       libx11
       libxcursor
-      libXext
+      libxext
       libXrandr
       libXxf86vm
 
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index 4340614f0496..26a15f2ea99b 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -8,7 +8,7 @@
   groff,
   libsm,
   libx11,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libXrandr,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libsm
     libx11
-    libXext
+    libxext
     libXft
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/nu/numlockx/package.nix b/pkgs/by-name/nu/numlockx/package.nix
index c286d96f882e..c02817dae95f 100644
--- a/pkgs/by-name/nu/numlockx/package.nix
+++ b/pkgs/by-name/nu/numlockx/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoconf,
   libx11,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation {
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     autoconf
   ];
 
diff --git a/pkgs/by-name/oc/ocelot-desktop/package.nix b/pkgs/by-name/oc/ocelot-desktop/package.nix
index 58f9d8cac9c4..8daeb18865ad 100644
--- a/pkgs/by-name/oc/ocelot-desktop/package.nix
+++ b/pkgs/by-name/oc/ocelot-desktop/package.nix
@@ -17,7 +17,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXrandr,
   libXxf86vm,
 
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
         libGL
         libx11
         libxcursor
-        libXext
+        libxext
         libXrandr
         libXxf86vm
       ];
diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index 26ed48d00c3d..1adbf2df30c9 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -10,7 +10,7 @@
   lv2,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libGL,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     lv2
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libGL
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index 61894d51575f..0fb2f3066661 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXinerama,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     libGLU
     libx11
     libxcursor
-    libXext
+    libxext
     libXfixes
     libXi
     libXinerama
diff --git a/pkgs/by-name/oi/oilrush/package.nix b/pkgs/by-name/oi/oilrush/package.nix
index 8c18f9bf6b82..5645bf662670 100644
--- a/pkgs/by-name/oi/oilrush/package.nix
+++ b/pkgs/by-name/oi/oilrush/package.nix
@@ -4,7 +4,7 @@
   config,
   fetchurl,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXrender,
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
       makeLibraryPath [
         stdenv.cc.cc
         libx11
-        libXext
+        libxext
         libXrender
         fontconfig
         freetype
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
       makeLibraryPath [
         stdenv.cc.cc
         libx11
-        libXext
+        libxext
         libXrender
         fontconfig
         freetype
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
       makeLibraryPath [
         stdenv.cc.cc
         libx11
-        libXext
+        libxext
         libXrender
         fontconfig
         freetype
@@ -91,7 +91,7 @@ stdenv.mkDerivation {
       makeLibraryPath [
         stdenv.cc.cc
         libx11
-        libXext
+        libxext
         libXinerama
         libXrandr
       ]
@@ -101,7 +101,7 @@ stdenv.mkDerivation {
       makeLibraryPath [
         stdenv.cc.cc
         libx11
-        libXext
+        libxext
         libXinerama
         libXrandr
       ]
diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index 1b0b111cfbf6..4d94b46c05de 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   zlib,
-  libXext,
+  libxext,
   libx11,
   libXrender,
   libXtst,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     zlib
-    libXext
+    libxext
     libx11
     libXrender
     libXtst
diff --git a/pkgs/by-name/on/oneko/package.nix b/pkgs/by-name/on/oneko/package.nix
index 36c4900d5e37..c43f40b3fac6 100644
--- a/pkgs/by-name/on/oneko/package.nix
+++ b/pkgs/by-name/on/oneko/package.nix
@@ -5,7 +5,7 @@
   imake,
   gccmakedep,
   libx11,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXext
+    libxext
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 273012f73bdc..63dfe9272dd5 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -17,7 +17,7 @@
   libtirpc,
   rpcsvc-proto,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   libXi,
   libXrender,
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     gtkmm3
     libx11
-    libXext
+    libxext
     libXinerama
     libXi
     libXrender
diff --git a/pkgs/by-name/op/openboard/package.nix b/pkgs/by-name/op/openboard/package.nix
index 5117c2e7f18f..da3ff4901404 100644
--- a/pkgs/by-name/op/openboard/package.nix
+++ b/pkgs/by-name/op/openboard/package.nix
@@ -22,7 +22,7 @@
   lame,
   fdk_aac,
   libass,
-  libXext,
+  libxext,
   libXfixes,
 }:
 
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     fdk_aac
     libass
     quazip
-    libXext
+    libxext
     libXfixes
   ];
 
diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 72f84459a5f4..716ed5c3e22a 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -10,7 +10,7 @@
   tk,
   libGL,
   libGLU,
-  libXext,
+  libxext,
   libXmu,
   libXi,
   vtk,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     tk
     libGL
     libGLU
-    libXext
+    libxext
     libXmu
     libXi
     rapidjson
diff --git a/pkgs/by-name/op/opencsg/package.nix b/pkgs/by-name/op/opencsg/package.nix
index 85e6981fc703..9fa36ea0f24c 100644
--- a/pkgs/by-name/op/opencsg/package.nix
+++ b/pkgs/by-name/op/opencsg/package.nix
@@ -8,7 +8,7 @@
   libglut,
   glew,
   libXmu,
-  libXext,
+  libxext,
   libx11,
   fixDarwinDylibNames,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libglut
     libXmu
-    libXext
+    libxext
     libx11
   ];
 
diff --git a/pkgs/by-name/op/openspades/package.nix b/pkgs/by-name/op/openspades/package.nix
index d71d264e5d20..4379fbe12e2c 100644
--- a/pkgs/by-name/op/openspades/package.nix
+++ b/pkgs/by-name/op/openspades/package.nix
@@ -19,7 +19,7 @@
   openal,
   opusfile,
   libogg,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation rec {
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     opusfile
     openal
     libogg
-    libXext
+    libxext
   ];
 
   patches = [
diff --git a/pkgs/by-name/pe/pekwm/package.nix b/pkgs/by-name/pe/pekwm/package.nix
index b8dbf284a0b5..b6505220c17e 100644
--- a/pkgs/by-name/pe/pekwm/package.nix
+++ b/pkgs/by-name/pe/pekwm/package.nix
@@ -5,7 +5,7 @@
   gawk,
   cmake,
   gnugrep,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libXpm,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libXext
+    libxext
     libXft
     libXinerama
     libXpm
diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index 5a276f0e066f..61efbb593b3c 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcb,
   libxdg_basedir,
-  libXext,
+  libxext,
   libxml2,
   libxslt,
   makeWrapper,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcb
     libxdg_basedir
-    libXext
+    libxext
     libxml2
     libxslt
     pcre2
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 5d6392c348ab..5f33e77fcd62 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -18,7 +18,7 @@
   libsm,
   libXi,
   libxcursor,
-  libXext,
+  libxext,
   libXrandr,
 
   makeDesktopItem,
@@ -107,7 +107,7 @@ buildDotnetModule (finalAttrs: {
     libsm
     libXi
     libxcursor
-    libXext
+    libxext
     libXrandr
   ];
 
diff --git a/pkgs/by-name/pl/plib/package.nix b/pkgs/by-name/pl/plib/package.nix
index 9ba9c123de74..c7a049a625be 100644
--- a/pkgs/by-name/pl/plib/package.nix
+++ b/pkgs/by-name/pl/plib/package.nix
@@ -10,7 +10,7 @@
   libXi,
   libsm,
   libXmu,
-  libXext,
+  libxext,
   libx11,
 }:
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libXi
     libsm
     libXmu
-    libXext
+    libxext
     libx11
   ];
 
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index d3689c18caec..9439c9c0f781 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -11,7 +11,7 @@
   alsa-lib,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrender,
   libXrandr,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrender
     libXrandr
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index cae045d5d1ab..3039319ec4c4 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/pm/pmenu/package.nix b/pkgs/by-name/pm/pmenu/package.nix
index f3d5c65b5873..bdca5f155b53 100644
--- a/pkgs/by-name/pm/pmenu/package.nix
+++ b/pkgs/by-name/pm/pmenu/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   imlib2,
   libx11,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libXrender,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     imlib2
     libx11
-    libXext
+    libxext
     libXft
     libXinerama
     libXrender
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index 687b770cb3d3..240abcba1211 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -21,7 +21,7 @@
   libxdamage,
   libXrandr,
   libxcomposite,
-  libXext,
+  libxext,
   libXfixes,
   libXrender,
   libXtst,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libXrandr
     libxcomposite
-    libXext
+    libxext
     libXfixes
     libXrender
     libXtst
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index 0af4af2b7a86..b00a71786e2b 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -23,7 +23,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/po/portablemc/package.nix b/pkgs/by-name/po/portablemc/package.nix
index c35ba78d734b..97809fe7cadd 100644
--- a/pkgs/by-name/po/portablemc/package.nix
+++ b/pkgs/by-name/po/portablemc/package.nix
@@ -7,7 +7,7 @@
   jre,
 
   libx11,
-  libXext,
+  libxext,
   libxcursor,
   libXrandr,
   libXxf86vm,
@@ -32,7 +32,7 @@ let
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXext
+    libxext
     libxcursor
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index a1936fc905ec..1347a0d055c2 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -21,7 +21,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -129,7 +129,7 @@ stdenv.mkDerivation {
           libxcomposite
           libxcursor
           libxdamage
-          libXext
+          libxext
           libXfixes
           libXi
           libXrandr
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index de682963a859..5a15b2f08b0b 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -29,7 +29,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
     libuuid
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 1116985dda95..7b062c4b523f 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -12,7 +12,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXrandr,
   libXxf86vm,
   libjack2,
@@ -91,7 +91,7 @@ symlinkJoin {
         libGL
         libx11
         libxcursor
-        libXext
+        libxext
         libXrandr
         libXxf86vm
 
diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
index cc0388e69828..bd9a55b5f682 100644
--- a/pkgs/by-name/pr/proteus/package.nix
+++ b/pkgs/by-name/pr/proteus/package.nix
@@ -9,7 +9,7 @@
   freetype,
   libjack2,
   libx11,
-  libXext,
+  libxext,
   libxcursor,
   libXinerama,
   libXrandr,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     freetype
     libjack2
     libx11
-    libXext
+    libxext
     libxcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index 9c5dc2e8d9fb..c1923fafd316 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -8,7 +8,7 @@
   gettext,
   perl,
   wxGTK32,
-  libXext,
+  libxext,
   libXi,
   libXt,
   libXtst,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     file
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libXext
+    libxext
     libXi
     libXt
     libXtst
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index be747d8c3349..5655119ae780 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/qe/qemacs/package.nix b/pkgs/by-name/qe/qemacs/package.nix
index 52c832f92faf..14b902da6a9f 100644
--- a/pkgs/by-name/qe/qemacs/package.nix
+++ b/pkgs/by-name/qe/qemacs/package.nix
@@ -7,7 +7,7 @@
   texi2html,
   enableX11 ? true,
   libx11,
-  libXext,
+  libxext,
   libXv,
   libpng,
 }:
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
   buildInputs = lib.optionals enableX11 [
     libpng
     libx11
-    libXext
+    libxext
     libXv
   ];
 
diff --git a/pkgs/by-name/qu/quake3e/package.nix b/pkgs/by-name/qu/quake3e/package.nix
index bb7013677512..3eebe1cffee3 100644
--- a/pkgs/by-name/qu/quake3e/package.nix
+++ b/pkgs/by-name/qu/quake3e/package.nix
@@ -10,7 +10,7 @@
   alsa-lib,
   libXrandr,
   libXxf86vm,
-  libXext,
+  libxext,
   SDL2,
   glibc,
   copyDesktopItems,
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
     alsa-lib
     libXrandr
     libXxf86vm
-    libXext
+    libxext
     SDL2
     glibc
   ];
diff --git a/pkgs/by-name/qu/quartz-wm/package.nix b/pkgs/by-name/qu/quartz-wm/package.nix
index 324533c5cc29..0e3074604dcc 100644
--- a/pkgs/by-name/qu/quartz-wm/package.nix
+++ b/pkgs/by-name/qu/quartz-wm/package.nix
@@ -10,7 +10,7 @@
   libapplewm,
   xorgproto,
   libXrandr,
-  libXext,
+  libxext,
 }:
 
 clangStdenv.mkDerivation (finalAttrs: {
@@ -34,7 +34,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libapplewm
     xorgproto
     libXrandr
-    libXext
+    libxext
     pixman
   ];
 
diff --git a/pkgs/by-name/ra/radiance-vj/package.nix b/pkgs/by-name/ra/radiance-vj/package.nix
index 5f1e2eff9d8a..cf0bd5c871db 100644
--- a/pkgs/by-name/ra/radiance-vj/package.nix
+++ b/pkgs/by-name/ra/radiance-vj/package.nix
@@ -16,7 +16,7 @@
   libXinerama,
   libXpresent,
   libXfixes,
-  libXext,
+  libxext,
   libxcb,
   yt-dlp,
 }:
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage rec {
     libXinerama
     libXpresent
     libXfixes
-    libXext
+    libxext
     libxcb
   ];
 
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage rec {
           libXinerama
           libXpresent
           libXfixes
-          libXext
+          libxext
         ]
       }:$out/lib" \
       $out/bin/radiance \
diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
index 76e8289e8d52..416b4aa55ee4 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
@@ -4,7 +4,7 @@
   autoPatchelfHook,
   rpmextract,
   libx11,
-  libXext,
+  libxext,
   pname,
   version,
   meta,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXext
+    libxext
     stdenv.cc.cc.libgcc or null
   ];
 
diff --git a/pkgs/by-name/re/redux/package.nix b/pkgs/by-name/re/redux/package.nix
index 61fcc7f22e7f..71e3abdcaf30 100644
--- a/pkgs/by-name/re/redux/package.nix
+++ b/pkgs/by-name/re/redux/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   writeScript,
   libx11,
-  libXext,
+  libxext,
   alsa-lib,
   autoPatchelfHook,
   releasePath ? null,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     alsa-lib
     (lib.getLib stdenv.cc.cc)
   ];
diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
index 134d8f4d4801..522c71943328 100644
--- a/pkgs/by-name/re/reevr/package.nix
+++ b/pkgs/by-name/re/reevr/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/re/renoise/package.nix b/pkgs/by-name/re/renoise/package.nix
index 0440d4344eaf..fd58ed97bbe5 100644
--- a/pkgs/by-name/re/renoise/package.nix
+++ b/pkgs/by-name/re/renoise/package.nix
@@ -7,7 +7,7 @@
   libjack2,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libjack2
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index e0f90546a776..4aa1c071c640 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -17,7 +17,7 @@
   libv4l,
   libx11,
   libxdmcp,
-  libXext,
+  libxext,
   libxkbcommon,
   libxml2,
   libXxf86vm,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libx11
     libxdmcp
-    libXext
+    libxext
     libXxf86vm
     libdrm
     libpulseaudio
diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
index 03c1a8f8647b..4b6fda9598ea 100644
--- a/pkgs/by-name/ri/ripplerx/package.nix
+++ b/pkgs/by-name/ri/ripplerx/package.nix
@@ -11,7 +11,7 @@
   freetype,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   nix-update-script,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
   ];
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 12d54f15713c..9f1b1245892b 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -17,7 +17,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -51,7 +51,7 @@ let
     libx11
     libxcomposite
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/rs/rss-glx/package.nix b/pkgs/by-name/rs/rss-glx/package.nix
index ec64cbe58dbd..251ee7607aa1 100644
--- a/pkgs/by-name/rs/rss-glx/package.nix
+++ b/pkgs/by-name/rs/rss-glx/package.nix
@@ -5,7 +5,7 @@
   autoconf,
   pkg-config,
   libx11,
-  libXext,
+  libxext,
   libGLU,
   libGL,
   imagemagick6,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     libGLU
     libGL
     libx11
-    libXext
+    libxext
     imagemagick6
     libtiff
     bzip2
diff --git a/pkgs/by-name/rv/rvvm/package.nix b/pkgs/by-name/rv/rvvm/package.nix
index c1821353007a..bcc11a05f076 100644
--- a/pkgs/by-name/rv/rvvm/package.nix
+++ b/pkgs/by-name/rv/rvvm/package.nix
@@ -6,7 +6,7 @@
   SDL2,
 
   libx11,
-  libXext,
+  libxext,
 
   guiBackend ? "sdl",
 
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals enableSDL [ SDL2 ]
     ++ lib.optionals enableX11 [
       libx11
-      libXext
+      libxext
     ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 1e1891539e89..2608c9b511a9 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -20,7 +20,7 @@
   libice,
   libsm,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
   udev,
@@ -73,7 +73,7 @@ buildDotnetModule rec {
     libice
     libsm
     libxcursor
-    libXext
+    libxext
     libXi
     libXrandr
     gtk3
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 4d26a70a9edd..3a0499394e8d 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -15,7 +15,7 @@
   libsm,
   libice,
   gtk2,
-  libXext,
+  libxext,
   libXft,
   fontconfig,
   libXrender,
@@ -43,7 +43,7 @@ let
     libsm
     libice
     gtk2
-    libXext
+    libxext
     libXft
     fontconfig
     libXrender
diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
index 86b12cfb2861..8fd7917ad2fb 100644
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -10,7 +10,7 @@
   bluez,
   linuxHeaders,
   libx11,
-  libXext,
+  libxext,
   libXfixes,
   libusb1,
   udev,
@@ -72,7 +72,7 @@ python3Packages.buildPythonApplication rec {
 
   env.LD_LIBRARY_PATH = lib.makeLibraryPath [
     libx11
-    libXext
+    libxext
     libXfixes
     libusb1
     udev
diff --git a/pkgs/by-name/sc/schismtracker/package.nix b/pkgs/by-name/sc/schismtracker/package.nix
index 4c05898da074..209edd2a2af1 100644
--- a/pkgs/by-name/sc/schismtracker/package.nix
+++ b/pkgs/by-name/sc/schismtracker/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   SDL2,
   libx11,
-  libXext,
+  libxext,
   utf8proc,
   nix-update-script,
 }:
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
-    libXext
+    libxext
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/sc/scrolls/package.nix b/pkgs/by-name/sc/scrolls/package.nix
index 55aa321e83a9..a30251275389 100644
--- a/pkgs/by-name/sc/scrolls/package.nix
+++ b/pkgs/by-name/sc/scrolls/package.nix
@@ -5,7 +5,7 @@
   gcc,
   libGLU,
   libx11,
-  libXext,
+  libxext,
   libxcursor,
   libpulseaudio,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
     gcc
     libGLU
     libx11
-    libXext
+    libxext
     libxcursor
     libpulseaudio
   ];
diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index 48ab0e863579..6c04aca83524 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -6,7 +6,7 @@
   autoreconfHook,
   autoconf-archive,
   libx11,
-  libXext,
+  libxext,
   libXfixes,
   libxcomposite,
   libXinerama,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     imlib2
     libx11
-    libXext
+    libxext
     libXfixes
     libxcomposite
     libXinerama
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index c12d23a5ef42..e24bfec569b1 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -21,7 +21,7 @@
   libxcb,
   libXScrnSaver,
   libxcursor,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcb
       libXScrnSaver
       libxcursor
-      libXext
+      libxext
       libXfixes
       libXi
       libXrandr
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index bcefe31eab22..3b8c6e889d50 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/sh/show-midi/package.nix b/pkgs/by-name/sh/show-midi/package.nix
index 89f411d73d8f..2a1137527e85 100644
--- a/pkgs/by-name/sh/show-midi/package.nix
+++ b/pkgs/by-name/sh/show-midi/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXext,
+  libxext,
   libxcursor,
   makeDesktopItem,
   copyDesktopItems,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXrandr
     libXinerama
-    libXext
+    libxext
     libxcursor
   ];
 
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 8d7bd0361819..62c3bb066f79 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -30,7 +30,7 @@
   libxdamage,
   libXrandr,
   libxcomposite,
-  libXext,
+  libxext,
   libXfixes,
   libXrender,
   libXtst,
@@ -173,7 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index bb17e74b8a7a..ac8ddd7fa29c 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxaw,
   libXt,
-  libXext,
+  libxext,
   libXmu,
   makeWrapper,
   writeScript,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxaw
     libXt
-    libXext
+    libxext
     libXmu
   ];
 
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 44599bd5717b..0c6effbcd91e 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -6,7 +6,7 @@
   libglut,
   xorgproto,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libice,
   libsm,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libglut
     xorgproto
     libx11
-    libXext
+    libxext
     libXi
     libice
     libsm
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index a8c15adfe669..558c22de8308 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -7,7 +7,7 @@
   libXft,
   libxcomposite,
   libxdamage,
-  libXext,
+  libxext,
   libXinerama,
   libjpeg,
   giflib,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXft
     libxcomposite
     libxdamage
-    libXext
+    libxext
     libXinerama
     libjpeg
     giflib
diff --git a/pkgs/by-name/sl/slock/package.nix b/pkgs/by-name/sl/slock/package.nix
index 0bea7ca8ab3a..a0c6bb015a6b 100644
--- a/pkgs/by-name/sl/slock/package.nix
+++ b/pkgs/by-name/sl/slock/package.nix
@@ -5,7 +5,7 @@
   writeText,
   xorgproto,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   libxcrypt,
   config,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorgproto
     libx11
-    libXext
+    libxext
     libXrandr
     libxcrypt
   ]
diff --git a/pkgs/by-name/sl/slop/package.nix b/pkgs/by-name/sl/slop/package.nix
index 6bc208166f35..e179a2754be2 100644
--- a/pkgs/by-name/sl/slop/package.nix
+++ b/pkgs/by-name/sl/slop/package.nix
@@ -9,7 +9,7 @@
   libGLU,
   libGL,
   libx11,
-  libXext,
+  libxext,
   libXrender,
   icu74,
   libsm,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     libx11
-    libXext
+    libxext
     libXrender
     icu74
     libsm
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 87a3ab6d77fc..33c7186002d1 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -24,7 +24,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libxshmfence
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/sn/sndpeek/package.nix b/pkgs/by-name/sn/sndpeek/package.nix
index f520a581b064..f768abfd6a37 100644
--- a/pkgs/by-name/sn/sndpeek/package.nix
+++ b/pkgs/by-name/sn/sndpeek/package.nix
@@ -9,7 +9,7 @@
   libGLU,
   libx11,
   libXmu,
-  libXext,
+  libxext,
   libXi,
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsndfile
     libx11
     libXmu
-    libXext
+    libxext
     libXi
   ];
   buildFlags = [ "linux-alsa" ];
diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 765ee5284568..816b07fecfc8 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -8,7 +8,7 @@
   libGLX,
   libx11,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXv,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!withGtk) [
     libpng
-    libXext
+    libxext
     libXinerama
   ]
   ++ lib.optionals withGtk [
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index 90542e24ae41..a2db5328dfca 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -14,7 +14,7 @@
   libXrandr,
   libXtst,
   libxdmcp,
-  libXext,
+  libxext,
   xvfb,
   freetype,
   fontconfig,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXtst
     libxdmcp
-    libXext
+    libxext
     xvfb
     libGL
     libjack2
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index 81f8c370c520..a60b561d9db0 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -14,7 +14,7 @@
   libXrandr,
   libXtst,
   libxdmcp,
-  libXext,
+  libxext,
   xvfb,
   freetype,
   fontconfig,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXtst
     libxdmcp
-    libXext
+    libxext
     xvfb
     libGL
     libjack2
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index 2ffb3385f51a..d2bee43cde2e 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -14,7 +14,7 @@
   libXrandr,
   libXtst,
   libxdmcp,
-  libXext,
+  libxext,
   xvfb,
   freetype,
   fontconfig,
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
     libXrandr
     libXtst
     libxdmcp
-    libXext
+    libxext
     xvfb
     libGL
     libjack2
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index 412c58deb4d7..e978ba193b4b 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -14,7 +14,7 @@
   libXrandr,
   libXtst,
   libxdmcp,
-  libXext,
+  libxext,
   xvfb,
   freetype,
   fontconfig,
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXtst
     libxdmcp
-    libXext
+    libxext
     xvfb
     libGL
     libjack2
diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index af4981ec9d3c..74a5ad00c7fa 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libjack2,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
   ];
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index aba84e06747a..8d474ec9b300 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -9,7 +9,7 @@
   libicns,
 
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
 
@@ -56,7 +56,7 @@ buildDotnetModule (finalAttrs: {
   # not sure about what the other ones are needed for, but I'll include them anyways
   runtimeDeps = [
     libxcursor
-    libXext
+    libxext
     libXi
     libXrandr
   ];
diff --git a/pkgs/by-name/so/soxt/package.nix b/pkgs/by-name/so/soxt/package.nix
index 31fa46242c2f..cced4ffa5c4c 100644
--- a/pkgs/by-name/so/soxt/package.nix
+++ b/pkgs/by-name/so/soxt/package.nix
@@ -5,7 +5,7 @@
   cmake,
   coin3d,
   motif,
-  libXext,
+  libxext,
   libXmu,
   libGLU,
   libGL,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     motif
     libGLU
     libGL
-    libXext
+    libxext
     libXmu
   ];
 
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 2feafd9a049c..fcaa10d776c7 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -13,7 +13,7 @@
   libsm,
   libXi,
   libxcursor,
-  libXext,
+  libxext,
   libXrandr,
   libGL,
   freetype,
@@ -91,7 +91,7 @@ buildDotnetModule rec {
     libsm
     libXi
     libxcursor
-    libXext
+    libxext
     libXrandr
     at-spi2-atk
     at-spi2-core
diff --git a/pkgs/by-name/sp/spacenavd/package.nix b/pkgs/by-name/sp/spacenavd/package.nix
index 4bb127b438d4..54da61707864 100644
--- a/pkgs/by-name/sp/spacenavd/package.nix
+++ b/pkgs/by-name/sp/spacenavd/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  libXext,
+  libxext,
   libx11,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
   ];
 
   configureFlags = [ "--disable-debug" ];
diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index 585b9aa5b76d..863f37e763bb 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -10,7 +10,7 @@
   freealut,
   libXrandr,
   xorgproto,
-  libXext,
+  libxext,
   libsm,
   libice,
   libXi,
@@ -50,7 +50,7 @@ let
     openal
     freealut
     libXrandr
-    libXext
+    libxext
     libsm
     libice
     libXi
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     freealut
     libXrandr
     xorgproto
-    libXext
+    libxext
     libsm
     libice
     libXi
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index 9d7e20309ae2..cabcfd9748f3 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -10,7 +10,7 @@
   openssl,
   libXrandr,
   libXfixes,
-  libXext,
+  libxext,
   libXrender,
   libXinerama,
   libjpeg,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     cyrus_sasl
     glib
     gst_all_1.gst-plugins-base
-    libXext
+    libxext
     libXfixes
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix
index 649b57e83497..3d6dfcfb4011 100644
--- a/pkgs/by-name/sp/spideroak/package.nix
+++ b/pkgs/by-name/sp/spideroak/package.nix
@@ -10,7 +10,7 @@
   libice,
   libsm,
   libx11,
-  libXext,
+  libxext,
   libXrender,
   zlib,
 }:
@@ -25,7 +25,7 @@ let
     libice
     libsm
     libx11
-    libXext
+    libxext
     libXrender
     zlib
   ];
diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index 495a368bc1ff..5ac77cf02e46 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libXi,
   libXmu,
-  libXext,
+  libxext,
   libGLU,
   libGL,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXi
     libXmu
-    libXext
+    libxext
     libGLU
     libGL
   ];
diff --git a/pkgs/by-name/st/stochas/package.nix b/pkgs/by-name/st/stochas/package.nix
index 914d47f16951..9378f31c0337 100644
--- a/pkgs/by-name/st/stochas/package.nix
+++ b/pkgs/by-name/st/stochas/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libXrandr,
   libXinerama,
-  libXext,
+  libxext,
   libxcursor,
   freetype,
   alsa-lib,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXrandr
     libXinerama
-    libXext
+    libxext
     libxcursor
     freetype
     alsa-lib
diff --git a/pkgs/by-name/su/superTux/package.nix b/pkgs/by-name/su/superTux/package.nix
index 472ffd65ed0a..ad73a29dfeca 100644
--- a/pkgs/by-name/su/superTux/package.nix
+++ b/pkgs/by-name/su/superTux/package.nix
@@ -9,7 +9,7 @@
   SDL2,
   SDL2_image,
   libsm,
-  libXext,
+  libxext,
   libpng,
   freetype,
   libGLU,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_image
     libsm
-    libXext
+    libxext
     libpng
     freetype
     libGL
diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index 10ca165434e5..0d1cb6ce5562 100644
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ b/pkgs/by-name/su/surge-XT/package.nix
@@ -11,7 +11,7 @@
   lv2,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
   ]
diff --git a/pkgs/by-name/sw/swi-prolog/package.nix b/pkgs/by-name/sw/swi-prolog/package.nix
index 23fb6516d913..6fab0f3b46af 100644
--- a/pkgs/by-name/sw/swi-prolog/package.nix
+++ b/pkgs/by-name/sw/swi-prolog/package.nix
@@ -35,7 +35,7 @@
 
   withGui ? false,
   libXpm,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libjpeg,
@@ -103,7 +103,7 @@ let
     ++ (lib.optional withYaml libyaml)
     ++ (lib.optionals withGui' [
       libXt
-      libXext
+      libxext
       libXpm
       libXft
       libXinerama
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index 4f489341dcb1..e8241df28fea 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -3,7 +3,7 @@
   libxcb,
   libxcomposite,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXrandr,
   stdenv,
@@ -49,7 +49,7 @@ let
     libxcb
     libxcomposite
     libxdamage
-    libXext
+    libxext
     libXfixes
     libxkbcommon
     libXrandr
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 912e96b4192b..1c53eb56a7f6 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -30,7 +30,7 @@
   libxcb,
   libxcomposite,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXrandr,
   libxkbfile,
@@ -66,7 +66,7 @@ let
     libxcb
     libxcomposite
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXrandr
     libxkbfile
diff --git a/pkgs/by-name/ti/time12/package.nix b/pkgs/by-name/ti/time12/package.nix
index 84726bc46993..1bdcbac439ae 100644
--- a/pkgs/by-name/ti/time12/package.nix
+++ b/pkgs/by-name/ti/time12/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXtst,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXtst
diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index 6be9c894031b..11a07d01a78a 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -11,7 +11,7 @@
   libice,
   libsm,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXrandr,
 }:
@@ -53,7 +53,7 @@ buildDotnetModule (finalAttrs: {
     libice
     libsm
     libxcursor
-    libXext
+    libxext
     libXi
     libXrandr
   ];
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 759aa5323e11..3857a7fea26c 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -11,7 +11,7 @@
   systemdMinimal,
   glib,
   pulseaudio,
-  libXext,
+  libxext,
   libx11,
   libXrandr,
   glibc,
@@ -85,7 +85,7 @@ buildFHSEnv {
     bash
     coreutils
     libx11
-    libXext
+    libxext
     libXrandr
     glibc
     libdrm
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index f4ad128d3da9..4a9368371d06 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -22,7 +22,7 @@
   gtk3,
   libxcb,
   libx11,
-  libXext,
+  libxext,
   libXrender,
   libXt,
   libXtst,
@@ -79,7 +79,7 @@ let
       gtk3
       libxcb
       libx11
-      libXext
+      libxext
       libXrender
       libXt
       libXtst
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index ba2b4d72ad0a..7475407e5d39 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -12,7 +12,7 @@
   libxcb,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libXrandr,
@@ -30,7 +30,7 @@ let
     libxcb
     libx11
     libxcursor
-    libXext
+    libxext
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/tu/tunefish/package.nix b/pkgs/by-name/tu/tunefish/package.nix
index e96678cf089a..2bef50ba9a2a 100644
--- a/pkgs/by-name/tu/tunefish/package.nix
+++ b/pkgs/by-name/tu/tunefish/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
   ];
diff --git a/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix b/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix
index 9e77f7d8b688..40acfecf6688 100644
--- a/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix
+++ b/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   boost,
   libx11,
-  libXext,
+  libxext,
   linuxPackages,
   openssl,
   tuxclocker-plugins,
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
   buildInputs = [
     boost
     libx11
-    libXext
+    libxext
     linuxPackages.nvidia_x11
     linuxPackages.nvidia_x11.settings.libXNVCtrl
     openssl
diff --git a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
index 633e7936702c..49c4c7e69789 100644
--- a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
@@ -7,7 +7,7 @@
   lib,
   libGL,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libjack2,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libGL
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libjack2
diff --git a/pkgs/by-name/un/unclutter-xfixes/package.nix b/pkgs/by-name/un/unclutter-xfixes/package.nix
index 2713f69ac406..0433d0bd2c2b 100644
--- a/pkgs/by-name/un/unclutter-xfixes/package.nix
+++ b/pkgs/by-name/un/unclutter-xfixes/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libev,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXfixes,
   pkg-config,
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libev
     libx11
-    libXext
+    libxext
     libXi
     libXfixes
   ];
diff --git a/pkgs/by-name/un/unigine-heaven/package.nix b/pkgs/by-name/un/unigine-heaven/package.nix
index 2b2012285300..8517ae4af9c0 100644
--- a/pkgs/by-name/un/unigine-heaven/package.nix
+++ b/pkgs/by-name/un/unigine-heaven/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   makeWrapper,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   freetype,
   fontconfig,
@@ -83,7 +83,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     stdenv.cc.cc
-    libXext
+    libxext
     libXrandr
     freetype
     fontconfig
diff --git a/pkgs/by-name/un/unigine-valley/package.nix b/pkgs/by-name/un/unigine-valley/package.nix
index 8fc22e5e51a7..a0e483cea810 100644
--- a/pkgs/by-name/un/unigine-valley/package.nix
+++ b/pkgs/by-name/un/unigine-valley/package.nix
@@ -14,7 +14,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libXrender,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     fontconfig
     freetype
     libx11
-    libXext
+    libxext
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index bfd17e982d63..6d28b77f9e78 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -28,7 +28,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/ut/utox/package.nix b/pkgs/by-name/ut/utox/package.nix
index ed57ab9e0194..03b6946eee0c 100644
--- a/pkgs/by-name/ut/utox/package.nix
+++ b/pkgs/by-name/ut/utox/package.nix
@@ -15,7 +15,7 @@
   libv4l,
   libXrender,
   fontconfig,
-  libXext,
+  libxext,
   libXft,
   libsodium,
   libopus,
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     libv4l
     libXrender
     fontconfig
-    libXext
+    libxext
     libXft
     filter-audio
     libsodium
diff --git a/pkgs/by-name/va/vaporizer2/package.nix b/pkgs/by-name/va/vaporizer2/package.nix
index 2d4af2e1ed6f..708d1a84446e 100644
--- a/pkgs/by-name/va/vaporizer2/package.nix
+++ b/pkgs/by-name/va/vaporizer2/package.nix
@@ -12,7 +12,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libjack2,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libjack2
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 7f3d28687dfc..f1aaccb3e4c8 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   zlib,
   libx11,
-  libXext,
+  libxext,
   libsm,
   libice,
   libxkbcommon,
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
     zlib
     libx11
     libXt
-    libXext
+    libxext
     libsm
     libice
     libxcb
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 2ad8eba462cc..0e51e5b0b329 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -22,7 +22,7 @@
   harfbuzz,
   libGL,
   libsm,
-  libXext,
+  libxext,
   libXinerama,
   libXpm,
   libarchive,
@@ -203,7 +203,7 @@ stdenv.mkDerivation (finalAttrs: {
     protobuf
   ]
   ++ optionals skins2Support [
-    libXext
+    libxext
     libXinerama
     libXpm
   ]
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index 624cc7f74260..f709f9536a2f 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -9,7 +9,7 @@
   libXt,
   libXmu,
   libxaw,
-  libXext,
+  libxext,
   libsm,
   libice,
   libXpm,
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
     libXt
     libXmu
     libxaw
-    libXext
+    libxext
     libsm
     libice
     libXpm
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index 114d403d3b25..7ac78a887677 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -14,7 +14,7 @@
   libXfixes,
   libXtst,
   libx11,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       libXfixes
       libXtst
       libx11
-      libXext
+      libxext
     ];
 
   makeFlags = [
diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 9f54e9da8888..3e3d56926619 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxcomposite,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXrandr,
   libgbm,
@@ -83,7 +83,7 @@ let
       libx11
       libxcomposite
       libxdamage
-      libXext
+      libxext
       libXfixes
       libXrandr
       libgbm
diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 01a0960fdec5..b35d927cfc63 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   lib,
   libx11,
-  libXext,
+  libxext,
   libXrandr,
   libxcb,
   libxkbcommon,
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage rec {
     alsa-lib
     dbus
     libx11
-    libXext
+    libxext
     libXrandr
     libxcb
     libxkbcommon
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 888b18f5d6e3..439aebabd6db 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -37,7 +37,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXrandr,
@@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxcursor
     libxdamage
-    libXext
+    libxext
     libXfixes
     libXi
     libXrandr
diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index f22d0c7a9614..dd96258bb042 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -25,7 +25,7 @@
   asio,
   libsm,
   libice,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation rec {
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     libsm # XXX: these should be propagated by SDL2?
     libice
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux libXext;
+  ++ lib.optional stdenv.hostPlatform.isLinux libxext;
 
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/wi/windowlab/package.nix b/pkgs/by-name/wi/windowlab/package.nix
index 41f05b721721..583f151cad53 100644
--- a/pkgs/by-name/wi/windowlab/package.nix
+++ b/pkgs/by-name/wi/windowlab/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXext,
+  libxext,
   libXft,
 }:
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXft
   ];
 
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix b/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix
index 7e5d37c200d4..917ecac50d2b 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix
@@ -4,7 +4,7 @@
   alsa-lib,
   dockapps-sources,
   libx11,
-  libXext,
+  libxext,
   libXpm,
   pkg-config,
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libx11
     libXpm
-    libXext
+    libxext
   ];
 
   hardeningDisable = [ "fortify" ];
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix b/pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix
index e70e6e6e1793..2f703bcc85c8 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix
@@ -3,7 +3,7 @@
   stdenv,
   dockapps-sources,
   libx11,
-  libXext,
+  libxext,
   libXpm,
 }:
 
@@ -17,13 +17,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXpm
-    libXext
+    libxext
   ];
 
   preBuild = ''
     makeFlagsArray+=(
-      INCS="-I${libx11.dev}/include -I${libXext.dev}/include -I${libXpm.dev}/include"
-      LIBS="-L${libx11}/lib -L${libXext}/lib -L${libXpm}/lib -lX11 -lXpm -lXext"
+      INCS="-I${libx11.dev}/include -I${libxext.dev}/include -I${libXpm.dev}/include"
+      LIBS="-L${libx11}/lib -L${libxext}/lib -L${libXpm}/lib -lX11 -lXpm -lXext"
     )
   '';
 
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
index c6ff23df1431..3b8fe56a3755 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
@@ -5,7 +5,7 @@
   dockapps-sources,
   font-util,
   libx11,
-  libXext,
+  libxext,
   libXpm,
   mkfontdir,
   pkg-config,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXpm
     font-util
     mkfontdir
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix
index 657c03d901f5..d6184fc0afbe 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix
@@ -3,7 +3,7 @@
   stdenv,
   dockapps-sources,
   libx11,
-  libXext,
+  libxext,
   libXpm,
 }:
 
@@ -17,14 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXpm
-    libXext
+    libxext
   ];
 
   preBuild = ''
     makeFlagsArray+=(
       CC="cc"
-      INCDIR="-I${libx11.dev}/include -I${libXext.dev}/include -I${libXpm.dev}/include"
-      LIBDIR="-I${libx11}/lib -I${libXext}/lib -I${libXpm}/lib"
+      INCDIR="-I${libx11.dev}/include -I${libxext.dev}/include -I${libXpm.dev}/include"
+      LIBDIR="-I${libx11}/lib -I${libxext}/lib -I${libXpm}/lib"
     )
   '';
 
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix
index eb74d27b69ee..7bb57e161025 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix
@@ -4,7 +4,7 @@
   dockapps-sources,
   libx11,
   libXpm,
-  libXext,
+  libxext,
   libdockapp,
 }:
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXpm
     libdockapp
   ];
@@ -29,9 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
           CC="${stdenv.cc.targetPrefix}cc"
           PREFIX="${placeholder "out"}"
           VERSION="${finalAttrs.version}"
-          LIBDIR="-L${lib.getLib libx11}/lib -L${lib.getLib libXext}/lib \
+          LIBDIR="-L${lib.getLib libx11}/lib -L${lib.getLib libxext}/lib \
     -L${lib.getLib libXpm}/lib -L${lib.getLib libdockapp}/lib"
-          INCDIR="-I${lib.getDev libx11}/lib -I${lib.getDev libXext}/lib \
+          INCDIR="-I${lib.getDev libx11}/lib -I${lib.getDev libxext}/lib \
     -I${lib.getDev libXpm}/lib -I${lib.getDev libdockapp}/lib"
           LIBS="-lm -lXpm -lXext -lX11 -ldockapp"
         )
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix
index 396471bd5fa7..dc5d86db7303 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix
@@ -4,7 +4,7 @@
   dockapps-sources,
   libx11,
   libXpm,
-  libXext,
+  libxext,
   libdockapp,
 }:
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXpm
     libdockapp
   ];
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
index c521b75b79cd..68d6432c7c66 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXext,
+  libxext,
   libXfixes,
   libXmu,
   libXpm,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXfixes
     libXmu
     libXpm
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index a0bf71562789..cf380ee13811 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   imagemagick,
   libx11,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libXmu,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     giflib
     imagemagick
     libx11
-    libXext
+    libxext
     libXft
     libXinerama
     libXmu
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index cce6b5fb8bfb..f72b5b0437e5 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   dash,
   libx11,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libXrandr,
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
   buildInputs = [
     dash
     libx11
-    libXext
+    libxext
     libXft
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/x2/x2x/package.nix b/pkgs/by-name/x2/x2x/package.nix
index a213d1cc300f..a8703d09ba4f 100644
--- a/pkgs/by-name/x2/x2x/package.nix
+++ b/pkgs/by-name/x2/x2x/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   libx11,
   libXtst,
-  libXext,
+  libxext,
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libXtst
-    libXext
+    libxext
     libXi
   ];
 
diff --git a/pkgs/by-name/xa/Xaw3d/package.nix b/pkgs/by-name/xa/Xaw3d/package.nix
index f9a2230c0d69..90d671477ecf 100644
--- a/pkgs/by-name/xa/Xaw3d/package.nix
+++ b/pkgs/by-name/xa/Xaw3d/package.nix
@@ -5,7 +5,7 @@
   bison,
   flex,
   pkg-config,
-  libXext,
+  libxext,
   libXmu,
   libXpm,
   libXp,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     flex
   ];
   buildInputs = [
-    libXext
+    libxext
     libXpm
     libXp
   ];
diff --git a/pkgs/by-name/xa/xautolock/package.nix b/pkgs/by-name/xa/xautolock/package.nix
index 00857b9a65bf..77bdcf2f43f6 100644
--- a/pkgs/by-name/xa/xautolock/package.nix
+++ b/pkgs/by-name/xa/xautolock/package.nix
@@ -5,7 +5,7 @@
   imake,
   gccmakedep,
   libx11,
-  libXext,
+  libxext,
   libXScrnSaver,
   xorgproto,
   nixosTests,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXScrnSaver
     xorgproto
   ];
diff --git a/pkgs/by-name/xa/xautomation/package.nix b/pkgs/by-name/xa/xautomation/package.nix
index dd9c77679b06..cc3eac075c56 100644
--- a/pkgs/by-name/xa/xautomation/package.nix
+++ b/pkgs/by-name/xa/xautomation/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libpng,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXtst,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libpng
     libx11
-    libXext
+    libxext
     libXi
     libXtst
   ];
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 58dfba9b8fd6..d3513621c9e3 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -14,7 +14,7 @@
   libfs,
   libxaw,
   libXpm,
-  libXext,
+  libxext,
   libsm,
   libice,
   perl,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     aalib
     libxaw
     libXpm
-    libXext
+    libxext
     libsm
     libice
     libv4l
diff --git a/pkgs/by-name/xb/xbanish/package.nix b/pkgs/by-name/xb/xbanish/package.nix
index a6630844cb31..13302585f2a8 100644
--- a/pkgs/by-name/xb/xbanish/package.nix
+++ b/pkgs/by-name/xb/xbanish/package.nix
@@ -6,7 +6,7 @@
   libXi,
   libXt,
   libXfixes,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXi
     libXt
     libXfixes
-    libXext
+    libxext
   ];
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 803df69f0bc8..2b7a235c6efa 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -10,7 +10,7 @@
   libsm,
   libice,
   libXmu,
-  libXext,
+  libxext,
   gnuchess,
   texinfo,
   libXpm,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libice
     libXmu
-    libXext
+    libxext
     gnuchess
     texinfo
     libXpm
diff --git a/pkgs/by-name/xc/xconq/package.nix b/pkgs/by-name/xc/xconq/package.nix
index 5e6c3f56b674..f45fe62ca60c 100644
--- a/pkgs/by-name/xc/xconq/package.nix
+++ b/pkgs/by-name/xc/xconq/package.nix
@@ -10,7 +10,7 @@
   libXt,
   tcl,
   tk,
-  libXext,
+  libxext,
   fontconfig,
   makeWrapper,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXt
     tcl
     tk
-    libXext
+    libxext
     fontconfig
   ];
 
diff --git a/pkgs/by-name/xc/xcruiser/package.nix b/pkgs/by-name/xc/xcruiser/package.nix
index 82d0b772d4bd..b29e498c2c6e 100644
--- a/pkgs/by-name/xc/xcruiser/package.nix
+++ b/pkgs/by-name/xc/xcruiser/package.nix
@@ -7,7 +7,7 @@
   libXt,
   libxaw,
   libXpm,
-  libXext,
+  libxext,
   copyDesktopItems,
   makeDesktopItem,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXt
     libxaw
     libXpm
-    libXext
+    libxext
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index 2a8dd2d1d750..b06b53ebe57a 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -10,7 +10,7 @@
   libXi,
   libXinerama,
   libxkbcommon,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXi
     libXinerama
     libxkbcommon
-    libXext
+    libxext
   ];
 
   preBuild = ''
diff --git a/pkgs/by-name/xe/xearth/package.nix b/pkgs/by-name/xe/xearth/package.nix
index ee54beb0e534..0ee43ef32dc0 100644
--- a/pkgs/by-name/xe/xearth/package.nix
+++ b/pkgs/by-name/xe/xearth/package.nix
@@ -5,7 +5,7 @@
   imake,
   gccmakedep,
   libXt,
-  libXext,
+  libxext,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libXt
-    libXext
+    libxext
   ];
 
   installFlags = [
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index bd6405d0cbf4..e31acaaa2aa8 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   xorgproto,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libXrandr,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/xf/xfce4-screenshooter/package.nix b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
index 4284e4ec17b9..db790b07630b 100644
--- a/pkgs/by-name/xf/xfce4-screenshooter/package.nix
+++ b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
@@ -13,7 +13,7 @@
   gtk3,
   gtk-layer-shell,
   libx11,
-  libXext,
+  libxext,
   libXfixes,
   libXtst,
   libxfce4ui,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     gtk-layer-shell
     libx11
-    libXext
+    libxext
     libXfixes
     libXtst
     libxfce4ui
diff --git a/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
index 9e601a771d00..68d1bee5b77a 100644
--- a/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
@@ -10,7 +10,7 @@
   glib,
   gtk3,
   libx11,
-  libXext,
+  libxext,
   libxfce4ui,
   libxfce4util,
   xfce4-panel,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libx11
-    libXext
+    libxext
     libxfce4ui
     libxfce4util
     xfce4-panel
diff --git a/pkgs/by-name/xf/xfce4-settings/package.nix b/pkgs/by-name/xf/xfce4-settings/package.nix
index 94125e3fb222..2b9cea1288ea 100644
--- a/pkgs/by-name/xf/xfce4-settings/package.nix
+++ b/pkgs/by-name/xf/xfce4-settings/package.nix
@@ -14,7 +14,7 @@
   glib,
   libnotify,
   libx11,
-  libXext,
+  libxext,
   libxfce4ui,
   libxfce4util,
   libxklavier,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-layer-shell
     libnotify
     libx11
-    libXext
+    libxext
     libxfce4ui
     libxfce4util
     libxklavier
diff --git a/pkgs/by-name/xi/xine-lib/package.nix b/pkgs/by-name/xi/xine-lib/package.nix
index b2036e11ae1d..1255e7bc33ce 100644
--- a/pkgs/by-name/xi/xine-lib/package.nix
+++ b/pkgs/by-name/xi/xine-lib/package.nix
@@ -9,7 +9,7 @@
   libGL,
   libGLU,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   libXv,
   libcaca,
@@ -61,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libx11
     libx11
-    libXext
-    libXext
+    libxext
+    libxext
     libXinerama
     libXinerama
     libXv
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index fa40ebbd5867..bfe5c9b32d84 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -3,7 +3,7 @@
   autoreconfHook,
   curl,
   fetchhg,
-  libXext,
+  libxext,
   libXft,
   libXi,
   libXinerama,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     curl
-    libXext
+    libxext
     libXft
     libXi
     libXinerama
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index 28974bf1776d..6d74a7c8ae49 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -8,7 +8,7 @@
   xorgproto,
   xinput,
   libXi,
-  libXext,
+  libxext,
   libXtst,
   libXpm,
   libx11,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     freetype
     libXrender
     libXft
-    libXext
+    libxext
     libXtst
     libXpm
     libx11
diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
index e3bde0524381..0c2d9b8d275b 100644
--- a/pkgs/by-name/xl/xlockmore/package.nix
+++ b/pkgs/by-name/xl/xlockmore/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pam ? null,
   libx11,
-  libXext,
+  libxext,
   libXinerama,
   libxdmcp,
   libXt,
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     pam
     libx11
-    libXext.dev
+    libxext.dev
     libXinerama
     libxdmcp
     libXt
diff --git a/pkgs/by-name/xn/xnee/package.nix b/pkgs/by-name/xn/xnee/package.nix
index 1a77aa803dfd..cfe6cccd0ae6 100644
--- a/pkgs/by-name/xn/xnee/package.nix
+++ b/pkgs/by-name/xn/xnee/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   gtk2,
   libx11,
-  libXext,
+  libxext,
   libXi,
   libXtst,
   texinfo,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk2
     libx11
-    libXext
+    libxext
     libXi
     libXtst
     texinfo
diff --git a/pkgs/by-name/xo/xosd/package.nix b/pkgs/by-name/xo/xosd/package.nix
index b24a3bf708b2..51ed8b34e53f 100644
--- a/pkgs/by-name/xo/xosd/package.nix
+++ b/pkgs/by-name/xo/xosd/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXext,
+  libxext,
   libXt,
   xorgproto,
 }:
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXt
     xorgproto
   ];
diff --git a/pkgs/by-name/xp/xpilot-ng/package.nix b/pkgs/by-name/xp/xpilot-ng/package.nix
index 253aeb1a403e..9bb85d4d2dc4 100644
--- a/pkgs/by-name/xp/xpilot-ng/package.nix
+++ b/pkgs/by-name/xp/xpilot-ng/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libsm,
-  libXext,
+  libxext,
   SDL,
   libGLU,
   libGL,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libsm
-    libXext
+    libxext
     SDL
     SDL_ttf
     SDL_image
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index 877a95dcaea6..e7080dedbe66 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -12,7 +12,7 @@
   alsa-lib,
   makeShellWrapper,
   libx11,
-  libXext,
+  libxext,
   libxdamage,
   libXfixes,
   libxcb,
@@ -72,7 +72,7 @@ stdenvNoCC.mkDerivation rec {
     alsa-lib
     libx11
     libx11
-    libXext
+    libxext
     libxdamage
     libXfixes
     libxcb
diff --git a/pkgs/by-name/xp/xprintidle-ng/package.nix b/pkgs/by-name/xp/xprintidle-ng/package.nix
index fe755f5b9e90..192fee8f3ed5 100644
--- a/pkgs/by-name/xp/xprintidle-ng/package.nix
+++ b/pkgs/by-name/xp/xprintidle-ng/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libXScrnSaver,
-  libXext,
+  libxext,
   gnulib,
   autoconf,
   automake,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libXScrnSaver
-    libXext
+    libxext
   ];
 
   meta = {
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index a296e5d0f2dc..e6fe6093d80b 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -12,7 +12,7 @@
   libGL,
   libGLU,
   libx11,
-  libXext,
+  libxext,
   libXft,
   libXi,
   libXinerama,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libx11
-    libXext
+    libxext
     libXft
     libXi
     libXinerama
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index b0472fb3fc52..075f4f7192ab 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -9,7 +9,7 @@
   libXft,
   libXmu,
   libXrandr,
-  libXext,
+  libxext,
   libXScrnSaver,
   pam,
   apacheHttpd,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXft
     libXmu
     libXrandr
-    libXext
+    libxext
     libXScrnSaver
     pam
     apacheHttpd
diff --git a/pkgs/by-name/xs/xsok/package.nix b/pkgs/by-name/xs/xsok/package.nix
index 964e224090b1..a79a870bd589 100644
--- a/pkgs/by-name/xs/xsok/package.nix
+++ b/pkgs/by-name/xs/xsok/package.nix
@@ -7,7 +7,7 @@
   libXt,
   libxaw,
   libXpm,
-  libXext,
+  libxext,
   withNethackLevels ? true,
 }:
 stdenv.mkDerivation rec {
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     libXt
     libxaw
     libXpm
-    libXext
+    libxext
   ];
   nativeBuildInputs = [ imake ];
 
diff --git a/pkgs/by-name/xs/xst/package.nix b/pkgs/by-name/xs/xst/package.nix
index cd1d353dc8a0..9cb28f1ea169 100644
--- a/pkgs/by-name/xs/xst/package.nix
+++ b/pkgs/by-name/xs/xst/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fontconfig,
   libx11,
-  libXext,
+  libxext,
   libXft,
   ncurses,
   pkg-config,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libx11
-    libXext
+    libxext
     libXft
     ncurses
   ];
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index e6d968e1d236..35c259fbe70b 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -15,7 +15,7 @@
   libxau,
   libxaw,
   libxdmcp,
-  libXext,
+  libxext,
   libXfixes,
   libXfont2,
   libXmu,
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     libxau
     libxaw
     libxdmcp
-    libXext
+    libxext
     libXfixes
     libXfont2
     libXmu
diff --git a/pkgs/by-name/xx/xxkb/package.nix b/pkgs/by-name/xx/xxkb/package.nix
index 4fb7b78226de..aaa3e9cacf00 100644
--- a/pkgs/by-name/xx/xxkb/package.nix
+++ b/pkgs/by-name/xx/xxkb/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libXt,
-  libXext,
+  libxext,
   libXpm,
   imake,
   gccmakedep,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXt
-    libXext
+    libxext
     libXpm
   ]
   ++ lib.optionals svgSupport [
diff --git a/pkgs/by-name/xz/xzoom/package.nix b/pkgs/by-name/xz/xzoom/package.nix
index de114d29af20..b6cdf3610d0b 100644
--- a/pkgs/by-name/xz/xzoom/package.nix
+++ b/pkgs/by-name/xz/xzoom/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXext,
+  libxext,
   libXt,
   imake,
   gccmakedep,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXext
+    libxext
     libXt
   ];
 
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 259b94d732b4..49b18c572c38 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -10,7 +10,7 @@
   hidapi,
   libGL,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXinerama,
   libxkbcommon,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     hidapi
     libGL
     libxcursor
-    libXext
+    libxext
     libXi
     libXinerama
     libxkbcommon
diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
index ddbfd27c8b9d..1657f25a4d1f 100644
--- a/pkgs/by-name/ys/ysfx/package.nix
+++ b/pkgs/by-name/ys/ysfx/package.nix
@@ -8,7 +8,7 @@
   juce,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libglvnd,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     juce
     libx11
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libglvnd
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index dc70c716c569..7a87a841a22e 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -36,7 +36,7 @@
   nodejs,
   libGL,
   libx11,
-  libXext,
+  libxext,
   livekit-libwebrtc,
   testers,
   writableTmpDirAsHomeHook,
@@ -174,7 +174,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # required by livekit:
     libGL
     libx11
-    libXext
+    libxext
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_15
diff --git a/pkgs/by-name/ze/zesarux/package.nix b/pkgs/by-name/ze/zesarux/package.nix
index 8f0e273ee0e9..ce32d03d700d 100644
--- a/pkgs/by-name/ze/zesarux/package.nix
+++ b/pkgs/by-name/ze/zesarux/package.nix
@@ -5,7 +5,7 @@
   SDL2,
   aalib,
   alsa-lib,
-  libXext,
+  libxext,
   libXxf86vm,
   libcaca,
   libpulseaudio,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     aalib
     alsa-lib
     libXxf86vm
-    libXext
+    libxext
     libcaca
     libpulseaudio
     libsndfile
diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index 96fc732fb7f4..069a355bd5a3 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -18,7 +18,7 @@
   freetype,
   libGL,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libepoxy,
@@ -58,7 +58,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libGL
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libepoxy
diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
index 15b0b5c87970..9ed9e8f5735b 100644
--- a/pkgs/by-name/zl/zlequalizer/package.nix
+++ b/pkgs/by-name/zl/zlequalizer/package.nix
@@ -18,7 +18,7 @@
   freetype,
   libGL,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libepoxy,
@@ -58,7 +58,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libGL
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libepoxy
diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
index 6b6ba03ac657..85a151ef8fe1 100644
--- a/pkgs/by-name/zl/zlsplitter/package.nix
+++ b/pkgs/by-name/zl/zlsplitter/package.nix
@@ -18,7 +18,7 @@
   freetype,
   libGL,
   libxcursor,
-  libXext,
+  libxext,
   libXinerama,
   libXrandr,
   libepoxy,
@@ -58,7 +58,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libGL
     libxcursor
-    libXext
+    libxext
     libXinerama
     libXrandr
     libepoxy
diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
index 5569e3850759..6f5873041adf 100644
--- a/pkgs/development/compilers/fbc/default.nix
+++ b/pkgs/development/compilers/fbc/default.nix
@@ -7,7 +7,7 @@
   libffi,
   libGL,
   libx11,
-  libXext,
+  libxext,
   libXpm,
   libXrandr,
   ncurses,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     gpm
     libGL
     libx11
-    libXext
+    libxext
     libXpm
     libXrandr
   ];
diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index ffbbe8b8ef43..0cbf9a6f1864 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -13,7 +13,7 @@
   libXi,
   xorgproto,
   libx11,
-  libXext,
+  libxext,
   gdb,
   gnumake,
   binutils,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     libXi
     xorgproto
     libx11
-    libXext
+    libxext
     pango
     atk
     stdenv.cc
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 43aef9d7d085..3af68edc7466 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -13,7 +13,7 @@
   xorgproto,
   libXi,
   gmp,
-  libXext,
+  libxext,
   libXt,
   libxaw,
   libXmu,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     libx11
     xorgproto
     libXi
-    libXext
+    libxext
     libXt
     libxaw
     libXmu
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index d57ae944cdaf..9e64d198b688 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -18,7 +18,7 @@
   libxcursor,
   libXrender,
   libx11,
-  libXext,
+  libxext,
   libxkbcommon,
   libxcb,
   nss,
@@ -142,7 +142,7 @@ jdk.overrideAttrs (oldAttrs: rec {
         libxcursor
         libXrender
         libx11
-        libXext
+        libxext
         libxkbcommon
         libxcb
         nss
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 440da53c49df..0cc64b844827 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -31,7 +31,7 @@
   lcms2,
   libx11,
   libice,
-  libXext,
+  libxext,
   libXrender,
   libXtst,
   libXt,
@@ -278,7 +278,7 @@ stdenv.mkDerivation (finalAttrs: {
     giflib
     libx11
     libice
-    libXext
+    libxext
     libXrender
     libXtst
     libXt
diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
index 7cb9b7c992bf..d82ac4878428 100644
--- a/pkgs/development/interpreters/clisp/default.nix
+++ b/pkgs/development/interpreters/clisp/default.nix
@@ -23,7 +23,7 @@
   libxau,
   libXt,
   libXpm,
-  libXext,
+  libxext,
   xorgproto,
   coreutils,
   # build options
@@ -50,7 +50,7 @@ assert
     && libXt != null
     && libXpm != null
     && xorgproto != null
-    && libXext != null
+    && libxext != null
   );
 
 let
@@ -91,7 +91,7 @@ stdenv.mkDerivation {
     libXt
     libXpm
     xorgproto
-    libXext
+    libxext
   ];
 
   # First, replace port 9090 (rather low, can be used)
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index f2c7ce842a0a..0e403d37c562 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -22,7 +22,7 @@
   libx11,
   libxcursor,
   libxdmcp,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXpm,
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxdmcp
-    libXext
+    libxext
     libXfixes
     libXi
     libXpm
diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
index bd0f616b1bf8..8531ada3bd92 100644
--- a/pkgs/development/libraries/allegro/default.nix
+++ b/pkgs/development/libraries/allegro/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   texinfo,
-  libXext,
+  libxext,
   xorgproto,
   libx11,
   libXpm,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     texinfo
-    libXext
+    libxext
     xorgproto
     libx11
     libXpm
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 6dc6fc53d630..d331f1d14a72 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -312,7 +312,7 @@
   libwebp,
   libx11,
   libxcb,
-  libXext,
+  libxext,
   libxml2,
   libXv,
   nv-codec-headers,
@@ -973,7 +973,7 @@ stdenv.mkDerivation (
       ++ optionals withXlib [
         libx11
         libXv
-        libXext
+        libxext
       ]
       ++ optionals withXml2 [ libxml2 ]
       ++ optionals withXvid [ xvidcore ]
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 4a9c8c4e75f3..a4195bcff7ff 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -25,7 +25,7 @@
   buildPackages,
   gobject-introspection,
   enableX11 ? stdenv.hostPlatform.isLinux,
-  libXext,
+  libxext,
   libXi,
   libXv,
   libdrm,
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
   ]
   ++ lib.optionals enableX11 [
-    libXext
+    libxext
     libXi
     libXv
   ]
diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
index c9bbd07e8df6..7468fd2bc31e 100644
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ b/pkgs/development/libraries/libopenshot-audio/default.nix
@@ -7,7 +7,7 @@
   doxygen,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXft,
   libXinerama,
   libXrandr,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
         [
           libx11
           libxcursor
-          libXext
+          libxext
           libXft
           libXinerama
           libXrandr
diff --git a/pkgs/development/libraries/libva/1.nix b/pkgs/development/libraries/libva/1.nix
index 61338b4800dd..df02b1f8910d 100644
--- a/pkgs/development/libraries/libva/1.nix
+++ b/pkgs/development/libraries/libva/1.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   libx11,
   pkg-config,
-  libXext,
+  libxext,
   libdrm,
   libXfixes,
   wayland,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (!minimal) [
     libva1-minimal
     libx11
-    libXext
+    libxext
     libXfixes
     wayland
     libffi
diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index 6c803e1c5676..64bb0b93f854 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -10,7 +10,7 @@
   minimal ? false,
   libx11,
   libxcb,
-  libXext,
+  libxext,
   libXfixes,
   wayland,
   libffi,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!minimal) [
     libx11
     libxcb
-    libXext
+    libxext
     libXfixes
     wayland
     libffi
diff --git a/pkgs/development/libraries/libva/utils.nix b/pkgs/development/libraries/libva/utils.nix
index 714c55c3fb0d..1daa13398b2e 100644
--- a/pkgs/development/libraries/libva/utils.nix
+++ b/pkgs/development/libraries/libva/utils.nix
@@ -8,7 +8,7 @@
   libdrm,
   libva,
   libx11,
-  libXext,
+  libxext,
   libXfixes,
   wayland,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libdrm
     libva
     libx11
-    libXext
+    libxext
     libXfixes
     wayland
   ];
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 21560e1ad5ed..fd7880ae248e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -29,7 +29,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXext,
+  libxext,
   libXi,
   libXrender,
   libjpeg,
@@ -126,7 +126,7 @@ stdenv.mkDerivation (
           # X11 libs
           libx11
           libxcomposite
-          libXext
+          libxext
           libXi
           libXrender
           libxcb
@@ -463,9 +463,9 @@ stdenv.mkDerivation (
             "-I"
             "${libx11.out}/include"
             "-L"
-            "${libXext.out}/lib"
+            "${libxext.out}/lib"
             "-I"
-            "${libXext.out}/include"
+            "${libxext.out}/include"
             "-L"
             "${libXrender.out}/lib"
             "-I"
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 0137621c10fa..4e833a92e1f4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -43,7 +43,7 @@
   icu,
   libx11,
   libxcomposite,
-  libXext,
+  libxext,
   libXi,
   libXrender,
   libjpeg,
@@ -148,7 +148,7 @@ stdenv.mkDerivation rec {
     # X11 libs
     libx11
     libxcomposite
-    libXext
+    libxext
     libXi
     libXrender
     libxcb
diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
index 1bb26532c802..f27ae2919f7a 100644
--- a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
+++ b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
@@ -11,7 +11,7 @@
   kwindowsystem,
   qtwayland,
   libx11,
-  libXext,
+  libxext,
   qttools,
   wrapQtAppsHook,
   gitUpdater,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtsvg
     libx11
-    libXext
+    libxext
   ]
   ++ lib.optionals isQt5 [ qtx11extras ]
   ++ lib.optionals (!isQt5) [
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index bc0626c8b16c..2d259293de7a 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -11,7 +11,7 @@
   libpulseaudio,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXinerama,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (self: {
     libpulseaudio
     libx11
     libxcursor
-    libXext
+    libxext
     libXfixes
     libXi
     libXinerama
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index a58069f72694..a6c2dc240379 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -31,7 +31,7 @@
   libwebp,
   libx11,
   libxcursor,
-  libXext,
+  libxext,
   libXfixes,
   libXi,
   libXinerama,
@@ -325,7 +325,7 @@ let
                         libpulseaudio
                         libx11
                         libxcursor
-                        libXext
+                        libxext
                         libXi
                         libXrandr
                         vulkan-loader
@@ -589,7 +589,7 @@ let
           ++ lib.optionals withX11 [
             libx11
             libxcursor
-            libXext
+            libxext
             libXfixes
             libXi
             libXinerama
diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index 6f3a172fd886..06d8e19df45e 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -22,7 +22,7 @@
   libGLU,
   libGL,
   libXpm,
-  libXext,
+  libxext,
   libXxf86vm,
   alsa-lib,
   # sdl
@@ -106,7 +106,7 @@ let
       libGLU
       libGL
       libXpm
-      libXext
+      libxext
       libXxf86vm
       alsa-lib
     ]
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index 8f38cffa1faf..83d8fc4da270 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -14,7 +14,7 @@ nvidia_x11: sha256:
   gtk3,
   libXv,
   libXrandr,
-  libXext,
+  libxext,
   libXxf86vm,
   libvdpau,
   librsvg,
@@ -45,7 +45,7 @@ let
 
     buildInputs = [
       libXrandr
-      libXext
+      libxext
     ];
 
     preBuild = ''
@@ -145,7 +145,7 @@ stdenv.mkDerivation {
     jansson
     libXv
     libXrandr
-    libXext
+    libxext
     libXxf86vm
     libvdpau
     nvidia_x11
diff --git a/pkgs/tools/misc/nvfancontrol/default.nix b/pkgs/tools/misc/nvfancontrol/default.nix
index a82037367ad0..48b7872c9c84 100644
--- a/pkgs/tools/misc/nvfancontrol/default.nix
+++ b/pkgs/tools/misc/nvfancontrol/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libXNVCtrl,
   libx11,
-  libXext,
+  libxext,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,12 +23,12 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     libXNVCtrl
     libx11
-    libXext
+    libxext
   ];
 
   # Needed for static linking
   preConfigure = ''
-    export LIBRARY_PATH=${libXNVCtrl}/lib:${libx11}/lib:${libXext}/lib
+    export LIBRARY_PATH=${libXNVCtrl}/lib:${libx11}/lib:${libxext}/lib
   '';
 
   meta = {
diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index a3585d66d4a1..9de6b54bbdfa 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -5,7 +5,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXext,
+  libxext,
   libXt,
   xorgproto,
   perl, # For building web manuals
@@ -54,7 +54,7 @@ stdenv.mkDerivation {
         fontconfig
         freetype # fontsrv uses these
         libx11
-        libXext
+        libxext
         libXt
         xorgproto
       ]
