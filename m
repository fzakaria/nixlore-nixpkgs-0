From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] libftdi, ode, coin3d, iconConvTools, libossp_uuid, txt2man, freeipmi, libosmocore, libsixel, gccmakedep, freealut, uwimap, freetds, librdf_redland, librdf_rasqal, netsurf-buildsystem, mecab, iverilog: enable strictDeps and structuredAttrs
Date: Mon, 07 Dec 2026 05:44:08 +0000
Message-ID: <598343.c7473047786@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343#issuecomment-7473047786
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598343`
Commit: `82d11c67b5df77796d745b839e4830e4ca178bc4`

---
### `x86_64-linux`

  :fast_forward: 22 packages marked as broken and skipped:

- gnome-inform7
- haskellPackages.HODE
- haskellPackages.bindings-libftdi
- haskellPackages.darcsden
- haskellPackages.edge
- haskellPackages.gegl
- haskellPackages.greg-client
- haskellPackages.haroonga
- haskellPackages.haroonga-httpd
- haskellPackages.hums
- haskellPackages.mecab
- haskellPackages.montage
- haskellPackages.montage-client
- haskellPackages.sentence-jp
- haskellPackages.topkata
- haskellPackages.turing-music
- haskellPackages.web-mongrel2
- haskellPackages.yesod-continuations
- osmo-hnbgw
- osmo-hnodeb
- php83Packages.castor
- php86Extensions.imap

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 3 packages failed to build:

- nix-scheduler-hook
- python313Packages.pyslurm
- python314Packages.pyslurm

  :white_check_mark: 276 packages built:

- SDL_sixel
- angr-management
- ardour
- ardour_8
- astromenace
- axel
- bluespec
- bookstack
- caffeine-ng
- chromium-bsu
- coin3d
- collabora-desktop
- collabora-online
- conman
- convertx
- ctpv
- cynthion
- dartsim
- drogon
- duply
- elinks
- ergohaven-entropy
- factor-lang
- factorPackages.factor-minimal-gui
- flightgear
- freealut
- freecad
- freeipmi
- freetds
- ftx-prog
- fusesoc
- gbsplay
- gccmakedep
- gegl
- gimp
- gimp-with-plugins
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- glasgow
- gotenberg
- groonga
- guacamole-server
- haskellPackages.ALUT
- haskellPackages.odbc
- haskellPackages.redland
- haskellPackages.system-uuid
- heidisql
- icingaweb2
- iconConvTools
- ifm-web
- imv
- indi-3rdparty.indi-nut
- indi-full-nonfree
- infnoise
- iverilog
- koules
- lcdproc
- libcss
- libdom
- libftdi
- libhubbub
- libnsbmp
- libnsfb
- libnsgif
- libnslog
- libnspsl
- libnsutils
- libosmo-netif
- libosmo-sigtran
- libosmoabis
- libosmocore
- libossp_uuid
- libparserutils
- librdf_rasqal
- librdf_redland
- librelane
- libreoffice (libreoffice-stable)
- libreoffice-collabora
- libreoffice-qt (libreoffice-qt-stable)
- libreoffice-qt-stable-unwrapped
- libreoffice-stable-unwrapped
- libsixel
- libsvgtiny
- libutf8proc
- libwapcaplet
- lomiri.lomiri-docviewer-app
- mcy
- mdbtools
- mecab
- methane
- mlvwm
- mokuro
- moon-child-fe
- nagiosPlugins.check_mssql_health
- nagiosPlugins.check_wmi_plus
- nas
- netdata
- netdataCloud
- netsurf-browser
- netsurf-buildsystem
- nsgenbind
- nut
- nx-libs
- ode
- offpunk
- oneko
- openclonk
- openroad
- osmo-bsc
- osmo-bts
- osmo-ggsn
- osmo-hlr
- osmo-iuh
- osmo-mgw
- osmo-msc
- osmo-pcu
- osmo-sgsn
- osmo-sip-connector
- owocr
- paperwork
- peek
- perl5Packages.DBDsybase
- pgloader
- php83
- php83Extensions.imap
- php83Extensions.pdo_dblib
- php83Packages.box
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.psalm
- php84Extensions.imap
- php84Extensions.pdo_dblib
- php85Extensions.imap
- php85Extensions.pdo_dblib
- php86Extensions.pdo_dblib
- pokefinder
- postgresql15Packages.pgroonga
- postgresql15Packages.tds_fdw
- postgresql15Packages.tsja
- postgresql16Packages.pgroonga
- postgresql16Packages.tds_fdw
- postgresql16Packages.tsja
- postgresql17Packages.pgroonga
- postgresql17Packages.tds_fdw
- postgresql17Packages.tsja
- postgresql18Packages.pgroonga
- postgresql18Packages.tds_fdw
- postgresql18Packages.tsja
- postgresql19Packages.pgroonga
- postgresql19Packages.tds_fdw
- postgresql19Packages.tsja
- prometheus-ipmi-exporter
- protege
- protege-distribution
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.binsync
- python313Packages.cocotb
- python313Packages.cynthion
- python313Packages.dartsim
- python313Packages.edalize
- python313Packages.fugashi
- python313Packages.ipadic
- python313Packages.libsixel
- python313Packages.luna-soc
- python313Packages.luna-usb
- python313Packages.manga-ocr
- python313Packages.mecab-python3
- python313Packages.myhdl
- python313Packages.paperwork-backend
- python313Packages.paperwork-shell
- python313Packages.pivy
- python313Packages.pymssql
- python313Packages.pyverilog
- python313Packages.unidic
- python313Packages.wordfreq
- python313Packages.yosys
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.binsync
- python314Packages.cocotb
- python314Packages.cynthion
- python314Packages.dartsim
- python314Packages.edalize
- python314Packages.fugashi
- python314Packages.ipadic
- python314Packages.libsixel
- python314Packages.luna-soc
- python314Packages.luna-usb
- python314Packages.manga-ocr
- python314Packages.mecab-python3
- python314Packages.myhdl
- python314Packages.paperwork-backend
- python314Packages.paperwork-shell
- python314Packages.pivy
- python314Packages.pymssql
- python314Packages.pyverilog
- python314Packages.unidic
- python314Packages.wordfreq
- yosys (python314Packages.yosys)
- qradiolink
- redstore
- redwax-tool
- retry
- rubyPackages.tiny_tds
- rubyPackages.uuid4r
- rubyPackages_4_0.tiny_tds
- rubyPackages_4_0.uuid4r
- sbclPackages.cl-ode
- sby
- scorched3d
- silice
- simgear
- simple-binary-encoding
- skeditor
- skyscraper
- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- solfege
- sonic-visualiser
- soqt
- soxt
- speed-dreams
- spotify-player
- sqsh
- ss14-launcher
- swayimg
- tests.pkg-config.defaultPkgConfigPackages.freealut
- tests.pkg-config.defaultPkgConfigPackages.uuid
- timg
- torcs
- torcs-without-data
- toxic
- trigger
- txt2man
- ueberzugpp
- ultimatestunts
- unoconv
- uwimap
- vhd2vl
- visp
- vncrec
- wadgadget
- x11docker
- x2goclient
- x2goserver
- xapp-thumbnailers
- xautolock
- xcruiser
- xearth
- xlibinput-calibrator
- xlife
- xmoto
- xmountains
- xskat
- xxkb
- xzoom
- yosys-bluespec
- yosys-ghdl
- youtube-tui
- ytfzf
- zgv

---

Error logs: `x86_64-linux`

nix-scheduler-hook
<pre>      |                                  ^
/nix/store/wri4j0m5jrya1hq6fx2y2c69646hs6i2-openpbs-23.06.06-unstable-2026-04-02/include/pbs_ifl.h:137:21: note: expanded from macro &#x27;ATTR_jobdir&#x27;
  137 | #define ATTR_jobdir &quot;jobdir&quot;
      |                     ^
../src/pbs.cc:176:34: warning: ISO C++11 does not allow conversion from string literal to &#x27;char *&#x27; [-Wwritable-strings]
  176 |     attrl serverAttr = {nullptr, ATTR_server, nullptr, nullptr, SET};
      |                                  ^
/nix/store/wri4j0m5jrya1hq6fx2y2c69646hs6i2-openpbs-23.06.06-unstable-2026-04-02/include/pbs_ifl.h:160:21: note: expanded from macro &#x27;ATTR_server&#x27;
  160 | #define ATTR_server &quot;server&quot;
      |                     ^
../src/pbs.cc:200:40: warning: ISO C++11 does not allow conversion from string literal to &#x27;char *&#x27; [-Wwritable-strings]
  200 |             attrl exitAttr = {nullptr, ATTR_exit_status, nullptr, nullptr, SET};
      |                                        ^
/nix/store/wri4j0m5jrya1hq6fx2y2c69646hs6i2-openpbs-23.06.06-unstable-2026-04-02/include/pbs_ifl.h:203:26: note: expanded from macro &#x27;ATTR_exit_status&#x27;
  203 | #define ATTR_exit_status &quot;Exit_status&quot;
      |                          ^
8 warnings generated.
[9/11] Compiling C++ object src/nsh.p/main.cc.o
[10/11] Compiling C++ object src/nsh.p/slurm.cc.o
ninja: build stopped: subcommand failed.</pre>

python313Packages.pyslurm
<pre>        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/5sc37b80bhgf3dlzaqwx7wlnwmflvblq-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 410, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/5sc37b80bhgf3dlzaqwx7wlnwmflvblq-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 227, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 207, in setup_package
  File &quot;&lt;string&gt;&quot;, line 109, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 26.5, found 26.11

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pyslurm
<pre>        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/2zcq30dii1s2z0amn17ybd4wvybh7w8k-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 410, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/2zcq30dii1s2z0amn17ybd4wvybh7w8k-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 227, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 207, in setup_package
  File &quot;&lt;string&gt;&quot;, line 109, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 26.5, found 26.11

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
