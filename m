From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_1011: 10.11.19 -> 10.11.20, mariadb_114: 11.4.13 -> 11.4.14, mariadb_118: 11.8.9 -> 11.8.10
Date: Sun, 06 Dec 2026 20:31:17 +0000
Message-ID: <598367.c7464418682@nixpkgs.nixlore.dev>
In-Reply-To: <598367@nixpkgs.nixlore.dev>
References: <598367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598367#issuecomment-7464418682
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598367`
Commit: `4f2a28736500cf5e725b893a30e71a895744dce4`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- nanomq

  ❌ 9 packages failed to build:

- ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_6.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_7_3.ecapture)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)

  ✅ 60 packages built:

- automysqlbackup
- amarok
- kdePackages.akonadi
- kdePackages.akonadi-mime
- kdePackages.akonadi-contacts
- kdePackages.akonadi-search
- kdePackages.akregator
- kdePackages.kaddressbook
- kdePackages.akonadi-calendar
- kdePackages.calendarsupport
- kdePackages.grantlee-editor
- kdePackages.eventviews
- kdePackages.incidenceeditor
- kdePackages.akonadiconsole
- kdePackages.akonadi-calendar-tools
- kdePackages.kmail-account-wizard
- kdePackages.korganizer
- kdePackages.libgravatar
- kdePackages.libksieve
- kdePackages.mailcommon
- kdePackages.mailimporter
- kdePackages.kmail
- kdePackages.kleopatra
- kdePackages.messagelib
- kdePackages.pim-data-exporter
- kdePackages.pim-sieve-editor
- kdePackages.pimcommon
- kdePackages.zanshin
- kdePackages.mbox-importer
- kdePackages.kgpg
- kdePackages.kontact
- kdePackages.akonadi-import-wizard
- kdePackages.kdepim-runtime
- kdePackages.merkuro
- kdePackages.kdepim-addons
- lua51Packages.luadbi-mysql
- lua53Packages.luadbi-mysql
- lua54Packages.luadbi-mysql
- mariadb (mariadb_114)
- mariadb-embedded
- luajitPackages.luadbi-mysql
- mariadb_118
- mariadb_1011
- ocsp-server
- pam_mysql
- perlPackages.MySQLDiff (perl5Packages.MySQLDiff)
- lua52Packages.luadbi-mysql
- kmymoney
- shmig
- lua55Packages.luadbi-mysql
- ocamlPackages.mariadb (ocamlPackages_latest.mariadb)
- sope
- sbclPackages.cl-mysql
- sbclPackages.dbd-mysql
- sogo
- tango-database
- zoneminder
- ocamlPackages.caqti-driver-mariadb (ocamlPackages_latest.caqti-driver-mariadb)
- snipe-it
- kdePackages.kalarm

---

ecapture
<pre>/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0x61f): undefined reference to `ibv_destroy_comp_channel&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0x62d): undefined reference to `ibv_dealloc_pd&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0x63b): undefined reference to `ibv_close_device&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0x856): undefined reference to `ibv_reg_mr&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0x904): undefined reference to `ibv_query_port&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/sq13sdi9py478zh9dw3k2zlw68d4qs93-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_cleanup&#x27;:
(.text+0xa93): undefined reference to `ibv_dereg_mr&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0xaae): undefined reference to `ibv_destroy_qp&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0xab7): undefined reference to `ibv_destroy_cq&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0xac0): undefined reference to `ibv_dealloc_pd&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0xac9): undefined reference to `ibv_destroy_comp_channel&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0xad2): undefined reference to `ibv_close_device&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/sq13sdi9py478zh9dw3k2zlw68d4qs93-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_create&#x27;:
(.text+0xb55): undefined reference to `ibv_get_device_list&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0xc73): undefined reference to `ibv_free_device_list&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0xcc1): undefined reference to `ibv_free_device_list&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/sq13sdi9py478zh9dw3k2zlw68d4qs93-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_findalldevs&#x27;:
(.text+0xd0c): undefined reference to `ibv_get_device_list&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: (.text+0xd63): undefined reference to `ibv_free_device_list&#x27;
collect2: error: ld returned 1 exit status</pre>
