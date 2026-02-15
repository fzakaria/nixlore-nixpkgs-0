From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb*: move CXXFLAGS into env for structuredAttrs
Date: Sun, 15 Feb 2026 23:07:06 +0000
Message-ID: <490780.c3905358445@nixpkgs.nixlore.dev>
In-Reply-To: <490780@nixpkgs.nixlore.dev>
References: <490780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490780#issuecomment-3905358445
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490780`
Commit: `d4e30fa3a28bb0a515d6bf3adac890a5ee306547`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- snipe-it

  :white_check_mark: 174 packages built:

- amarok
- amarok.doc
- automysqlbackup
- ecapture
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
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxKernel.packages.linux_hardened.ecapture (linuxKernel.packages.linux_6_12_hardened.ecapture)
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_6_19.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_lqx.ecapture (linuxKernel.packages.linux_lqx.ecapture)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- mariadb (mariadb_114)
- mariadb-embedded
- mariadb-embedded.man
- mariadb.man (mariadb_114.man)
- mariadb_1011
- mariadb_1011.man
- mariadb_106
- mariadb_106.man
- mariadb_118
- mariadb_118.man
- nanomq
- ncps
- ocamlPackages.caqti-driver-mariadb
- ocamlPackages.mariadb
- ocamlPackages_latest.caqti-driver-mariadb
- ocamlPackages_latest.mariadb
- ocsp-server
- pam_mysql
- sogo
- sope
- zoneminder
