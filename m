From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php84: 8.4.18 -> 8.4.19; php85: 8.5.3 -> 8.5.4
Date: Sun, 15 Mar 2026 00:09:34 +0000
Message-ID: <499842.c4061759785@nixpkgs.nixlore.dev>
In-Reply-To: <499842@nixpkgs.nixlore.dev>
References: <499842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499842#issuecomment-4061759785
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499842`
Commit: [`ded7420da738d4f535292cc7302ec4728daabf98`](https://github.com/NixOS/nixpkgs/commit/ded7420da738d4f535292cc7302ec4728daabf98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ded7420da738d4f535292cc7302ec4728daabf98..pull/499842/head))
Merge: [`8c39ae76457c634e5f350249b754d7cd809093fd`](https://github.com/NixOS/nixpkgs/commit/8c39ae76457c634e5f350249b754d7cd809093fd)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/23090325591

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 3 packages failed to build:

- phpExtensions.gnupg (php84Extensions.gnupg)
- php85Extensions.gnupg
- pulseeffects-legacy

  :white_check_mark: 419 packages built:

- adminer
- adminerevo
- adminneo
- php (apacheHttpdPackages.php, php84)
- baikal
- bellepoule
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
- invoiceplane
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
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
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
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.phpspy (php84Packages.phpspy)
- phpPackages.psalm (php84Packages.psalm)
- php85
- php85Extensions.amqp
- php85Extensions.apcu
- php85Extensions.apcu.dev
- php85Extensions.ast
- php85Extensions.bcmath
- php85Extensions.bcmath.dev
- php85Extensions.bz2
- php85Extensions.bz2.dev
- php85Extensions.calendar
- php85Extensions.calendar.dev
- php85Extensions.ctype
- php85Extensions.ctype.dev
- php85Extensions.curl
- php85Extensions.curl.dev
- php85Extensions.datadog_trace
- php85Extensions.dba
- php85Extensions.dba.dev
- php85Extensions.decimal
- php85Extensions.dom
- php85Extensions.dom.dev
- php85Extensions.ds
- php85Extensions.enchant
- php85Extensions.enchant.dev
- php85Extensions.event
- php85Extensions.excimer
- php85Extensions.exif
- php85Extensions.exif.dev
- php85Extensions.ffi
- php85Extensions.ffi.dev
- php85Extensions.fileinfo
- php85Extensions.fileinfo.dev
- php85Extensions.filter
- php85Extensions.filter.dev
- php85Extensions.ftp
- php85Extensions.ftp.dev
- php85Extensions.gd
- php85Extensions.gd.dev
- php85Extensions.gettext
- php85Extensions.gettext.dev
- php85Extensions.gmp
- php85Extensions.gmp.dev
- php85Extensions.iconv
- php85Extensions.iconv.dev
- php85Extensions.imagick
- php85Extensions.imap
- php85Extensions.inotify
- php85Extensions.intl
- php85Extensions.intl.dev
- php85Extensions.ldap
- php85Extensions.ldap.dev
- php85Extensions.luasandbox
- php85Extensions.mailparse
- php85Extensions.maxminddb
- php85Extensions.mbstring
- php85Extensions.mbstring.dev
- php85Extensions.memcached
- php85Extensions.meminfo
- php85Extensions.memprof
- php85Extensions.mongodb
- php85Extensions.msgpack
- php85Extensions.mysqli
- php85Extensions.mysqli.dev
- php85Extensions.mysqlnd
- php85Extensions.mysqlnd.dev
- php85Extensions.oci8
- php85Extensions.openssl
- php85Extensions.openssl.dev
- php85Extensions.openswoole
- php85Extensions.opentelemetry
- php85Extensions.pcntl
- php85Extensions.pcntl.dev
- php85Extensions.pcov
- php85Extensions.pdlib
- php85Extensions.pdo
- php85Extensions.pdo.dev
- php85Extensions.pdo_dblib
- php85Extensions.pdo_dblib.dev
- php85Extensions.pdo_mysql
- php85Extensions.pdo_mysql.dev
- php85Extensions.pdo_oci
- php85Extensions.pdo_odbc
- php85Extensions.pdo_odbc.dev
- php85Extensions.pdo_pgsql
- php85Extensions.pdo_pgsql.dev
- php85Extensions.pdo_sqlite
- php85Extensions.pdo_sqlite.dev
- php85Extensions.pgsql
- php85Extensions.pgsql.dev
- php85Extensions.pinba
- php85Extensions.posix
- php85Extensions.posix.dev
- php85Extensions.protobuf
- php85Extensions.pspell
- php85Extensions.rdkafka
- php85Extensions.readline
- php85Extensions.readline.dev
- php85Extensions.redis
- php85Extensions.relay
- php85Extensions.rrd
- php85Extensions.session
- php85Extensions.session.dev
- php85Extensions.shmop
- php85Extensions.shmop.dev
- php85Extensions.simplexml
- php85Extensions.simplexml.dev
- php85Extensions.smbclient
- php85Extensions.snmp
- php85Extensions.snmp.dev
- php85Extensions.snuffleupagus
- php85Extensions.soap
- php85Extensions.soap.dev
- php85Extensions.sockets
- php85Extensions.sockets.dev
- php85Extensions.sodium
- php85Extensions.sodium.dev
- php85Extensions.spx
- php85Extensions.sqlite3
- php85Extensions.sqlite3.dev
- php85Extensions.sqlsrv
- php85Extensions.ssh2
- php85Extensions.systemd
- php85Extensions.sysvmsg
- php85Extensions.sysvmsg.dev
- php85Extensions.sysvsem
- php85Extensions.sysvsem.dev
- php85Extensions.sysvshm
- php85Extensions.sysvshm.dev
- php85Extensions.tidy
- php85Extensions.tidy.dev
- php85Extensions.tokenizer
- php85Extensions.tokenizer.dev
- php85Extensions.uuid
- php85Extensions.uv
- php85Extensions.vld
- php85Extensions.wikidiff2
- php85Extensions.xdebug
- php85Extensions.xml
- php85Extensions.xml.dev
- php85Extensions.xmlreader
- php85Extensions.xmlreader.dev
- php85Extensions.xmlwriter
- php85Extensions.xmlwriter.dev
- php85Extensions.xsl
- php85Extensions.xsl.dev
- php85Extensions.yaml
- php85Extensions.zend_test
- php85Extensions.zend_test.dev
- php85Extensions.zip
- php85Extensions.zip.dev
- php85Extensions.zlib
- php85Extensions.zlib.dev
- php85Extensions.zstd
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
- php85Packages.phpspy
- php85Packages.psalm
- phpactor
- phpdocumentor
- phpstan
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- reaper-reapack-extension
- reaper-sws-extension
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- snipe-it
- speedtest-tracker
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- weechat
- weechat-matrix-rs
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

Error logs: `x86_64-linux`

phpExtensions.gnupg
<pre>Tests skipped   :     0 (  0.0%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     0 (  0.0%) (  0.0%)
Tests passed    :    36 ( 97.3%) (100.0%)
---------------------------------------------------------------------
Time taken      : 10.380 seconds
=====================================================================

=====================================================================
BORKED TEST SUMMARY
---------------------------------------------------------------------

Warning: unlink(/build/source/tests/home/S.gpg-agent.extra): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.ssh): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_sign_normal.phpt]
=====================================================================
make: *** [Makefile:134: test] Error 1</pre>

php85Extensions.gnupg
<pre>Number of tests :    37                36
Tests borked    :     1 (  2.7%) --------
Tests skipped   :     0 (  0.0%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     0 (  0.0%) (  0.0%)
Tests passed    :    36 ( 97.3%) (100.0%)
---------------------------------------------------------------------
Time taken      : 10.568 seconds
=====================================================================

=====================================================================
BORKED TEST SUMMARY
---------------------------------------------------------------------

Warning: unlink(/build/source/tests/home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.ssh): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_deletekey.phpt]
=====================================================================
make: *** [Makefile:134: test] Error 1</pre>

pulseeffects-legacy
<pre>      |                     ^~~~~
../src/pulse_info_ui.cpp:187:12: error: &#x27;pipe_stream&#x27; was not declared in this scope; did you mean &#x27;pa_stream&#x27;?
  187 |     while (pipe_stream &amp;&amp; std::getline(pipe_stream, line) &amp;&amp; !line.empty()) {
      |            ^~~~~~~~~~~
      |            pa_stream
../src/pulse_info_ui.cpp: In member function &#x27;void PulseInfoUi::get_resamplers()&#x27;:
../src/pulse_info_ui.cpp:234:21: error: &#x27;ipstream&#x27; is not a member of &#x27;boost::process&#x27;
  234 |     boost::process::ipstream pipe_stream;
      |                     ^~~~~~~~
../src/pulse_info_ui.cpp:235:21: error: &#x27;child&#x27; is not a member of &#x27;boost::process&#x27;
  235 |     boost::process::child c(command, boost::process::std_out &gt; pipe_stream);
      |                     ^~~~~
../src/pulse_info_ui.cpp:239:12: error: &#x27;pipe_stream&#x27; was not declared in this scope; did you mean &#x27;pa_stream&#x27;?
  239 |     while (pipe_stream &amp;&amp; std::getline(pipe_stream, line) &amp;&amp; !line.empty()) {
      |            ^~~~~~~~~~~
      |            pa_stream
[21/136] Compiling C++ object src/pulseeffects.p/sink_input_effects.cpp.o
[22/136] Compiling C++ object src/pulseeffects.p/source_output_effects_ui.cpp.o
[23/136] Compiling C++ object src/pulseeffects.p/sink_input_effects_ui.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 3 packages failed to build:

- phpExtensions.gnupg (php84Extensions.gnupg)
- php85Extensions.gnupg
- pulseeffects-legacy

  :white_check_mark: 417 packages built:

- adminer
- adminerevo
- adminneo
- php (apacheHttpdPackages.php, php84)
- baikal
- bellepoule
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
- invoiceplane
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
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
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
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.psalm (php84Packages.psalm)
- php85
- php85Extensions.amqp
- php85Extensions.apcu
- php85Extensions.apcu.dev
- php85Extensions.ast
- php85Extensions.bcmath
- php85Extensions.bcmath.dev
- php85Extensions.bz2
- php85Extensions.bz2.dev
- php85Extensions.calendar
- php85Extensions.calendar.dev
- php85Extensions.ctype
- php85Extensions.ctype.dev
- php85Extensions.curl
- php85Extensions.curl.dev
- php85Extensions.datadog_trace
- php85Extensions.dba
- php85Extensions.dba.dev
- php85Extensions.decimal
- php85Extensions.dom
- php85Extensions.dom.dev
- php85Extensions.ds
- php85Extensions.enchant
- php85Extensions.enchant.dev
- php85Extensions.event
- php85Extensions.excimer
- php85Extensions.exif
- php85Extensions.exif.dev
- php85Extensions.ffi
- php85Extensions.ffi.dev
- php85Extensions.fileinfo
- php85Extensions.fileinfo.dev
- php85Extensions.filter
- php85Extensions.filter.dev
- php85Extensions.ftp
- php85Extensions.ftp.dev
- php85Extensions.gd
- php85Extensions.gd.dev
- php85Extensions.gettext
- php85Extensions.gettext.dev
- php85Extensions.gmp
- php85Extensions.gmp.dev
- php85Extensions.iconv
- php85Extensions.iconv.dev
- php85Extensions.imagick
- php85Extensions.imap
- php85Extensions.inotify
- php85Extensions.intl
- php85Extensions.intl.dev
- php85Extensions.ldap
- php85Extensions.ldap.dev
- php85Extensions.luasandbox
- php85Extensions.mailparse
- php85Extensions.maxminddb
- php85Extensions.mbstring
- php85Extensions.mbstring.dev
- php85Extensions.memcached
- php85Extensions.meminfo
- php85Extensions.memprof
- php85Extensions.mongodb
- php85Extensions.msgpack
- php85Extensions.mysqli
- php85Extensions.mysqli.dev
- php85Extensions.mysqlnd
- php85Extensions.mysqlnd.dev
- php85Extensions.oci8
- php85Extensions.openssl
- php85Extensions.openssl.dev
- php85Extensions.openswoole
- php85Extensions.opentelemetry
- php85Extensions.pcntl
- php85Extensions.pcntl.dev
- php85Extensions.pcov
- php85Extensions.pdlib
- php85Extensions.pdo
- php85Extensions.pdo.dev
- php85Extensions.pdo_dblib
- php85Extensions.pdo_dblib.dev
- php85Extensions.pdo_mysql
- php85Extensions.pdo_mysql.dev
- php85Extensions.pdo_oci
- php85Extensions.pdo_odbc
- php85Extensions.pdo_odbc.dev
- php85Extensions.pdo_pgsql
- php85Extensions.pdo_pgsql.dev
- php85Extensions.pdo_sqlite
- php85Extensions.pdo_sqlite.dev
- php85Extensions.pgsql
- php85Extensions.pgsql.dev
- php85Extensions.pinba
- php85Extensions.posix
- php85Extensions.posix.dev
- php85Extensions.protobuf
- php85Extensions.pspell
- php85Extensions.rdkafka
- php85Extensions.readline
- php85Extensions.readline.dev
- php85Extensions.redis
- php85Extensions.relay
- php85Extensions.rrd
- php85Extensions.session
- php85Extensions.session.dev
- php85Extensions.shmop
- php85Extensions.shmop.dev
- php85Extensions.simplexml
- php85Extensions.simplexml.dev
- php85Extensions.smbclient
- php85Extensions.snmp
- php85Extensions.snmp.dev
- php85Extensions.snuffleupagus
- php85Extensions.soap
- php85Extensions.soap.dev
- php85Extensions.sockets
- php85Extensions.sockets.dev
- php85Extensions.sodium
- php85Extensions.sodium.dev
- php85Extensions.spx
- php85Extensions.sqlite3
- php85Extensions.sqlite3.dev
- php85Extensions.sqlsrv
- php85Extensions.ssh2
- php85Extensions.systemd
- php85Extensions.sysvmsg
- php85Extensions.sysvmsg.dev
- php85Extensions.sysvsem
- php85Extensions.sysvsem.dev
- php85Extensions.sysvshm
- php85Extensions.sysvshm.dev
- php85Extensions.tidy
- php85Extensions.tidy.dev
- php85Extensions.tokenizer
- php85Extensions.tokenizer.dev
- php85Extensions.uuid
- php85Extensions.uv
- php85Extensions.vld
- php85Extensions.wikidiff2
- php85Extensions.xdebug
- php85Extensions.xml
- php85Extensions.xml.dev
- php85Extensions.xmlreader
- php85Extensions.xmlreader.dev
- php85Extensions.xmlwriter
- php85Extensions.xmlwriter.dev
- php85Extensions.xsl
- php85Extensions.xsl.dev
- php85Extensions.yaml
- php85Extensions.zend_test
- php85Extensions.zend_test.dev
- php85Extensions.zip
- php85Extensions.zip.dev
- php85Extensions.zlib
- php85Extensions.zlib.dev
- php85Extensions.zstd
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
- phpstan
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- reaper-reapack-extension
- reaper-sws-extension
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- snipe-it
- speedtest-tracker
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- weechat
- weechat-matrix-rs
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

phpExtensions.gnupg
<pre>Tests skipped   :     0 (  0.0%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     0 (  0.0%) (  0.0%)
Tests passed    :    36 ( 97.3%) (100.0%)
---------------------------------------------------------------------
Time taken      : 8.979 seconds
=====================================================================

=====================================================================
BORKED TEST SUMMARY
---------------------------------------------------------------------

Warning: unlink(/build/source/tests/home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.ssh): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.scdaemon): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_sign_normal_noarmor.phpt]
=====================================================================
make: *** [Makefile:134: test] Error 1</pre>

php85Extensions.gnupg
<pre>=====================================================================
BORKED TEST SUMMARY
---------------------------------------------------------------------

Warning: unlink(/build/source/tests/home/S.gpg-agent.ssh): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.scdaemon): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_oo_sign_detach.phpt]

Warning: unlink(/build/source/tests/home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.ssh): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_geterror.phpt]

Warning: unlink(/build/source/tests/home/S.gpg-agent.browser): No such file or directory in /build/source/tests/gnupgt.inc on line 111

Warning: unlink(/build/source/tests/home/S.gpg-agent.ssh): No such file or directory in /build/source/tests/gnupgt.inc on line 111
 [/build/source/tests/gnupg_res_import.phpt]
=====================================================================
make: *** [Makefile:134: test] Error 1</pre>

pulseeffects-legacy
<pre>      |                     ^~~~~
../src/pulse_info_ui.cpp:187:12: error: &#x27;pipe_stream&#x27; was not declared in this scope; did you mean &#x27;pa_stream&#x27;?
  187 |     while (pipe_stream &amp;&amp; std::getline(pipe_stream, line) &amp;&amp; !line.empty()) {
      |            ^~~~~~~~~~~
      |            pa_stream
../src/pulse_info_ui.cpp: In member function &#x27;void PulseInfoUi::get_resamplers()&#x27;:
../src/pulse_info_ui.cpp:234:21: error: &#x27;ipstream&#x27; is not a member of &#x27;boost::process&#x27;
  234 |     boost::process::ipstream pipe_stream;
      |                     ^~~~~~~~
../src/pulse_info_ui.cpp:235:21: error: &#x27;child&#x27; is not a member of &#x27;boost::process&#x27;
  235 |     boost::process::child c(command, boost::process::std_out &gt; pipe_stream);
      |                     ^~~~~
../src/pulse_info_ui.cpp:239:12: error: &#x27;pipe_stream&#x27; was not declared in this scope; did you mean &#x27;pa_stream&#x27;?
  239 |     while (pipe_stream &amp;&amp; std::getline(pipe_stream, line) &amp;&amp; !line.empty()) {
      |            ^~~~~~~~~~~
      |            pa_stream
[21/136] Compiling C++ object src/pulseeffects.p/sink_input_effects.cpp.o
[22/136] Compiling C++ object src/pulseeffects.p/source_output_effects_ui.cpp.o
[23/136] Compiling C++ object src/pulseeffects.p/sink_input_effects_ui.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 21 packages failed to build:

- phpExtensions.apcu (php84Extensions.apcu)
- phpExtensions.apcu.dev (php84Extensions.apcu.dev)
- php85
- php85Extensions.apcu
- php85Extensions.apcu.dev
- php85Extensions.zlib
- php85Extensions.zlib.dev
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

  :white_check_mark: 357 packages built:

- adminer
- adminerevo
- adminneo
- php (apacheHttpdPackages.php, php84)
- baikal
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- flyspray
- frankenphp
- freshrss
- grocy
- invoiceplane
- kimai
- laravel
- magento-cloud
- mask
- matomo
- movim
- n98-magerun2
- nagios
- paratest
- pdepend
- pest
- phel
- phoronix-test-suite
- phpExtensions.amqp (php84Extensions.amqp)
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
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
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
- phpExtensions.gnupg (php84Extensions.gnupg)
- phpExtensions.grpc (php84Extensions.grpc)
- phpExtensions.iconv (php84Extensions.iconv)
- phpExtensions.iconv.dev (php84Extensions.iconv.dev)
- phpExtensions.igbinary (php84Extensions.igbinary)
- phpExtensions.igbinary.dev (php84Extensions.igbinary.dev)
- phpExtensions.imagick (php84Extensions.imagick)
- phpExtensions.imap (php84Extensions.imap)
- phpExtensions.intl (php84Extensions.intl)
- phpExtensions.intl.dev (php84Extensions.intl.dev)
- phpExtensions.ldap (php84Extensions.ldap)
- phpExtensions.ldap.dev (php84Extensions.ldap.dev)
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
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.psalm (php84Packages.psalm)
- php85Extensions.amqp
- php85Extensions.ast
- php85Extensions.bcmath
- php85Extensions.bcmath.dev
- php85Extensions.bz2
- php85Extensions.bz2.dev
- php85Extensions.calendar
- php85Extensions.calendar.dev
- php85Extensions.ctype
- php85Extensions.ctype.dev
- php85Extensions.curl
- php85Extensions.curl.dev
- php85Extensions.datadog_trace
- php85Extensions.dba
- php85Extensions.dba.dev
- php85Extensions.decimal
- php85Extensions.dom
- php85Extensions.dom.dev
- php85Extensions.ds
- php85Extensions.enchant
- php85Extensions.enchant.dev
- php85Extensions.event
- php85Extensions.excimer
- php85Extensions.exif
- php85Extensions.exif.dev
- php85Extensions.ffi
- php85Extensions.ffi.dev
- php85Extensions.fileinfo
- php85Extensions.fileinfo.dev
- php85Extensions.filter
- php85Extensions.filter.dev
- php85Extensions.ftp
- php85Extensions.ftp.dev
- php85Extensions.gd
- php85Extensions.gd.dev
- php85Extensions.gettext
- php85Extensions.gettext.dev
- php85Extensions.gmp
- php85Extensions.gmp.dev
- php85Extensions.gnupg
- php85Extensions.iconv
- php85Extensions.iconv.dev
- php85Extensions.imagick
- php85Extensions.imap
- php85Extensions.intl
- php85Extensions.intl.dev
- php85Extensions.ldap
- php85Extensions.ldap.dev
- php85Extensions.mailparse
- php85Extensions.maxminddb
- php85Extensions.mbstring
- php85Extensions.mbstring.dev
- php85Extensions.memcached
- php85Extensions.meminfo
- php85Extensions.memprof
- php85Extensions.mongodb
- php85Extensions.msgpack
- php85Extensions.mysqli
- php85Extensions.mysqli.dev
- php85Extensions.mysqlnd
- php85Extensions.mysqlnd.dev
- php85Extensions.oci8
- php85Extensions.openssl
- php85Extensions.openssl.dev
- php85Extensions.openswoole
- php85Extensions.opentelemetry
- php85Extensions.pcntl
- php85Extensions.pcntl.dev
- php85Extensions.pcov
- php85Extensions.pdlib
- php85Extensions.pdo
- php85Extensions.pdo.dev
- php85Extensions.pdo_mysql
- php85Extensions.pdo_mysql.dev
- php85Extensions.pdo_oci
- php85Extensions.pdo_odbc
- php85Extensions.pdo_odbc.dev
- php85Extensions.pdo_pgsql
- php85Extensions.pdo_pgsql.dev
- php85Extensions.pdo_sqlite
- php85Extensions.pdo_sqlite.dev
- php85Extensions.pgsql
- php85Extensions.pgsql.dev
- php85Extensions.pinba
- php85Extensions.posix
- php85Extensions.posix.dev
- php85Extensions.protobuf
- php85Extensions.pspell
- php85Extensions.rdkafka
- php85Extensions.readline
- php85Extensions.readline.dev
- php85Extensions.redis
- php85Extensions.rrd
- php85Extensions.session
- php85Extensions.session.dev
- php85Extensions.shmop
- php85Extensions.shmop.dev
- php85Extensions.simplexml
- php85Extensions.simplexml.dev
- php85Extensions.smbclient
- php85Extensions.snmp
- php85Extensions.snmp.dev
- php85Extensions.snuffleupagus
- php85Extensions.soap
- php85Extensions.soap.dev
- php85Extensions.sockets
- php85Extensions.sockets.dev
- php85Extensions.sodium
- php85Extensions.sodium.dev
- php85Extensions.spx
- php85Extensions.sqlite3
- php85Extensions.sqlite3.dev
- php85Extensions.sqlsrv
- php85Extensions.ssh2
- php85Extensions.sysvmsg
- php85Extensions.sysvmsg.dev
- php85Extensions.sysvsem
- php85Extensions.sysvsem.dev
- php85Extensions.sysvshm
- php85Extensions.sysvshm.dev
- php85Extensions.tidy
- php85Extensions.tidy.dev
- php85Extensions.tokenizer
- php85Extensions.tokenizer.dev
- php85Extensions.vld
- php85Extensions.wikidiff2
- php85Extensions.xdebug
- php85Extensions.xml
- php85Extensions.xml.dev
- php85Extensions.xmlreader
- php85Extensions.xmlreader.dev
- php85Extensions.xmlwriter
- php85Extensions.xmlwriter.dev
- php85Extensions.xsl
- php85Extensions.xsl.dev
- php85Extensions.yaml
- php85Extensions.zend_test
- php85Extensions.zend_test.dev
- php85Extensions.zip
- php85Extensions.zip.dev
- php85Extensions.zstd
- phpactor
- phpdocumentor
- phpstan
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- snipe-it
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli

---

Error logs: `x86_64-darwin`

phpExtensions.apcu
<pre>Tests failed    :     3 (  3.9%) (  5.1%)
Tests passed    :    56 ( 73.7%) ( 94.9%)
---------------------------------------------------------------------
Time taken      : 181.165 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
APC: Bug #61742 preload_path does not work due to incorrect string length (variant 1) [tests/apc54_014.phpt]
APC: Bug #59938 APCIterator fails with large user cache [tests/apc54_018.phpt]
APC: GH Bug #176 preload_path segfaults with bad data [tests/ghbug176.phpt]
=====================================================================

You may have found a problem in PHP.
This report can be saved and used to open an issue on the bug tracker at
https://github.com/php/php-src/issues
This gives us a better understanding of PHP&#x27;s behavior.
Do you want to save this report in a file? [Yn]: Report saved to: /nix/build/nix-29505-2027142173/source/php_test_results_20260314_1942.txt
make: *** [Makefile:135: test] Error 1</pre>

php85Extensions.apcu
<pre>Tests failed    :     3 (  3.9%) (  5.1%)
Tests passed    :    56 ( 73.7%) ( 94.9%)
---------------------------------------------------------------------
Time taken      : 186.020 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
APC: Bug #61742 preload_path does not work due to incorrect string length (variant 1) [tests/apc54_014.phpt]
APC: Bug #59938 APCIterator fails with large user cache [tests/apc54_018.phpt]
APC: GH Bug #176 preload_path segfaults with bad data [tests/ghbug176.phpt]
=====================================================================

You may have found a problem in PHP.
This report can be saved and used to open an issue on the bug tracker at
https://github.com/php/php-src/issues
This gives us a better understanding of PHP&#x27;s behavior.
Do you want to save this report in a file? [Yn]: Report saved to: /nix/build/nix-29505-2027142182/source/php_test_results_20260314_1956.txt
make: *** [Makefile:135: test] Error 1</pre>

php85Extensions.zlib
<pre>---------------------------------------------------------------------
Exts skipped    :     0
Exts tested     :    15
---------------------------------------------------------------------

Number of tests :   150               140
Tests skipped   :    10 (  6.7%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     1 (  0.7%) (  0.7%)
Tests passed    :   139 ( 92.7%) ( 99.3%)
---------------------------------------------------------------------
Time taken      : 20.368 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
GH-16883 (gzopen() does not use the default stream context when opening HTTP URLs) [tests/gh16883.phpt]
=====================================================================
make: *** [Makefile:134: test] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 24 packages failed to build:

- frankenphp
- phpExtensions.apcu (php84Extensions.apcu)
- phpExtensions.apcu.dev (php84Extensions.apcu.dev)
- phpExtensions.smbclient (php84Extensions.smbclient)
- php85
- php85Extensions.apcu
- php85Extensions.apcu.dev
- php85Extensions.smbclient
- php85Extensions.zlib
- php85Extensions.zlib.dev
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

  :white_check_mark: 356 packages built:

- adminer
- adminerevo
- adminneo
- php (apacheHttpdPackages.php, php84)
- baikal
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- flyspray
- freshrss
- grocy
- invoiceplane
- kimai
- laravel
- magento-cloud
- mask
- matomo
- movim
- n98-magerun2
- nagios
- paratest
- pdepend
- pest
- phel
- phoronix-test-suite
- phpExtensions.amqp (php84Extensions.amqp)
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
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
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
- phpExtensions.gnupg (php84Extensions.gnupg)
- phpExtensions.grpc (php84Extensions.grpc)
- phpExtensions.iconv (php84Extensions.iconv)
- phpExtensions.iconv.dev (php84Extensions.iconv.dev)
- phpExtensions.igbinary (php84Extensions.igbinary)
- phpExtensions.igbinary.dev (php84Extensions.igbinary.dev)
- phpExtensions.imagick (php84Extensions.imagick)
- phpExtensions.imap (php84Extensions.imap)
- phpExtensions.intl (php84Extensions.intl)
- phpExtensions.intl.dev (php84Extensions.intl.dev)
- phpExtensions.ldap (php84Extensions.ldap)
- phpExtensions.ldap.dev (php84Extensions.ldap.dev)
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
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.psalm (php84Packages.psalm)
- php85Extensions.amqp
- php85Extensions.ast
- php85Extensions.bcmath
- php85Extensions.bcmath.dev
- php85Extensions.bz2
- php85Extensions.bz2.dev
- php85Extensions.calendar
- php85Extensions.calendar.dev
- php85Extensions.ctype
- php85Extensions.ctype.dev
- php85Extensions.curl
- php85Extensions.curl.dev
- php85Extensions.datadog_trace
- php85Extensions.dba
- php85Extensions.dba.dev
- php85Extensions.decimal
- php85Extensions.dom
- php85Extensions.dom.dev
- php85Extensions.ds
- php85Extensions.enchant
- php85Extensions.enchant.dev
- php85Extensions.event
- php85Extensions.excimer
- php85Extensions.exif
- php85Extensions.exif.dev
- php85Extensions.ffi
- php85Extensions.ffi.dev
- php85Extensions.fileinfo
- php85Extensions.fileinfo.dev
- php85Extensions.filter
- php85Extensions.filter.dev
- php85Extensions.ftp
- php85Extensions.ftp.dev
- php85Extensions.gd
- php85Extensions.gd.dev
- php85Extensions.gettext
- php85Extensions.gettext.dev
- php85Extensions.gmp
- php85Extensions.gmp.dev
- php85Extensions.gnupg
- php85Extensions.iconv
- php85Extensions.iconv.dev
- php85Extensions.imagick
- php85Extensions.imap
- php85Extensions.intl
- php85Extensions.intl.dev
- php85Extensions.ldap
- php85Extensions.ldap.dev
- php85Extensions.mailparse
- php85Extensions.maxminddb
- php85Extensions.mbstring
- php85Extensions.mbstring.dev
- php85Extensions.memcached
- php85Extensions.meminfo
- php85Extensions.memprof
- php85Extensions.mongodb
- php85Extensions.msgpack
- php85Extensions.mysqli
- php85Extensions.mysqli.dev
- php85Extensions.mysqlnd
- php85Extensions.mysqlnd.dev
- php85Extensions.oci8
- php85Extensions.openssl
- php85Extensions.openssl.dev
- php85Extensions.openswoole
- php85Extensions.opentelemetry
- php85Extensions.pcntl
- php85Extensions.pcntl.dev
- php85Extensions.pcov
- php85Extensions.pdlib
- php85Extensions.pdo
- php85Extensions.pdo.dev
- php85Extensions.pdo_mysql
- php85Extensions.pdo_mysql.dev
- php85Extensions.pdo_oci
- php85Extensions.pdo_odbc
- php85Extensions.pdo_odbc.dev
- php85Extensions.pdo_pgsql
- php85Extensions.pdo_pgsql.dev
- php85Extensions.pdo_sqlite
- php85Extensions.pdo_sqlite.dev
- php85Extensions.pgsql
- php85Extensions.pgsql.dev
- php85Extensions.pinba
- php85Extensions.posix
- php85Extensions.posix.dev
- php85Extensions.protobuf
- php85Extensions.pspell
- php85Extensions.rdkafka
- php85Extensions.readline
- php85Extensions.readline.dev
- php85Extensions.redis
- php85Extensions.relay
- php85Extensions.rrd
- php85Extensions.session
- php85Extensions.session.dev
- php85Extensions.shmop
- php85Extensions.shmop.dev
- php85Extensions.simplexml
- php85Extensions.simplexml.dev
- php85Extensions.snmp
- php85Extensions.snmp.dev
- php85Extensions.snuffleupagus
- php85Extensions.soap
- php85Extensions.soap.dev
- php85Extensions.sockets
- php85Extensions.sockets.dev
- php85Extensions.sodium
- php85Extensions.sodium.dev
- php85Extensions.spx
- php85Extensions.sqlite3
- php85Extensions.sqlite3.dev
- php85Extensions.sqlsrv
- php85Extensions.ssh2
- php85Extensions.sysvmsg
- php85Extensions.sysvmsg.dev
- php85Extensions.sysvsem
- php85Extensions.sysvsem.dev
- php85Extensions.sysvshm
- php85Extensions.sysvshm.dev
- php85Extensions.tidy
- php85Extensions.tidy.dev
- php85Extensions.tokenizer
- php85Extensions.tokenizer.dev
- php85Extensions.vld
- php85Extensions.wikidiff2
- php85Extensions.xdebug
- php85Extensions.xml
- php85Extensions.xml.dev
- php85Extensions.xmlreader
- php85Extensions.xmlreader.dev
- php85Extensions.xmlwriter
- php85Extensions.xmlwriter.dev
- php85Extensions.xsl
- php85Extensions.xsl.dev
- php85Extensions.yaml
- php85Extensions.zend_test
- php85Extensions.zend_test.dev
- php85Extensions.zip
- php85Extensions.zip.dev
- php85Extensions.zstd
- phpactor
- phpdocumentor
- phpstan
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- snipe-it
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli

---

Error logs: `aarch64-darwin`

phpExtensions.apcu
<pre>Tests failed    :     3 (  3.9%) (  5.1%)
Tests passed    :    56 ( 73.7%) ( 94.9%)
---------------------------------------------------------------------
Time taken      : 177.650 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
APC: Bug #61742 preload_path does not work due to incorrect string length (variant 1) [tests/apc54_014.phpt]
APC: Bug #59938 APCIterator fails with large user cache [tests/apc54_018.phpt]
APC: GH Bug #176 preload_path segfaults with bad data [tests/ghbug176.phpt]
=====================================================================

You may have found a problem in PHP.
This report can be saved and used to open an issue on the bug tracker at
https://github.com/php/php-src/issues
This gives us a better understanding of PHP&#x27;s behavior.
Do you want to save this report in a file? [Yn]: Report saved to: /nix/build/nix-24172-3633329811/source/php_test_results_20260314_1512.txt
make: *** [Makefile:135: test] Error 1</pre>

php85Extensions.apcu
<pre>Tests failed    :     3 (  3.9%) (  5.1%)
Tests passed    :    56 ( 73.7%) ( 94.9%)
---------------------------------------------------------------------
Time taken      : 173.411 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
APC: Bug #61742 preload_path does not work due to incorrect string length (variant 1) [tests/apc54_014.phpt]
APC: Bug #59938 APCIterator fails with large user cache [tests/apc54_018.phpt]
APC: GH Bug #176 preload_path segfaults with bad data [tests/ghbug176.phpt]
=====================================================================

You may have found a problem in PHP.
This report can be saved and used to open an issue on the bug tracker at
https://github.com/php/php-src/issues
This gives us a better understanding of PHP&#x27;s behavior.
Do you want to save this report in a file? [Yn]: Report saved to: /nix/build/nix-24172-3633329825/source/php_test_results_20260314_1518.txt
make: *** [Makefile:135: test] Error 1</pre>

php85Extensions.zlib
<pre>---------------------------------------------------------------------
Exts skipped    :     0
Exts tested     :    15
---------------------------------------------------------------------

Number of tests :   150               140
Tests skipped   :    10 (  6.7%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     1 (  0.7%) (  0.7%)
Tests passed    :   139 ( 92.7%) ( 99.3%)
---------------------------------------------------------------------
Time taken      : 4.272 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
GH-16883 (gzopen() does not use the default stream context when opening HTTP URLs) [tests/gh16883.phpt]
=====================================================================
make: *** [Makefile:134: test] Error 1</pre>
