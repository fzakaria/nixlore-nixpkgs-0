From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indilib: 2.2.0 -> 2.2.2; indi-3rdparty: 2.2.0 -> 2.2.2.1
Date: Mon, 01 Jun 2026 22:24:56 +0000
Message-ID: <526887.c4596986862@nixpkgs.nixlore.dev>
In-Reply-To: <526887@nixpkgs.nixlore.dev>
References: <526887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526887#issuecomment-4596986862
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stellarium fail seems unrelated, but could not find it on hydra

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526887`
Commit: `6cf9d2762802beadede23cc4a94186859d4c9bdf`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- stellarium

  :white_check_mark: 55 packages built:

- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-gige
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-pentax
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-qsi
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-full
- indi-full-nonfree
- indi-with-drivers
- indilib
- kstars

---

stellarium
<pre>[ 80%] Linking CXX static library libRemoteSync.a
[ 80%] Built target RemoteSync-static
/build/source/plugins/Scenery3d/src/gui/Scenery3dDialog.cpp: In member function &#x27;virtual void Scenery3dDialog::createDialogContent()&#x27;:
/build/source/plugins/Scenery3d/src/gui/Scenery3dDialog.cpp:165:55: warning: &#x27;void QCheckBox::stateChanged(int)&#x27; is deprecated: Use checkStateChanged() instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  165 |         connect(ui-&gt;checkBoxDefaultScene, &amp;QCheckBox::stateChanged, this, &amp;Scenery3dDialog::on_checkBoxDefaultScene_stateChanged);
      |                                                       ^~~~~~~~~~~~
In file included from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QCheckBox:1,
                 from /build/source/build/plugins/Scenery3d/src/ui_scenery3dDialog.h:14,
                 from /build/source/plugins/Scenery3d/src/gui/Scenery3dDialog.hpp:26,
                 from /build/source/plugins/Scenery3d/src/gui/Scenery3dDialog.cpp:21:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/qcheckbox.h:42:10: note: declared here
   42 |     void stateChanged(int);
      |          ^~~~~~~~~~~~
[ 80%] Linking CXX static library libRemoteControl.a
[ 80%] Built target RemoteControl-static
[ 80%] Linking CXX static library libScenery3d.a
[ 80%] Built target Scenery3d-static
[ 80%] Linking CXX static library libSatellites.a
[ 80%] Built target Satellites-static
make: *** [Makefile:156: all] Error 2</pre>
