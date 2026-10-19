From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php: 8.4 -> 8.5
Date: Mon, 19 Oct 2026 10:49:27 +0000
Message-ID: <575759.c6265473131@nixpkgs.nixlore.dev>
In-Reply-To: <575759@nixpkgs.nixlore.dev>
References: <575759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575759#issuecomment-6265473131
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 575759`
Commit: [`47ae95de36bc2d960f33c5ea39ab2aa355d68089`](https://github.com/NixOS/nixpkgs/commit/47ae95de36bc2d960f33c5ea39ab2aa355d68089) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47ae95de36bc2d960f33c5ea39ab2aa355d68089..pull/575759/head))
Merge: [`df2b56195ed35c5a5c8520e47242123d94f7ee9b`](https://github.com/NixOS/nixpkgs/commit/df2b56195ed35c5a5c8520e47242123d94f7ee9b)

Triggered by @piotrkwiecinski (2151333)
Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/39223280901/attempts/1

---
### `x86_64-linux`
:fast_forward: 5 packages marked as broken and skipped:

- phpExtensions.igbinary
- phpExtensions.memcache
- phpExtensions.pdo_sqlsrv
- phpExtensions.phalcon
- phpExtensions.swoole
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- phpExtensions.opcache
:fast_forward: 4 packages blacklisted:

- nixos-install-tools
- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions
- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- pest
:white_check_mark: 60 packages built:

- adminer
- arcanist
- baikal
- bellepoule
- civicrm
- composer-require-checker
- cv
- davis
- deployer
- drupal
- engelsystem
- flarum_1
- flarum_2
- flyspray
- frankenphp
- freshrss
- invoiceplane
- kimai
- laravel
- librenms
- loops-server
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
- phpactor
- phpdocumentor
- phpstan
- phpunit
- pixelfed
- pretty-php
- psysh
- reaper-reapack-extension
- reaper-sws-extension
- roave-backward-compatibility-check
- rss-bridge-cli
- sculpin
- adminneo
- strichliste
- adminerevo
- terminus
- signaturepdf
- vimPlugins.phpactor
- weechat
- weechat-matrix-rs
- weechat-unwrapped
- wapiti
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli
- windmill

---
### `aarch64-linux`
:fast_forward: 5 packages marked as broken and skipped:

- phpExtensions.igbinary
- phpExtensions.memcache
- phpExtensions.pdo_sqlsrv
- phpExtensions.phalcon
- phpExtensions.swoole
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- phpExtensions.opcache
:fast_forward: 4 packages blacklisted:

- nixos-install-tools
- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions
- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- arcanist
- pest
:white_check_mark: 58 packages built:

- adminer
- baikal
- bellepoule
- civicrm
- composer-require-checker
- cv
- davis
- deployer
- drupal
- engelsystem
- flarum_1
- flarum_2
- flyspray
- frankenphp
- freshrss
- invoiceplane
- kimai
- laravel
- librenms
- loops-server
- magento-cloud
- matomo
- movim
- n98-magerun2
- nagios
- paratest
- part-db
- pdepend
- phel
- phoronix-test-suite
- phpactor
- phpdocumentor
- phpstan
- phpunit
- pixelfed
- pretty-php
- psysh
- reaper-reapack-extension
- reaper-sws-extension
- roave-backward-compatibility-check
- rss-bridge-cli
- sculpin
- signaturepdf
- strichliste
- terminus
- adminerevo
- adminneo
- vimPlugins.phpactor
- weechat
- weechat-matrix-rs
- weechat-unwrapped
- windmill
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli
- wapiti

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 5 packages marked as broken and skipped:

- phpExtensions.igbinary
- phpExtensions.memcache
- phpExtensions.pdo_sqlsrv
- phpExtensions.phalcon
- phpExtensions.swoole
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- phpExtensions.opcache
:fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions
:x: 1 package failed to build:

- pest
:white_check_mark: 51 packages built:

- adminer
- adminerevo
- adminneo
- arcanist
- baikal
- civicrm
- composer-require-checker
- cv
- davis
- deployer
- drupal
- engelsystem
- flarum_1
- flarum_2
- flyspray
- frankenphp
- freshrss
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
- phel
- phoronix-test-suite
- phpactor
- phpdocumentor
- phpstan
- phpunit
- pixelfed
- pretty-php
- psysh
- roave-backward-compatibility-check
- rss-bridge-cli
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
