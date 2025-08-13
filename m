From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Wed, 13 Aug 2025 19:59:31 +0000
Message-ID: <433137.c3185481803@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-3185481803
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4h 12m into a nixpkgs-review, just waiting on `x86_64-linux`
https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/16942321133

---

Finished in 4h 33m 28s but failed to combine the report so I did so manually:

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 45 packages failed to build:

- balatro
- briar-desktop
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- dsq
- kinect-audio-setup
- linuxKernel.packages.linux_5_10.ply
- linuxPackages_5_10_hardened.ply (linuxKernel.packages.linux_5_10_hardened.ply)
- linuxKernel.packages.linux_5_15.ply
- linuxPackages_5_15_hardened.ply (linuxKernel.packages.linux_5_15_hardened.ply)
- linuxKernel.packages.linux_5_4.ply
- linuxPackages_5_4_hardened.ply (linuxKernel.packages.linux_5_4_hardened.ply)
- linuxKernel.packages.linux_6_1.ply
- linuxPackages.ply (linuxKernel.packages.linux_6_12.ply)
- linuxPackages_hardened.ply (linuxPackages_6_12_hardened.ply)
- linuxKernel.packages.linux_6_15.ply
- linuxKernel.packages.linux_6_15.prl-tools
- linuxPackages_latest.ply (linuxKernel.packages.linux_6_16.ply)
- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_16.prl-tools)
- linuxPackages_6_1_hardened.ply (linuxKernel.packages.linux_6_1_hardened.ply)
- linuxKernel.packages.linux_6_6.ply
- linuxPackages_6_6_hardened.ply (linuxKernel.packages.linux_6_6_hardened.ply)
- linuxPackages_latest-libre.ply (linuxKernel.packages.linux_latest_libre.ply)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools, linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)
- portmod
- portmod.dist
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.extractcode
- python312Packages.extractcode.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.extractcode
- python313Packages.extractcode.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- yandex-music

  :white_check_mark: 389 packages built:

- _7-zip
- _7-zip-rar
- _7-zip-rar.lib
- _7-zip.lib
- _7zz
- _7zz-rar
- _7zz-rar.lib
- _7zz.lib
- adminer
- agorakit
- baikal
- bink-player
- binwalk
- bitwuzla
- bookstack
- bottles
- bottles-unwrapped
- composer-require-checker
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- davis
- diffoscope
- diffoscope.dist
- diffoscope.man
- drupal
- dtrx
- dtrx.dist
- eaglemode
- engelsystem
- exactaudiocopy
- far2l
- figma-linux
- firefly-iii-data-importer
- flarum
- fuse-7z-ng
- gearlever
- ghidra-extensions.ghidraninja-ghidra-scripts
- grocy
- hostsblock
- invoiceplane
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- kcc
- kcc.dist
- kdePackages.bomber
- kdePackages.bomber.debug
- kdePackages.bomber.dev
- kdePackages.bomber.devtools
- kdePackages.bovo
- kdePackages.bovo.debug
- kdePackages.bovo.dev
- kdePackages.bovo.devtools
- kdePackages.granatier
- kdePackages.granatier.debug
- kdePackages.granatier.dev
- kdePackages.granatier.devtools
- kdePackages.kapman
- kdePackages.kapman.debug
- kdePackages.kapman.dev
- kdePackages.kapman.devtools
- kdePackages.katomic
- kdePackages.katomic.debug
- kdePackages.katomic.dev
- kdePackages.katomic.devtools
- kdePackages.kblackbox
- kdePackages.kblackbox.debug
- kdePackages.kblackbox.dev
- kdePackages.kblackbox.devtools
- kdePackages.kblocks
- kdePackages.kblocks.debug
- kdePackages.kblocks.dev
- kdePackages.kblocks.devtools
- kdePackages.kbounce
- kdePackages.kbounce.debug
- kdePackages.kbounce.dev
- kdePackages.kbounce.devtools
- kdePackages.kbreakout
- kdePackages.kbreakout.debug
- kdePackages.kbreakout.dev
- kdePackages.kbreakout.devtools
- kdePackages.kdiamond
- kdePackages.kdiamond.debug
- kdePackages.kdiamond.dev
- kdePackages.kdiamond.devtools
- kdePackages.kfourinline
- kdePackages.kfourinline.debug
- kdePackages.kfourinline.dev
- kdePackages.kfourinline.devtools
- kdePackages.kgoldrunner
- kdePackages.kgoldrunner.debug
- kdePackages.kgoldrunner.dev
- kdePackages.kgoldrunner.devtools
- kdePackages.kigo
- kdePackages.kigo.debug
- kdePackages.kigo.dev
- kdePackages.kigo.devtools
- kdePackages.killbots
- kdePackages.killbots.debug
- kdePackages.killbots.dev
- kdePackages.killbots.devtools
- kdePackages.kiriki
- kdePackages.kiriki.debug
- kdePackages.kiriki.dev
- kdePackages.kiriki.devtools
- kdePackages.kjumpingcube
- kdePackages.kjumpingcube.debug
- kdePackages.kjumpingcube.dev
- kdePackages.kjumpingcube.devtools
- kdePackages.klickety
- kdePackages.klickety.debug
- kdePackages.klickety.dev
- kdePackages.klickety.devtools
- kdePackages.klines
- kdePackages.klines.debug
- kdePackages.klines.dev
- kdePackages.klines.devtools
- kdePackages.kmahjongg
- kdePackages.kmahjongg.debug
- kdePackages.kmahjongg.dev
- kdePackages.kmahjongg.devtools
- kdePackages.kmines
- kdePackages.kmines.debug
- kdePackages.kmines.dev
- kdePackages.kmines.devtools
- kdePackages.knavalbattle
- kdePackages.knavalbattle.debug
- kdePackages.knavalbattle.dev
- kdePackages.knavalbattle.devtools
- kdePackages.knetwalk
- kdePackages.knetwalk.debug
- kdePackages.knetwalk.dev
- kdePackages.knetwalk.devtools
- kdePackages.knights
- kdePackages.knights.debug
- kdePackages.knights.dev
- kdePackages.knights.devtools
- kdePackages.kolf
- kdePackages.kolf.debug
- kdePackages.kolf.dev
- kdePackages.kolf.devtools
- kdePackages.kollision
- kdePackages.kollision.debug
- kdePackages.kollision.dev
- kdePackages.kollision.devtools
- kdePackages.konquest
- kdePackages.konquest.debug
- kdePackages.konquest.dev
- kdePackages.konquest.devtools
- kdePackages.kpat
- kdePackages.kpat.debug
- kdePackages.kpat.dev
- kdePackages.kpat.devtools
- kdePackages.kreversi
- kdePackages.kreversi.debug
- kdePackages.kreversi.dev
- kdePackages.kreversi.devtools
- kdePackages.kshisen
- kdePackages.kshisen.debug
- kdePackages.kshisen.dev
- kdePackages.kshisen.devtools
- kdePackages.ksirk
- kdePackages.ksirk.debug
- kdePackages.ksirk.dev
- kdePackages.ksirk.devtools
- kdePackages.ksnakeduel
- kdePackages.ksnakeduel.debug
- kdePackages.ksnakeduel.dev
- kdePackages.ksnakeduel.devtools
- kdePackages.kspaceduel
- kdePackages.kspaceduel.debug
- kdePackages.kspaceduel.dev
- kdePackages.kspaceduel.devtools
- kdePackages.ksquares
- kdePackages.ksquares.debug
- kdePackages.ksquares.dev
- kdePackages.ksquares.devtools
- kdePackages.ksudoku
- kdePackages.ksudoku.debug
- kdePackages.ksudoku.dev
- kdePackages.ksudoku.devtools
- kdePackages.ktuberling
- kdePackages.ktuberling.debug
- kdePackages.ktuberling.dev
- kdePackages.ktuberling.devtools
- kdePackages.kubrick
- kdePackages.kubrick.debug
- kdePackages.kubrick.dev
- kdePackages.kubrick.devtools
- kdePackages.libkdegames
- kdePackages.libkdegames.debug
- kdePackages.libkdegames.dev
- kdePackages.libkdegames.devtools
- kdePackages.libkmahjongg
- kdePackages.libkmahjongg.debug
- kdePackages.libkmahjongg.dev
- kdePackages.libkmahjongg.devtools
- kdePackages.lskat
- kdePackages.lskat.debug
- kdePackages.lskat.dev
- kdePackages.lskat.devtools
- kdePackages.palapeli
- kdePackages.palapeli.debug
- kdePackages.palapeli.dev
- kdePackages.palapeli.devtools
- kdePackages.picmi
- kdePackages.picmi.debug
- kdePackages.picmi.dev
- kdePackages.picmi.devtools
- kdePackages.skladnik
- kdePackages.skladnik.debug
- kdePackages.skladnik.dev
- kdePackages.skladnik.devtools
- kimai
- kissat
- kissat.dev
- kissat.lib
- laravel
- librenms
- libsForQt5.ark (plasma5Packages.ark)
- libsForQt5.ark.dev (plasma5Packages.ark.dev)
- lightburn
- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_12.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_12_hardened.prl-tools)
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_6.prl-tools
- linuxPackages_6_6_hardened.prl-tools (linuxKernel.packages.linux_6_6_hardened.prl-tools)
- linuxPackages-libre.ply (linuxKernel.packages.linux_libre.ply)
- linuxPackages_lqx.ply (linuxKernel.packages.linux_lqx.ply)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod_latest.ply (linuxKernel.packages.linux_xanmod_latest.ply, linuxPackages_xanmod_stable.ply)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- lutris
- lutris-free
- lutris-unwrapped
- mcomix
- mcomix.dist
- movim
- n98-magerun
- n98-magerun2
- nero-umu
- nexusmods-app
- nexusmods-app-unfree
- p7zip
- p7zip-rar
- p7zip-rar.doc
- p7zip-rar.lib
- p7zip-rar.man
- p7zip.doc
- p7zip.lib
- p7zip.man
- paratest
- part-db
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- pdepend
- peazip
- pest
- phel
- php81Packages.box (php82Packages.box, php83Packages.box, php84Packages.box)
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-codesniffer
- php81Packages.php-parallel-lint
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psysh
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- php84Packages.castor
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- playonlinux
- pretty-php
- protontricks
- protontricks.dist
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.extractcode-7z
- python312Packages.extractcode-7z.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.extractcode-7z
- python313Packages.extractcode-7z.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- r2mod_cli
- rarcrack
- roave-backward-compatibility-check
- robo
- rounded-mgenplus
- sabnzbd
- shanggu-fonts
- shanggu-fonts.mono
- shanggu-fonts.round
- shanggu-fonts.sans
- shanggu-fonts.serif
- simplesamlphp
- skyscraper
- snipe-it
- svp
- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
- unblob
- unblob.dist
- unetbootin
- vimPlugins.phpactor
- vinegar
- vk-cli
- voicevox
- vtfedit
- wargus
- warzone2100
- webex
- win-spice
- winetricks
- woeusb
- woeusb-ng
- woeusb-ng.dist
- xarchiver
- yaneuraou
- yazi
- zdoom

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 41 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- jetbrains.idea-community-src
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- kinect-audio-setup
- linuxKernel.packages.linux_5_10.ply
- linuxPackages_5_10_hardened.ply (linuxKernel.packages.linux_5_10_hardened.ply)
- linuxKernel.packages.linux_5_15.ply
- linuxPackages_5_15_hardened.ply (linuxKernel.packages.linux_5_15_hardened.ply)
- linuxKernel.packages.linux_5_4.ply
- linuxKernel.packages.linux_5_4.prl-tools
- linuxPackages_5_4_hardened.ply (linuxKernel.packages.linux_5_4_hardened.ply)
- linuxKernel.packages.linux_6_1.ply
- linuxPackages.ply (linuxKernel.packages.linux_6_12.ply)
- linuxPackages_hardened.ply (linuxPackages_6_12_hardened.ply)
- linuxKernel.packages.linux_6_15.ply
- linuxPackages_latest.ply (linuxKernel.packages.linux_6_16.ply)
- linuxPackages_6_1_hardened.ply (linuxKernel.packages.linux_6_1_hardened.ply)
- linuxKernel.packages.linux_6_6.ply
- linuxPackages_6_6_hardened.ply (linuxKernel.packages.linux_6_6_hardened.ply)
- linuxPackages_latest-libre.ply (linuxKernel.packages.linux_latest_libre.ply)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- portmod
- portmod.dist
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.extractcode
- python312Packages.extractcode.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.extractcode
- python313Packages.extractcode.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- yandex-music
- zdoom

  :white_check_mark: 364 packages built:

