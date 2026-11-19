From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] PHP Security updates
Date: Thu, 19 Nov 2026 14:58:07 +0000
Message-ID: <590475.c7012792501@nixpkgs.nixlore.dev>
In-Reply-To: <590475@nixpkgs.nixlore.dev>
References: <590475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590475#issuecomment-7012792501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590475`
Commit: `bf4f91b56ebac700393fb8fb54917ca39ff8d760`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- tests.php.withExtensions-enables-previously-disabled-extensions
- tests.php.overrideAttrs-preserves-enabled-extensions

  ❌ 2 packages failed to build:

- pest
- php83Packages.php-cs-fixer

  ✅ 437 packages built:

- php (apacheHttpdPackages.php, php85)
- adminneo
- adminerevo
- arcanist
- bellepoule
- baikal
- composer-require-checker
- deployer
- drupal
- adminer
- cv
- agorakit
- davis
- filesender
- flarum_1
- flarum_2
- engelsystem
- civicrm
- flyspray
- bookstack
- icingaweb2
- freshrss
- ifm-web
- grocy
- laravel
- kimai
- firefly-iii
- invoiceplane
- magento-cloud
- frankenphp
- matomo
- loops-server
- n98-magerun2
- nagios
- firefly-iii-data-importer
- paratest
- pdepend
- part-db
- movim
- pelican-panel
- phoronix-test-suite
- php83
- php83Extensions.amqp
- php83Extensions.apcu
- php83Extensions.bcmath
- phel
- php83Extensions.calendar
- php83Extensions.ctype
- php83Extensions.bz2
- php83Extensions.curl
- php83Extensions.dba
- php83Extensions.decimal
- php83Extensions.dom
- php83Extensions.ds
- php83Extensions.ast
- php83Extensions.event
- php83Extensions.excimer
- php83Extensions.exif
- php83Extensions.ffi
- php83Extensions.fileinfo
- php83Extensions.filter
- php83Extensions.ftp
- php83Extensions.gd
- php83Extensions.gettext
- php83Extensions.gmp
- php83Extensions.datadog_trace
- php83Extensions.grpc
- php83Extensions.iconv
- php83Extensions.igbinary
- php83Extensions.imagick
- php83Extensions.imap
- php83Extensions.inotify
- php83Extensions.intl
- php83Extensions.ldap
- php83Extensions.luasandbox
- php83Extensions.mailparse
- php83Extensions.maxminddb
- php83Extensions.mbstring
- php83Extensions.memcache
- php83Extensions.memcached
- php83Extensions.meminfo
- mask
- php83Extensions.enchant
- php83Extensions.gnupg
- php83Extensions.mysqli
- php83Extensions.mysqlnd
- php83Extensions.oci8
- php83Extensions.opcache
- php83Extensions.openssl
- php83Extensions.msgpack
- php83Extensions.opentelemetry
- php83Extensions.pcntl
- php83Extensions.pcov
- lsp-plugins
- php83Extensions.pdo
- php83Extensions.pdlib
- php83Extensions.pdo_mysql
- php83Extensions.pdo_oci
- php83Extensions.pdo_odbc
- php83Extensions.pdo_pgsql
- php83Extensions.pdo_sqlite
- php83Extensions.pdo_sqlsrv
- php83Extensions.pgsql
- php83Extensions.openswoole
- php83Extensions.phalcon
- php83Extensions.posix
- php83Extensions.pdo_dblib
- php83Extensions.pinba
- php83Extensions.pspell
- php83Extensions.readline
- php83Extensions.rdkafka
- php83Extensions.redis
- php83Extensions.mongodb
- php83Extensions.session
- php83Extensions.shmop
- php83Extensions.simplexml
- php83Extensions.relay
- php83Extensions.memprof
- php83Extensions.snmp
- php83Extensions.soap
- php83Extensions.sockets
- php83Extensions.sodium
- php83Extensions.rrd
- php83Extensions.sqlite3
- php83Extensions.protobuf
- php83Extensions.spx
- php83Extensions.swoole
- php83Extensions.snuffleupagus
- php83Extensions.sysvmsg
- php83Extensions.sysvsem
- php83Extensions.sysvshm
- php83Extensions.tidy
- php83Extensions.tokenizer
- php83Extensions.ssh2
- php83Extensions.sqlsrv
- php83Extensions.smbclient
- php83Extensions.wikidiff2
- php83Extensions.uuid
- php83Extensions.xml
- php83Extensions.xmlreader
- php83Extensions.xmlwriter
- php83Extensions.xsl
- php83Extensions.uv
- php83Extensions.yaml
- php83Extensions.zip
- php83Extensions.zlib
- php83Extensions.zend_test
- php83Extensions.xdebug
- php83Extensions.zstd
- php83Extensions.vld
- php83Extensions.systemd
- php83Packages.composer
- php83Packages.grumphp
- php83Packages.cyclonedx-php-composer
- php83Packages.box
- php83Packages.composer-local-repo-plugin
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.phpinsights
- php83Packages.phpspy
- php83Packages.phpmd
- php83Packages.php-parallel-lint
- php83Packages.psalm
- php83Packages.phing
- php84Extensions.apcu
- php84
- php84Extensions.bcmath
- php84Extensions.calendar
- php84Extensions.ctype
- php84Extensions.ast
- php84Extensions.curl
- php84Extensions.bz2
- php84Extensions.dba
- php84Extensions.dom
- php84Extensions.decimal
- php84Extensions.ds
- php84Extensions.enchant
- php84Extensions.excimer
- php84Extensions.exif
- php84Extensions.event
- php84Extensions.fileinfo
- php84Extensions.filter
- php84Extensions.ffi
- php84Extensions.ftp
- php84Extensions.gd
- php84Extensions.gmp
- php84Extensions.gettext
- librenms
- php84Extensions.iconv
- php84Extensions.gnupg
- php84Extensions.grpc
- php84Extensions.imap
- php84Extensions.imagick
- php84Extensions.intl
- php84Extensions.ldap
- php84Extensions.inotify
- php84Extensions.amqp
- php84Extensions.mailparse
- php84Extensions.mbstring
- php84Extensions.luasandbox
- php84Extensions.memcache
- php84Extensions.meminfo
- php84Extensions.memcached
- php84Extensions.memprof
- php84Extensions.igbinary
- php84Extensions.msgpack
- php84Extensions.mysqli
- php84Extensions.mysqlnd
- php84Extensions.maxminddb
- php84Extensions.opcache
- php84Extensions.openssl
- php83Packages.phan
- php84Extensions.openswoole
- php84Extensions.pcntl
- php84Extensions.pdlib
- php84Extensions.pdo
- php84Extensions.pcov
- php84Extensions.pdo_mysql
- php84Extensions.oci8
- php84Extensions.pdo_odbc
- php84Extensions.pdo_pgsql
- php84Extensions.pdo_sqlite
- php84Extensions.mongodb
- php84Extensions.pgsql
- php84Extensions.pdo_oci
- php84Extensions.pinba
- php84Extensions.posix
- php84Extensions.opentelemetry
- php84Extensions.pdo_sqlsrv
- php84Extensions.phalcon
- php84Extensions.readline
- php84Extensions.rdkafka
- php84Extensions.pdo_dblib
- php84Extensions.pspell
- php84Extensions.session
- php84Extensions.relay
- php84Extensions.simplexml
- php84Extensions.shmop
- php84Extensions.protobuf
- php84Extensions.snmp
- php84Extensions.soap
- php84Extensions.sockets
- php84Extensions.sodium
- php84Extensions.snuffleupagus
- php84Extensions.sqlite3
- php84Extensions.spx
- php84Extensions.rrd
- php84Extensions.ssh2
- php84Extensions.redis
- php84Extensions.sysvmsg
- php84Extensions.sysvsem
- php84Extensions.sysvshm
- php84Extensions.tidy
- php84Extensions.tokenizer
- php84Extensions.uuid
- php84Extensions.sqlsrv
- php84Extensions.vld
- php84Extensions.swoole
- php84Extensions.wikidiff2
- php84Extensions.xdebug
- php84Extensions.xmlreader
- php84Extensions.xmlwriter
- php84Extensions.xml
- php84Extensions.xsl
- php84Extensions.smbclient
- php84Extensions.zip
- php84Extensions.zlib
- php84Extensions.zend_test
- php84Extensions.zstd
- php84Extensions.uv
- php84Extensions.yaml
- php84Packages.composer
- php84Packages.box
- php84Packages.castor
- php84Extensions.datadog_trace
- php84Packages.grumphp
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.composer-local-repo-plugin
- php84Packages.php-cs-fixer
- php84Packages.phpinsights
- php84Packages.php-parallel-lint
- php84Packages.phpmd
- php84Packages.phpspy
- php84Packages.cyclonedx-php-composer
- php84Packages.psalm
- phpExtensions.ast (php85Extensions.ast)
- phpExtensions.bcmath (php85Extensions.bcmath)
- phpExtensions.apcu (php85Extensions.apcu)
- phpExtensions.calendar (php85Extensions.calendar)
- phpExtensions.ctype (php85Extensions.ctype)
- phpExtensions.curl (php85Extensions.curl)
- phpExtensions.bz2 (php85Extensions.bz2)
- phpExtensions.amqp (php85Extensions.amqp)
- phpExtensions.decimal (php85Extensions.decimal)
- phpExtensions.dom (php85Extensions.dom)
- phpExtensions.ds (php85Extensions.ds)
- phpExtensions.dba (php85Extensions.dba)
- phpExtensions.datadog_trace (php85Extensions.datadog_trace)
- phpExtensions.excimer (php85Extensions.excimer)
- phpExtensions.exif (php85Extensions.exif)
- php84Packages.phing
- phpExtensions.fileinfo (php85Extensions.fileinfo)
- phpExtensions.filter (php85Extensions.filter)
- phpExtensions.ftp (php85Extensions.ftp)
- phpExtensions.gd (php85Extensions.gd)
- phpExtensions.gettext (php85Extensions.gettext)
- phpExtensions.gmp (php85Extensions.gmp)
- phpExtensions.event (php85Extensions.event)
- php84Packages.phan
- phpExtensions.iconv (php85Extensions.iconv)
- phpExtensions.ffi (php85Extensions.ffi)
- phpExtensions.grpc (php85Extensions.grpc)
- phpExtensions.inotify (php85Extensions.inotify)
- phpExtensions.intl (php85Extensions.intl)
- phpExtensions.ldap (php85Extensions.ldap)
- phpExtensions.imap (php85Extensions.imap)
- phpExtensions.mailparse (php85Extensions.mailparse)
- phpExtensions.gnupg (php85Extensions.gnupg)
- phpExtensions.mbstring (php85Extensions.mbstring)
- phpExtensions.luasandbox (php85Extensions.luasandbox)
- phpExtensions.memcached (php85Extensions.memcached)
- phpExtensions.maxminddb (php85Extensions.maxminddb)
- phpExtensions.mongodb (php85Extensions.mongodb)
- phpExtensions.imagick (php85Extensions.imagick)
- phpExtensions.mysqli (php85Extensions.mysqli)
- phpExtensions.mysqlnd (php85Extensions.mysqlnd)
- phpExtensions.msgpack (php85Extensions.msgpack)
- phpExtensions.openssl (php85Extensions.openssl)
- phpExtensions.memprof (php85Extensions.memprof)
- phpExtensions.oci8 (php85Extensions.oci8)
- phpExtensions.pcntl (php85Extensions.pcntl)
- phpExtensions.pcov (php85Extensions.pcov)
- phpExtensions.openswoole (php85Extensions.openswoole)
- phpExtensions.pdo (php85Extensions.pdo)
- phpExtensions.opentelemetry (php85Extensions.opentelemetry)
- phpExtensions.pdo_mysql (php85Extensions.pdo_mysql)
- phpExtensions.meminfo (php85Extensions.meminfo)
- phpExtensions.pdo_odbc (php85Extensions.pdo_odbc)
- phpExtensions.pdo_pgsql (php85Extensions.pdo_pgsql)
- phpExtensions.pdo_sqlite (php85Extensions.pdo_sqlite)
- phpExtensions.pdo_oci (php85Extensions.pdo_oci)
- phpExtensions.pgsql (php85Extensions.pgsql)
- phpExtensions.pdlib (php85Extensions.pdlib)
- phpExtensions.posix (php85Extensions.posix)
- phpExtensions.pdo_sqlsrv (php85Extensions.pdo_sqlsrv)
- phpExtensions.protobuf (php85Extensions.protobuf)
- phpExtensions.pinba (php85Extensions.pinba)
- phpExtensions.readline (php85Extensions.readline)
- phpExtensions.rdkafka (php85Extensions.rdkafka)
- phpExtensions.pspell (php85Extensions.pspell)
- phpExtensions.rrd (php85Extensions.rrd)
- phpExtensions.session (php85Extensions.session)
- phpExtensions.redis (php85Extensions.redis)
- phpExtensions.simplexml (php85Extensions.simplexml)
- phpExtensions.relay (php85Extensions.relay)
- phpExtensions.shmop (php85Extensions.shmop)
- phpExtensions.snuffleupagus (php85Extensions.snuffleupagus)
- phpExtensions.soap (php85Extensions.soap)
- phpExtensions.sockets (php85Extensions.sockets)
- phpExtensions.sodium (php85Extensions.sodium)
- phpExtensions.pdo_dblib (php85Extensions.pdo_dblib)
- phpExtensions.sqlite3 (php85Extensions.sqlite3)
- phpExtensions.sqlsrv (php85Extensions.sqlsrv)
- phpExtensions.snmp (php85Extensions.snmp)
- phpExtensions.systemd (php85Extensions.systemd)
- phpExtensions.ssh2 (php85Extensions.ssh2)
- phpExtensions.sysvsem (php85Extensions.sysvsem)
- phpExtensions.sysvshm (php85Extensions.sysvshm)
- phpExtensions.sysvmsg (php85Extensions.sysvmsg)
- phpExtensions.tokenizer (php85Extensions.tokenizer)
- phpExtensions.uuid (php85Extensions.uuid)
- phpExtensions.tidy (php85Extensions.tidy)
- phpExtensions.spx (php85Extensions.spx)
- phpExtensions.uv (php85Extensions.uv)
- phpExtensions.smbclient (php85Extensions.smbclient)
- phpExtensions.xml (php85Extensions.xml)
- phpExtensions.xmlreader (php85Extensions.xmlreader)
- phpExtensions.xmlwriter (php85Extensions.xmlwriter)
- phpExtensions.xsl (php85Extensions.xsl)
- phpExtensions.yaml (php85Extensions.yaml)
- phpExtensions.xdebug (php85Extensions.xdebug)
- phpExtensions.zip (php85Extensions.zip)
- phpExtensions.zlib (php85Extensions.zlib)
- phpExtensions.zend_test (php85Extensions.zend_test)
- phpExtensions.zstd (php85Extensions.zstd)
- phpExtensions.wikidiff2 (php85Extensions.wikidiff2)
- phpPackages.composer (php85Packages.composer)
- phpPackages.composer-local-repo-plugin (php85Packages.composer-local-repo-plugin)
- phpExtensions.vld (php85Extensions.vld)
- php84Extensions.systemd
- phpPackages.castor (php85Packages.castor)
- phpPackages.cyclonedx-php-composer (php85Packages.cyclonedx-php-composer)
- phpPackages.box (php85Packages.box)
- phpPackages.phive (php85Packages.phive)
- phpPackages.phing (php85Packages.phing)
- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php85Packages.php-parallel-lint)
- phpPackages.phpmd (php85Packages.phpmd)
- phpPackages.grumphp (php85Packages.grumphp)
- phpPackages.phpspy (php85Packages.phpspy)
- phpPackages.phan (php85Packages.phan)
- phpPackages.php-codesniffer (php85Packages.php-codesniffer)
- phpPackages.psalm (php85Packages.psalm)
- phpExtensions.enchant (php85Extensions.enchant)
- phpPackages.phpinsights (php85Packages.phpinsights)
- phpdocumentor
- phpactor
- pretty-php
- phpstan
- phpunit
- postfixadmin
- reaper-sws-extension
- reaper-reapack-extension
- roave-backward-compatibility-check
- sculpin
- rss-bridge-cli
- psysh
- strichliste
- snipe-it
- terminus
- pixelfed
- speedtest-tracker
- weechat-unwrapped
- signaturepdf
- weechat-matrix-rs
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli
- windmill
- wordpressPackages.languages.de_DE
- weechat
- pulseeffects-legacy
- easyeffects
- gnomeExtensions.easyeffects-preset-selector
- vimPlugins.phpactor

