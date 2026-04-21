From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}
Date: Tue, 21 Apr 2026 08:50:42 +0000
Message-ID: <511832.c4287176652@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832#issuecomment-4287176652
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511832`
Commit: `382ab3d626c1314b38ae59c8094242944b92c52b`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 13 packages failed to build:

- balatro
- isle-portable
- kinect-audio-setup
- python313Packages.extractcode
- python313Packages.extractcode.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python314Packages.extractcode
- python314Packages.extractcode.dist
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist
- svp
- wargus

  :white_check_mark: 413 packages built:

- _7zz
- _7zz-rar
- _7zz-rar.doc
- _7zz.doc
- adminer
- agorakit
- baikal
- bink-player
- binwalk
- bitwuzla
- bloodhound-ce
- bookstack
- bottles
- bottles-unwrapped
- briar-desktop
- composer-require-checker
- crosspatch
- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- davis
- deployer
- diffoscope
- diffoscope.dist
- diffoscope.man
- drupal
- dsq
- dtrx
- dtrx.dist
- eaglemode
- engelsystem
- exactaudiocopy
- far2l
- figma-linux
- firefly-iii
- firefly-iii-data-importer
- flarum
- fuse-7z-ng
- fzf-preview
- gamma-launcher
- gamma-launcher.dist
- gearlever
- ghidra-extensions.ghidraninja-ghidra-scripts
- goverlay
- goverlay.man
- grocy
- haskellPackages.sbv
- haskellPackages.sbv.data
- haskellPackages.sbv.doc
- hostsblock
- invoiceplane
- jetbrains.idea-oss
- jetbrains.pycharm-oss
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
- lightburn
- linuxKernel.packages.linux_5_10.ply
- linuxKernel.packages.linux_5_15.ply
- linuxKernel.packages.linux_6_1.ply
- linuxKernel.packages.linux_6_12.ply
- linuxPackages.ply (linuxKernel.packages.linux_6_18.ply)
- linuxKernel.packages.linux_6_19.ply
- linuxKernel.packages.linux_6_6.ply
- linuxPackages_latest.ply (linuxKernel.packages.linux_7_0.ply)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod_latest.ply (linuxKernel.packages.linux_xanmod_latest.ply, linuxPackages_xanmod_stable.ply)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- lug-helper
- lutris
- lutris-free
- lutris-unwrapped
- mcomix
- mcomix.dist
- movim
- n98-magerun2
- nero-umu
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
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.psalm
- php83Packages.castor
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
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.psalm (php84Packages.psalm)
- php85Packages.castor
- php85Packages.composer
- php85Packages.composer-local-repo-plugin
- php85Packages.cyclonedx-php-composer
- php85Packages.grumphp
- php85Packages.phan
- php85Packages.phing
- php85Packages.phive
- php85Packages.php-codesniffer
- php85Packages.php-cs-fixer
- php85Packages.php-parallel-lint
- php85Packages.phpinsights
- php85Packages.phpmd
- php85Packages.psalm
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- playonlinux
- portmod
- portmod.dist
- postfixadmin
- pretty-php
- prl-tools
- protontricks
- protontricks.dist
- psysh
- pvz-portable
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.extractcode-7z
- python313Packages.extractcode-7z.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.python-snap7
- python313Packages.python-snap7.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- python313Packages.remi
- python313Packages.remi.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist
- python314Packages.extractcode-7z
- python314Packages.extractcode-7z.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.patool
- python314Packages.patool.dist
- python314Packages.python-snap7
- python314Packages.python-snap7.dist
- python314Packages.pyunpack
- python314Packages.pyunpack.dist
- python314Packages.remi
- python314Packages.remi.dist
- r2mod_cli
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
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
- skyscraper
- snap7
- snap7.dev
- snap7.doc
- snipe-it
- speedtest-tracker
- strichliste
- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
- tochd
- tochd.dist
- unblob
- unblob.dist
- unetbootin
- vimPlugins.phpactor
- vinegar
- vk-cli
- voicevox
- vtfedit
- warzone2100
- webex
- win-spice
- winetricks
- woeusb
- woeusb-ng
- woeusb-ng.dist
- xarchiver
- yandex-music
- yaneuraou
- yazi

---

Error logs: `x86_64-linux`

python313Packages.extractcode
<pre>FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_ar_with_weird_filenames_with_sevenzip_posix - AssertionError: assert [&#x27;/:.1.gz&#x27;, &#x27;... &#x27;/COM4&#x27;, ...] == [&#x27;/:.1.gz&#x27;, &#x27;... &#x27;...
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_tar_with_weird_filenames_with_sevenzip_posix - assert [&#x27;/weird_name...e &#x27;file&quot;, ...] == [&#x27;/weird_name...e &#x27;file&quot;, ...]
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_7zip_with_weird_filenames_with_sevenzip_posix - assert [&#x27;/weird_name...e &#x27;file&quot;, ...] == [&#x27;/weird_name...e &#x27;file&quot;, ...]
FAILED tests/test_sevenzip.py::TestSevenZipListEntries::test_list_entries_of_special_tar - TypeError: can only concatenate list (not &quot;str&quot;) to list
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_cpio_with_weird_filenames_with_sevenzip_posix - assert [&#x27;/weird_name...e &#x27;file&quot;, ...] == [&#x27;/weird_name...e &#x27;file&quot;, ...]
FAILED tests/test_sevenzip.py::TestSevenZipListEntries::test_list_entries_with_weird_names_7z - TypeError: can only concatenate list (not &quot;str&quot;) to list
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_zip_with_weird_filenames_with_sevenzip_posix - assert [&#x27;/weird_name...e &#x27;file&quot;, ...] == [&#x27;/weird_name...e &#x27;file&quot;, ...]
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_ar - AssertionError: assert [&#x27;/COM1__1.tx...&#x27;/COM5_&#x27;, ...] == [&#x27;/:.1.gz&#x27;, &#x27;... &#x27;...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_with_weird_names_7z - AssertionError: assert [&#x27;/weird_name...M1_.txt&#x27;, ...] == [&#x27;/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_cpio - AssertionError: assert [&#x27;/weird_name...__1.txt&#x27;, ...] == [&#x27;/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_tar - AssertionError: assert [&#x27;/weird_name...__1.txt&#x27;, ...] == [&#x27;/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_zip - AssertionError: assert [&#x27;/weird_name...__1.txt&#x27;, ...] == [&#x27;/weird_name.../[...
XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestZip::test_extract_zip_with_relative_path_deeply_nested_with_7zip_posix_py3 - Expectations are different on Windows and this may fail on Windows
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_misc_webkit_opensource_patches_sync_xhr_patch
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_problematic_opensso_patch
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data_py3 - Fails for now on Python 3
XFAIL tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_rar_with_weird_filenames_with_sevenzip_posix
===== 14 failed, 486 passed, 30 skipped, 7 xfailed, 103 warnings in 5.61s ======</pre>

python314Packages.extractcode
<pre>FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_ar_with_weird_filenames_with_sevenzip_posix - AssertionError: assert [&#x27;/:.1.gz&#x27;, &#x27;... &#x27;/COM4&#x27;, ...] == [&#x27;/:.1.gz&#x27;, &#x27;... &#x27;...
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_7zip_with_weird_filenames_with_sevenzip_posix - assert [&#x27;/weird_name...e &#x27;file&quot;, ...] == [&#x27;/weird_name...e &#x27;file&quot;, ...]
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_tar_with_weird_filenames_with_sevenzip_posix - assert [&#x27;/weird_name...e &#x27;file&quot;, ...] == [&#x27;/weird_name...e &#x27;file&quot;, ...]
FAILED tests/test_sevenzip.py::TestSevenZipListEntries::test_list_entries_with_weird_names_7z - TypeError: can only concatenate list (not &quot;str&quot;) to list
FAILED tests/test_sevenzip.py::TestSevenZipListEntries::test_list_entries_of_special_tar - TypeError: can only concatenate list (not &quot;str&quot;) to list
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_cpio_with_weird_filenames_with_sevenzip_posix - assert [&#x27;/weird_name...e &#x27;file&quot;, ...] == [&#x27;/weird_name...e &#x27;file&quot;, ...]
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_ar - AssertionError: assert [&#x27;/COM1__1.tx...&#x27;/COM5_&#x27;, ...] == [&#x27;/:.1.gz&#x27;, &#x27;... &#x27;...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_with_weird_names_7z - AssertionError: assert [&#x27;/weird_name...M1_.txt&#x27;, ...] == [&#x27;/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_zip - AssertionError: assert [&#x27;/weird_name...__1.txt&#x27;, ...] == [&#x27;/weird_name.../[...
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_tar - AssertionError: assert [&#x27;/weird_name...__1.txt&#x27;, ...] == [&#x27;/weird_name.../[...
FAILED tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_zip_with_weird_filenames_with_sevenzip_posix - assert [&#x27;/weird_name...e &#x27;file&quot;, ...] == [&#x27;/weird_name...e &#x27;file&quot;, ...]
FAILED tests/test_sevenzip.py::TestSevenZipFileByFile::test_extract_file_by_file_weird_names_cpio - AssertionError: assert [&#x27;/weird_name...__1.txt&#x27;, ...] == [&#x27;/weird_name.../[...
XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_misc_webkit_opensource_patches_sync_xhr_patch
XFAIL tests/test_archive.py::TestZip::test_extract_zip_with_relative_path_deeply_nested_with_7zip_posix_py3 - Expectations are different on Windows and this may fail on Windows
XFAIL tests/test_patch.py::TestPatchInfoFailing::test_patch_info_patch_patches_problematic_opensso_patch
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data - Fails for now on Python 3
XFAIL tests/test_archive.py::TestDia::test_extract_dia_with_trailing_data_py3 - Fails for now on Python 3
XFAIL tests/test_archive.py::TestExtractArchiveWithIllegalFilenamesWithSevenzipOnPosix::test_extract_rar_with_weird_filenames_with_sevenzip_posix
===== 14 failed, 486 passed, 30 skipped, 7 xfailed, 135 warnings in 6.68s ======</pre>
