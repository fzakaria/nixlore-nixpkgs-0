From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {php,wordpress}: fix cross compile
Date: Sun, 08 Nov 2026 03:59:38 +0000
Message-ID: <567068.c6716985032@nixpkgs.nixlore.dev>
In-Reply-To: <567068@nixpkgs.nixlore.dev>
References: <567068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567068#issuecomment-6716985032
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567068`
Commit: `3847340ee10a806247e0a4c16317ef613947972b`

---
### `x86_64-linux`

  ⏩ 4 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  ❌ 7 packages failed to build:

- pest
- php83Extensions.datadog_trace
- php84Extensions.datadog_trace
- phpExtensions.datadog_trace (php85Extensions.datadog_trace)
- weechat-matrix-rs
- wapiti
- windmill

  ✅ 517 packages built:

- adminer
- deployer
- drupal
- easyeffects
- engelsystem
- firefly-iii
- firefly-iii-data-importer
- flarum_1
- flarum_2
- flyspray
- frankenphp
- freshrss
- gnomeExtensions.easyeffects-preset-selector
- grocy
- icingaweb2
- ifm-web
- invoiceplane
- kimai
- laravel
- librenms
- loops-server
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
- phel
- phoronix-test-suite
- php (php85, apacheHttpdPackages.php, apacheHttpdPackages_2_4.php)
- php83
- php83Extensions.amqp
- php83Extensions.apcu
- php83Extensions.ast
- php83Extensions.bcmath
- php83Extensions.bz2
- php83Extensions.calendar
- php83Extensions.ctype
- php83Extensions.curl
- php83Extensions.dba
- php83Extensions.decimal
- php83Extensions.dom
- php83Extensions.ds
- php83Extensions.enchant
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
- php83Extensions.gnupg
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
- php83Extensions.memprof
- php83Extensions.mongodb
- php83Extensions.msgpack
- php83Extensions.mysqli
- php83Extensions.mysqlnd
- php83Extensions.oci8
- php83Extensions.opcache
- php83Extensions.openssl
- php83Extensions.openswoole
- php83Extensions.opentelemetry
- php83Extensions.pcntl
- php83Extensions.pcov
- php83Extensions.pdlib
- php83Extensions.pdo
- php83Extensions.pdo_dblib
- php83Extensions.pdo_mysql
- php83Extensions.pdo_oci
- php83Extensions.pdo_odbc
- php83Extensions.pdo_pgsql
- php83Extensions.pdo_sqlite
- php83Extensions.pdo_sqlsrv
- php83Extensions.pgsql
- php83Extensions.phalcon
- php83Extensions.pinba
- php83Extensions.posix
- php83Extensions.protobuf
- php83Extensions.pspell
- php83Extensions.rdkafka
- php83Extensions.readline
- php83Extensions.redis
- php83Extensions.relay
- php83Extensions.rrd
- php83Extensions.session
- php83Extensions.shmop
- php83Extensions.simplexml
- php83Extensions.smbclient
- php83Extensions.snmp
- php83Extensions.snuffleupagus
- php83Extensions.soap
- php83Extensions.sockets
- php83Extensions.sodium
- php83Extensions.spx
- php83Extensions.sqlite3
- php83Extensions.sqlsrv
- php83Extensions.ssh2
- php83Extensions.swoole
- php83Extensions.systemd
- php83Extensions.sysvmsg
- php83Extensions.sysvsem
- php83Extensions.sysvshm
- php83Extensions.tidy
- php83Extensions.tokenizer
- php83Extensions.uuid
- php83Extensions.uv
- php83Extensions.vld
- php83Extensions.wikidiff2
- php83Extensions.xdebug
- php83Extensions.xml
- php83Extensions.xmlreader
- php83Extensions.xmlwriter
- php83Extensions.xsl
- php83Extensions.yaml
- php83Extensions.zend_test
- php83Extensions.zip
- php83Extensions.zlib
- php83Extensions.zstd
- php83Packages.box
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpspy
- php83Packages.psalm
- php84
- php84Extensions.amqp
- php84Extensions.apcu
- php84Extensions.ast
- php84Extensions.bcmath
- php84Extensions.bz2
- php84Extensions.calendar
- php84Extensions.ctype
- php84Extensions.curl
- php84Extensions.dba
- php84Extensions.decimal
- php84Extensions.dom
- php84Extensions.ds
- php84Extensions.enchant
- php84Extensions.event
- php84Extensions.excimer
- php84Extensions.exif
- php84Extensions.ffi
- php84Extensions.fileinfo
- php84Extensions.filter
- php84Extensions.ftp
- php84Extensions.gd
- php84Extensions.gettext
- php84Extensions.gmp
- php84Extensions.gnupg
- php84Extensions.grpc
- php84Extensions.iconv
- php84Extensions.igbinary
- php84Extensions.imagick
- php84Extensions.imap
- php84Extensions.inotify
- php84Extensions.intl
- php84Extensions.ldap
- php84Extensions.luasandbox
- php84Extensions.mailparse
- php84Extensions.maxminddb
- php84Extensions.mbstring
- php84Extensions.memcache
- php84Extensions.memcached
- php84Extensions.meminfo
- php84Extensions.memprof
- php84Extensions.mongodb
- php84Extensions.msgpack
- php84Extensions.mysqli
- php84Extensions.mysqlnd
- php84Extensions.oci8
- php84Extensions.opcache
- php84Extensions.openssl
- php84Extensions.openswoole
- php84Extensions.opentelemetry
- php84Extensions.pcntl
- php84Extensions.pcov
- php84Extensions.pdlib
- php84Extensions.pdo
- php84Extensions.pdo_dblib
- php84Extensions.pdo_mysql
- php84Extensions.pdo_oci
- php84Extensions.pdo_odbc
- php84Extensions.pdo_pgsql
- php84Extensions.pdo_sqlite
- php84Extensions.pdo_sqlsrv
- php84Extensions.pgsql
- php84Extensions.phalcon
- php84Extensions.pinba
- php84Extensions.posix
- php84Extensions.protobuf
- php84Extensions.pspell
- php84Extensions.rdkafka
- php84Extensions.readline
- php84Extensions.redis
- php84Extensions.relay
- php84Extensions.rrd
- php84Extensions.session
- php84Extensions.shmop
- php84Extensions.simplexml
- php84Extensions.smbclient
- php84Extensions.snmp
- php84Extensions.snuffleupagus
- php84Extensions.soap
- php84Extensions.sockets
- php84Extensions.sodium
- php84Extensions.spx
- php84Extensions.sqlite3
- php84Extensions.sqlsrv
- php84Extensions.ssh2
- php84Extensions.swoole
- php84Extensions.systemd
- php84Extensions.sysvmsg
- php84Extensions.sysvsem
- php84Extensions.sysvshm
- php84Extensions.tidy
- php84Extensions.tokenizer
- php84Extensions.uuid
- php84Extensions.uv
- php84Extensions.vld
- php84Extensions.wikidiff2
- php84Extensions.xdebug
- php84Extensions.xml
- php84Extensions.xmlreader
- php84Extensions.xmlwriter
- php84Extensions.xsl
- php84Extensions.yaml
- php84Extensions.zend_test
- php84Extensions.zip
- php84Extensions.zlib
- php84Extensions.zstd
- php84Packages.box
- php84Packages.castor
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-cs-fixer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpspy
- php84Packages.psalm
- phpExtensions.amqp (php85Extensions.amqp)
- phpExtensions.apcu (php85Extensions.apcu)
- phpExtensions.ast (php85Extensions.ast)
- phpExtensions.bcmath (php85Extensions.bcmath)
- phpExtensions.bz2 (php85Extensions.bz2)
- phpExtensions.calendar (php85Extensions.calendar)
- phpExtensions.ctype (php85Extensions.ctype)
- phpExtensions.curl (php85Extensions.curl)
- phpExtensions.dba (php85Extensions.dba)
- phpExtensions.decimal (php85Extensions.decimal)
- phpExtensions.dom (php85Extensions.dom)
- phpExtensions.ds (php85Extensions.ds)
- phpExtensions.enchant (php85Extensions.enchant)
- phpExtensions.event (php85Extensions.event)
- phpExtensions.excimer (php85Extensions.excimer)
- phpExtensions.exif (php85Extensions.exif)
- phpExtensions.ffi (php85Extensions.ffi)
- phpExtensions.fileinfo (php85Extensions.fileinfo)
- phpExtensions.filter (php85Extensions.filter)
- phpExtensions.ftp (php85Extensions.ftp)
- phpExtensions.gd (php85Extensions.gd)
- phpExtensions.gettext (php85Extensions.gettext)
- phpExtensions.gmp (php85Extensions.gmp)
- phpExtensions.gnupg (php85Extensions.gnupg)
- phpExtensions.grpc (php85Extensions.grpc)
- phpExtensions.iconv (php85Extensions.iconv)
- phpExtensions.imagick (php85Extensions.imagick)
- phpExtensions.imap (php85Extensions.imap)
- phpExtensions.inotify (php85Extensions.inotify)
- phpExtensions.intl (php85Extensions.intl)
- phpExtensions.ldap (php85Extensions.ldap)
- phpExtensions.luasandbox (php85Extensions.luasandbox)
- phpExtensions.mailparse (php85Extensions.mailparse)
- phpExtensions.maxminddb (php85Extensions.maxminddb)
- phpExtensions.mbstring (php85Extensions.mbstring)
- phpExtensions.memcached (php85Extensions.memcached)
- phpExtensions.meminfo (php85Extensions.meminfo)
- phpExtensions.memprof (php85Extensions.memprof)
- phpExtensions.mongodb (php85Extensions.mongodb)
- phpExtensions.msgpack (php85Extensions.msgpack)
- phpExtensions.mysqli (php85Extensions.mysqli)
- phpExtensions.mysqlnd (php85Extensions.mysqlnd)
- phpExtensions.oci8 (php85Extensions.oci8)
- phpExtensions.openssl (php85Extensions.openssl)
- phpExtensions.openswoole (php85Extensions.openswoole)
- phpExtensions.opentelemetry (php85Extensions.opentelemetry)
- phpExtensions.pcntl (php85Extensions.pcntl)
- phpExtensions.pcov (php85Extensions.pcov)
- phpExtensions.pdlib (php85Extensions.pdlib)
- phpExtensions.pdo (php85Extensions.pdo)
- phpExtensions.pdo_dblib (php85Extensions.pdo_dblib)
- phpExtensions.pdo_mysql (php85Extensions.pdo_mysql)
- phpExtensions.pdo_oci (php85Extensions.pdo_oci)
- phpExtensions.pdo_odbc (php85Extensions.pdo_odbc)
- phpExtensions.pdo_pgsql (php85Extensions.pdo_pgsql)
- phpExtensions.pdo_sqlite (php85Extensions.pdo_sqlite)
- phpExtensions.pdo_sqlsrv (php85Extensions.pdo_sqlsrv)
- phpExtensions.pgsql (php85Extensions.pgsql)
- phpExtensions.pinba (php85Extensions.pinba)
- phpExtensions.posix (php85Extensions.posix)
- phpExtensions.protobuf (php85Extensions.protobuf)
- phpExtensions.pspell (php85Extensions.pspell)
- phpExtensions.rdkafka (php85Extensions.rdkafka)
- phpExtensions.readline (php85Extensions.readline)
- phpExtensions.redis (php85Extensions.redis)
- phpExtensions.relay (php85Extensions.relay)
- phpExtensions.rrd (php85Extensions.rrd)
- phpExtensions.session (php85Extensions.session)
- phpExtensions.shmop (php85Extensions.shmop)
- phpExtensions.simplexml (php85Extensions.simplexml)
- phpExtensions.smbclient (php85Extensions.smbclient)
- phpExtensions.snmp (php85Extensions.snmp)
- phpExtensions.snuffleupagus (php85Extensions.snuffleupagus)
- phpExtensions.soap (php85Extensions.soap)
- phpExtensions.sockets (php85Extensions.sockets)
- phpExtensions.sodium (php85Extensions.sodium)
- phpExtensions.spx (php85Extensions.spx)
- phpExtensions.sqlite3 (php85Extensions.sqlite3)
- phpExtensions.sqlsrv (php85Extensions.sqlsrv)
- phpExtensions.ssh2 (php85Extensions.ssh2)
- phpExtensions.systemd (php85Extensions.systemd)
- phpExtensions.sysvmsg (php85Extensions.sysvmsg)
- phpExtensions.sysvsem (php85Extensions.sysvsem)
- phpExtensions.sysvshm (php85Extensions.sysvshm)
- phpExtensions.tidy (php85Extensions.tidy)
- phpExtensions.tokenizer (php85Extensions.tokenizer)
- phpExtensions.uuid (php85Extensions.uuid)
- phpExtensions.uv (php85Extensions.uv)
- phpExtensions.vld (php85Extensions.vld)
- phpExtensions.wikidiff2 (php85Extensions.wikidiff2)
- phpExtensions.xdebug (php85Extensions.xdebug)
- phpExtensions.xml (php85Extensions.xml)
- phpExtensions.xmlreader (php85Extensions.xmlreader)
- phpExtensions.xmlwriter (php85Extensions.xmlwriter)
- phpExtensions.xsl (php85Extensions.xsl)
- phpExtensions.yaml (php85Extensions.yaml)
- phpExtensions.zend_test (php85Extensions.zend_test)
- phpExtensions.zip (php85Extensions.zip)
- phpExtensions.zlib (php85Extensions.zlib)
- phpExtensions.zstd (php85Extensions.zstd)
- phpPackages.box (php85Packages.box)
- phpPackages.castor (php85Packages.castor)
- phpPackages.composer (php85Packages.composer)
- phpPackages.composer-local-repo-plugin (php85Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php85Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php85Packages.grumphp)
- phpPackages.phan (php85Packages.phan)
- phpPackages.phing (php85Packages.phing)
- phpPackages.phive (php85Packages.phive)
- phpPackages.php-codesniffer (php85Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php85Packages.php-parallel-lint)
- phpPackages.phpinsights (php85Packages.phpinsights)
- phpPackages.phpmd (php85Packages.phpmd)
- phpPackages.phpspy (php85Packages.phpspy)
- phpPackages.psalm (php85Packages.psalm)
- php86
- php86Extensions.apcu
- php86Extensions.ast
- php86Extensions.bcmath
- php86Extensions.bz2
- php86Extensions.calendar
- php86Extensions.ctype
- php86Extensions.curl
- php86Extensions.dba
- php86Extensions.dom
- php86Extensions.enchant
- php86Extensions.event
- php86Extensions.exif
- php86Extensions.ffi
- php86Extensions.fileinfo
- php86Extensions.filter
- php86Extensions.ftp
- php86Extensions.gd
- php86Extensions.gettext
- php86Extensions.gmp
- php86Extensions.iconv
- php86Extensions.imagick
- php86Extensions.inotify
- php86Extensions.intl
- php86Extensions.ldap
- php86Extensions.mailparse
- php86Extensions.maxminddb
- php86Extensions.mbstring
- php86Extensions.meminfo
- php86Extensions.memprof
- php86Extensions.mongodb
- php86Extensions.mysqli
- php86Extensions.mysqlnd
- php86Extensions.oci8
- php86Extensions.openssl
- php86Extensions.opentelemetry
- php86Extensions.pcntl
- php86Extensions.pdo
- php86Extensions.pdo_dblib
- php86Extensions.pdo_mysql
- php86Extensions.pdo_odbc
- php86Extensions.pdo_pgsql
- php86Extensions.pdo_sqlite
- php86Extensions.pgsql
- php86Extensions.posix
- php86Extensions.readline
- php86Extensions.session
- php86Extensions.shmop
- php86Extensions.simplexml
- php86Extensions.snmp
- php86Extensions.soap
- php86Extensions.sockets
- php86Extensions.sodium
- php86Extensions.sqlite3
- php86Extensions.systemd
- php86Extensions.sysvmsg
- php86Extensions.sysvsem
- php86Extensions.sysvshm
- php86Extensions.tidy
- php86Extensions.tokenizer
- php86Extensions.uuid
- php86Extensions.uv
- php86Extensions.vld
- php86Extensions.xml
- php86Extensions.xmlreader
- php86Extensions.xmlwriter
- php86Extensions.xsl
- php86Extensions.zend_test
- php86Extensions.zip
- php86Extensions.zlib
- php86Extensions.zstd
- php86Packages.box
- php86Packages.castor
- php86Packages.composer
- php86Packages.composer-local-repo-plugin
- php86Packages.cyclonedx-php-composer
- php86Packages.grumphp
- php86Packages.phan
- php86Packages.phing
- php86Packages.phive
- php86Packages.php-codesniffer
- php86Packages.php-cs-fixer
- php86Packages.php-parallel-lint
- php86Packages.phpinsights
- php86Packages.phpmd
- php86Packages.phpspy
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
- sculpin
- signaturepdf
- snipe-it
- speedtest-tracker
- strichliste
- terminus
- davis
- agorakit
- composer-require-checker
- bookstack
- adminerevo
- arcanist
- baikal
- weechat
- cv
- weechat-unwrapped
- wp-cli
- civicrm
- vimPlugins.phpactor
- adminneo
- bellepoule
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU

---

Error logs: `x86_64-linux`

pest
<pre>Running phase: composerInstallConfigureHook
Setting COMPOSER_ROOT_VERSION to 3.7.4
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
    - brianium/paratest v7.7.0 requires php ~8.2.0 || ~8.3.0 || ~8.4.0 -&gt; your php version (8.5.12) does not satisfy that requirement.

7501;state=error:app=composer</pre>

php83Extensions.datadog_trace
<pre>  --- stderr

  thread &#x27;main&#x27; (5791) panicked at /build/cargo-deps-vendor/source-registry-0/zstd-sys-2.0.15+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make: *** [Makefile:220: /build/source/target-common/tracer-release/libdatadog_php.a] Error 101</pre>

php84Extensions.datadog_trace
<pre>  --- stderr

  thread &#x27;main&#x27; (5900) panicked at /build/cargo-deps-vendor/source-registry-0/zstd-sys-2.0.15+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make: *** [Makefile:214: /build/source/target-common/tracer-release/libdatadog_php.a] Error 101</pre>

phpExtensions.datadog_trace
<pre>  --- stderr

  thread &#x27;main&#x27; (5870) panicked at /build/cargo-deps-vendor/source-registry-0/zstd-sys-2.0.15+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make: *** [Makefile:214: /build/source/target-common/tracer-release/libdatadog_php.a] Error 101</pre>

weechat-matrix-rs
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (3052) panicked at /build/weechat-matrix-rs-0-unstable-2026-07-16-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config:
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/181ihvnvspshy0dgqn4azl338c3midl4-weechat-bin-env-4.10.2/lib/pkgconfig:/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig:/nix/store/5h71csb2pwv1g8kh5hxrygjj6xd4b0yh-sqlite-3.54.0-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/181ihvnvspshy0dgqn4azl338c3midl4-weechat-bin-env-4.10.2/lib/pkgconfig
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/5h71csb2pwv1g8kh5hxrygjj6xd4b0yh-sqlite-3.54.0-dev/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

windmill
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (2129) panicked at /build/windmill-1.839.0-vendor/source-registry-0/aws-lc-sys-0.46.0/builder/main.rs:746:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
