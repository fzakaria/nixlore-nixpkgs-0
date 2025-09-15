From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msgpack: drop
Date: Mon, 15 Sep 2025 02:29:37 +0000
Message-ID: <443007.c3290265726@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007#issuecomment-3290265726
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443007`
Commit: `e0de079f97b0ae53d3c13ab3dfa886a9da7fb5a8`

---
### `x86_64-linux`

  :x: 26 packages failed to build:

- llama-cpp-rocm
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipblaslt (rocmPackages_6.hipblaslt)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip, rocmPackages_6.miopen, rocmPackages_6.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- rocmPackages.rocalution (rocmPackages_6.rocalution)
- rocmPackages.rocblas (rocmPackages_6.rocblas)
- rocmPackages.rocmPath (rocmPackages_6.rocmPath)
- rocmPackages.rocsolver (rocmPackages_6.rocsolver)
- zluda

  :white_check_mark: 198 packages built:

- amarok
- amarok.doc
- automysqlbackup
- avogadro2
- avogadrolibs
- cqrlog
- crystfel
- crystfel-headless
- ecapture
- foundationdb
- foundationdb.debug
- foundationdb.dev
- foundationdb.lib
- foundationdb.pythonsrc
- jami
- kdePackages.akonadi
- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kdePackages.akonadi-calendar-tools.debug
- kdePackages.akonadi-calendar-tools.dev
- kdePackages.akonadi-calendar-tools.devtools
- kdePackages.akonadi-calendar.debug
- kdePackages.akonadi-calendar.dev
- kdePackages.akonadi-calendar.devtools
- kdePackages.akonadi-contacts
- kdePackages.akonadi-contacts.debug
- kdePackages.akonadi-contacts.dev
- kdePackages.akonadi-contacts.devtools
- kdePackages.akonadi-import-wizard
- kdePackages.akonadi-import-wizard.debug
- kdePackages.akonadi-import-wizard.dev
- kdePackages.akonadi-import-wizard.devtools
- kdePackages.akonadi-mime
- kdePackages.akonadi-mime.debug
- kdePackages.akonadi-mime.dev
- kdePackages.akonadi-mime.devtools
- kdePackages.akonadi-search
- kdePackages.akonadi-search.debug
- kdePackages.akonadi-search.dev
- kdePackages.akonadi-search.devtools
- kdePackages.akonadi.debug
- kdePackages.akonadi.dev
- kdePackages.akonadi.devtools
- kdePackages.akonadiconsole
- kdePackages.akonadiconsole.debug
- kdePackages.akonadiconsole.dev
- kdePackages.akonadiconsole.devtools
- kdePackages.akregator
- kdePackages.akregator.debug
- kdePackages.akregator.dev
- kdePackages.akregator.devtools
- kdePackages.calendarsupport
- kdePackages.calendarsupport.debug
- kdePackages.calendarsupport.dev
- kdePackages.calendarsupport.devtools
- kdePackages.eventviews
- kdePackages.eventviews.debug
- kdePackages.eventviews.dev
- kdePackages.eventviews.devtools
- kdePackages.grantlee-editor
- kdePackages.grantlee-editor.debug
- kdePackages.grantlee-editor.dev
- kdePackages.grantlee-editor.devtools
- kdePackages.incidenceeditor
- kdePackages.incidenceeditor.debug
- kdePackages.incidenceeditor.dev
- kdePackages.incidenceeditor.devtools
- kdePackages.kaddressbook
- kdePackages.kaddressbook.debug
- kdePackages.kaddressbook.dev
- kdePackages.kaddressbook.devtools
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.kdepim-addons
- kdePackages.kdepim-addons.debug
- kdePackages.kdepim-addons.dev
- kdePackages.kdepim-addons.devtools
- kdePackages.kdepim-runtime
- kdePackages.kdepim-runtime.debug
- kdePackages.kdepim-runtime.dev
- kdePackages.kdepim-runtime.devtools
- kdePackages.kgpg
- kdePackages.kgpg.debug
- kdePackages.kgpg.dev
- kdePackages.kgpg.devtools
- kdePackages.kleopatra
- kdePackages.kleopatra.debug
- kdePackages.kleopatra.dev
- kdePackages.kleopatra.devtools
- kdePackages.kmail
- kdePackages.kmail-account-wizard
- kdePackages.kmail-account-wizard.debug
- kdePackages.kmail-account-wizard.dev
- kdePackages.kmail-account-wizard.devtools
- kdePackages.kmail.debug
- kdePackages.kmail.dev
- kdePackages.kmail.devtools
- kdePackages.kontact
- kdePackages.kontact.debug
- kdePackages.kontact.dev
- kdePackages.kontact.devtools
- kdePackages.korganizer
- kdePackages.korganizer.debug
- kdePackages.korganizer.dev
- kdePackages.korganizer.devtools
- kdePackages.libgravatar
- kdePackages.libgravatar.debug
- kdePackages.libgravatar.dev
- kdePackages.libgravatar.devtools
- kdePackages.libksieve
- kdePackages.libksieve.debug
- kdePackages.libksieve.dev
- kdePackages.libksieve.devtools
- kdePackages.mailcommon
- kdePackages.mailcommon.debug
- kdePackages.mailcommon.dev
- kdePackages.mailcommon.devtools
- kdePackages.mailimporter
- kdePackages.mailimporter.debug
- kdePackages.mailimporter.dev
- kdePackages.mailimporter.devtools
- kdePackages.mbox-importer
- kdePackages.mbox-importer.debug
- kdePackages.mbox-importer.dev
- kdePackages.mbox-importer.devtools
- kdePackages.merkuro
- kdePackages.merkuro.debug
- kdePackages.merkuro.dev
- kdePackages.merkuro.devtools
- kdePackages.messagelib
- kdePackages.messagelib.debug
- kdePackages.messagelib.dev
- kdePackages.messagelib.devtools
- kdePackages.pim-data-exporter
- kdePackages.pim-data-exporter.debug
- kdePackages.pim-data-exporter.dev
- kdePackages.pim-data-exporter.devtools
- kdePackages.pim-sieve-editor
- kdePackages.pim-sieve-editor.debug
- kdePackages.pim-sieve-editor.dev
- kdePackages.pim-sieve-editor.devtools
- kdePackages.pimcommon
- kdePackages.pimcommon.debug
- kdePackages.pimcommon.dev
- kdePackages.pimcommon.devtools
- kdePackages.zanshin
- kdePackages.zanshin.debug
- kdePackages.zanshin.dev
- kdePackages.zanshin.devtools
- kmymoney
- linuxKernel.packages.linux_5_10.ecapture
- linuxKernel.packages.linux_5_15.ecapture
- linuxKernel.packages.linux_5_4.ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_12.ecapture)
- linuxKernel.packages.linux_hardened.ecapture (linuxKernel.packages.linux_6_12_hardened.ecapture)
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_6_16.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_latest-libre.ecapture (linuxKernel.packages.linux_latest_libre.ecapture)
- linuxPackages-libre.ecapture (linuxKernel.packages.linux_libre.ecapture)
- linuxPackages_lqx.ecapture (linuxKernel.packages.linux_lqx.ecapture)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- mariadb (mariadb_1011)
- mariadb-embedded
- mariadb-embedded.man
- mariadb.man (mariadb_1011.man)
- mariadb_106
- mariadb_106.man
- mariadb_114
- mariadb_114.man
- mariadb_118
- mariadb_118.man
- mmtf-cpp
- msgpack-cxx
- nanomq
- neovim-qt
- neovim-qt-unwrapped
- ocsp-server
- opendht
- opendht.dev
- opendht.lib
- opendht.man
- pam_mysql
- pymol
- pymol.dist
- python312Packages.foundationdb
- python312Packages.foundationdb.dist
- python313Packages.foundationdb
- python313Packages.foundationdb.dist
- snipe-it
- sogo
- sope
- tuntox
- zoneminder

---

Error logs: `x86_64-linux`

rocmPackages.hipblaslt
<pre>-- Detecting C compile features
-- Detecting C compile features - done
CMake Error at /nix/store/3cqqhf673my0cl0npjx4v0cb5y2l5psi-python3.13-tensilelite-6.3-unstable-2024-12-10/lib/python3.13/site-packages/Tensile/Source/lib/CMakeLists.txt:105 (find_package):
  By not providing &quot;Findmsgpack.cmake&quot; in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by &quot;msgpack&quot;, but
  CMake did not find one.

  Could not find a package configuration file provided by &quot;msgpack&quot; with any
  of the following names:

    msgpackConfig.cmake
    msgpack-config.cmake

  Add the installation prefix of &quot;msgpack&quot; to CMAKE_PREFIX_PATH or set
  &quot;msgpack_DIR&quot; to a directory containing one of the above files.  If
  &quot;msgpack&quot; provides a separate development package or SDK, be sure it has
  been installed.

-- Configuring incomplete, errors occurred!</pre>