- _7-zip
- _7-zip-rar
- _7-zip-rar.lib
- _7-zip.lib
- _7zz
- _7zz-rar
- _7zz-rar.lib
- _7zz.lib
- adminer
- agorakit
- baikal
- binwalk
- bitwuzla
- bookstack
- bottles
- bottles-unwrapped
- composer-require-checker
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- davis
- drupal
- dsq
- dtrx
- dtrx.dist
- eaglemode
- engelsystem
- far2l
- figma-linux
- firefly-iii-data-importer
- flarum
- fuse-7z-ng
- gearlever
- ghidra-extensions.ghidraninja-ghidra-scripts
- grocy
- hostsblock
- invoiceplane
- kcc
- kcc.dist
- kdePackages.bomber
- kdePackages.bomber.debug
- kdePackages.bomber.dev
- kdePackages.bomber.devtools
- kdePackages.bovo
- kdePackages.bovo.debug
- kdePackages.bovo.dev
- kdePackages.bovo.devtools
- kdePackages.granatier
- kdePackages.granatier.debug
- kdePackages.granatier.dev
- kdePackages.granatier.devtools
- kdePackages.kapman
- kdePackages.kapman.debug
- kdePackages.kapman.dev
- kdePackages.kapman.devtools
- kdePackages.katomic
- kdePackages.katomic.debug
- kdePackages.katomic.dev
- kdePackages.katomic.devtools
- kdePackages.kblackbox
- kdePackages.kblackbox.debug
- kdePackages.kblackbox.dev
- kdePackages.kblackbox.devtools
- kdePackages.kblocks
- kdePackages.kblocks.debug
- kdePackages.kblocks.dev
- kdePackages.kblocks.devtools
- kdePackages.kbounce
- kdePackages.kbounce.debug
- kdePackages.kbounce.dev
- kdePackages.kbounce.devtools
- kdePackages.kbreakout
- kdePackages.kbreakout.debug
- kdePackages.kbreakout.dev
- kdePackages.kbreakout.devtools
- kdePackages.kdiamond
- kdePackages.kdiamond.debug
- kdePackages.kdiamond.dev
- kdePackages.kdiamond.devtools
- kdePackages.kfourinline
- kdePackages.kfourinline.debug
- kdePackages.kfourinline.dev
- kdePackages.kfourinline.devtools
- kdePackages.kgoldrunner
- kdePackages.kgoldrunner.debug
- kdePackages.kgoldrunner.dev
- kdePackages.kgoldrunner.devtools
- kdePackages.kigo
- kdePackages.kigo.debug
- kdePackages.kigo.dev
- kdePackages.kigo.devtools
- kdePackages.killbots
- kdePackages.killbots.debug
- kdePackages.killbots.dev
- kdePackages.killbots.devtools
- kdePackages.kiriki
- kdePackages.kiriki.debug
- kdePackages.kiriki.dev
- kdePackages.kiriki.devtools
- kdePackages.kjumpingcube
- kdePackages.kjumpingcube.debug
- kdePackages.kjumpingcube.dev
- kdePackages.kjumpingcube.devtools
- kdePackages.klickety
- kdePackages.klickety.debug
- kdePackages.klickety.dev
- kdePackages.klickety.devtools
- kdePackages.klines
- kdePackages.klines.debug
- kdePackages.klines.dev
- kdePackages.klines.devtools
- kdePackages.kmahjongg
- kdePackages.kmahjongg.debug
- kdePackages.kmahjongg.dev
- kdePackages.kmahjongg.devtools
- kdePackages.kmines
- kdePackages.kmines.debug
- kdePackages.kmines.dev
- kdePackages.kmines.devtools
- kdePackages.knavalbattle
- kdePackages.knavalbattle.debug
- kdePackages.knavalbattle.dev
- kdePackages.knavalbattle.devtools
- kdePackages.knetwalk
- kdePackages.knetwalk.debug
- kdePackages.knetwalk.dev
- kdePackages.knetwalk.devtools
- kdePackages.knights
- kdePackages.knights.debug
- kdePackages.knights.dev
- kdePackages.knights.devtools
- kdePackages.kolf
- kdePackages.kolf.debug
- kdePackages.kolf.dev
- kdePackages.kolf.devtools
- kdePackages.kollision
- kdePackages.kollision.debug
- kdePackages.kollision.dev
- kdePackages.kollision.devtools
- kdePackages.konquest
- kdePackages.konquest.debug
- kdePackages.konquest.dev
- kdePackages.konquest.devtools
- kdePackages.kpat
- kdePackages.kpat.debug
- kdePackages.kpat.dev
- kdePackages.kpat.devtools
- kdePackages.kreversi
- kdePackages.kreversi.debug
- kdePackages.kreversi.dev
- kdePackages.kreversi.devtools
- kdePackages.kshisen
- kdePackages.kshisen.debug
- kdePackages.kshisen.dev
- kdePackages.kshisen.devtools
- kdePackages.ksirk
- kdePackages.ksirk.debug
- kdePackages.ksirk.dev
- kdePackages.ksirk.devtools
- kdePackages.ksnakeduel
- kdePackages.ksnakeduel.debug
- kdePackages.ksnakeduel.dev
- kdePackages.ksnakeduel.devtools
- kdePackages.kspaceduel
- kdePackages.kspaceduel.debug
- kdePackages.kspaceduel.dev
- kdePackages.kspaceduel.devtools
- kdePackages.ksquares
- kdePackages.ksquares.debug
- kdePackages.ksquares.dev
- kdePackages.ksquares.devtools
- kdePackages.ksudoku
- kdePackages.ksudoku.debug
- kdePackages.ksudoku.dev
- kdePackages.ksudoku.devtools
- kdePackages.ktuberling
- kdePackages.ktuberling.debug
- kdePackages.ktuberling.dev
- kdePackages.ktuberling.devtools
- kdePackages.kubrick
- kdePackages.kubrick.debug
- kdePackages.kubrick.dev
- kdePackages.kubrick.devtools
- kdePackages.libkdegames
- kdePackages.libkdegames.debug
- kdePackages.libkdegames.dev
- kdePackages.libkdegames.devtools
- kdePackages.libkmahjongg
- kdePackages.libkmahjongg.debug
- kdePackages.libkmahjongg.dev
- kdePackages.libkmahjongg.devtools
- kdePackages.lskat
- kdePackages.lskat.debug
- kdePackages.lskat.dev
- kdePackages.lskat.devtools
- kdePackages.palapeli
- kdePackages.palapeli.debug
- kdePackages.palapeli.dev
- kdePackages.palapeli.devtools
- kdePackages.picmi
- kdePackages.picmi.debug
- kdePackages.picmi.dev
- kdePackages.picmi.devtools
- kdePackages.skladnik
- kdePackages.skladnik.debug
- kdePackages.skladnik.dev
- kdePackages.skladnik.devtools
- kimai
- kissat
- kissat.dev
- kissat.lib
- laravel
- librenms
- libsForQt5.ark (plasma5Packages.ark)
- libsForQt5.ark.dev (plasma5Packages.ark.dev)
- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_12.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_12_hardened.prl-tools)
- linuxKernel.packages.linux_6_15.prl-tools
- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_16.prl-tools)
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_6.prl-tools
- linuxPackages_6_6_hardened.prl-tools (linuxKernel.packages.linux_6_6_hardened.prl-tools)
- linuxPackages-libre.ply (linuxKernel.packages.linux_libre.ply)
- linuxPackages_lqx.ply (linuxKernel.packages.linux_lqx.ply)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod_latest.ply (linuxKernel.packages.linux_xanmod_latest.ply, linuxPackages_xanmod_stable.ply)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- mcomix
- mcomix.dist
- movim
- n98-magerun
- n98-magerun2
- nexusmods-app
- nexusmods-app-unfree
- p7zip
- p7zip-rar
- p7zip-rar.doc
- p7zip-rar.lib
- p7zip-rar.man
- p7zip.doc
- p7zip.lib
- p7zip.man
- paratest
- part-db
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- pdepend
- peazip
- pest
- phel
- php81Packages.box (php82Packages.box, php83Packages.box, php84Packages.box)
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-codesniffer
- php81Packages.php-parallel-lint
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psysh
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- php84Packages.castor
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- pretty-php
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.extractcode-7z
- python312Packages.extractcode-7z.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.extractcode-7z
- python313Packages.extractcode-7z.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- r2mod_cli
- rarcrack
- roave-backward-compatibility-check
- robo
- rounded-mgenplus
- sabnzbd
- shanggu-fonts
- shanggu-fonts.mono
- shanggu-fonts.round
- shanggu-fonts.sans
- shanggu-fonts.serif
- simplesamlphp
- skyscraper
- snipe-it
- unblob
- unblob.dist
- vimPlugins.phpactor
- voicevox
- wargus
- warzone2100
- win-spice
- winetricks
- woeusb-ng
- woeusb-ng.dist
- xarchiver
- yaneuraou
- yazi

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxPackages_5_10_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxKernel.packages.linux_5_15.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxPackages_5_15_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxKernel.packages.linux_5_4.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_mcsafe_64.S : ../../../../../arch/powerpc/lib/memcpy_mcsafe_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 30

