From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_114: 11.4.12 -> 11.4.13
Date: Mon, 26 Oct 2026 15:01:46 +0000
Message-ID: <577451.r5654152110@nixpkgs.nixlore.dev>
In-Reply-To: <577451@nixpkgs.nixlore.dev>
References: <577451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577451#pullrequestreview-5654152110
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, build failures are unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577451`
Commit: `58043a3bd0d5bbf14aec7f945134116c008d8140`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- nanomq

  ❌ 10 packages failed to build:

- ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxKernel.packages.linux_7_2.ecapture
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_7_3.ecapture)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)

  ✅ 61 packages built:

- automysqlbackup
- amarok
- kdePackages.akonadi
- kdePackages.akonadi-contacts
- kdePackages.akonadi-mime
- kdePackages.akonadi-search
- kdePackages.akonadi-calendar
- kdePackages.akonadiconsole
- kdePackages.calendarsupport
- kdePackages.eventviews
- kdePackages.grantlee-editor
- kdePackages.incidenceeditor
- kdePackages.akonadi-import-wizard
- kdePackages.kaddressbook
- kdePackages.akonadi-calendar-tools
- kdePackages.kdepim-runtime
- kdePackages.kgpg
- kdePackages.kleopatra
- kdePackages.kmail
- kdePackages.kmail-account-wizard
- kdePackages.akregator
- kdePackages.korganizer
- kdePackages.libgravatar
- kdePackages.libksieve
- kdePackages.mailcommon
- kdePackages.mailimporter
- kdePackages.mbox-importer
- kdePackages.merkuro
- kdePackages.messagelib
- kdePackages.pim-data-exporter
- kdePackages.pim-sieve-editor
- kdePackages.pimcommon
- kdePackages.zanshin
- kdePackages.kdepim-addons
- kmymoney
- kdePackages.kontact
- kdePackages.kalarm
- lua52Packages.luadbi-mysql
- lua53Packages.luadbi-mysql
- lua54Packages.luadbi-mysql
- lua51Packages.luadbi-mysql
- mariadb (mariadb_114)
- mariadb-embedded
- mariadb_1011
- mariadb_106
- luajitPackages.luadbi-mysql
- ocamlPackages.mariadb (ocamlPackages_latest.mariadb)
- mariadb_118
- ocsp-server
- pam_mysql
- perlPackages.MySQLDiff (perl5Packages.MySQLDiff)
- lua55Packages.luadbi-mysql
- sbclPackages.cl-mysql
- sbclPackages.dbd-mysql
- shmig
- sogo
- sope
- ocamlPackages.caqti-driver-mariadb (ocamlPackages_latest.caqti-driver-mariadb)
- tango-database
- snipe-it
- zoneminder

---

ecapture
<pre>/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0x61f): undefined reference to `ibv_destroy_comp_channel&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0x62d): undefined reference to `ibv_dealloc_pd&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0x63b): undefined reference to `ibv_close_device&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0x856): undefined reference to `ibv_reg_mr&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0x904): undefined reference to `ibv_query_port&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: /nix/store/s6ydhak1apr7dzajkbmn0qfwy2s4q45d-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_cleanup&#x27;:
(.text+0xa93): undefined reference to `ibv_dereg_mr&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0xaae): undefined reference to `ibv_destroy_qp&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0xab7): undefined reference to `ibv_destroy_cq&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0xac0): undefined reference to `ibv_dealloc_pd&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0xac9): undefined reference to `ibv_destroy_comp_channel&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0xad2): undefined reference to `ibv_close_device&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: /nix/store/s6ydhak1apr7dzajkbmn0qfwy2s4q45d-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_create&#x27;:
(.text+0xb55): undefined reference to `ibv_get_device_list&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0xc73): undefined reference to `ibv_free_device_list&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0xcc1): undefined reference to `ibv_free_device_list&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: /nix/store/s6ydhak1apr7dzajkbmn0qfwy2s4q45d-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_findalldevs&#x27;:
(.text+0xd0c): undefined reference to `ibv_get_device_list&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: (.text+0xd63): undefined reference to `ibv_free_device_list&#x27;
collect2: error: ld returned 1 exit status</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
