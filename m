From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcerf: 3.2 -> 3.3, adopt
Date: Thu, 19 Mar 2026 20:01:19 +0000
Message-ID: <501402.c4092962089@nixpkgs.nixlore.dev>
In-Reply-To: <501402@nixpkgs.nixlore.dev>
References: <501402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501402#issuecomment-4092962089
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### While this is from the other PR, this should still apply to this one (I'm too lazy to run the build again).
>
> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 455709`
> Commit: `7933df5ee493dec788912b670ad50ecdf56ceba9`
>
> ---
> ### `x86_64-linux`
>
>   :fast_forward: 6 packages marked as broken and skipped:
>
>
- librsb
>
- octavePackages.data-smoothing
>
- octavePackages.econometrics
>
- octavePackages.fits
>
- octavePackages.ltfat
>
- octavePackages.optim
>
>
>
>   :x: 12 packages failed to build:
>
>
- gnss-sdr
>
- minc_widgets
>
- openems
>
- python313Packages.python-csxcad
>
- python313Packages.python-csxcad.dist
>
- python314Packages.python-csxcad
>
- python314Packages.python-csxcad.dist
>
- qradiolink
>
- sage
>
- sageWithDoc
>
- srsran
>
- srsran.dev
>
>
>
>   :white_check_mark: 217 packages built:
>
>
- abracadabra
>
- albert
>
- bpm-tools
>
- c-graph
>
- coqPackages.interval
>
- coqPackages.libvalidsdp
>
- coqPackages.mathcomp-infotheo
>
- coqPackages.validsdp
>
- cosmic-ext-calculator
>
- cubicsdr
>
- dump1090-fa
>
- dumphfdl
>
- elephant
>
- eplot
>
- feedgnuplot
>
- fityk
>
- gama
>
- gitstats
>
- gnuplot
>
- gnuplot_aquaterm
>
- gnuplot_qt
>
- gnuradioPackages.bladeRF
>
- gnuradioPackages.osmosdr
>
- gnuradioPackages.osmosdr.dev
>
- gqrx
>
- gqrx-gr-audio
>
- gqrx-portaudio
>
- gretl
>
- hyprlauncher
>
- image-analyzer
>
- indi-3rdparty.indi-limesdr
>
- indi-full
>
- indi-full-nonfree
>
- iozone
>
- jupyter-all
>
- kara
>
- kdePackages.cantor
>
- kdePackages.cantor.debug
>
- kdePackages.cantor.dev
>
- kdePackages.cantor.devtools
>
- kdePackages.kalk
>
- kdePackages.kalk.debug
>
- kdePackages.kalk.dev
>
- kdePackages.kalk.devtools
>
- kdePackages.kdeplasma-addons
>
- kdePackages.kdeplasma-addons.debug
>
- kdePackages.kdeplasma-addons.dev
>
- kdePackages.kdeplasma-addons.devtools
>
- kdePackages.kinfocenter
>
- kdePackages.kinfocenter.debug
>
- kdePackages.kinfocenter.dev
>
- kdePackages.kinfocenter.devtools
>
- kdePackages.koi
>
- kdePackages.kwin-x11
>
- kdePackages.kwin-x11.debug
>
- kdePackages.kwin-x11.dev
>
- kdePackages.kwin-x11.devtools
>
- kdePackages.plasma-browser-integration
>
- kdePackages.plasma-browser-integration.debug
>
- kdePackages.plasma-browser-integration.dev
>
- kdePackages.plasma-browser-integration.devtools
>
- kdePackages.plasma-desktop
>
- kdePackages.plasma-desktop.debug
>
- kdePackages.plasma-desktop.dev
>
- kdePackages.plasma-desktop.devtools
>
- kdePackages.plasma-login-manager
>
- kdePackages.plasma-login-manager.debug
>
- kdePackages.plasma-login-manager.dev
>
- kdePackages.plasma-login-manager.devtools
>
- kdePackages.plasma-mobile
>
- kdePackages.plasma-mobile.debug
>
- kdePackages.plasma-mobile.dev
>
- kdePackages.plasma-mobile.devtools
>
- kdePackages.plasma-pa
>
- kdePackages.plasma-pa.debug
>
- kdePackages.plasma-pa.dev
>
- kdePackages.plasma-pa.devtools
>
- kdePackages.plasma-setup
>
- kdePackages.plasma-setup.debug
>
- kdePackages.plasma-setup.dev
>
- kdePackages.plasma-setup.devtools
>
- kdePackages.plasma-workspace
>
- kdePackages.plasma-workspace.debug
>
- kdePackages.plasma-workspace.dev
>
- kdePackages.plasma-workspace.devtools
>
- kdePackages.powerdevil
>
- kdePackages.powerdevil.debug
>
- kdePackages.powerdevil.dev
>
- kdePackages.powerdevil.devtools
>
- kdePackages.step
>
- kdePackages.step.debug
>
- kdePackages.step.dev
>
- kdePackages.step.devtools
>
- kdePackages.xdg-desktop-portal-kde
>
- kdePackages.xdg-desktop-portal-kde.debug
>
- kdePackages.xdg-desktop-portal-kde.dev
>
- kdePackages.xdg-desktop-portal-kde.devtools
>
- kstars
>
- labplot
>
- libcerf
>
- libqalculate
>
- libqalculate.dev
>
- libqalculate.doc
>
- limesuite
>
- limesuiteWithGui
>
- maelstrom-clj
>
- maxima
>
- maxima-ecl
>
- mini-calc
>
- nasctui
>
- nixpkgs-manual
>
- nordic
>
- nordic.sddm
>
- ocamlPackages.gnuplot
>
- ocamlPackages.irmin-chunk
>
- ocamlPackages.irmin-containers
>
- ocamlPackages.irmin-fs
>
- ocamlPackages.irmin-git
>
- ocamlPackages.irmin-mirage-git
>
- ocamlPackages.irmin-pack
>
- ocamlPackages.irmin-test
>
- ocamlPackages.irmin-tezos
>
- ocamlPackages.metrics-unix
>
- octave
>
- octave-kernel.launcher
>
- octaveFull
>
- octavePackages.arduino
>
- octavePackages.audio
>
- octavePackages.bim
>
- octavePackages.bsltl
>
- octavePackages.cgi
>
- octavePackages.communications
>
- octavePackages.control
>
- octavePackages.database
>
- octavePackages.dataframe
>
- octavePackages.datatypes
>
- octavePackages.dicom
>
- octavePackages.divand
>
- octavePackages.doctest
>
- octavePackages.financial
>
- octavePackages.fpl
>
- octavePackages.fuzzy-logic-toolkit
>
- octavePackages.ga
>
- octavePackages.general
>
- octavePackages.generate_html
>
- octavePackages.geometry
>
- octavePackages.gsl
>
- octavePackages.image
>
- octavePackages.image-acquisition
>
- octavePackages.instrument-control
>
- octavePackages.interval
>
- octavePackages.io
>
- octavePackages.linear-algebra
>
- octavePackages.lssa
>
- octavePackages.mapping
>
- octavePackages.matgeom
>
- octavePackages.miscellaneous
>
- octavePackages.msh
>
- octavePackages.mvn
>
- octavePackages.nan
>
- octavePackages.ncarray
>
- octavePackages.netcdf
>
- octavePackages.nurbs
>
- octavePackages.ocl
>
- octavePackages.octclip
>
- octavePackages.octproj
>
- octavePackages.optics
>
- octavePackages.optiminterp
>
- octavePackages.quaternion
>
- octavePackages.queueing
>
- octavePackages.signal
>
- octavePackages.sockets
>
- octavePackages.splines
>
- octavePackages.statistics
>
- octavePackages.stk
>
- octavePackages.strings
>
- octavePackages.struct
>
- octavePackages.symbolic
>
- octavePackages.tsa
>
- octavePackages.video
>
- octavePackages.zeromq
>
- onagre
>
- openwebrx
>
- openwebrx.dist
>
- plasma-panel-colorizer
>
- plasma-panel-spacer-extended
>
- pop-launcher
>
- pothos
>
- python313Packages.soapysdr-with-plugins
>
- python313Packages.termplotlib
>
- python313Packages.termplotlib.dist
>
- python314Packages.soapysdr-with-plugins
>
- python314Packages.termplotlib
>
- python314Packages.termplotlib.dist
>
- qalculate-gtk
>
- qalculate-qt
>
- qtikz
>
- rofi-calc
>
- rtl_433
>
- sc-im
>
- sdr-j-fm
>
- sdrangel
>
- sdrpp
>
- sigdigger
>
- siril
>
- soapysdr-with-plugins
>
- suscan
>
- trunk-recorder
>
- tsung
>
- urh
>
- urh.dist
>
- utterly-nord-plasma
>
- vicinae
>
- vpv
>
- vtebench
>
- welle-io
>
- wxmaxima
>
>
>
> ---
>
> Error logs: `x86_64-linux`
>
> gnss-sdr
> <pre>    * A find_package call is missing for an IMPORTED target.
>     * An ALIAS target is missing.
>
>
>
> -- Generating done (4.1s)
> CMake Warning:
>   Manually-specified variables were not used by the project:
>
>     -DGLOG_LIBRARIES
>     BUILD_TESTING
>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
>     GFlags_INCLUDE_DIRS
>     GFlags_LIBS
>     GLOG_INCLUDE_DIR
>     PROTOC_EXE
>     Protobuf_PROTOC_EXE
>
>
> CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
>
>
> openems
> <pre>This warning is for project developers.  Use -Wno-dev to suppress it.
>
> CMake Error at /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
>   Could not find a package configuration file provided by &quot;boost_system&quot;
>   (requested version 1.89.0) with any of the following names:
>
>     boost_systemConfig.cmake
>     boost_system-config.cmake
>
>   Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
>   &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
>   &quot;boost_system&quot; provides a separate development package or SDK, be sure it
>   has been installed.
> Call Stack (most recent call first):
>   /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
>   /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
>   CMakeLists.txt:128 (find_package)
>
>
> -- Configuring incomplete, errors occurred!</pre>
>
>
> qradiolink
> <pre>lnetclient.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_logger.o moc_logger.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_gr_modem.o moc_gr_modem.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_audiomixer.o moc_audiomixer.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_netdevice.o moc_netdevice.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_radiocontroller.o moc_radiocontroller.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_layer1framing.o moc_layer1framing.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_zeromqclient.o moc_zeromqclient.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_freqctrl.o moc_freqctrl.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_plotter.o moc_plotter.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_plotter_time.o moc_plotter_time.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_skinneddial.o moc_skinneddial.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_gr_mod_base.o moc_gr_mod_base.cpp
> g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/include -I/nix/store/g0p4c57vjw850080cmnkdqza12ym8qm4-abseil-cpp-20250814.1-dev/include -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/rfmgb10qz1jcrxmjdmsnqrg9pvvy0gzv-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtGui -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/include -I. -I/nix/store/vf3xwpc27lf6z4vd10dqh3appjdx89hk-qtbase-5.15.18-dev/mkspecs/linux-g++ -o moc_gr_demod_base.o moc_gr_demod_base.cpp
> g++ -Wl,-O1 -Wl,-rpath,/nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib -Wl,-rpath-link,/nix/store/zfma2j17kjrv5xlw8iax1r2nz0xvwp17-qtmultimedia-5.15.18/lib -Wl,-rpath-link,/nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib -o qradiolink main.o dmrcontrol.o dmrtiming.o dmrutils.o bursttimer.o dmrframe.o crc32.o devices.o gpredictcontrol.o gr_demod_m17.o gr_dmr_dmo_sink.o gr_dmr_source.o gr_demod_mmdvm_multi.o gr_demod_mmdvm_multi2.o gr_mmdvm_sink.o gr_mmdvm_source.o gr_mod_dmr.o gr_mod_m17.o gr_mod_mmdvm_multi.o gr_mod_mmdvm_multi2.o gr_zero_idle_bursts.o rssi_tag_block.o limerfecontroller.o mainwindow.o audioencoder.o audioprocessor.o udpclient.o videoencoder.o imagecapture.o mumbleclient.o layer2.o audiowriter.o audioreader.o audiorecorder.o mumblechannel.o radiochannel.o relaycontroller.o radiocontroller.o commandprocessor.o telnetserver.o settings.o sslclient.o station.o logger.o gr_modem.o audiomixer.o telnetclient.o Mumble.pb.o QRadioLink.pb.o utils.o filt.o compressor.o snd.o mem.o netdevice.o layer1framing.o limits.o zeromqclient.o freqctrl.o plotter.o plotter_time.o skinneddial.o rssi_block.o gr_mod_base.o gr_demod_base.o gr_demod_mmdvm.o gr_mod_mmdvm.o gr_demod_freedv.o gr_mod_freedv.o gr_deframer_bb.o gr_audio_source.o gr_audio_sink.o gr_4fsk_discriminator.o gr_const_sink.o rx_fft.o emphasis.o dsss_encoder_bb_impl.o dsss_decoder_cc_impl.o gr_byte_source.o gr_bit_sink.o gr_dmr_sink.o gr_sample_sink.o gr_demod_2fsk.o gr_demod_gmsk.o gr_demod_4fsk.o gr_demod_am.o gr_demod_nbfm.o gr_demod_bpsk.o gr_demod_dsss.o gr_demod_dmr.o gr_demod_qpsk.o gr_demod_ssb.o gr_demod_wbfm.o gr_mod_2fsk.o gr_mod_gmsk.o gr_mod_4fsk.o gr_mod_am.o gr_mod_bpsk.o gr_mod_dsss.o gr_mod_nbfm.o gr_mod_qpsk.o gr_mod_ssb.o clipper_cc_impl.o stretcher_cc_impl.o device_handler.o source_impl.o sink_impl.o dsp.o M17Callsign.o M17DSP.o M17FrameDecoder.o M17FrameEncoder.o M17Golay.o M17LinkSetupFrame.o M17Transmitter.o AMBEFEC.o BCH.o BPTC19696.o CRC.o DMRCSBK.o DMRData.o DMRDataHeader.o DMREMB.o DMREmbeddedData.o DMRFullLC.o DMRLC.o DMRShortLC.o DMRSlotType.o DMRSlotType2.o DMRTrellis.o Golay2087.o Golay24128.o Hamming.o Log.o QR1676.o RS129.o Sync.o Utils.o qrc_resources.o moc_mainwindow.o moc_dmrcontrol.o moc_dmrtiming.o moc_audioprocessor.o moc_gpredictcontrol.o moc_limerfecontroller.o moc_udpclient.o moc_imagecapture.o moc_layer2.o moc_audiowriter.o moc_audioreader.o moc_audiorecorder.o moc_mumblechannel.o moc_radiochannel.o moc_relaycontroller.o moc_commandprocessor.o moc_mumbleclient.o moc_telnetserver.o moc_sslclient.o moc_telnetclient.o moc_logger.o moc_gr_modem.o moc_audiomixer.o moc_netdevice.o moc_radiocontroller.o moc_layer1framing.o moc_zeromqclient.o moc_freqctrl.o moc_plotter.o moc_plotter_time.o moc_skinneddial.o moc_gr_mod_base.o moc_gr_demod_base.o   -L/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib -lgnuradio-pmt -lgnuradio-analog -lgnuradio-fft -lgnuradio-vocoder -lgnuradio-zeromq -lgnuradio-osmosdr -lgnuradio-uhd -luhd -lvolk -lfmt -lgnuradio-blocks -lgnuradio-filter -lgnuradio-digital -lgnuradio-runtime -lgnuradio-fec -lboost_system -lpthread -lopus -lcodec2 -ljpeg -lconfig++ -lspeexdsp -lftdi -lsndfile -llog4cpp -lLimeSuite -lzmq -ldl -lSoapySDR -L/nix/store/8sbmq3x389mnh8kz3lp3m2r43p4xp33h-protobuf-33.5/lib -L/nix/store/7d3hd24pd6yjz8nj719lahvsbrqlyiqs-abseil-cpp-20250814.1/lib -lprotobuf -labsl_log_internal_check_op -labsl_die_if_null -labsl_log_internal_conditions -labsl_log_internal_message -labsl_examine_stack -labsl_log_internal_format -labsl_log_internal_nullguard -labsl_log_internal_structured_proto -labsl_log_internal_log_sink_set -labsl_log_sink -labsl_log_entry -labsl_log_internal_proto -labsl_flags_internal -labsl_flags_marshalling -labsl_flags_reflection -labsl_flags_private_handle_accessor -labsl_flags_commandlineflag -labsl_flags_commandlineflag_internal -labsl_flags_config -labsl_flags_program_name -labsl_log_initialize -labsl_log_internal_globals -labsl_log_globals -labsl_vlog_config_internal -labsl_log_internal_fnmatch -labsl_raw_hash_set -labsl_hashtablez_sampler -labsl_random_distributions -labsl_random_seed_sequences -labsl_random_internal_entropy_pool -labsl_random_internal_randen -labsl_random_internal_randen_hwaes -labsl_random_internal_randen_hwaes_impl -labsl_random_internal_randen_slow -labsl_random_internal_platform -labsl_random_internal_seed_material -labsl_random_seed_gen_exception -labsl_statusor -labsl_status -labsl_cord -labsl_cordz_info -labsl_cord_internal -labsl_hash -labsl_city -labsl_cordz_functions -labsl_exponential_biased -labsl_cordz_handle -labsl_crc_cord_state -labsl_crc32c -labsl_crc_internal -labsl_crc_cpu_detect -labsl_leak_check -labsl_strerror -labsl_str_format_internal -labsl_synchronization -labsl_graphcycles_internal -labsl_kernel_timeout_internal -labsl_stacktrace -labsl_symbolize -labsl_debugging_internal -labsl_demangle_internal -labsl_demangle_rust -labsl_decode_rust_punycode -labsl_utf8_for_code_point -labsl_malloc_internal -labsl_tracing_internal -labsl_time -labsl_civil_time -labsl_time_zone -lutf8_validity -lutf8_range -labsl_strings -labsl_strings_internal -labsl_string_view -labsl_int128 -labsl_base -lrt -labsl_spinlock_wait -labsl_throw_delegate -labsl_raw_logging_internal -labsl_log_severity -pthread /nix/store/zfma2j17kjrv5xlw8iax1r2nz0xvwp17-qtmultimedia-5.15.18/lib/libQt5MultimediaWidgets.so /nix/store/zfma2j17kjrv5xlw8iax1r2nz0xvwp17-qtmultimedia-5.15.18/lib/libQt5Multimedia.so /nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib/libQt5Widgets.so /nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib/libQt5Gui.so /nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib/libQt5Network.so /nix/store/p7271wvnp99nxj445hc2a2zgwf740v0w-qtbase-5.15.18/lib/libQt5Core.so -lGL
> /nix/store/9nmzd62x45ayp4vmswvn6z45h6bzrsla-binutils-2.44/bin/ld: cannot find -lboost_system: No such file or directory
> collect2: error: ld returned 1 exit status
> make: *** [Makefile:822: qradiolink] Error 1</pre>
>
>
> srsran
> <pre>-- Checking for module &#x27;SoapySDR&#x27;
> --   Found SoapySDR, version 0.8.1
> -- Found libSOAPYSDR: /nix/store/v2j1qimdhicvd1g6yh681i17qh5l7m84-soapysdr-0.8.1-unstable-2025-10-05-03/include, /nix/store/v2j1qimdhicvd1g6yh681i17qh5l7m84-soapysdr-0.8.1-unstable-2025-10-05-03/lib/libSoapySDR.so
> -- FINDING ZEROMQ.
> -- Checking for module &#x27;ZeroMQ&#x27;
> --   No package &#x27;ZeroMQ&#x27; found
> -- Found libZEROMQ: /nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include, /nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/lib/libzmq.so
> CMake Warning (dev) at CMakeLists.txt:280 (find_package):
>   Policy CMP0167 is not set: The FindBoost module is removed.  Run &quot;cmake
>   --help-policy CMP0167&quot; for policy details.  Use the cmake_policy command to
>   set the policy and suppress this warning.
>
> This warning is for project developers.  Use -Wno-dev to suppress it.
>
> -- Could NOT find Boost: missing: system (found /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake (found suitable version &quot;1.89.0&quot;, minimum required is &quot;1.35&quot;))
> CMake Error at CMakeLists.txt:286 (message):
>   Boost required to build srsRAN
>
>
> -- Configuring incomplete, errors occurred!</pre>
>
>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501402 -p libcerf`
Commit: [`752d5ff25d495f9aed681cc9098367cf4572c4bf`](https://github.com/NixOS/nixpkgs/commit/752d5ff25d495f9aed681cc9098367cf4572c4bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/752d5ff25d495f9aed681cc9098367cf4572c4bf..pull/501402/head))
Merge: [`4c007e22352d8d28b12d148ba21276a79e475180`](https://github.com/NixOS/nixpkgs/commit/4c007e22352d8d28b12d148ba21276a79e475180)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/23896853487

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libcerf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libcerf

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libcerf

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libcerf
