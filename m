From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84: 8.4.22 -> 8.4.23
Date: Sat, 04 Jul 2026 17:22:22 +0000
Message-ID: <538416.c4883211685@nixpkgs.nixlore.dev>
In-Reply-To: <538416@nixpkgs.nixlore.dev>
References: <538416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538416#issuecomment-4883211685
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538416`
Commit: `83faca3b459a1c719e5d5244f190fa804d69cdb3`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 183 packages built:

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
- engelsystem
- flarum
- flyspray
- frankenphp
- freshrss
- gnomeExtensions.easyeffects-preset-selector
- invoiceplane
- kimai
- laravel
- librenms
- lsp-plugins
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
- phpExtensions.ast (php84Extensions.ast)
- phpExtensions.bcmath (php84Extensions.bcmath)
- phpExtensions.bz2 (php84Extensions.bz2)
- phpExtensions.calendar (php84Extensions.calendar)
- phpExtensions.ctype (php84Extensions.ctype)
- phpExtensions.curl (php84Extensions.curl)
- phpExtensions.datadog_trace (php84Extensions.datadog_trace)
- phpExtensions.dba (php84Extensions.dba)
- phpExtensions.decimal (php84Extensions.decimal)
- phpExtensions.dom (php84Extensions.dom)
- phpExtensions.ds (php84Extensions.ds)
- phpExtensions.enchant (php84Extensions.enchant)
- phpExtensions.event (php84Extensions.event)
- phpExtensions.excimer (php84Extensions.excimer)
- phpExtensions.exif (php84Extensions.exif)
- phpExtensions.ffi (php84Extensions.ffi)
- phpExtensions.fileinfo (php84Extensions.fileinfo)
- phpExtensions.filter (php84Extensions.filter)
- phpExtensions.ftp (php84Extensions.ftp)
- phpExtensions.gd (php84Extensions.gd)
- phpExtensions.gettext (php84Extensions.gettext)
- phpExtensions.gmp (php84Extensions.gmp)
- phpExtensions.gnupg (php84Extensions.gnupg)
- phpExtensions.grpc (php84Extensions.grpc)
- phpExtensions.iconv (php84Extensions.iconv)
- phpExtensions.igbinary (php84Extensions.igbinary)
- phpExtensions.imagick (php84Extensions.imagick)
- phpExtensions.imap (php84Extensions.imap)
- phpExtensions.inotify (php84Extensions.inotify)
- phpExtensions.intl (php84Extensions.intl)
- phpExtensions.ldap (php84Extensions.ldap)
- phpExtensions.luasandbox (php84Extensions.luasandbox)
- phpExtensions.mailparse (php84Extensions.mailparse)
- phpExtensions.maxminddb (php84Extensions.maxminddb)
- phpExtensions.mbstring (php84Extensions.mbstring)
- phpExtensions.memcache (php84Extensions.memcache)
- phpExtensions.memcached (php84Extensions.memcached)
- phpExtensions.meminfo (php84Extensions.meminfo)
- phpExtensions.memprof (php84Extensions.memprof)
- phpExtensions.mongodb (php84Extensions.mongodb)
- phpExtensions.msgpack (php84Extensions.msgpack)
- phpExtensions.mysqli (php84Extensions.mysqli)
- phpExtensions.mysqlnd (php84Extensions.mysqlnd)
- phpExtensions.oci8 (php84Extensions.oci8)
- phpExtensions.opcache (php84Extensions.opcache)
- phpExtensions.openssl (php84Extensions.openssl)
- phpExtensions.openswoole (php84Extensions.openswoole)
- phpExtensions.opentelemetry (php84Extensions.opentelemetry)
- phpExtensions.pcntl (php84Extensions.pcntl)
- phpExtensions.pcov (php84Extensions.pcov)
- phpExtensions.pdlib (php84Extensions.pdlib)
- phpExtensions.pdo (php84Extensions.pdo)
- phpExtensions.pdo_dblib (php84Extensions.pdo_dblib)
- phpExtensions.pdo_mysql (php84Extensions.pdo_mysql)
- phpExtensions.pdo_oci (php84Extensions.pdo_oci)
- phpExtensions.pdo_odbc (php84Extensions.pdo_odbc)
- phpExtensions.pdo_pgsql (php84Extensions.pdo_pgsql)
- phpExtensions.pdo_sqlite (php84Extensions.pdo_sqlite)
- phpExtensions.pdo_sqlsrv (php84Extensions.pdo_sqlsrv)
- phpExtensions.pgsql (php84Extensions.pgsql)
- phpExtensions.phalcon (php84Extensions.phalcon)
- phpExtensions.pinba (php84Extensions.pinba)
- phpExtensions.posix (php84Extensions.posix)
- phpExtensions.protobuf (php84Extensions.protobuf)
- phpExtensions.pspell (php84Extensions.pspell)
- phpExtensions.rdkafka (php84Extensions.rdkafka)
- phpExtensions.readline (php84Extensions.readline)
- phpExtensions.redis (php84Extensions.redis)
- phpExtensions.relay (php84Extensions.relay)
- phpExtensions.rrd (php84Extensions.rrd)
- phpExtensions.session (php84Extensions.session)
- phpExtensions.shmop (php84Extensions.shmop)
- phpExtensions.simplexml (php84Extensions.simplexml)
- phpExtensions.smbclient (php84Extensions.smbclient)
- phpExtensions.snmp (php84Extensions.snmp)
- phpExtensions.snuffleupagus (php84Extensions.snuffleupagus)
- phpExtensions.soap (php84Extensions.soap)
- phpExtensions.sockets (php84Extensions.sockets)
- phpExtensions.sodium (php84Extensions.sodium)
- phpExtensions.spx (php84Extensions.spx)
- phpExtensions.sqlite3 (php84Extensions.sqlite3)
- phpExtensions.sqlsrv (php84Extensions.sqlsrv)
- phpExtensions.ssh2 (php84Extensions.ssh2)
- phpExtensions.swoole (php84Extensions.swoole)
- phpExtensions.systemd (php84Extensions.systemd)
- phpExtensions.sysvmsg (php84Extensions.sysvmsg)
- phpExtensions.sysvsem (php84Extensions.sysvsem)
- phpExtensions.sysvshm (php84Extensions.sysvshm)
- phpExtensions.tidy (php84Extensions.tidy)
- phpExtensions.tokenizer (php84Extensions.tokenizer)
- phpExtensions.uuid (php84Extensions.uuid)
- phpExtensions.uv (php84Extensions.uv)
- phpExtensions.vld (php84Extensions.vld)
- phpExtensions.wikidiff2 (php84Extensions.wikidiff2)
- phpExtensions.xdebug (php84Extensions.xdebug)
- phpExtensions.xml (php84Extensions.xml)
- phpExtensions.xmlreader (php84Extensions.xmlreader)
- phpExtensions.xmlwriter (php84Extensions.xmlwriter)
- phpExtensions.xsl (php84Extensions.xsl)
- phpExtensions.yaml (php84Extensions.yaml)
- phpExtensions.zend_test (php84Extensions.zend_test)
- phpExtensions.zip (php84Extensions.zip)
- phpExtensions.zlib (php84Extensions.zlib)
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
- phpactor
- phpdocumentor
- phpstan
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- pulseeffects-legacy
- reaper-reapack-extension
- reaper-sws-extension
- roave-backward-compatibility-check
- rss-bridge-cli
- signaturepdf
- snipe-it
- speedtest-tracker
- strichliste
- vimPlugins.phpactor
- wapiti
- weechat
- weechat-matrix-rs
- weechat-unwrapped
- windmill
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli
