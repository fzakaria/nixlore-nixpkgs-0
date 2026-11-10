From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: fix galera_new_cluster on NixOS
Date: Tue, 10 Nov 2026 11:55:07 +0000
Message-ID: <585669.c6766642026@nixpkgs.nixlore.dev>
In-Reply-To: <585669@nixpkgs.nixlore.dev>
References: <585669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585669#issuecomment-6766642026
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--------- Report for 'x86_64-linux' ---------
2 packages marked as broken and skipped:
kmymoney nanomq

9 packages failed to build:
ecapture linuxPackages.ecapture linuxKernel.packages.linux_6_12.ecapture linuxKernel.packages.linux_6_6.ecapture linuxPackages_latest.ecapture linuxKernel.packages.linux_6_1.ecapture linuxPackages_xanmod_latest.ecapture linuxPackages_xanmod.ecapture linuxPackages_zen.ecapture

49 packages built:
automysqlbackup amarok kdePackages.akonadi kdePackages.akonadi-mime kdePackages.kdepim-addons kdePackages.kgpg kdePackages.kleopatra kdePackages.kmail kdePackages.kmail-account-wizard kdePackages.kontact kdePackages.kdepim-runtime kdePackages.libgravatar kdePackages.korganizer kdePackages.mailcommon kdePackages.libksieve kdePackages.mailimporter kdePackages.mbox-importer kdePackages.messagelib kdePackages.pim-data-exporter kdePackages.pim-sieve-editor kdePackages.pimcommon kdePackages.zanshin kdePackages.akonadi-search kdePackages.akonadi-calendar-tools kdePackages.merkuro kdePackages.calendarsupport kdePackages.akonadi-import-wizard kdePackages.akregator kdePackages.akonadi-contacts kdePackages.kalarm mariadb mariadb-embedded mariadb_1011 mariadb_106 mariadb_118 ocamlPackages.mariadb kdePackages.akonadiconsole pam_mysql ocsp-server sogo sope snipe-it kdePackages.grantlee-editor zoneminder kdePackages.eventviews ocamlPackages.caqti-driver-mariadb kdePackages.incidenceeditor kdePackages.akonadi-calendar kdePackages.kaddressbook
```

not sure why ecapture breaks? the package only gets a script patched ... I estimate that is already in `master` ...