Archives with Errors: 1

Sub items Errors: 30</pre>

linuxPackages_5_4_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_mcsafe_64.S : ../../../../../arch/powerpc/lib/memcpy_mcsafe_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 30

Archives with Errors: 1

Sub items Errors: 30</pre>

linuxKernel.packages.linux_6_1.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-6.1.147/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 47

Archives with Errors: 1

Sub items Errors: 47</pre>

linuxPackages.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 41

Archives with Errors: 1

Sub items Errors: 41</pre>

linuxPackages_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 41

Archives with Errors: 1

Sub items Errors: 41</pre>

linuxKernel.packages.linux_6_15.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.15.9/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 57

Archives with Errors: 1

Sub items Errors: 57</pre>

linuxPackages_latest.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.16/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 57

Archives with Errors: 1

Sub items Errors: 57</pre>

linuxPackages_6_1_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 47

Archives with Errors: 1

Sub items Errors: 47</pre>

linuxKernel.packages.linux_6_6.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.6.101/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 53

Archives with Errors: 1

Sub items Errors: 53</pre>

linuxPackages_6_6_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 53

Archives with Errors: 1

Sub items Errors: 53</pre>

portmod
<pre>FAILED test/test_vfs.py::test_find_file - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
FAILED test/test_vfs.py::test_local_vfs - assert (None)
FAILED test/test_vfs.py::test_remove_vfs - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_validate - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[True] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[False] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_search - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_use - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_mirror - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global_on_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_texture_size_override - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
= 45 failed, 116 passed, 4 skipped, 11 deselected, 1 xfailed, 16 errors in 41.40s =</pre>

