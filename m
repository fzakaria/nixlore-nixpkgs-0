From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_114: 11.4.13 -> 11.4.14
Date: Fri, 20 Nov 2026 00:29:17 +0000
Message-ID: <590445.c7026365775@nixpkgs.nixlore.dev>
In-Reply-To: <590445@nixpkgs.nixlore.dev>
References: <590445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590445#issuecomment-7026365775
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590445`
Commit: `f184ca34d28a5e928a2e46376195709021f178ec`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- kmymoney
- nanomq

  :x: 11 packages failed to build:

- ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_7_3.ecapture)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- mariadb_1011
- mariadb_118

  :white_check_mark: 57 packages built:

- amarok
- automysqlbackup
- kdePackages.akonadi
- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kdePackages.akonadi-contacts
- kdePackages.akonadi-import-wizard
- kdePackages.akonadi-mime
- kdePackages.akonadi-search
- kdePackages.akonadiconsole
- kdePackages.akregator
- kdePackages.calendarsupport
- kdePackages.eventviews
- kdePackages.grantlee-editor
- kdePackages.incidenceeditor
- kdePackages.kaddressbook
- kdePackages.kalarm
- kdePackages.kdepim-addons
- kdePackages.kdepim-runtime
- kdePackages.kgpg
- kdePackages.kleopatra
- kdePackages.kmail
- kdePackages.kmail-account-wizard
- kdePackages.kontact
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
- lua51Packages.luadbi-mysql
- lua52Packages.luadbi-mysql
- lua53Packages.luadbi-mysql
- lua54Packages.luadbi-mysql
- lua55Packages.luadbi-mysql
- luajitPackages.luadbi-mysql
- mariadb (mariadb_114)
- mariadb-embedded
- ocamlPackages.caqti-driver-mariadb (ocamlPackages_latest.caqti-driver-mariadb)
- ocamlPackages.mariadb (ocamlPackages_latest.mariadb)
- ocsp-server
- pam_mysql
- perlPackages.MySQLDiff (perl5Packages.MySQLDiff)
- sbclPackages.cl-mysql
- sbclPackages.dbd-mysql
- shmig
- snipe-it
- sogo
- sope
- tango-database
- zoneminder

---

Error logs: `x86_64-linux`

ecapture
<pre>/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0x61f): undefined reference to `ibv_destroy_comp_channel&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0x62d): undefined reference to `ibv_dealloc_pd&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0x63b): undefined reference to `ibv_close_device&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0x856): undefined reference to `ibv_reg_mr&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0x904): undefined reference to `ibv_query_port&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /nix/store/n0v797kl9lglzz8n8a3jilyn6hsxcs61-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_cleanup&#x27;:
(.text+0xa93): undefined reference to `ibv_dereg_mr&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0xaae): undefined reference to `ibv_destroy_qp&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0xab7): undefined reference to `ibv_destroy_cq&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0xac0): undefined reference to `ibv_dealloc_pd&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0xac9): undefined reference to `ibv_destroy_comp_channel&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0xad2): undefined reference to `ibv_close_device&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /nix/store/n0v797kl9lglzz8n8a3jilyn6hsxcs61-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_create&#x27;:
(.text+0xb55): undefined reference to `ibv_get_device_list&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0xc73): undefined reference to `ibv_free_device_list&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0xcc1): undefined reference to `ibv_free_device_list&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: /nix/store/n0v797kl9lglzz8n8a3jilyn6hsxcs61-libpcap-1.10.7-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_findalldevs&#x27;:
(.text+0xd0c): undefined reference to `ibv_get_device_list&#x27;
/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: (.text+0xd63): undefined reference to `ibv_free_device_list&#x27;
collect2: error: ld returned 1 exit status</pre>

mariadb_1011
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/h2zdicdlxr43wmpby0zkb1gan7y5nsj6-mariadb-10.11.19.tar.gz
source root is mariadb-10.11.19
setting SOURCE_DATE_EPOCH to timestamp 1787120565 of file &quot;mariadb-10.11.19/wsrep-lib/wsrep-API/v26/wsrep_uuid.c&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zfcalz500cqb643g5hl8jzj7kamn2k6w-cmake-includedir.patch
patching file include/CMakeLists.txt
Hunk #1 succeeded at 101 (offset 7 lines).
applying patch /nix/store/rfhg5qm5f1b76m1hy8p1rps2nwxsd7l9-include-cstdint-full.patch
patching file storage/rocksdb/rocksdb/table/block_based/data_block_hash_index.h
patching file storage/rocksdb/rocksdb/util/string_util.h
patching file storage/rocksdb/rocksdb/include/rocksdb/utilities/checkpoint.h
patching file storage/rocksdb/rocksdb/db/compaction/compaction_iteration_stats.h
Hunk #1 succeeded at 8 with fuzz 2 (offset 2 lines).
substituteStream() in derivation mariadb-server-10.11.19: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;scripts/galera_new_cluster.sh&#x27;)
substituteStream() in derivation mariadb-server-10.11.19: ERROR: pattern IF\(INSTALL_MYSQLTESTDIR\) doesn&#x27;t match anything in file &#x27;plugin/auth_pam/testing/CMakeLists.txt&#x27;</pre>

mariadb_118
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/i7z4k64hqij5rshmn2y2xm4vyw7idbfj-mariadb-11.8.9.tar.gz
source root is mariadb-11.8.9
setting SOURCE_DATE_EPOCH to timestamp 1787132148 of file &quot;mariadb-11.8.9/wsrep-lib/wsrep-API/v26/wsrep_uuid.c&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/zfcalz500cqb643g5hl8jzj7kamn2k6w-cmake-includedir.patch
patching file include/CMakeLists.txt
Hunk #1 succeeded at 101 (offset 7 lines).
applying patch /nix/store/rfhg5qm5f1b76m1hy8p1rps2nwxsd7l9-include-cstdint-full.patch
patching file storage/rocksdb/rocksdb/table/block_based/data_block_hash_index.h
patching file storage/rocksdb/rocksdb/util/string_util.h
patching file storage/rocksdb/rocksdb/include/rocksdb/utilities/checkpoint.h
patching file storage/rocksdb/rocksdb/db/compaction/compaction_iteration_stats.h
Hunk #1 succeeded at 8 with fuzz 2 (offset 2 lines).
substituteStream() in derivation mariadb-server-11.8.9: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;scripts/galera_new_cluster.sh&#x27;)
substituteStream() in derivation mariadb-server-11.8.9: ERROR: pattern IF\(INSTALL_MYSQLTESTDIR\) doesn&#x27;t match anything in file &#x27;plugin/auth_pam/testing/CMakeLists.txt&#x27;</pre>
