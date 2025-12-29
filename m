From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 8.4.15 -> 8.4.16, 8.3.28 -> 8.3.29, 8.2.29 -> 8.2.30, fixes CVE-2025-14177, CVE-2025-14178, CVE-2025-14180, GHSA-www2-q4fc-65wf
Date: Mon, 29 Dec 2025 19:36:20 +0000
Message-ID: <475115.c3697340030@nixpkgs.nixlore.dev>
In-Reply-To: <475115@nixpkgs.nixlore.dev>
References: <475115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475115#issuecomment-3697340030
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475115`
Commit: `9960abcf8fa651a48a1d4f43fd2a5ea7a4dffa46`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 6 packages failed to build:

- php82Extensions.gnupg
- php82Packages.php-codesniffer
- php83Extensions.gnupg
- php83Packages.php-codesniffer
- phpExtensions.gnupg (php84Extensions.gnupg)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)

  :white_check_mark: 606 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php, php84)
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- easyeffects
- easyeffects.debug
- engelsystem
- firefly-iii
- firefly-iii-data-importer
- flarum
- flyspray
- frankenphp
- freshrss
- gnomeExtensions.easyeffects-preset-selector
- grocy
- icingaweb2
- ifm-web
- kimai
- laravel
- librenms
- lsp-plugins
- lsp-plugins.dev
- lsp-plugins.doc
- magento-cloud
- mask
- matomo
- movim
- n98-magerun2
- nagios
- paratest
- part-db
- pdepend
- pest
- phel
- phoronix-test-suite
- php82
- php82Extensions.amqp
- php82Extensions.apcu
- php82Extensions.apcu.dev
- php82Extensions.ast
- php82Extensions.bcmath
- php82Extensions.bcmath.dev
- php82Extensions.bz2
- php82Extensions.bz2.dev
- php82Extensions.calendar
- php82Extensions.calendar.dev
- php82Extensions.couchbase
- php82Extensions.ctype
- php82Extensions.ctype.dev
- php82Extensions.curl
- php82Extensions.curl.dev
- php82Extensions.datadog_trace
- php82Extensions.dba
- php82Extensions.dba.dev
- php82Extensions.decimal
- php82Extensions.dom
- php82Extensions.dom.dev
- php82Extensions.ds
- php82Extensions.enchant
- php82Extensions.enchant.dev
- php82Extensions.event
- php82Extensions.excimer
- php82Extensions.exif
- php82Extensions.exif.dev
- php82Extensions.ffi
- php82Extensions.ffi.dev
- php82Extensions.fileinfo
- php82Extensions.fileinfo.dev
- php82Extensions.filter
- php82Extensions.filter.dev
- php82Extensions.ftp
- php82Extensions.ftp.dev
- php82Extensions.gd
- php82Extensions.gd.dev
- php82Extensions.gettext
- php82Extensions.gettext.dev
- php82Extensions.gmp
- php82Extensions.gmp.dev
- php82Extensions.grpc
- php82Extensions.iconv
- php82Extensions.iconv.dev
- php82Extensions.igbinary
- php82Extensions.igbinary.dev
- php82Extensions.imagick
- php82Extensions.imap
- php82Extensions.imap.dev
- php82Extensions.inotify
- php82Extensions.intl
- php82Extensions.intl.dev
- php82Extensions.ldap
- php82Extensions.ldap.dev
- php82Extensions.luasandbox
- php82Extensions.mailparse
- php82Extensions.maxminddb
- php82Extensions.mbstring
- php82Extensions.mbstring.dev
- php82Extensions.memcache
- php82Extensions.memcached
- php82Extensions.meminfo
- php82Extensions.memprof
- php82Extensions.mongodb
- php82Extensions.msgpack
- php82Extensions.mysqli
- php82Extensions.mysqli.dev
- php82Extensions.mysqlnd
- php82Extensions.mysqlnd.dev
- php82Extensions.oci8
- php82Extensions.opcache
- php82Extensions.opcache.dev
- php82Extensions.openssl
- php82Extensions.openssl.dev
- php82Extensions.openswoole
- php82Extensions.opentelemetry
- php82Extensions.pcntl
- php82Extensions.pcntl.dev
- php82Extensions.pcov
- php82Extensions.pdlib
- php82Extensions.pdo
- php82Extensions.pdo.dev
- php82Extensions.pdo_dblib
- php82Extensions.pdo_dblib.dev
- php82Extensions.pdo_mysql
- php82Extensions.pdo_mysql.dev
- php82Extensions.pdo_oci
- php82Extensions.pdo_odbc
- php82Extensions.pdo_odbc.dev
- php82Extensions.pdo_pgsql
- php82Extensions.pdo_pgsql.dev
- php82Extensions.pdo_sqlite
- php82Extensions.pdo_sqlite.dev
- php82Extensions.pdo_sqlsrv
- php82Extensions.pgsql
- php82Extensions.pgsql.dev
- php82Extensions.phalcon
- php82Extensions.pinba
- php82Extensions.posix
- php82Extensions.posix.dev
- php82Extensions.protobuf
- php82Extensions.pspell
- php82Extensions.rdkafka
- php82Extensions.readline
- php82Extensions.readline.dev
- php82Extensions.redis
- php82Extensions.relay
- php82Extensions.rrd
- php82Extensions.session
- php82Extensions.session.dev
- php82Extensions.shmop
- php82Extensions.shmop.dev
- php82Extensions.simplexml
- php82Extensions.simplexml.dev
- php82Extensions.smbclient
- php82Extensions.snmp
- php82Extensions.snmp.dev
- php82Extensions.snuffleupagus
- php82Extensions.soap
- php82Extensions.soap.dev
- php82Extensions.sockets
- php82Extensions.sockets.dev
- php82Extensions.sodium
- php82Extensions.sodium.dev
- php82Extensions.spx
- php82Extensions.sqlite3
- php82Extensions.sqlite3.dev
- php82Extensions.sqlsrv
- php82Extensions.ssh2
- php82Extensions.swoole
- php82Extensions.systemd
- php82Extensions.sysvmsg
- php82Extensions.sysvmsg.dev
- php82Extensions.sysvsem
- php82Extensions.sysvsem.dev
- php82Extensions.sysvshm
- php82Extensions.sysvshm.dev
- php82Extensions.tidy
- php82Extensions.tidy.dev
- php82Extensions.tokenizer
- php82Extensions.tokenizer.dev
- php82Extensions.uuid
- php82Extensions.uv
- php82Extensions.vld
- php82Extensions.wikidiff2
- php82Extensions.xdebug
- php82Extensions.xml
- php82Extensions.xml.dev
- php82Extensions.xmlreader
- php82Extensions.xmlreader.dev
- php82Extensions.xmlwriter
- php82Extensions.xmlwriter.dev
- php82Extensions.xsl
- php82Extensions.xsl.dev
- php82Extensions.yaml
- php82Extensions.zend_test
- php82Extensions.zend_test.dev
- php82Extensions.zip
- php82Extensions.zip.dev
- php82Extensions.zlib
- php82Extensions.zlib.dev
- php82Extensions.zstd
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php83
- php83Extensions.amqp
- php83Extensions.apcu
- php83Extensions.apcu.dev
- php83Extensions.ast
- php83Extensions.bcmath
- php83Extensions.bcmath.dev
- php83Extensions.bz2
- php83Extensions.bz2.dev
- php83Extensions.calendar
- php83Extensions.calendar.dev
- php83Extensions.ctype
- php83Extensions.ctype.dev
- php83Extensions.curl
- php83Extensions.curl.dev
- php83Extensions.datadog_trace
- php83Extensions.dba
- php83Extensions.dba.dev
- php83Extensions.decimal
- php83Extensions.dom
- php83Extensions.dom.dev
- php83Extensions.ds
- php83Extensions.enchant
- php83Extensions.enchant.dev
- php83Extensions.event
- php83Extensions.excimer
- php83Extensions.exif
- php83Extensions.exif.dev
- php83Extensions.ffi
- php83Extensions.ffi.dev
- php83Extensions.fileinfo
- php83Extensions.fileinfo.dev
- php83Extensions.filter
- php83Extensions.filter.dev
- php83Extensions.ftp
- php83Extensions.ftp.dev
- php83Extensions.gd
- php83Extensions.gd.dev
- php83Extensions.gettext
- php83Extensions.gettext.dev
- php83Extensions.gmp
- php83Extensions.gmp.dev
- php83Extensions.grpc
- php83Extensions.iconv
- php83Extensions.iconv.dev
- php83Extensions.igbinary
- php83Extensions.igbinary.dev
- php83Extensions.imagick
- php83Extensions.imap
- php83Extensions.inotify
- php83Extensions.intl
- php83Extensions.intl.dev
- php83Extensions.ldap
- php83Extensions.ldap.dev
- php83Extensions.luasandbox
- php83Extensions.mailparse
- php83Extensions.maxminddb
- php83Extensions.mbstring
- php83Extensions.mbstring.dev
- php83Extensions.memcache
- php83Extensions.memcached
- php83Extensions.meminfo
- php83Extensions.memprof
- php83Extensions.mongodb
- php83Extensions.msgpack
- php83Extensions.mysqli
- php83Extensions.mysqli.dev
- php83Extensions.mysqlnd
- php83Extensions.mysqlnd.dev
- php83Extensions.oci8
- php83Extensions.opcache
- php83Extensions.opcache.dev
- php83Extensions.openssl
- php83Extensions.openssl.dev
- php83Extensions.openswoole
- php83Extensions.opentelemetry
- php83Extensions.pcntl
- php83Extensions.pcntl.dev
- php83Extensions.pcov
- php83Extensions.pdlib
- php83Extensions.pdo
- php83Extensions.pdo.dev
- php83Extensions.pdo_dblib
- php83Extensions.pdo_dblib.dev
- php83Extensions.pdo_mysql
- php83Extensions.pdo_mysql.dev
- php83Extensions.pdo_oci
- php83Extensions.pdo_odbc
- php83Extensions.pdo_odbc.dev
- php83Extensions.pdo_pgsql
- php83Extensions.pdo_pgsql.dev
- php83Extensions.pdo_sqlite
- php83Extensions.pdo_sqlite.dev
- php83Extensions.pdo_sqlsrv
- php83Extensions.pgsql
- php83Extensions.pgsql.dev
- php83Extensions.phalcon
- php83Extensions.pinba
- php83Extensions.posix
- php83Extensions.posix.dev
- php83Extensions.protobuf
- php83Extensions.pspell
- php83Extensions.rdkafka
- php83Extensions.readline
- php83Extensions.readline.dev
- php83Extensions.redis
- php83Extensions.relay
- php83Extensions.rrd
- php83Extensions.session
- php83Extensions.session.dev
- php83Extensions.shmop
- php83Extensions.shmop.dev
- php83Extensions.simplexml
- php83Extensions.simplexml.dev
- php83Extensions.smbclient
- php83Extensions.snmp
- php83Extensions.snmp.dev
- php83Extensions.snuffleupagus
- php83Extensions.soap
- php83Extensions.soap.dev
- php83Extensions.sockets
- php83Extensions.sockets.dev
- php83Extensions.sodium
- php83Extensions.sodium.dev
- php83Extensions.spx
- php83Extensions.sqlite3
- php83Extensions.sqlite3.dev
- php83Extensions.sqlsrv
- php83Extensions.ssh2
- php83Extensions.swoole
- php83Extensions.systemd
- php83Extensions.sysvmsg
- php83Extensions.sysvmsg.dev
- php83Extensions.sysvsem
- php83Extensions.sysvsem.dev
- php83Extensions.sysvshm
- php83Extensions.sysvshm.dev
- php83Extensions.tidy
- php83Extensions.tidy.dev
- php83Extensions.tokenizer
- php83Extensions.tokenizer.dev
- php83Extensions.uuid
- php83Extensions.uv
- php83Extensions.vld
- php83Extensions.wikidiff2
- php83Extensions.xdebug
- php83Extensions.xml
- php83Extensions.xml.dev
- php83Extensions.xmlreader
- php83Extensions.xmlreader.dev
- php83Extensions.xmlwriter
- php83Extensions.xmlwriter.dev
- php83Extensions.xsl
- php83Extensions.xsl.dev
- php83Extensions.yaml
- php83Extensions.zend_test
- php83Extensions.zend_test.dev
- php83Extensions.zip
- php83Extensions.zip.dev
- php83Extensions.zlib
- php83Extensions.zlib.dev
- php83Extensions.zstd
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- phpExtensions.amqp (php84Extensions.amqp)
- phpExtensions.apcu (php84Extensions.apcu)
- phpExtensions.apcu.dev (php84Extensions.apcu.dev)
- phpExtensions.ast (php84Extensions.ast)
- phpExtensions.bcmath (php84Extensions.bcmath)
- phpExtensions.bcmath.dev (php84Extensions.bcmath.dev)
- phpExtensions.bz2 (php84Extensions.bz2)
- phpExtensions.bz2.dev (php84Extensions.bz2.dev)
- phpExtensions.calendar (php84Extensions.calendar)
- phpExtensions.calendar.dev (php84Extensions.calendar.dev)
- phpExtensions.ctype (php84Extensions.ctype)
- phpExtensions.ctype.dev (php84Extensions.ctype.dev)
- phpExtensions.curl (php84Extensions.curl)
- phpExtensions.curl.dev (php84Extensions.curl.dev)
- phpExtensions.dba (php84Extensions.dba)
- phpExtensions.dba.dev (php84Extensions.dba.dev)
- phpExtensions.decimal (php84Extensions.decimal)
- phpExtensions.dom (php84Extensions.dom)
- phpExtensions.dom.dev (php84Extensions.dom.dev)
- phpExtensions.ds (php84Extensions.ds)
- phpExtensions.enchant (php84Extensions.enchant)
- phpExtensions.enchant.dev (php84Extensions.enchant.dev)
- phpExtensions.event (php84Extensions.event)
- phpExtensions.excimer (php84Extensions.excimer)
- phpExtensions.exif (php84Extensions.exif)
- phpExtensions.exif.dev (php84Extensions.exif.dev)
- phpExtensions.ffi (php84Extensions.ffi)
- phpExtensions.ffi.dev (php84Extensions.ffi.dev)
- phpExtensions.fileinfo (php84Extensions.fileinfo)
- phpExtensions.fileinfo.dev (php84Extensions.fileinfo.dev)
- phpExtensions.filter (php84Extensions.filter)
- phpExtensions.filter.dev (php84Extensions.filter.dev)
- phpExtensions.ftp (php84Extensions.ftp)
- phpExtensions.ftp.dev (php84Extensions.ftp.dev)
- phpExtensions.gd (php84Extensions.gd)
- phpExtensions.gd.dev (php84Extensions.gd.dev)
- phpExtensions.gettext (php84Extensions.gettext)
- phpExtensions.gettext.dev (php84Extensions.gettext.dev)
- phpExtensions.gmp (php84Extensions.gmp)
- phpExtensions.gmp.dev (php84Extensions.gmp.dev)
- phpExtensions.grpc (php84Extensions.grpc)
- phpExtensions.iconv (php84Extensions.iconv)
- phpExtensions.iconv.dev (php84Extensions.iconv.dev)
- phpExtensions.igbinary (php84Extensions.igbinary)
- phpExtensions.igbinary.dev (php84Extensions.igbinary.dev)
- phpExtensions.imagick (php84Extensions.imagick)
- phpExtensions.imap (php84Extensions.imap)
- phpExtensions.inotify (php84Extensions.inotify)
- phpExtensions.intl (php84Extensions.intl)
- phpExtensions.intl.dev (php84Extensions.intl.dev)
- phpExtensions.ldap (php84Extensions.ldap)
- phpExtensions.ldap.dev (php84Extensions.ldap.dev)
- phpExtensions.luasandbox (php84Extensions.luasandbox)
- phpExtensions.mailparse (php84Extensions.mailparse)
- phpExtensions.maxminddb (php84Extensions.maxminddb)
- phpExtensions.mbstring (php84Extensions.mbstring)
- phpExtensions.mbstring.dev (php84Extensions.mbstring.dev)
- phpExtensions.memcache (php84Extensions.memcache)
- phpExtensions.memcached (php84Extensions.memcached)
- phpExtensions.meminfo (php84Extensions.meminfo)
- phpExtensions.memprof (php84Extensions.memprof)
- phpExtensions.mongodb (php84Extensions.mongodb)
- phpExtensions.msgpack (php84Extensions.msgpack)
- phpExtensions.mysqli (php84Extensions.mysqli)
- phpExtensions.mysqli.dev (php84Extensions.mysqli.dev)
- phpExtensions.mysqlnd (php84Extensions.mysqlnd)
- phpExtensions.mysqlnd.dev (php84Extensions.mysqlnd.dev)
- phpExtensions.oci8 (php84Extensions.oci8)
- phpExtensions.opcache (php84Extensions.opcache)
- phpExtensions.opcache.dev (php84Extensions.opcache.dev)
- phpExtensions.openssl (php84Extensions.openssl)
- phpExtensions.openssl.dev (php84Extensions.openssl.dev)
- phpExtensions.openswoole (php84Extensions.openswoole)
- phpExtensions.opentelemetry (php84Extensions.opentelemetry)
- phpExtensions.pcntl (php84Extensions.pcntl)
- phpExtensions.pcntl.dev (php84Extensions.pcntl.dev)
- phpExtensions.pcov (php84Extensions.pcov)
- phpExtensions.pdlib (php84Extensions.pdlib)
- phpExtensions.pdo (php84Extensions.pdo)
- phpExtensions.pdo.dev (php84Extensions.pdo.dev)
- phpExtensions.pdo_dblib (php84Extensions.pdo_dblib)
- phpExtensions.pdo_dblib.dev (php84Extensions.pdo_dblib.dev)
- phpExtensions.pdo_mysql (php84Extensions.pdo_mysql)
- phpExtensions.pdo_mysql.dev (php84Extensions.pdo_mysql.dev)
- phpExtensions.pdo_oci (php84Extensions.pdo_oci)
- phpExtensions.pdo_odbc (php84Extensions.pdo_odbc)
- phpExtensions.pdo_odbc.dev (php84Extensions.pdo_odbc.dev)
- phpExtensions.pdo_pgsql (php84Extensions.pdo_pgsql)
- phpExtensions.pdo_pgsql.dev (php84Extensions.pdo_pgsql.dev)
- phpExtensions.pdo_sqlite (php84Extensions.pdo_sqlite)
- phpExtensions.pdo_sqlite.dev (php84Extensions.pdo_sqlite.dev)
- phpExtensions.pdo_sqlsrv (php84Extensions.pdo_sqlsrv)
- phpExtensions.pgsql (php84Extensions.pgsql)
- phpExtensions.pgsql.dev (php84Extensions.pgsql.dev)
- phpExtensions.phalcon (php84Extensions.phalcon)
- phpExtensions.pinba (php84Extensions.pinba)
- phpExtensions.posix (php84Extensions.posix)
- phpExtensions.posix.dev (php84Extensions.posix.dev)
- phpExtensions.protobuf (php84Extensions.protobuf)
- phpExtensions.pspell (php84Extensions.pspell)
- phpExtensions.rdkafka (php84Extensions.rdkafka)
- phpExtensions.readline (php84Extensions.readline)
- phpExtensions.readline.dev (php84Extensions.readline.dev)
- phpExtensions.redis (php84Extensions.redis)
- phpExtensions.relay (php84Extensions.relay)
- phpExtensions.rrd (php84Extensions.rrd)
- phpExtensions.session (php84Extensions.session)
- phpExtensions.session.dev (php84Extensions.session.dev)
- phpExtensions.shmop (php84Extensions.shmop)
- phpExtensions.shmop.dev (php84Extensions.shmop.dev)
- phpExtensions.simplexml (php84Extensions.simplexml)
- phpExtensions.simplexml.dev (php84Extensions.simplexml.dev)
- phpExtensions.smbclient (php84Extensions.smbclient)
- phpExtensions.snmp (php84Extensions.snmp)
- phpExtensions.snmp.dev (php84Extensions.snmp.dev)
- phpExtensions.snuffleupagus (php84Extensions.snuffleupagus)
- phpExtensions.soap (php84Extensions.soap)
- phpExtensions.soap.dev (php84Extensions.soap.dev)
- phpExtensions.sockets (php84Extensions.sockets)
- phpExtensions.sockets.dev (php84Extensions.sockets.dev)
- phpExtensions.sodium (php84Extensions.sodium)
- phpExtensions.sodium.dev (php84Extensions.sodium.dev)
- phpExtensions.spx (php84Extensions.spx)
- phpExtensions.sqlite3 (php84Extensions.sqlite3)
- phpExtensions.sqlite3.dev (php84Extensions.sqlite3.dev)
- phpExtensions.sqlsrv (php84Extensions.sqlsrv)
- phpExtensions.ssh2 (php84Extensions.ssh2)
- phpExtensions.swoole (php84Extensions.swoole)
- phpExtensions.systemd (php84Extensions.systemd)
- phpExtensions.sysvmsg (php84Extensions.sysvmsg)
- phpExtensions.sysvmsg.dev (php84Extensions.sysvmsg.dev)
- phpExtensions.sysvsem (php84Extensions.sysvsem)
- phpExtensions.sysvsem.dev (php84Extensions.sysvsem.dev)
- phpExtensions.sysvshm (php84Extensions.sysvshm)
- phpExtensions.sysvshm.dev (php84Extensions.sysvshm.dev)
- phpExtensions.tidy (php84Extensions.tidy)
- phpExtensions.tidy.dev (php84Extensions.tidy.dev)
- phpExtensions.tokenizer (php84Extensions.tokenizer)
- phpExtensions.tokenizer.dev (php84Extensions.tokenizer.dev)
- phpExtensions.uuid (php84Extensions.uuid)
- phpExtensions.uv (php84Extensions.uv)
- phpExtensions.vld (php84Extensions.vld)
- phpExtensions.wikidiff2 (php84Extensions.wikidiff2)
- phpExtensions.xdebug (php84Extensions.xdebug)
- phpExtensions.xml (php84Extensions.xml)
- phpExtensions.xml.dev (php84Extensions.xml.dev)
- phpExtensions.xmlreader (php84Extensions.xmlreader)
- phpExtensions.xmlreader.dev (php84Extensions.xmlreader.dev)
- phpExtensions.xmlwriter (php84Extensions.xmlwriter)
- phpExtensions.xmlwriter.dev (php84Extensions.xmlwriter.dev)
- phpExtensions.xsl (php84Extensions.xsl)
- phpExtensions.xsl.dev (php84Extensions.xsl.dev)
- phpExtensions.yaml (php84Extensions.yaml)
- phpExtensions.zend_test (php84Extensions.zend_test)
- phpExtensions.zend_test.dev (php84Extensions.zend_test.dev)
- phpExtensions.zip (php84Extensions.zip)
- phpExtensions.zip.dev (php84Extensions.zip.dev)
- phpExtensions.zlib (php84Extensions.zlib)
- phpExtensions.zlib.dev (php84Extensions.zlib.dev)
- phpExtensions.zstd (php84Extensions.zstd)
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.phpstan (php84Packages.phpstan)
- phpPackages.psalm (php84Packages.psalm)
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- pulseeffects-legacy
- reaper-reapack-extension
- reaper-sws-extension
- roave-backward-compatibility-check
- robo
- rss-bridge-cli
- signaturepdf
- snipe-it
- unit
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.php
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
- windmill
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli

---

Error logs: `aarch64-linux`

php82Extensions.gnupg
<pre>Tests warned    :    0 (  0.0%) (  0.0%)
Tests failed    :    0 (  0.0%) (  0.0%)
Tests passed    :   35 ( 94.6%) (100.0%)
---------------------------------------------------------------------
Time taken      :   19 seconds
=====================================================================

=====================================================================
BORKED TEST SUMMARY
---------------------------------------------------------------------

Warning: unlink(/build/source/tests/home/S.gpg-agent.extra): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_oo_sign_detach_nonarmor.phpt]

Warning: unlink(/build/source/tests/home/S.gpg-agent.extra): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_deletekey.phpt]
=====================================================================
make: *** [Makefile:136: test] Error 1</pre>

php82Packages.php-codesniffer
<pre>Setting COMPOSER_ROOT_VERSION to 4.0.0
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: composerInstallBuildHook
Setting some required environment variables for Composer...
Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
No composer.lock file present. Updating dependencies to latest instead of installing from lock file. See https://getcomposer.org/install for more information.
Loading composer repositories with package information
Cannot create cache directory /homeless-shelter/.cache/composer/repo/https---repo.packagist.org/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.

In HttpDownloader.php line 329:

  Network disabled, request canceled: https://repo.packagist.org/packages.jso
  n

install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [&lt;packages&gt;...]
</pre>

php83Extensions.gnupg
<pre>Warning: unlink(/build/source/tests/home/S.gpg-agent.ssh): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.scdaemon): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.extra): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_encryptsign.phpt]

Warning: unlink(/build/source/tests/home/S.gpg-agent.extra): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_geterrorinfo.phpt]

Warning: unlink(/build/source/tests/init_res_home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/init_res_home/S.gpg-agent.extra): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_init_home_dir.phpt]
=====================================================================
make: *** [Makefile:140: test] Error 1</pre>

phpExtensions.gnupg
<pre>---------------------------------------------------------------------
Exts skipped    :     0
Exts tested     :    12
---------------------------------------------------------------------

Number of tests :    37                37
Tests skipped   :     0 (  0.0%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     1 (  2.7%) (  2.7%)
Tests passed    :    36 ( 97.3%) ( 97.3%)
---------------------------------------------------------------------
Time taken      : 27.333 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
sign a text with mode SIG_MODE_DETACH [tests/gnupg_res_sign_detach.phpt]
=====================================================================
make: *** [Makefile:134: test] Error 1</pre>