python312Packages.datalad-next
<pre>    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pm7qn4b2r6jfwp62rljdqpqhv69zmwm3-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python312Packages.extractcode
<pre>FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_7zip_with_weird_filenames_with_sevenzip_posix - assert ['/weird_name...e 'file", ...] == ['/weird_name...e 'file", ...]
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_ar_with_weird_filenames_with_sevenzip_posix - AssertionError: assert ['/:.1.gz', '... '/COM4', ...] == ['/:.1.gz', '... '...
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_cpio_with_weird_filenames_with_sevenzip_posix - assert ['/weird_name...e 'file", ...] == ['/weird_name...e 'file", ...]
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_tar_with_weird_filenames_with_sevenzip_posix - assert ['/weird_name...e 'file", ...] == ['/weird_name...e 'file", ...]
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_zip_with_weird_filenames_with_sevenzip_posix - assert ['/weird_name...e 'file", ...] == ['/weird_name...e 'file", ...]
FAILED tests/test_sevenzip.py::TestSevenZipListEntries::test_list_entries_of_special_tar - TypeError: can only concatenate list (not "str") to list
FAILED tests/test_sevenzip.py::TestSevenZipListEntries::test_list_entries_with_weird_names_7z - TypeError: can only concatenate list (not "str") to list
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_ar - AssertionError: assert ['/COM1__1.tx...'/COM5_', ...] == ['/:.1.gz', '... '...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_cpio - AssertionError: assert ['/weird_name...__1.txt', ...] == ['/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_tar - AssertionError: assert ['/weird_name...__1.txt', ...] == ['/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_zip - AssertionError: assert ['/weird_name...__1.txt', ...] == ['/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_with_weird_names_7z - AssertionError: assert ['/weird_name...M1_.txt', ...] == ['/weird_name.../[...
XFAIL tests/test_archive.py::TestZip::test_extract_zip_with_relative_path_deeply_nested_with_7zip_posix_py3 - Expectations are different on Windows and this may fail on Windows
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data_py3 - Fails for now on Python 3
XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_rar_with_weird_filenames_with_sevenzip_posix
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_misc_webkit_opensource_patches_sync_xhr_patch - reason:
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_problematic_opensso_patch - reason:
===== 14 failed, 486 passed, 30 skipped, 7 xfailed, 19 warnings in 12.04s ======</pre>

python313Packages.datalad-next
<pre>  File "/nix/store/igymjxbng76fwbmdjjj4zjm9libbjhma-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.extractcode
<pre>FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_7zip_with_weird_filenames_with_sevenzip_posix - assert ['/weird_name...e 'file", ...] == ['/weird_name...e 'file", ...]
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_ar_with_weird_filenames_with_sevenzip_posix - AssertionError: assert ['/:.1.gz', '... '/COM4', ...] == ['/:.1.gz', '... '...
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_cpio_with_weird_filenames_with_sevenzip_posix - assert ['/weird_name...e 'file", ...] == ['/weird_name...e 'file", ...]
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_tar_with_weird_filenames_with_sevenzip_posix - assert ['/weird_name...e 'file", ...] == ['/weird_name...e 'file", ...]
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_zip_with_weird_filenames_with_sevenzip_posix - assert ['/weird_name...e 'file", ...] == ['/weird_name...e 'file", ...]
FAILED tests/test_sevenzip.py::TestSevenZipListEntries::test_list_entries_of_special_tar - TypeError: can only concatenate list (not "str") to list
FAILED tests/test_sevenzip.py::TestSevenZipListEntries::test_list_entries_with_weird_names_7z - TypeError: can only concatenate list (not "str") to list
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_cpio - AssertionError: assert ['/weird_name...__1.txt', ...] == ['/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_ar - AssertionError: assert ['/COM1__1.tx...'/COM5_', ...] == ['/:.1.gz', '... '...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_with_weird_names_7z - AssertionError: assert ['/weird_name...M1_.txt', ...] == ['/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_tar - AssertionError: assert ['/weird_name...__1.txt', ...] == ['/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_zip - AssertionError: assert ['/weird_name...__1.txt', ...] == ['/weird_name.../[...
XFAIL tests/test_archive.py::TestZip::test_extract_zip_with_relative_path_deeply_nested_with_7zip_posix_py3 - Expectations are different on Windows and this may fail on Windows
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data_py3 - Fails for now on Python 3
XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_rar_with_weird_filenames_with_sevenzip_posix
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_misc_webkit_opensource_patches_sync_xhr_patch - reason:
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_problematic_opensso_patch - reason:
===== 14 failed, 486 passed, 30 skipped, 7 xfailed, 19 warnings in 15.26s ======</pre>

zdoom
<pre>/build/src/asm_x86_64/tmap3.s:116: Error: unknown mnemonic `movb' -- `movb %sil,3(%rdi,%rcx)'
/build/src/asm_x86_64/tmap3.s:118: Error: unknown mnemonic `addq' -- `addq $320,%rcx'
/build/src/asm_x86_64/tmap3.s:119: Error: unknown mnemonic `jl' -- `jl loopit'
/build/src/asm_x86_64/tmap3.s:121: Error: unknown mnemonic `movl' -- `movl %r8d,vplce(%rip)'
/build/src/asm_x86_64/tmap3.s:122: Error: unknown mnemonic `movl' -- `movl %r9d,vplce+4(%rip)'
/build/src/asm_x86_64/tmap3.s:123: Error: unknown mnemonic `movl' -- `movl %r10d,vplce+8(%rip)'
/build/src/asm_x86_64/tmap3.s:124: Error: unknown mnemonic `movl' -- `movl %r11d,vplce+12(%rip)'
/build/src/asm_x86_64/tmap3.s:127: Error: unknown mnemonic `addq' -- `addq $8,%rsp'
/build/src/asm_x86_64/tmap3.s:129: Error: unknown mnemonic `pop' -- `pop %rsi'
/build/src/asm_x86_64/tmap3.s:130: Error: unknown mnemonic `pop' -- `pop %rbp'
/build/src/asm_x86_64/tmap3.s:131: Error: unknown mnemonic `pop' -- `pop %r12'
/build/src/asm_x86_64/tmap3.s:132: Error: unknown mnemonic `pop' -- `pop %r13'
/build/src/asm_x86_64/tmap3.s:133: Error: unknown mnemonic `pop' -- `pop %r14'
/build/src/asm_x86_64/tmap3.s:134: Error: unknown mnemonic `pop' -- `pop %r15'
/build/src/asm_x86_64/tmap3.s:135: Error: unknown mnemonic `pop' -- `pop %rdi'
/build/src/asm_x86_64/tmap3.s:136: Error: unknown mnemonic `pop' -- `pop %rbx'
make[2]: *** [src/CMakeFiles/zdoom.dir/build.make:89: src/CMakeFiles/zdoom.dir/asm_x86_64/tmap3.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:700: src/CMakeFiles/zdoom.dir/all] Error 2
make: *** [Makefile:91: all] Error 2</pre>

---

### `x86_64-darwin` (sandbox = relaxed)

  :x: 68 packages failed to build:

- _7-zip
- _7-zip-rar
- _7-zip-rar.lib
- _7-zip.lib
- binwalk
- bitwuzla
- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- dockutil
- dsq
- dtrx
- dtrx.dist
- far2l
- ghidra-extensions.ghidraninja-ghidra-scripts
- hostsblock
- jprofiler
- kcc
- kcc.dist
- kissat
- kissat.dev
- kissat.lib
- macos-instantview
- mas
- mcomix
- mcomix.dist
- mysides
- p7zip
- p7zip-rar
- p7zip-rar.doc
- p7zip-rar.lib
- p7zip-rar.man
- p7zip.doc
- p7zip.lib
- p7zip.man
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- python312Packages.datalad
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.datalad.dist
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- r2mod_cli
- rarcrack
- rounded-mgenplus
- shanggu-fonts
- shanggu-fonts.mono
- shanggu-fonts.round
- shanggu-fonts.sans
- shanggu-fonts.serif
- unblob
- unblob.dist
- voicevox
- winetricks
- xarchiver

  :white_check_mark: 133 packages built:

- _7zz
- _7zz-rar
- _7zz-rar.lib
- _7zz.lib
- adminer
- agorakit
- airbuddy
- aldente
- archi
- baikal
- bartender
- bookstack
- composer-require-checker
- davis
- dbgate
- drupal
- engelsystem
- febio
- febio-studio
- firefly-iii-data-importer
- flarum
- ghostty-bin
- ghostty-bin.man
- ghostty-bin.shell_integration
- ghostty-bin.terminfo
- ghostty-bin.vim
- grocy
- hamrs-pro
- invoiceplane
- joplin-desktop
- kimai
- laravel
- losslesscut-bin
- macskk
- mkl
- movim
- n98-magerun
- n98-magerun2
- nosql-workbench
- notesnook
- obsidian
- paratest
- pdepend
- pest
- phel
- php81Packages.box (php82Packages.box, php83Packages.box, php84Packages.box)
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-codesniffer
- php81Packages.php-parallel-lint
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psysh
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- php84Packages.castor
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- positron-bin
- pretty-php
- python312Packages.mkl-service
- python312Packages.mkl-service.dist
- python313Packages.mkl-service
- python313Packages.mkl-service.dist
- quba
- quiet
- roam-research
- roave-backward-compatibility-check
- robo
- signal-desktop-bin
- simplesamlphp
- snipe-it
- tableplus
- unnaturalscrollwheels
- vimPlugins.phpactor
- wechat
- yaneuraou
- yazi

---

Error logs: `x86_64-darwin`

_7-zip
<pre>c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdateAction.o ../../UI/Common/UpdateAction.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdateCallback.o ../../UI/Common/UpdateCallback.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdatePair.o ../../UI/Common/UpdatePair.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdateProduce.o ../../UI/Common/UpdateProduce.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/BenchCon.o ../../UI/Console/BenchCon.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/ConsoleClose.o ../../UI/Console/ConsoleClose.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/ExtractCallbackConsole.o ../../UI/Console/ExtractCallbackConsole.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/HashCon.o ../../UI/Console/HashCon.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/List.o ../../UI/Console/List.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/Main.o -DZ7_PROG_VARIANT_R  ../../UI/Console/Main.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/MainAr.o ../../UI/Console/MainAr.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/OpenCallbackConsole.o ../../UI/Console/OpenCallbackConsole.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/PercentPrinter.o ../../UI/Console/PercentPrinter.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdateCallbackConsole.o ../../UI/Console/UpdateCallbackConsole.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UserInputUtils.o ../../UI/Console/UserInputUtils.cpp
c++ -o b/m_x64/7zr -s -arch x86_64 -DNDEBUG       b/m_x64/7zCrc.o b/m_x64/7zCrcOpt.o b/m_x64/7zStream.o b/m_x64/Aes.o b/m_x64/AesOpt.o b/m_x64/Alloc.o b/m_x64/Bcj2.o b/m_x64/Bcj2Enc.o b/m_x64/Bra.o b/m_x64/Bra86.o b/m_x64/BraIA64.o b/m_x64/CpuArch.o b/m_x64/Delta.o b/m_x64/LzFind.o b/m_x64/Lzma2Dec.o b/m_x64/Lzma2DecMt.o b/m_x64/Lzma2Enc.o b/m_x64/LzmaDec.o b/m_x64/LzmaEnc.o b/m_x64/MtCoder.o b/m_x64/MtDec.o b/m_x64/Sha256.o b/m_x64/Sha256Opt.o b/m_x64/SwapBytes.o b/m_x64/Xz.o b/m_x64/XzDec.o b/m_x64/XzEnc.o b/m_x64/XzIn.o b/m_x64/XzCrc64.o b/m_x64/XzCrc64Opt.o  b/m_x64/LzFindMt.o b/m_x64/LzFindOpt.o b/m_x64/Threads.o b/m_x64/StreamBinder.o b/m_x64/VirtThread.o  b/m_x64/MyWindows.o  b/m_x64/CommandLineParser.o b/m_x64/CRC.o b/m_x64/CrcReg.o b/m_x64/DynLimBuf.o b/m_x64/IntToString.o b/m_x64/ListFileUtils.o b/m_x64/LzFindPrepare.o b/m_x64/MyString.o b/m_x64/MyVector.o b/m_x64/NewHandler.o b/m_x64/Sha256Prepare.o b/m_x64/Sha256Reg.o b/m_x64/StdInStream.o b/m_x64/StdOutStream.o b/m_x64/StringConvert.o b/m_x64/StringToInt.o b/m_x64/UTFConvert.o b/m_x64/Wildcard.o b/m_x64/XzCrc64Init.o b/m_x64/XzCrc64Reg.o  b/m_x64/ErrorMsg.o b/m_x64/FileDir.o b/m_x64/FileFind.o b/m_x64/FileIO.o b/m_x64/FileLink.o b/m_x64/FileName.o b/m_x64/PropVariant.o b/m_x64/PropVariantConv.o b/m_x64/System.o b/m_x64/SystemInfo.o b/m_x64/TimeUtils.o  b/m_x64/Bcj2Coder.o b/m_x64/Bcj2Register.o b/m_x64/BcjCoder.o b/m_x64/BcjRegister.o b/m_x64/BranchMisc.o b/m_x64/BranchRegister.o b/m_x64/ByteSwap.o b/m_x64/CopyCoder.o b/m_x64/CopyRegister.o b/m_x64/DeltaFilter.o b/m_x64/Lzma2Decoder.o b/m_x64/Lzma2Encoder.o b/m_x64/Lzma2Register.o b/m_x64/LzmaDecoder.o b/m_x64/LzmaEncoder.o b/m_x64/LzmaRegister.o b/m_x64/XzDecoder.o b/m_x64/XzEncoder.o  b/m_x64/7zAes.o b/m_x64/7zAesRegister.o b/m_x64/MyAes.o b/m_x64/MyAesReg.o b/m_x64/RandGen.o  b/m_x64/CreateCoder.o b/m_x64/CWrappers.o b/m_x64/FilePathAutoRename.o b/m_x64/FileStreams.o b/m_x64/InBuffer.o b/m_x64/InOutTempBuffer.o b/m_x64/FilterCoder.o b/m_x64/LimitedStreams.o b/m_x64/MethodId.o b/m_x64/MethodProps.o b/m_x64/MultiOutStream.o b/m_x64/OffsetStream.o b/m_x64/OutBuffer.o b/m_x64/ProgressUtils.o b/m_x64/PropId.o b/m_x64/StreamObjects.o b/m_x64/StreamUtils.o b/m_x64/UniqBlocks.o  b/m_x64/LzmaHandler.o b/m_x64/SplitHandler.o b/m_x64/XzHandler.o  b/m_x64/CoderMixer2.o b/m_x64/DummyOutStream.o b/m_x64/HandlerOut.o b/m_x64/InStreamWithCRC.o b/m_x64/ItemNameUtils.o b/m_x64/MultiStream.o b/m_x64/OutStreamWithCRC.o b/m_x64/ParseProperties.o  b/m_x64/7zCompressionMode.o b/m_x64/7zDecode.o b/m_x64/7zEncode.o b/m_x64/7zExtract.o b/m_x64/7zFolderInStream.o b/m_x64/7zHandler.o b/m_x64/7zHandlerOut.o b/m_x64/7zHeader.o b/m_x64/7zIn.o b/m_x64/7zOut.o b/m_x64/7zProperties.o b/m_x64/7zRegister.o b/m_x64/7zSpecStream.o b/m_x64/7zUpdate.o  b/m_x64/ArchiveCommandLine.o b/m_x64/ArchiveExtractCallback.o b/m_x64/ArchiveOpenCallback.o b/m_x64/Bench.o b/m_x64/DefaultName.o b/m_x64/EnumDirItems.o b/m_x64/Extract.o b/m_x64/ExtractingFilePath.o b/m_x64/HashCalc.o b/m_x64/LoadCodecs.o b/m_x64/OpenArchive.o b/m_x64/PropIDUtils.o b/m_x64/SetProperties.o b/m_x64/SortUtils.o b/m_x64/TempFiles.o b/m_x64/Update.o b/m_x64/UpdateAction.o b/m_x64/UpdateCallback.o b/m_x64/UpdatePair.o b/m_x64/UpdateProduce.o  b/m_x64/BenchCon.o b/m_x64/ConsoleClose.o b/m_x64/ExtractCallbackConsole.o b/m_x64/HashCon.o b/m_x64/List.o b/m_x64/Main.o b/m_x64/MainAr.o b/m_x64/OpenCallbackConsole.o b/m_x64/PercentPrinter.o b/m_x64/UpdateCallbackConsole.o b/m_x64/UserInputUtils.o    -lpthread -ldl
ld: warning: option -s is obsolete and being ignored
make[1]: Leaving directory '/nix/build/nix-build-7-zip-25.01.drv-3790-782074170/source/CPP/7zip/Bundles/Alone7z'
Copying 7zr to build
cp CPP/7zip/Bundles/Alone7z/b/*/7zr build/</pre>

_7-zip-rar
<pre>c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdateAction.o ../../UI/Common/UpdateAction.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdateCallback.o ../../UI/Common/UpdateCallback.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdatePair.o ../../UI/Common/UpdatePair.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdateProduce.o ../../UI/Common/UpdateProduce.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/BenchCon.o ../../UI/Console/BenchCon.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/ConsoleClose.o ../../UI/Console/ConsoleClose.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/ExtractCallbackConsole.o ../../UI/Console/ExtractCallbackConsole.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/HashCon.o ../../UI/Console/HashCon.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/List.o ../../UI/Console/List.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/Main.o -DZ7_PROG_VARIANT_R  ../../UI/Console/Main.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/MainAr.o ../../UI/Console/MainAr.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/OpenCallbackConsole.o ../../UI/Console/OpenCallbackConsole.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/PercentPrinter.o ../../UI/Console/PercentPrinter.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UpdateCallbackConsole.o ../../UI/Console/UpdateCallbackConsole.cpp
c++ -arch x86_64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_x64/UserInputUtils.o ../../UI/Console/UserInputUtils.cpp
c++ -o b/m_x64/7zr -s -arch x86_64 -DNDEBUG       b/m_x64/7zCrc.o b/m_x64/7zCrcOpt.o b/m_x64/7zStream.o b/m_x64/Aes.o b/m_x64/AesOpt.o b/m_x64/Alloc.o b/m_x64/Bcj2.o b/m_x64/Bcj2Enc.o b/m_x64/Bra.o b/m_x64/Bra86.o b/m_x64/BraIA64.o b/m_x64/CpuArch.o b/m_x64/Delta.o b/m_x64/LzFind.o b/m_x64/Lzma2Dec.o b/m_x64/Lzma2DecMt.o b/m_x64/Lzma2Enc.o b/m_x64/LzmaDec.o b/m_x64/LzmaEnc.o b/m_x64/MtCoder.o b/m_x64/MtDec.o b/m_x64/Sha256.o b/m_x64/Sha256Opt.o b/m_x64/SwapBytes.o b/m_x64/Xz.o b/m_x64/XzDec.o b/m_x64/XzEnc.o b/m_x64/XzIn.o b/m_x64/XzCrc64.o b/m_x64/XzCrc64Opt.o  b/m_x64/LzFindMt.o b/m_x64/LzFindOpt.o b/m_x64/Threads.o b/m_x64/StreamBinder.o b/m_x64/VirtThread.o  b/m_x64/MyWindows.o  b/m_x64/CommandLineParser.o b/m_x64/CRC.o b/m_x64/CrcReg.o b/m_x64/DynLimBuf.o b/m_x64/IntToString.o b/m_x64/ListFileUtils.o b/m_x64/LzFindPrepare.o b/m_x64/MyString.o b/m_x64/MyVector.o b/m_x64/NewHandler.o b/m_x64/Sha256Prepare.o b/m_x64/Sha256Reg.o b/m_x64/StdInStream.o b/m_x64/StdOutStream.o b/m_x64/StringConvert.o b/m_x64/StringToInt.o b/m_x64/UTFConvert.o b/m_x64/Wildcard.o b/m_x64/XzCrc64Init.o b/m_x64/XzCrc64Reg.o  b/m_x64/ErrorMsg.o b/m_x64/FileDir.o b/m_x64/FileFind.o b/m_x64/FileIO.o b/m_x64/FileLink.o b/m_x64/FileName.o b/m_x64/PropVariant.o b/m_x64/PropVariantConv.o b/m_x64/System.o b/m_x64/SystemInfo.o b/m_x64/TimeUtils.o  b/m_x64/Bcj2Coder.o b/m_x64/Bcj2Register.o b/m_x64/BcjCoder.o b/m_x64/BcjRegister.o b/m_x64/BranchMisc.o b/m_x64/BranchRegister.o b/m_x64/ByteSwap.o b/m_x64/CopyCoder.o b/m_x64/CopyRegister.o b/m_x64/DeltaFilter.o b/m_x64/Lzma2Decoder.o b/m_x64/Lzma2Encoder.o b/m_x64/Lzma2Register.o b/m_x64/LzmaDecoder.o b/m_x64/LzmaEncoder.o b/m_x64/LzmaRegister.o b/m_x64/XzDecoder.o b/m_x64/XzEncoder.o  b/m_x64/7zAes.o b/m_x64/7zAesRegister.o b/m_x64/MyAes.o b/m_x64/MyAesReg.o b/m_x64/RandGen.o  b/m_x64/CreateCoder.o b/m_x64/CWrappers.o b/m_x64/FilePathAutoRename.o b/m_x64/FileStreams.o b/m_x64/InBuffer.o b/m_x64/InOutTempBuffer.o b/m_x64/FilterCoder.o b/m_x64/LimitedStreams.o b/m_x64/MethodId.o b/m_x64/MethodProps.o b/m_x64/MultiOutStream.o b/m_x64/OffsetStream.o b/m_x64/OutBuffer.o b/m_x64/ProgressUtils.o b/m_x64/PropId.o b/m_x64/StreamObjects.o b/m_x64/StreamUtils.o b/m_x64/UniqBlocks.o  b/m_x64/LzmaHandler.o b/m_x64/SplitHandler.o b/m_x64/XzHandler.o  b/m_x64/CoderMixer2.o b/m_x64/DummyOutStream.o b/m_x64/HandlerOut.o b/m_x64/InStreamWithCRC.o b/m_x64/ItemNameUtils.o b/m_x64/MultiStream.o b/m_x64/OutStreamWithCRC.o b/m_x64/ParseProperties.o  b/m_x64/7zCompressionMode.o b/m_x64/7zDecode.o b/m_x64/7zEncode.o b/m_x64/7zExtract.o b/m_x64/7zFolderInStream.o b/m_x64/7zHandler.o b/m_x64/7zHandlerOut.o b/m_x64/7zHeader.o b/m_x64/7zIn.o b/m_x64/7zOut.o b/m_x64/7zProperties.o b/m_x64/7zRegister.o b/m_x64/7zSpecStream.o b/m_x64/7zUpdate.o  b/m_x64/ArchiveCommandLine.o b/m_x64/ArchiveExtractCallback.o b/m_x64/ArchiveOpenCallback.o b/m_x64/Bench.o b/m_x64/DefaultName.o b/m_x64/EnumDirItems.o b/m_x64/Extract.o b/m_x64/ExtractingFilePath.o b/m_x64/HashCalc.o b/m_x64/LoadCodecs.o b/m_x64/OpenArchive.o b/m_x64/PropIDUtils.o b/m_x64/SetProperties.o b/m_x64/SortUtils.o b/m_x64/TempFiles.o b/m_x64/Update.o b/m_x64/UpdateAction.o b/m_x64/UpdateCallback.o b/m_x64/UpdatePair.o b/m_x64/UpdateProduce.o  b/m_x64/BenchCon.o b/m_x64/ConsoleClose.o b/m_x64/ExtractCallbackConsole.o b/m_x64/HashCon.o b/m_x64/List.o b/m_x64/Main.o b/m_x64/MainAr.o b/m_x64/OpenCallbackConsole.o b/m_x64/PercentPrinter.o b/m_x64/UpdateCallbackConsole.o b/m_x64/UserInputUtils.o    -lpthread -ldl
ld: warning: option -s is obsolete and being ignored
make[1]: Leaving directory '/nix/build/nix-build-7-zip-25.01.drv-3790-782074338/source/CPP/7zip/Bundles/Alone7z'
Copying 7zr to build
cp CPP/7zip/Bundles/Alone7z/b/*/7zr build/</pre>

jprofiler
<pre>ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.security.jgss/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.security.jgss/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/LICENSE : ../java.base/LICENSE

Sub items Errors: 142

Archives with Errors: 1

Sub items Errors: 142</pre>

macos-instantview
<pre>Files: 263
Alternate Streams: 3
Alternate Streams Size: 70
Size:       8987623
Compressed: 4361672
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/build/nix-build-instantview-3.22R0002.drv-3790-782074255/ in /nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002...
patching script interpreter paths in /nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangeAppsPermission: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/remove: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstallForAdmin: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/reboot: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangePermission: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectInstantView: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectDriver: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
/nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionUninstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/jyqk60qw4s3xjrqba5k6h4kyc87bg3x4-bash-5.3p0/bin/sh"
ERROR: noBrokenSymlinks: the symlink /nix/store/hbrpvm96jsfgbkz93gbq1x69z3xd0j10-instantview-3.22R0002/Applications/Applications points to /nix/build/nix-build-instantview-3.22R0002.drv-3790-782074255 directory: /nix/build/nix-build-instantview-3.22R0002.drv-3790-782074255/extracted/Applications
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 71 packages failed to build:

- _7-zip
- _7-zip-rar
- _7-zip-rar.lib
- _7-zip.lib
- binwalk
- bitwuzla
- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- dsq
- dtrx
- dtrx.dist
- far2l
- ghidra-extensions.ghidraninja-ghidra-scripts
- hostsblock
- jprofiler
- kcc
- kcc.dist
- kissat
- kissat.dev
- kissat.lib
- macos-instantview
- mas
- mcomix
- mcomix.dist
- mysides
- p7zip
- p7zip-rar
- p7zip-rar.doc
- p7zip-rar.lib
- p7zip-rar.man
- p7zip.doc
- p7zip.lib
- p7zip.man
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- perl538Packages.DBDOracle
- perl538Packages.DBDOracle.devdoc
- perlPackages.DBDOracle (perl540Packages.DBDOracle)
- perlPackages.DBDOracle.devdoc (perl540Packages.DBDOracle.devdoc)
- python312Packages.datalad
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.datalad.dist
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- r2mod_cli
- rarcrack
- rounded-mgenplus
- shanggu-fonts
- shanggu-fonts.mono
- shanggu-fonts.round
- shanggu-fonts.sans
- shanggu-fonts.serif
- unblob
- unblob.dist
- voicevox
- winetricks
- xarchiver

  :white_check_mark: 136 packages built:

- _7zz
- _7zz-rar
- _7zz-rar.lib
- _7zz.lib
- adminer
- agorakit
- airbuddy
- aldente
- archi
- baikal
- bartender
- bookstack
- composer-require-checker
- davis
- dbgate
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- ghostty-bin
- ghostty-bin.man
- ghostty-bin.shell_integration
- ghostty-bin.terminfo
- ghostty-bin.vim
- grocy
- hamrs
- hamrs-pro
- invoiceplane
- joplin-desktop
- kimai
- laravel
- losslesscut-bin
- macskk
- movim
- n98-magerun
- n98-magerun2
- nosql-workbench
- notesnook
- obsidian
- paperlib
- paratest
- pdepend
- pest
- phel
- php81Extensions.oci8
- php81Extensions.pdo_oci
- php81Packages.box (php82Packages.box, php83Packages.box, php84Packages.box)
- php81Packages.composer
- php81Packages.composer-local-repo-plugin
- php81Packages.cyclonedx-php-composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-codesniffer
- php81Packages.php-parallel-lint
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psysh
- php82Extensions.oci8
- php82Extensions.pdo_oci
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- php83Extensions.oci8
- php83Extensions.pdo_oci
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.deployer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php83Packages.psysh
- php84Extensions.oci8
- php84Extensions.pdo_oci
- php84Packages.castor
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- positron-bin
- pretty-php
- quba
- quiet
- roam-research
- roave-backward-compatibility-check
- robo
- signal-desktop-bin
- simplesamlphp
- snipe-it
- tableplus
- unnaturalscrollwheels
- vimPlugins.phpactor
- wechat
- yaneuraou
- yazi

---

Error logs: `aarch64-darwin`

_7-zip
<pre>c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdateAction.o ../../UI/Common/UpdateAction.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdateCallback.o ../../UI/Common/UpdateCallback.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdatePair.o ../../UI/Common/UpdatePair.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdateProduce.o ../../UI/Common/UpdateProduce.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/BenchCon.o ../../UI/Console/BenchCon.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/ConsoleClose.o ../../UI/Console/ConsoleClose.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/ExtractCallbackConsole.o ../../UI/Console/ExtractCallbackConsole.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/HashCon.o ../../UI/Console/HashCon.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/List.o ../../UI/Console/List.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/Main.o -DZ7_PROG_VARIANT_R -DZ7_7ZIP_ASM ../../UI/Console/Main.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/MainAr.o ../../UI/Console/MainAr.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/OpenCallbackConsole.o ../../UI/Console/OpenCallbackConsole.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/PercentPrinter.o ../../UI/Console/PercentPrinter.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdateCallbackConsole.o ../../UI/Console/UpdateCallbackConsole.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UserInputUtils.o ../../UI/Console/UserInputUtils.cpp
c++ -o b/m_arm64/7zr -s -arch arm64 -DNDEBUG      b/m_arm64/LzmaDecOpt.o b/m_arm64/7zCrc.o b/m_arm64/7zCrcOpt.o b/m_arm64/7zStream.o b/m_arm64/Aes.o b/m_arm64/AesOpt.o b/m_arm64/Alloc.o b/m_arm64/Bcj2.o b/m_arm64/Bcj2Enc.o b/m_arm64/Bra.o b/m_arm64/Bra86.o b/m_arm64/BraIA64.o b/m_arm64/CpuArch.o b/m_arm64/Delta.o b/m_arm64/LzFind.o b/m_arm64/Lzma2Dec.o b/m_arm64/Lzma2DecMt.o b/m_arm64/Lzma2Enc.o b/m_arm64/LzmaDec.o b/m_arm64/LzmaEnc.o b/m_arm64/MtCoder.o b/m_arm64/MtDec.o b/m_arm64/Sha256.o b/m_arm64/Sha256Opt.o b/m_arm64/SwapBytes.o b/m_arm64/Xz.o b/m_arm64/XzDec.o b/m_arm64/XzEnc.o b/m_arm64/XzIn.o b/m_arm64/XzCrc64.o b/m_arm64/XzCrc64Opt.o  b/m_arm64/LzFindMt.o b/m_arm64/LzFindOpt.o b/m_arm64/Threads.o b/m_arm64/StreamBinder.o b/m_arm64/VirtThread.o  b/m_arm64/MyWindows.o  b/m_arm64/CommandLineParser.o b/m_arm64/CRC.o b/m_arm64/CrcReg.o b/m_arm64/DynLimBuf.o b/m_arm64/IntToString.o b/m_arm64/ListFileUtils.o b/m_arm64/LzFindPrepare.o b/m_arm64/MyString.o b/m_arm64/MyVector.o b/m_arm64/NewHandler.o b/m_arm64/Sha256Prepare.o b/m_arm64/Sha256Reg.o b/m_arm64/StdInStream.o b/m_arm64/StdOutStream.o b/m_arm64/StringConvert.o b/m_arm64/StringToInt.o b/m_arm64/UTFConvert.o b/m_arm64/Wildcard.o b/m_arm64/XzCrc64Init.o b/m_arm64/XzCrc64Reg.o  b/m_arm64/ErrorMsg.o b/m_arm64/FileDir.o b/m_arm64/FileFind.o b/m_arm64/FileIO.o b/m_arm64/FileLink.o b/m_arm64/FileName.o b/m_arm64/PropVariant.o b/m_arm64/PropVariantConv.o b/m_arm64/System.o b/m_arm64/SystemInfo.o b/m_arm64/TimeUtils.o  b/m_arm64/Bcj2Coder.o b/m_arm64/Bcj2Register.o b/m_arm64/BcjCoder.o b/m_arm64/BcjRegister.o b/m_arm64/BranchMisc.o b/m_arm64/BranchRegister.o b/m_arm64/ByteSwap.o b/m_arm64/CopyCoder.o b/m_arm64/CopyRegister.o b/m_arm64/DeltaFilter.o b/m_arm64/Lzma2Decoder.o b/m_arm64/Lzma2Encoder.o b/m_arm64/Lzma2Register.o b/m_arm64/LzmaDecoder.o b/m_arm64/LzmaEncoder.o b/m_arm64/LzmaRegister.o b/m_arm64/XzDecoder.o b/m_arm64/XzEncoder.o  b/m_arm64/7zAes.o b/m_arm64/7zAesRegister.o b/m_arm64/MyAes.o b/m_arm64/MyAesReg.o b/m_arm64/RandGen.o  b/m_arm64/CreateCoder.o b/m_arm64/CWrappers.o b/m_arm64/FilePathAutoRename.o b/m_arm64/FileStreams.o b/m_arm64/InBuffer.o b/m_arm64/InOutTempBuffer.o b/m_arm64/FilterCoder.o b/m_arm64/LimitedStreams.o b/m_arm64/MethodId.o b/m_arm64/MethodProps.o b/m_arm64/MultiOutStream.o b/m_arm64/OffsetStream.o b/m_arm64/OutBuffer.o b/m_arm64/ProgressUtils.o b/m_arm64/PropId.o b/m_arm64/StreamObjects.o b/m_arm64/StreamUtils.o b/m_arm64/UniqBlocks.o  b/m_arm64/LzmaHandler.o b/m_arm64/SplitHandler.o b/m_arm64/XzHandler.o  b/m_arm64/CoderMixer2.o b/m_arm64/DummyOutStream.o b/m_arm64/HandlerOut.o b/m_arm64/InStreamWithCRC.o b/m_arm64/ItemNameUtils.o b/m_arm64/MultiStream.o b/m_arm64/OutStreamWithCRC.o b/m_arm64/ParseProperties.o  b/m_arm64/7zCompressionMode.o b/m_arm64/7zDecode.o b/m_arm64/7zEncode.o b/m_arm64/7zExtract.o b/m_arm64/7zFolderInStream.o b/m_arm64/7zHandler.o b/m_arm64/7zHandlerOut.o b/m_arm64/7zHeader.o b/m_arm64/7zIn.o b/m_arm64/7zOut.o b/m_arm64/7zProperties.o b/m_arm64/7zRegister.o b/m_arm64/7zSpecStream.o b/m_arm64/7zUpdate.o  b/m_arm64/ArchiveCommandLine.o b/m_arm64/ArchiveExtractCallback.o b/m_arm64/ArchiveOpenCallback.o b/m_arm64/Bench.o b/m_arm64/DefaultName.o b/m_arm64/EnumDirItems.o b/m_arm64/Extract.o b/m_arm64/ExtractingFilePath.o b/m_arm64/HashCalc.o b/m_arm64/LoadCodecs.o b/m_arm64/OpenArchive.o b/m_arm64/PropIDUtils.o b/m_arm64/SetProperties.o b/m_arm64/SortUtils.o b/m_arm64/TempFiles.o b/m_arm64/Update.o b/m_arm64/UpdateAction.o b/m_arm64/UpdateCallback.o b/m_arm64/UpdatePair.o b/m_arm64/UpdateProduce.o  b/m_arm64/BenchCon.o b/m_arm64/ConsoleClose.o b/m_arm64/ExtractCallbackConsole.o b/m_arm64/HashCon.o b/m_arm64/List.o b/m_arm64/Main.o b/m_arm64/MainAr.o b/m_arm64/OpenCallbackConsole.o b/m_arm64/PercentPrinter.o b/m_arm64/UpdateCallbackConsole.o b/m_arm64/UserInputUtils.o    -lpthread -ldl
ld: warning: option -s is obsolete and being ignored
make[1]: Leaving directory '/nix/build/nix-build-7-zip-25.01.drv-3652-3006588867/source/CPP/7zip/Bundles/Alone7z'
Copying 7zr to build
cp CPP/7zip/Bundles/Alone7z/b/*/7zr build/</pre>

_7-zip-rar
<pre>c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdateAction.o ../../UI/Common/UpdateAction.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdateCallback.o ../../UI/Common/UpdateCallback.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdatePair.o ../../UI/Common/UpdatePair.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdateProduce.o ../../UI/Common/UpdateProduce.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/BenchCon.o ../../UI/Console/BenchCon.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/ConsoleClose.o ../../UI/Console/ConsoleClose.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/ExtractCallbackConsole.o ../../UI/Console/ExtractCallbackConsole.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/HashCon.o ../../UI/Console/HashCon.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/List.o ../../UI/Console/List.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/Main.o -DZ7_PROG_VARIANT_R -DZ7_7ZIP_ASM ../../UI/Console/Main.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/MainAr.o ../../UI/Console/MainAr.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/OpenCallbackConsole.o ../../UI/Console/OpenCallbackConsole.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/PercentPrinter.o ../../UI/Console/PercentPrinter.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UpdateCallbackConsole.o ../../UI/Console/UpdateCallbackConsole.cpp
c++ -arch arm64     -O2 -c -Werror -Wall -Wextra -Weverything -Wfatal-errors -Wno-poison-system-directories -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC     -std=c++11  -o b/m_arm64/UserInputUtils.o ../../UI/Console/UserInputUtils.cpp
c++ -o b/m_arm64/7zr -s -arch arm64 -DNDEBUG      b/m_arm64/LzmaDecOpt.o b/m_arm64/7zCrc.o b/m_arm64/7zCrcOpt.o b/m_arm64/7zStream.o b/m_arm64/Aes.o b/m_arm64/AesOpt.o b/m_arm64/Alloc.o b/m_arm64/Bcj2.o b/m_arm64/Bcj2Enc.o b/m_arm64/Bra.o b/m_arm64/Bra86.o b/m_arm64/BraIA64.o b/m_arm64/CpuArch.o b/m_arm64/Delta.o b/m_arm64/LzFind.o b/m_arm64/Lzma2Dec.o b/m_arm64/Lzma2DecMt.o b/m_arm64/Lzma2Enc.o b/m_arm64/LzmaDec.o b/m_arm64/LzmaEnc.o b/m_arm64/MtCoder.o b/m_arm64/MtDec.o b/m_arm64/Sha256.o b/m_arm64/Sha256Opt.o b/m_arm64/SwapBytes.o b/m_arm64/Xz.o b/m_arm64/XzDec.o b/m_arm64/XzEnc.o b/m_arm64/XzIn.o b/m_arm64/XzCrc64.o b/m_arm64/XzCrc64Opt.o  b/m_arm64/LzFindMt.o b/m_arm64/LzFindOpt.o b/m_arm64/Threads.o b/m_arm64/StreamBinder.o b/m_arm64/VirtThread.o  b/m_arm64/MyWindows.o  b/m_arm64/CommandLineParser.o b/m_arm64/CRC.o b/m_arm64/CrcReg.o b/m_arm64/DynLimBuf.o b/m_arm64/IntToString.o b/m_arm64/ListFileUtils.o b/m_arm64/LzFindPrepare.o b/m_arm64/MyString.o b/m_arm64/MyVector.o b/m_arm64/NewHandler.o b/m_arm64/Sha256Prepare.o b/m_arm64/Sha256Reg.o b/m_arm64/StdInStream.o b/m_arm64/StdOutStream.o b/m_arm64/StringConvert.o b/m_arm64/StringToInt.o b/m_arm64/UTFConvert.o b/m_arm64/Wildcard.o b/m_arm64/XzCrc64Init.o b/m_arm64/XzCrc64Reg.o  b/m_arm64/ErrorMsg.o b/m_arm64/FileDir.o b/m_arm64/FileFind.o b/m_arm64/FileIO.o b/m_arm64/FileLink.o b/m_arm64/FileName.o b/m_arm64/PropVariant.o b/m_arm64/PropVariantConv.o b/m_arm64/System.o b/m_arm64/SystemInfo.o b/m_arm64/TimeUtils.o  b/m_arm64/Bcj2Coder.o b/m_arm64/Bcj2Register.o b/m_arm64/BcjCoder.o b/m_arm64/BcjRegister.o b/m_arm64/BranchMisc.o b/m_arm64/BranchRegister.o b/m_arm64/ByteSwap.o b/m_arm64/CopyCoder.o b/m_arm64/CopyRegister.o b/m_arm64/DeltaFilter.o b/m_arm64/Lzma2Decoder.o b/m_arm64/Lzma2Encoder.o b/m_arm64/Lzma2Register.o b/m_arm64/LzmaDecoder.o b/m_arm64/LzmaEncoder.o b/m_arm64/LzmaRegister.o b/m_arm64/XzDecoder.o b/m_arm64/XzEncoder.o  b/m_arm64/7zAes.o b/m_arm64/7zAesRegister.o b/m_arm64/MyAes.o b/m_arm64/MyAesReg.o b/m_arm64/RandGen.o  b/m_arm64/CreateCoder.o b/m_arm64/CWrappers.o b/m_arm64/FilePathAutoRename.o b/m_arm64/FileStreams.o b/m_arm64/InBuffer.o b/m_arm64/InOutTempBuffer.o b/m_arm64/FilterCoder.o b/m_arm64/LimitedStreams.o b/m_arm64/MethodId.o b/m_arm64/MethodProps.o b/m_arm64/MultiOutStream.o b/m_arm64/OffsetStream.o b/m_arm64/OutBuffer.o b/m_arm64/ProgressUtils.o b/m_arm64/PropId.o b/m_arm64/StreamObjects.o b/m_arm64/StreamUtils.o b/m_arm64/UniqBlocks.o  b/m_arm64/LzmaHandler.o b/m_arm64/SplitHandler.o b/m_arm64/XzHandler.o  b/m_arm64/CoderMixer2.o b/m_arm64/DummyOutStream.o b/m_arm64/HandlerOut.o b/m_arm64/InStreamWithCRC.o b/m_arm64/ItemNameUtils.o b/m_arm64/MultiStream.o b/m_arm64/OutStreamWithCRC.o b/m_arm64/ParseProperties.o  b/m_arm64/7zCompressionMode.o b/m_arm64/7zDecode.o b/m_arm64/7zEncode.o b/m_arm64/7zExtract.o b/m_arm64/7zFolderInStream.o b/m_arm64/7zHandler.o b/m_arm64/7zHandlerOut.o b/m_arm64/7zHeader.o b/m_arm64/7zIn.o b/m_arm64/7zOut.o b/m_arm64/7zProperties.o b/m_arm64/7zRegister.o b/m_arm64/7zSpecStream.o b/m_arm64/7zUpdate.o  b/m_arm64/ArchiveCommandLine.o b/m_arm64/ArchiveExtractCallback.o b/m_arm64/ArchiveOpenCallback.o b/m_arm64/Bench.o b/m_arm64/DefaultName.o b/m_arm64/EnumDirItems.o b/m_arm64/Extract.o b/m_arm64/ExtractingFilePath.o b/m_arm64/HashCalc.o b/m_arm64/LoadCodecs.o b/m_arm64/OpenArchive.o b/m_arm64/PropIDUtils.o b/m_arm64/SetProperties.o b/m_arm64/SortUtils.o b/m_arm64/TempFiles.o b/m_arm64/Update.o b/m_arm64/UpdateAction.o b/m_arm64/UpdateCallback.o b/m_arm64/UpdatePair.o b/m_arm64/UpdateProduce.o  b/m_arm64/BenchCon.o b/m_arm64/ConsoleClose.o b/m_arm64/ExtractCallbackConsole.o b/m_arm64/HashCon.o b/m_arm64/List.o b/m_arm64/Main.o b/m_arm64/MainAr.o b/m_arm64/OpenCallbackConsole.o b/m_arm64/PercentPrinter.o b/m_arm64/UpdateCallbackConsole.o b/m_arm64/UserInputUtils.o    -lpthread -ldl
ld: warning: option -s is obsolete and being ignored
make[1]: Leaving directory '/nix/build/nix-build-7-zip-25.01.drv-3652-3006589049/source/CPP/7zip/Bundles/Alone7z'
Copying 7zr to build
cp CPP/7zip/Bundles/Alone7z/b/*/7zr build/</pre>

jprofiler
<pre>ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.security.jgss/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.security.jgss/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.unsupported.desktop/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.xml.dom/LICENSE : ../java.base/LICENSE
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/ADDITIONAL_LICENSE_INFO : ../java.base/ADDITIONAL_LICENSE_INFO
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/ASSEMBLY_EXCEPTION : ../java.base/ASSEMBLY_EXCEPTION
ERROR: Dangerous link path was ignored : JProfiler/JProfiler.app/Contents/Resources/jre.bundle/Contents/Home/legal/jdk.zipfs/LICENSE : ../java.base/LICENSE

Sub items Errors: 142

Archives with Errors: 1

Sub items Errors: 142</pre>

macos-instantview
<pre>Files: 263
Alternate Streams: 3
Alternate Streams Size: 70
Size:       8987623
Compressed: 4361672
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/build/nix-build-instantview-3.22R0002.drv-3652-3006588944/ in /nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002...
patching script interpreter paths in /nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangeAppsPermission: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/remove: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionInstallForAdmin: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/reboot: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smichangePermission: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectInstantView: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/collectDriver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
/nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/macOS InstantView.app/Contents/Resources/smiLoginExtensionUninstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
ERROR: noBrokenSymlinks: the symlink /nix/store/x7km0smnn2wgwj02c1r7771pyrxq3nms-instantview-3.22R0002/Applications/Applications points to /nix/build/nix-build-instantview-3.22R0002.drv-3652-3006588944 directory: /nix/build/nix-build-instantview-3.22R0002.drv-3652-3006588944/extracted/Applications
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

perl538Packages.DBDOracle
<pre>   47 |   __builtin___sprintf_chk (str, 0, __darwin_obsz(str), __VA_ARGS__)
      |   ^
oci8.c:2340:4: warning: 'sprintf' will always overflow; destination buffer has size 3, but format string expands to at least 4 [-Wformat-overflow]
 2340 |                         sprintf(s_tz_min,":%02d", tz_minute);
      |                         ^
/nix/store/hjmg118wbm4fkdinkxvvvd9y6m2rbf5a-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_stdio.h:47:3: note: expanded from macro 'sprintf'
   47 |   __builtin___sprintf_chk (str, 0, __darwin_obsz(str), __VA_ARGS__)
      |   ^
4 warnings generated.
rm -f blib/arch/auto/DBD/Oracle/Oracle.bundle
LD_RUN_PATH="/nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib" clang -Wl,-rpath,"/nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib" -mmacosx-version-min=11.3 -bundle -undefined dynamic_lookup -L/no-such-path/lib -fstack-protector-strong  Oracle.o dbdimp.o oci8.o  -o blib/arch/auto/DBD/Oracle/Oracle.bundle  \
   -L/nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib -Wl,-rpath,/nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib -lclntsh   \

ld: warning: dylib (/nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib/libclntsh.dylib) was built for newer macOS version (13.0) than being linked (11.3)
chmod 755 blib/arch/auto/DBD/Oracle/Oracle.bundle
nmedit -R ./hints/macos_bundle.syms blib/arch/auto/DBD/Oracle/Oracle.bundle || true
/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/bash: line 1: nmedit: command not found
Manifying 13 pod documents
error: install_name_tool: for: blib/arch/auto/DBD/Oracle/Oracle.bundle (for architecture arm64) option "-add_rpath /nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib" would duplicate path, file already has LC_RPATH for: /nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib
error: install_name_tool: for: blib/arch/auto/DBD/Oracle/Oracle.bundle (for architecture arm64) option "-add_rpath /nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib" would duplicate path, file already has LC_RPATH for: /nix/store/3n359lw4jp67w2mwycinxyi521jn0ah2-oracle-instantclient-23.3.0.23.09-lib/lib</pre>
