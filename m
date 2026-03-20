From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix cygwin build
Date: Fri, 20 Mar 2026 01:11:06 +0000
Message-ID: <495836.c4094707414@nixpkgs.nixlore.dev>
In-Reply-To: <495836@nixpkgs.nixlore.dev>
References: <495836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495836#issuecomment-4094707414
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495836 --extra-nixpkgs-args '{ crossSystem = "x86_64-cygwin"; }'`
Commit: `61934ea6abaac47d5a232b91c6b7f97898ed337b`

---
### `x86_64-linux`

  :fast_forward: 78 packages marked as broken and skipped:

- glow-lang
- haskellPackages.Advise-me
- haskellPackages.Advise-me.data
- haskellPackages.CabalSearch
- haskellPackages.Hawk
- haskellPackages.PUH-Project
- haskellPackages.PageIO
- haskellPackages.Villefort
- haskellPackages.Villefort.data
- haskellPackages.batchd
- haskellPackages.beam
- haskellPackages.beam-th
- haskellPackages.bkr
- haskellPackages.dani-sqlite
- haskellPackages.dbmigrations-sqlite
- haskellPackages.doc-review
- haskellPackages.doc-review.data
- haskellPackages.dockercook
- haskellPackages.espial
- haskellPackages.guardian
- haskellPackages.habit
- haskellPackages.haggis
- haskellPackages.harchive
- haskellPackages.haskelldb-hdbc-sqlite3
- haskellPackages.haskelldb-hsql-sqlite3
- haskellPackages.haskyapi
- haskellPackages.hoovie
- haskellPackages.hpodder
- haskellPackages.hsSqlite3
- haskellPackages.hsSqlite3.data
- haskellPackages.hsql-sqlite3
- haskellPackages.ideas
- haskellPackages.ideas-math
- haskellPackages.ideas-math-types
- haskellPackages.ideas-statistics
- haskellPackages.intelli-monad
- haskellPackages.lat
- haskellPackages.libexpect
- haskellPackages.masakazu-bot
- haskellPackages.osm-download
- haskellPackages.pantry-tmp
- haskellPackages.persistent-template-classy
- haskellPackages.pontarius-mediaserver
- haskellPackages.proj4-hs-bindings
- haskellPackages.rosmsg-bin
- haskellPackages.scion-browser
- haskellPackages.seacat
- haskellPackages.source-code-server
- haskellPackages.source-code-server.data
- haskellPackages.spelling-suggest
- haskellPackages.spelling-suggest.data
- haskellPackages.sprinkles
- haskellPackages.sqlite
- haskellPackages.sqlite-simple-typed
- haskellPackages.stack-lib
- haskellPackages.stack2nix
- haskellPackages.thimk
- haskellPackages.thimk.data
- haskellPackages.tonatona-google-server-api
- haskellPackages.tonatona-persistent-sqlite
- haskellPackages.wrecker-ui
- haskellPackages.wrecker-ui.data
- haskellPackages.yam-app
- haskellPackages.yam-job
- haskellPackages.yam-servant
- haskellPackages.yam-transaction
- haskellPackages.yam-transaction-odbc
- haskellPackages.yam-transaction-postgresql
- haskellPackages.yam-web
- haskellPackages.yesod-examples
- haskellPackages.yesod-vend
- libchewing
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng
- lixPackageSets.lix_2_93.nix-serve-ng
- lixPackageSets.lix_2_94.nix-serve-ng
- lixPackageSets.stable.nix-serve-ng
- postgresql18Packages.sqlite_fdw

  :x: 414 packages failed to build:

- aircrack-ng
- aria2
- aria2.bin
- aria2.dev
- aria2.doc
- aria2.man
- bdep
- bdep.doc
- bdep.man
- bitcoind
- bitcoind-knots
- bpkg
- bpkg.doc
- bpkg.man
- bt-migrate
- cachix (cachix.bin)
- cg3
- chickenPackages_5.chickenEggs.awful-sqlite3
- chickenPackages_5.chickenEggs.sqlite3
- coturn
- dawn
- ddd
- dehydrated
- dejagnu
- dictu
- dinit
- dirdiff
- dovecot
- dovecot-fts-flatcurve
- dovecot_pigeonhole
- doxygen
- doxygen.examples
- drogon
- dupd
- eggdrop
- eject (unixtools.eject)
- eltclsh
- erofs-utils
- erofs-utils.man
- expect (tclPackages.expect)
- expect.dev (tclPackages.expect.dev)
- falcon
- fdupes
- gdb
- gdbHostCpuOnly
- gemstash
- gerbil
- gerbil-unstable
- git-recent
- git-remote-gcrypt
- git-remote-gcrypt.man
- gnatPackages.gnatcoll-sqlite (gnat13Packages.gnatcoll-sqlite)
- gnat14Packages.gnatcoll-sqlite
- gnat15Packages.gnatcoll-sqlite
- gnupg (gnupg24)
- gnupg1 (gnupg1compat)
- gpg-mdp
- groestlcoind
- guile-sqlite3
- haskellPackages.HDBC-sqlite3
- haskellPackages.SQLDeps
- haskellPackages.bindings-sqlite3
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.haskoin-wallet
- haskellPackages.headroom
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hnix-store-db
- haskellPackages.htodo
- haskellPackages.mega-sdist
- haskellPackages.now-haskell
- haskellPackages.opencascade-hs
- haskellPackages.pantry
- haskellPackages.pantry_0_11_2
- haskellPackages.persistent-sqlite
- haskellPackages.redland
- haskellPackages.relational-record-examples
- haskellPackages.simplest-sqlite
- haskellPackages.stack
- haskellPackages.sydtest-persistent-sqlite
- haskellPackages.waterfall-cad
- haskellPackages.waterfall-cad-examples
- haskellPackages.waterfall-cad-svg
- haskellPackages.yesod-auth-simple
- haskellPackages.yst
- haskellPackages.yst.data
- hci
- heimdal
- heimdal.dev
- heimdal.info
- heimdal.man
- hexdump (unixtools.hexdump)
- hfsutils
- hping
- keychain
- kyua
- lc3tools
- libdbi-drivers
- libdbi-drivers-base
- libdeltachat
- libdjinterop
- libdjinterop.dev
- liboauth
- liboauth.dev
- libodb-sqlite
- libodb-sqlite.dev
- libodb-sqlite.doc
- redland (librdf_redland)
- libspatialite
- libspatialite.dev
- link-grammar
- link-grammar.bin
- link-grammar.dev
- link-grammar.man
- linphonePackages.bc-soci
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.lix_2_93.lix
- lixPackageSets.lix_2_93.lix.dev
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lnav
- lnav.man
- logger (unixtools.logger)
- ma
- mailcatcher
- mobroute
- mobsql
- monotone
- more (unixtools.more)
- mount (unixtools.mount)
- nagelfar
- ndn-cxx
- ndn-tools
- netgen-vlsi
- newsboat
- nfd
- ninka
- ninka.devdoc
- nix (nixVersions.nix_2_31, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-eval-jobs
- nix-eval-jobs.dev
- nix-plugins
- nix-prefetch
- nix-serve
- nix.dev (nixVersions.nix_2_31.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_31.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_31.man, nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_34)
- nixVersions.latest.dev (nixVersions.nix_2_34.dev)
- nixVersions.latest.doc (nixVersions.nix_2_34.doc)
- nixVersions.latest.man (nixVersions.nix_2_34.man)
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixVersions.nix_2_32
- nixVersions.nix_2_32.dev
- nixVersions.nix_2_32.doc
- nixVersions.nix_2_32.man
- nixVersions.nix_2_33
- nixVersions.nix_2_33.dev
- nixVersions.nix_2_33.doc
- nixVersions.nix_2_33.man
- nixos-anywhere
- nixos-generators
- nixos-shell
- nixpkgs-manual
- nixt
- nixt.dev
- nss (nss_esr)
- nss.dev (nss_esr.dev)
- nss.man (nss_esr.man)
- nssTools (nss.tools, nssTools.dev, nssTools.man, nssTools.tools, nss_esr.tools)
- nss_latest
- nss_latest.dev
- nss_latest.man
- nss_latest.tools
- nuget-to-json
- opencascade-occt
- opencascade-occt_7_6
- opencascade-occt_7_6_1
- opendbx
- openvpn_learnaddress
- pam_gnupg
- parallel-full
- parallel-full.doc
- parallel-full.man
- perlPackages.AppSqitch (perl5Packages.AppSqitch)
- perlPackages.AppSqitch.devdoc (perl5Packages.AppSqitch.devdoc)
- perlPackages.CatalystAuthenticationStoreDBIxClass (perl5Packages.CatalystAuthenticationStoreDBIxClass)
- perlPackages.CatalystAuthenticationStoreDBIxClass.devdoc (perl5Packages.CatalystAuthenticationStoreDBIxClass.devdoc)
- perlPackages.CatalystModelDBICSchema (perl5Packages.CatalystModelDBICSchema)
- perlPackages.CatalystModelDBICSchema.devdoc (perl5Packages.CatalystModelDBICSchema.devdoc)
- perlPackages.CatalystViewCSV (perl5Packages.CatalystViewCSV)
- perlPackages.CatalystViewCSV.devdoc (perl5Packages.CatalystViewCSV.devdoc)
- perlPackages.Connector (perl5Packages.Connector)
- perlPackages.Connector.devdoc (perl5Packages.Connector.devdoc)
- perlPackages.DBDSQLite (perl5Packages.DBDSQLite)
- perlPackages.DBDSQLite.devdoc (perl5Packages.DBDSQLite.devdoc)
- perlPackages.DBIxClass (perl5Packages.DBIxClass)
- perlPackages.DBIxClass.devdoc (perl5Packages.DBIxClass.devdoc)
- perlPackages.DBIxClassCandy (perl5Packages.DBIxClassCandy)
- perlPackages.DBIxClassCandy.devdoc (perl5Packages.DBIxClassCandy.devdoc)
- perlPackages.DBIxClassCursorCached (perl5Packages.DBIxClassCursorCached)
- perlPackages.DBIxClassCursorCached.devdoc (perl5Packages.DBIxClassCursorCached.devdoc)
- perlPackages.DBIxClassHTMLWidget (perl5Packages.DBIxClassHTMLWidget)
- perlPackages.DBIxClassHTMLWidget.devdoc (perl5Packages.DBIxClassHTMLWidget.devdoc)
- perlPackages.DBIxClassHelpers (perl5Packages.DBIxClassHelpers)
- perlPackages.DBIxClassHelpers.devdoc (perl5Packages.DBIxClassHelpers.devdoc)
- perlPackages.DBIxClassInflateColumnSerializer (perl5Packages.DBIxClassInflateColumnSerializer)
- perlPackages.DBIxClassInflateColumnSerializer.devdoc (perl5Packages.DBIxClassInflateColumnSerializer.devdoc)
- perlPackages.DBIxClassIntrospectableM2M (perl5Packages.DBIxClassIntrospectableM2M)
- perlPackages.DBIxClassIntrospectableM2M.devdoc (perl5Packages.DBIxClassIntrospectableM2M.devdoc)
- perlPackages.DBIxClassSchemaLoader (perl5Packages.DBIxClassSchemaLoader)
- perlPackages.DBIxClassSchemaLoader.devdoc (perl5Packages.DBIxClassSchemaLoader.devdoc)
- perlPackages.DBIxIntrospector (perl5Packages.DBIxIntrospector)
- perlPackages.DBIxIntrospector.devdoc (perl5Packages.DBIxIntrospector.devdoc)
- perlPackages.DBIxSearchBuilder (perl5Packages.DBIxSearchBuilder)
- perlPackages.DBIxSearchBuilder.devdoc (perl5Packages.DBIxSearchBuilder.devdoc)
- perlPackages.GnuPGInterface (perl5Packages.GnuPGInterface)
- perlPackages.GnuPGInterface.devdoc (perl5Packages.GnuPGInterface.devdoc)
- perlPackages.Hailo (perl5Packages.Hailo)
- perlPackages.Hailo.devdoc (perl5Packages.Hailo.devdoc)
- perlPackages.IOPager (perl5Packages.IOPager)
- perlPackages.IOPager.devdoc (perl5Packages.IOPager.devdoc)
- perlPackages.MailDMARC (perl5Packages.MailDMARC)
- perlPackages.MailDMARC.devdoc (perl5Packages.MailDMARC.devdoc)
- perlPackages.MinionBackendSQLite (perl5Packages.MinionBackendSQLite)
- perlPackages.MinionBackendSQLite.devdoc (perl5Packages.MinionBackendSQLite.devdoc)
- perlPackages.MojoSQLite (perl5Packages.MojoSQLite)
- perlPackages.MojoSQLite.devdoc (perl5Packages.MojoSQLite.devdoc)
- perlPackages.TaskCatalystTutorial (perl5Packages.TaskCatalystTutorial)
- perlPackages.TaskCatalystTutorial.devdoc (perl5Packages.TaskCatalystTutorial.devdoc)
- perlPackages.Tcl (perl5Packages.Tcl)
- perlPackages.Tcl.devdoc (perl5Packages.Tcl.devdoc)
- perlPackages.TclpTk (perl5Packages.TclpTk)
- perlPackages.TclpTk.devdoc (perl5Packages.TclpTk.devdoc)
- pgcopydb
- php82Extensions.pdo_sqlite
- php82Extensions.pdo_sqlite.dev
- php82Extensions.sqlite3
- php82Extensions.sqlite3.dev
- php83Extensions.pdo_sqlite
- php83Extensions.pdo_sqlite.dev
- php83Extensions.sqlite3
- php83Extensions.sqlite3.dev
- phpExtensions.pdo_sqlite (php84Extensions.pdo_sqlite)
- phpExtensions.pdo_sqlite.dev (php84Extensions.pdo_sqlite.dev)
- phpExtensions.sqlite3 (php84Extensions.sqlite3)
- phpExtensions.sqlite3.dev (php84Extensions.sqlite3.dev)
- php85Extensions.pdo_sqlite
- php85Extensions.pdo_sqlite.dev
- php85Extensions.sqlite3
- php85Extensions.sqlite3.dev
- pikchr
- pngpp
- poco
- poco.dev
- postgresql14Packages.sqlite_fdw
- postgresql15Packages.sqlite_fdw
- postgresql16Packages.sqlite_fdw
- postgresqlPackages.sqlite_fdw (postgresql17Packages.sqlite_fdw)
- profile-cleaner
- proj
- proj.dev
- quilt
- racket-minimal
- regpg
- remind
- ronin
- rss-bridge-cli
- rubyPackages.do_sqlite3 (rubyPackages_3_4.do_sqlite3)
- rubyPackages.sqlite3 (rubyPackages_3_4.sqlite3)
- rubyPackages_3_3.do_sqlite3
- rubyPackages_3_3.sqlite3
- rubyPackages_4_0.do_sqlite3
- rubyPackages_4_0.sqlite3
- scid
- scitokens-cpp
- signalbackup-tools
- smatch
- snobol4
- snobol4.doc
- snobol4.man
- soci
- softhsm
- solanum
- spamassassin
- spamassassin.devdoc
- spatialite-tools
- sqitchPg
- sqitchSqlite
- sqldiff
- sqlite
- sqlite-analyzer
- sqlite-interactive (sqlite-interactive.bin, sqlite-interactive.dev, sqlite-interactive.doc, sqlite-interactive.man)
- sqlite-rsync
- sqlite-vec
- sqlite.bin
- sqlite.dev
- sqlite.doc
- sqlite.man
- sqlite_orm
- sqlitecpp
- stack
- svrcore
- tcl-8_5
- tcl-8_5.man
- tcl-9_0
- tcl-9_0.man
- tcl2048
- tclPackages.bwidget
- tclPackages.critcl
- tclPackages.dbus
- tclPackages.incrtcl
- tclPackages.incrtcl.dev
- tclPackages.incrtcl.man
- tclPackages.itktcl
- tclPackages.itktcl.dev
- tclPackages.itktcl.man
- tclPackages.mustache-tcl
- tclPackages.rl_json
- tclPackages.ruff
- tclPackages.tcl-fcgi
- tclPackages.tcl-lmdb
- tclPackages.tcl-opencl
- tclPackages.tclcurl
- tclPackages.tcllib
- tclreadline (tclPackages.tclreadline)
- tclPackages.tcltls
- tclPackages.tcludp
- tclPackages.tclvfs
- tclPackages.tclx
- tclPackages.tix
- tk (tclPackages.tk, tk-8_6)
- tk.dev (tk-8_6.dev)
- tk.man (tk-8_6.man)
- tclPackages.tkimg
- tclPackages.vectcl
- tclPackages.zesty
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- texlivePackages.texaccents
- texlivePackages.texaccents.man
- texlivePackages.texaccents.tex
- texlivePackages.texaccents.texdoc
- texlivePackages.tlshell
- texlivePackages.tlshell.tex
- texlivePackages.tlshell.texdoc
- texlivePackages.tlshell.tlpkg
- tilemaker
- timetrap
- tippecanoe
- tk-8_5
- tk-8_5.dev
- tk-8_5.man
- tk-9_0
- tk-9_0.dev
- tk-9_0.man
- tkdiff
- tkgl
- tkman
- tkrev
- translate-shell
- umount (unixtools.umount)
- unixODBCDrivers.sqlite
- unixtools.col
- unixtools.column
- unixtools.fdisk
- unixtools.fsck
- unixtools.getopt
- unixtools.script
- unixtools.util-linux
- wall (unixtools.wall)
- unixtools.whereis
- unixtools.write
- util-linux
- util-linux.bin
- util-linux.dev
- util-linux.lastlog
- util-linux.lib
- util-linux.login
- util-linux.man
- util-linuxMinimal
- util-linuxMinimal.bin
- util-linuxMinimal.dev
- util-linuxMinimal.lib
- util-linuxMinimal.login
- util-linuxMinimal.man
- vectorscan
- vimPlugins.legendary-nvim
- vimPlugins.sqlite-lua
- virtualpg
- vsqlite
- x3270
- xconq
- zon2nix
- zsh-histdb

  :white_check_mark: 5 packages built:

- tcl (tcl-8_6, tclPackages.tcl)
- tcl.man (tcl-8_6.man, tclPackages.tcl.man)
- tclPackages.lexec
- tclPackages.pdf4tcl
- tclPackages.wapp

---

Error logs: `x86_64-linux`

eggdrop
<pre>checking for sys/select.h... (cached) yes
checking for sys/socket.h... (cached) yes
checking types of arguments for select... int,fd_set *,struct timeval *
checking for b64_ntop... yes
checking for stdlib.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/param.h... (cached) yes
checking for getpagesize... yes
checking for working mmap... no
configure: WARNING:

  The file &#x27;/nix/store/4g3nr4sin20q2v7n2hjkadwsjfb3jb9r-tcl-x86_64-pc-cygwin-8.6.16/lib/libtcl8.6.dll&#x27; given to option --with-tcllib is not valid.
  Specify the full path including the file name (e.g. /usr/lib/libtcl8.6.so)

  configure will now attempt to autodetect both the Tcl library and header.

configure: Autoconfiguring Tcl with tclConfig.sh
checking for correct TEA configuration... ok (TEA 3.10)
configure: configuring Eggdrop 1.9.5
checking for Tcl configuration... configure: error: Can&#x27;t find Tcl configuration definitions. Use --with-tcl to specify a directory containing tclConfig.sh</pre>

expect
<pre>exp_win.c: In function &#x27;exp_window_size_set&#x27;:
exp_win.c:86:9: error: implicit declaration of function &#x27;ioctl&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   86 |         ioctl(fd,TIOCSWINSZ,&amp;winsize);
      |         ^~~~~
exp_win.c:91:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
   91 | }
      | ^
exp_win.c: In function &#x27;exp_window_size_get&#x27;:
exp_win.c:106:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
  106 | }
      | ^
exp_win.c: In function &#x27;exp_win2_size_set&#x27;:
exp_win.c:155:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
  155 | }
      | ^
exp_win.c: In function &#x27;exp_win2_size_get&#x27;:
exp_win.c:166:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
  166 | }
      | ^
make: *** [Makefile:318: exp_win.o] Error 1</pre>

pikchr
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rsld88h09h1qyjvnmx5pclwwk854fvmf-fossil-archive-x86_64-pc-cygwin
source root is fossil-archive-x86_64-pc-cygwin
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation pikchr-x86_64-pc-cygwin-0-unstable-2026-01-02: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;Makefile&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash CC=x86_64-pc-cygwin-cc pikchr piktcl
x86_64-pc-cygwin-cc -O0 -g -Wall -Wextra lemon.c -o lemon
x86_64-pc-cygwin-cc -o mkversion mkversion.c
./mkversion manifest.uuid manifest VERSION &gt;VERSION.h
/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash: line 1: ./mkversion: No such file or directory
make: *** [Makefile:26: VERSION.h] Error 127</pre>

sqldiff
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wjdy11l9rbabb6r2qkqazhdvnlkkhrpv-sqlite-src-3510200.zip
source root is sqlite-src-3510200
setting SOURCE_DATE_EPOCH to timestamp 1767983409 of file &quot;sqlite-src-3510200/tool/win/sqlite.vsix&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
configure flags: --prefix=/nix/store/y9d6jjn4jcdc9b7dr809d0h2prvvs0vh-sqldiff-x86_64-pc-cygwin-3.51.2 --build=x86_64-unknown-linux-gnu --host=x86_64-pc-cygwin gl_cv_clean_version_stddef=yes
No installed jimsh or tclsh, building local bootstrap jimsh0
No working C compiler found. Tried cc and gcc.</pre>

sqlite-analyzer
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wjdy11l9rbabb6r2qkqazhdvnlkkhrpv-sqlite-src-3510200.zip
source root is sqlite-src-3510200
setting SOURCE_DATE_EPOCH to timestamp 1767983409 of file &quot;sqlite-src-3510200/tool/win/sqlite.vsix&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
configure flags: --prefix=/nix/store/mxp1jhwdbkk9x27vakpcpmbg7j822g1r-sqlite-analyzer-x86_64-pc-cygwin-3.51.2 --build=x86_64-unknown-linux-gnu --host=x86_64-pc-cygwin gl_cv_clean_version_stddef=yes
No installed jimsh or tclsh, building local bootstrap jimsh0
No working C compiler found. Tried cc and gcc.</pre>

sqlite-rsync
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wjdy11l9rbabb6r2qkqazhdvnlkkhrpv-sqlite-src-3510200.zip
source root is sqlite-src-3510200
setting SOURCE_DATE_EPOCH to timestamp 1767983409 of file &quot;sqlite-src-3510200/tool/win/sqlite.vsix&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
configure flags: --prefix=/nix/store/k7j1m2a16zwaj5x3d570jb22dh14b3p5-sqlite-rsync-x86_64-pc-cygwin-3.51.2 --build=x86_64-unknown-linux-gnu --host=x86_64-pc-cygwin gl_cv_clean_version_stddef=yes
No installed jimsh or tclsh, building local bootstrap jimsh0
No working C compiler found. Tried cc and gcc.</pre>

tclPackages.incrtcl
<pre>_linkDeps: /nix/store/z7g6yff8qv1sccd1131fd7zzfjicl5ix-incrtcl-x86_64-pc-cygwin-4.2.3/lib/libitcl4.dll is not an executable file, skipping.
linkDLLs: /nix/store/z7g6yff8qv1sccd1131fd7zzfjicl5ix-incrtcl-x86_64-pc-cygwin-4.2.3/libexec/ is not a file or directory, skipping.
checking for references to /build/ in /nix/store/z7g6yff8qv1sccd1131fd7zzfjicl5ix-incrtcl-x86_64-pc-cygwin-4.2.3...
patching script interpreter paths in /nix/store/z7g6yff8qv1sccd1131fd7zzfjicl5ix-incrtcl-x86_64-pc-cygwin-4.2.3
stripping (with command x86_64-pc-cygwin-strip and flags -S -p) in  /nix/store/z7g6yff8qv1sccd1131fd7zzfjicl5ix-incrtcl-x86_64-pc-cygwin-4.2.3/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/x885qny6ni626ybl9r2bh89sgln64kif-incrtcl-x86_64-pc-cygwin-4.2.3-dev
linkDLLs: /nix/store/x885qny6ni626ybl9r2bh89sgln64kif-incrtcl-x86_64-pc-cygwin-4.2.3-dev/bin/ is not a file or directory, skipping.
linkDLLs: /nix/store/x885qny6ni626ybl9r2bh89sgln64kif-incrtcl-x86_64-pc-cygwin-4.2.3-dev/lib/ is not a file or directory, skipping.
linkDLLs: /nix/store/x885qny6ni626ybl9r2bh89sgln64kif-incrtcl-x86_64-pc-cygwin-4.2.3-dev/libexec/ is not a file or directory, skipping.
checking for references to /build/ in /nix/store/x885qny6ni626ybl9r2bh89sgln64kif-incrtcl-x86_64-pc-cygwin-4.2.3-dev...
patching script interpreter paths in /nix/store/x885qny6ni626ybl9r2bh89sgln64kif-incrtcl-x86_64-pc-cygwin-4.2.3-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/13613dld2yxxcx0rrhmc25ix18d114r0-incrtcl-x86_64-pc-cygwin-4.2.3-man
linkDLLs: /nix/store/13613dld2yxxcx0rrhmc25ix18d114r0-incrtcl-x86_64-pc-cygwin-4.2.3-man/bin/ is not a file or directory, skipping.
linkDLLs: /nix/store/13613dld2yxxcx0rrhmc25ix18d114r0-incrtcl-x86_64-pc-cygwin-4.2.3-man/lib/ is not a file or directory, skipping.
linkDLLs: /nix/store/13613dld2yxxcx0rrhmc25ix18d114r0-incrtcl-x86_64-pc-cygwin-4.2.3-man/libexec/ is not a file or directory, skipping.
checking for references to /build/ in /nix/store/13613dld2yxxcx0rrhmc25ix18d114r0-incrtcl-x86_64-pc-cygwin-4.2.3-man...
gzipping man pages under /nix/store/13613dld2yxxcx0rrhmc25ix18d114r0-incrtcl-x86_64-pc-cygwin-4.2.3-man/share/man/
patching script interpreter paths in /nix/store/13613dld2yxxcx0rrhmc25ix18d114r0-incrtcl-x86_64-pc-cygwin-4.2.3-man
ERROR: noBrokenSymlinks: the symlink /nix/store/z7g6yff8qv1sccd1131fd7zzfjicl5ix-incrtcl-x86_64-pc-cygwin-4.2.3/lib/libitcl4.dll points to a missing target: /nix/store/z7g6yff8qv1sccd1131fd7zzfjicl5ix-incrtcl-x86_64-pc-cygwin-4.2.3/lib/libitcl4.2.3.dll
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
