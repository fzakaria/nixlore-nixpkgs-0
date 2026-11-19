From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_118: 11.8.9 -> 11.8.10
Date: Thu, 19 Nov 2026 19:14:01 +0000
Message-ID: <590444.c7019488632@nixpkgs.nixlore.dev>
In-Reply-To: <590444@nixpkgs.nixlore.dev>
References: <590444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590444#issuecomment-7019488632
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590444`
Commit: `e5ef6349ba8aa3588e26909733518ed5cc3cc565`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- kmymoney
- nanomq

  :x: 56 packages failed to build:

- amarok
- automysqlbackup
- ecapture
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
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_7_3.ecapture)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- mariadb (mariadb_114)
- mariadb-embedded
- mariadb_1011
- ocamlPackages.caqti-driver-mariadb (ocamlPackages_latest.caqti-driver-mariadb)
- ocamlPackages.mariadb (ocamlPackages_latest.mariadb)
- ocsp-server
- pam_mysql
- snipe-it
- sogo
- sope
- zoneminder

  :white_check_mark: 1 package built:

- mariadb_118

---

mariadb
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/psfhfywjdbj2z706zay17s2a0h2qkdrc-mariadb-11.4.13.tar.gz
source root is mariadb-11.4.13
setting SOURCE_DATE_EPOCH to timestamp 1787123567 of file &quot;mariadb-11.4.13/wsrep-lib/wsrep-API/v26/wsrep_uuid.c&quot;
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
substituteStream() in derivation mariadb-server-11.4.13: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;scripts/galera_new_cluster.sh&#x27;)
substituteStream() in derivation mariadb-server-11.4.13: ERROR: pattern IF\(INSTALL_MYSQLTESTDIR\) doesn&#x27;t match anything in file &#x27;plugin/auth_pam/testing/CMakeLists.txt&#x27;</pre>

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