---

pest
<pre>Running phase: composerInstallConfigureHook
Setting COMPOSER_ROOT_VERSION to 3.7.4
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Running phase: composerInstallBuildHook
Setting some required environment variables for Composer...
Restoring Composer vendor directory to &#x27;vendor&#x27;...
Ensuring Composer dependencies are locked to &#x27;composer.lock&#x27;...
7501;state=working:app=composerInstalling dependencies from lock file
Verifying lock file contents can be installed on current platform.
Filter list data could not be fetched from some sources (ignored per policy.ignore-unreachable); matches may be incomplete:
  - curl error 6 while downloading https://repo.packagist.org/packages.json: Could not resolve host: repo.packagist.org
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - brianium/paratest is locked to version v7.7.0 and an update of this package was not requested.
    - brianium/paratest v7.7.0 requires php ~8.2.0 || ~8.3.0 || ~8.4.0 -&gt; your php version (8.5.13) does not satisfy that requirement.

7501;state=error:app=composer</pre>

php83Packages.php-cs-fixer
<pre>  Problem 3
    - symfony/filesystem is locked to version v8.1.11 and an update of this package was not requested.
    - symfony/filesystem v8.1.11 requires php &gt;=8.4.1 -&gt; your php version (8.3.37) does not satisfy that requirement.
  Problem 4
    - symfony/finder is locked to version v8.1.11 and an update of this package was not requested.
    - symfony/finder v8.1.11 requires php &gt;=8.4.1 -&gt; your php version (8.3.37) does not satisfy that requirement.
  Problem 5
    - symfony/options-resolver is locked to version v8.1.10 and an update of this package was not requested.
    - symfony/options-resolver v8.1.10 requires php &gt;=8.4.1 -&gt; your php version (8.3.37) does not satisfy that requirement.
  Problem 6
    - symfony/process is locked to version v8.1.10 and an update of this package was not requested.
    - symfony/process v8.1.10 requires php &gt;=8.4.1 -&gt; your php version (8.3.37) does not satisfy that requirement.
  Problem 7
    - symfony/stopwatch is locked to version v8.1.0 and an update of this package was not requested.
    - symfony/stopwatch v8.1.0 requires php &gt;=8.4.1 -&gt; your php version (8.3.37) does not satisfy that requirement.
  Problem 8
    - symfony/string is locked to version v8.1.10 and an update of this package was not requested.
    - symfony/string v8.1.10 requires php &gt;=8.4.1 -&gt; your php version (8.3.37) does not satisfy that requirement.

7501;state=error:app=composer</pre>
