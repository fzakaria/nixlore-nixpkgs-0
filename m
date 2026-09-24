From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php85: 8.5.10 -> 8.5.11
Date: Thu, 24 Sep 2026 18:16:22 +0000
Message-ID: <566591.c5819640268@nixpkgs.nixlore.dev>
In-Reply-To: <566591@nixpkgs.nixlore.dev>
References: <566591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566591#issuecomment-5819640268
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `php85Extensions.event` failure also reproduces on unchanged upstream commit `697b1ebce8ca` with PHP 8.5.10, using `nix-build -A php85Extensions.event --no-out-link`. Both builds fail during configure with:
```text
bufferevent_openssl_get_ssl not found in event_openssl library, or the library is not installed
```
This failure predates the PHP 8.5.11 update.

Review command (`nixpkgs-review` 4.0.0):
```sh
nixpkgs-review rev HEAD --no-shell --print-result --remote upstream --branch master
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `b3151ec88356f4a7142248a1fcca46472b99f40f`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- php85Extensions.couchbase
- php85Extensions.igbinary
- php85Extensions.memcache
- php85Extensions.parallel
- php85Extensions.pdo_sqlsrv
- php85Extensions.phalcon
- php85Extensions.swoole

  ❌ 1 package failed to build:

- php85Extensions.event

  ✅ 118 packages built:

- php85Extensions.bcmath
- php85Extensions.apcu
- php85Extensions.curl
- php85Extensions.ctype
- php85Extensions.dom
- php85Extensions.ast
- php85Extensions.calendar
- php85Extensions.excimer
- php85Extensions.exif
- php85Extensions.amqp
- php85Extensions.fileinfo
- php85Extensions.filter
- php85Extensions.ftp
- php85
- php85Extensions.gettext
- php85Extensions.gmp
- php85Extensions.decimal
- php85Extensions.gd
- php85Extensions.iconv
- php85Extensions.dba
- php85Extensions.bz2
- php85Extensions.inotify
- php85Extensions.intl
- php85Extensions.ldap
- php85Extensions.ds
- php85Extensions.imagick
- php85Extensions.ffi
- php85Extensions.mbstring
- php85Extensions.luasandbox
- php85Extensions.meminfo
- php85Extensions.datadog_trace
- php85Extensions.memprof
- php85Extensions.msgpack
- php85Extensions.mysqli
- php85Extensions.mysqlnd
- php85Extensions.oci8
- php85Extensions.openssl
- php85Extensions.openswoole
- php85Extensions.opentelemetry
- php85Extensions.pcntl
- php85Extensions.mailparse
- php85Extensions.memcached
- php85Extensions.pdo
- php85Extensions.maxminddb
- php85Extensions.pdo_mysql
- php85Extensions.pdo_dblib
- php85Extensions.pdo_odbc
- php85Extensions.pdo_oci
- php85Extensions.pdo_sqlite
- php85Extensions.pdo_pgsql
- php85Extensions.pinba
- php85Extensions.pgsql
- php85Extensions.posix
- php85Extensions.protobuf
- php85Extensions.pcov
- php85Extensions.readline
- php85Extensions.pspell
- php85Extensions.redis
- php85Extensions.rdkafka
- php85Extensions.session
- php85Extensions.shmop
- php85Extensions.simplexml
- php85Extensions.imap
- php85Extensions.snmp
- php85Extensions.snuffleupagus
- php85Extensions.soap
- php85Extensions.sockets
- php85Extensions.sodium
- php85Extensions.spx
- php85Extensions.sqlite3
- php85Extensions.sqlsrv
- php85Extensions.smbclient
- php85Extensions.mongodb
- php85Extensions.sysvmsg
- php85Extensions.sysvsem
- php85Extensions.sysvshm
- php85Extensions.tidy
- php85Extensions.tokenizer
- php85Extensions.uuid
- php85Extensions.ssh2
- php85Extensions.relay
- php85Extensions.wikidiff2
- php85Extensions.xdebug
- php85Extensions.xml
- php85Extensions.xmlreader
- php85Extensions.xmlwriter
- php85Extensions.xsl
- php85Extensions.grpc
- php85Extensions.yaml
- php85Extensions.zip
- php85Extensions.zlib
- php85Extensions.zstd
- php85Extensions.uv
- php85Extensions.vld
- php85Extensions.pdlib
- php85Extensions.zend_test
- php85Extensions.enchant
- php85Extensions.gnupg
- php85Extensions.rrd
- grocy
- php85Packages.php-codesniffer
- php85Packages.php-cs-fixer
- php85Packages.composer
- php85Packages.php-parallel-lint
- php85Packages.phpmd
- php85Packages.composer-local-repo-plugin
- php85Packages.phpinsights
- php85Packages.phpspy
- php85Packages.psalm
- firefly-iii
- php85Extensions.systemd
- firefly-iii-data-importer
- php85Packages.phing
- php85Packages.phan
- php85Packages.castor
- php85Packages.phive
- php85Packages.grumphp
- php85Packages.cyclonedx-php-composer

Validation and this comment were assisted by OpenAI Codex (GPT-6).
