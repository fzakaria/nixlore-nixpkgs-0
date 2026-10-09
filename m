From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] php86: init at 8.6.0RC3
Date: Fri, 09 Oct 2026 13:35:33 +0000
Message-ID: <570303.c6082004423@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303#issuecomment-6082004423
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#570303](https://github.com/NixOS/nixpkgs/pull/570303)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 570303`
Commit: [`c6131fa56c4439f1acaf9399cd3cb9389c55fe16`](https://github.com/NixOS/nixpkgs/commit/c6131fa56c4439f1acaf9399cd3cb9389c55fe16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6131fa56c4439f1acaf9399cd3cb9389c55fe16..pull/570303/head))
Merge: [`b33460c4b2abaa33339f82ec7f95d7e67b3c08db`](https://github.com/NixOS/nixpkgs/commit/b33460c4b2abaa33339f82ec7f95d7e67b3c08db)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/37932072664/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 103 packages built:

- php82Extensions.ast
- php82Extensions.apcu
- php82Extensions.imagick
- php83Extensions.apcu
- php83Extensions.ast
- php83Extensions.imagick
- movim
- phpExtensions.apcu (php84Extensions.apcu)
- phpExtensions.ast (php84Extensions.ast)
- phpExtensions.imagick (php84Extensions.imagick)
- php83Packages.phan
- php85Extensions.apcu
- php85Extensions.ast
- php85Extensions.imagick
- php85Packages.phan
- php86
- phpPackages.phan (php84Packages.phan)
- php86Extensions.ast
- php86Extensions.bcmath
- php86Extensions.bz2
- php86Extensions.calendar
- php86Extensions.ctype
- php86Extensions.curl
- php86Extensions.dba
- php86Extensions.dom
- php82Packages.phan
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
- php86Extensions.apcu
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
- php86Extensions.imagick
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
- php86Extensions.enchant
- php86Extensions.systemd

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 102 packages built:

- php82Extensions.apcu
- php82Extensions.ast
- php82Extensions.imagick
- php83Extensions.apcu
- php83Extensions.ast
- php83Extensions.imagick
- movim
- phpExtensions.apcu (php84Extensions.apcu)
- phpExtensions.ast (php84Extensions.ast)
- phpExtensions.imagick (php84Extensions.imagick)
- php82Packages.phan
- php85Extensions.apcu
- php85Extensions.ast
- php83Packages.phan
- phpPackages.phan (php84Packages.phan)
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
- php85Extensions.imagick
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
- php85Packages.phan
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
- php86Extensions.systemd
- php86Extensions.enchant

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 213 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php, php84)
- arcanist
- baikal
- civicrm
- composer-require-checker
- cv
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
- icingaweb2
- ifm-web
- invoiceplane
- kimai
- laravel
- loops-server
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
- php82
- php82Extensions.apcu
- php82Extensions.ast
- php82Extensions.imagick
- php82Extensions.zlib
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.psalm
- php83
- php83Extensions.apcu
- php83Extensions.ast
- php83Extensions.imagick
- php83Extensions.zlib
- php83Packages.castor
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
- php83Packages.psalm
- phpExtensions.apcu (php84Extensions.apcu)
- phpExtensions.ast (php84Extensions.ast)
- phpExtensions.imagick (php84Extensions.imagick)
- phpExtensions.zlib (php84Extensions.zlib)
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
- php85Extensions.apcu
- php85Extensions.ast
- php85Extensions.imagick
- php85Extensions.zlib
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
- php86Extensions.sysvmsg
- php86Extensions.sysvsem
- php86Extensions.sysvshm
- php86Extensions.tidy
- php86Extensions.tokenizer
- php86Extensions.vld
- php86Extensions.xml
- php86Extensions.xmlreader
- php86Extensions.xmlwriter
- php86Extensions.xsl
- php86Extensions.zend_test
- php86Extensions.zip
- php86Extensions.zlib
- php86Extensions.zstd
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
- phpactor
- phpdocumentor
- phpstan
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- sculpin
- signaturepdf
- strichliste
- terminus
- vimPlugins.phpactor
- wapiti
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli
