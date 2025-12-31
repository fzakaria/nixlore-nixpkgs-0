From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Wed, 31 Dec 2025 06:29:06 +0000
Message-ID: <475201.c3701549180@nixpkgs.nixlore.dev>
In-Reply-To: <475201@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#issuecomment-3701549180
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475201`
Commit: [`f68916eb447e7d9647b1c4e59a1ed5d7e7193129`](https://github.com/NixOS/nixpkgs/commit/f68916eb447e7d9647b1c4e59a1ed5d7e7193129) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f68916eb447e7d9647b1c4e59a1ed5d7e7193129..pull/475201/head))
Merge: [`2af526f71b99d35c4373ddbebfe2085991bab447`](https://github.com/NixOS/nixpkgs/commit/2af526f71b99d35c4373ddbebfe2085991bab447)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/20612647504

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- firefly-iii
- kimai
- movim
- php82Packages.php-codesniffer
- php83Packages.php-codesniffer
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)

  :white_check_mark: 74 packages built:

- adminer
- agorakit
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- grocy
- laravel
- librenms
- n98-magerun2
- paratest
- part-db
- pdepend
- pest
- phel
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
- roave-backward-compatibility-check
- robo
- snipe-it
- vimPlugins.phpactor

---

Error logs: `x86_64-linux`

firefly-iii
<pre>Aborting git mirror sync of https://github.com/phpstan/phpstan-deprecation-rules.git as network is disabled
  - Downloading phpstan/phpstan-strict-rules (2.0.7)
    Failed to download phpstan/phpstan-strict-rules from dist: Network disabled, request canceled: https://api.github.com/repos/phpstan/phpstan-strict-rules/zipball/d6211c46213d4181054b3d77b10a5c5cb0d59538
    Now trying to download from source
  - Syncing phpstan/phpstan-strict-rules (2.0.7) into cache
Aborting git mirror sync of https://github.com/phpstan/phpstan-strict-rules.git as network is disabled
  - Downloading thecodingmachine/phpstan-safe-rule (v1.4.3)
    Failed to download thecodingmachine/phpstan-safe-rule from dist: Network disabled, request canceled: https://api.github.com/repos/thecodingmachine/phpstan-safe-rule/zipball/5c804889253ce9498ef185e108e9f94b6023208e
    Now trying to download from source
  - Syncing thecodingmachine/phpstan-safe-rule (v1.4.3) into cache
Aborting git mirror sync of https://github.com/thecodingmachine/phpstan-safe-rule.git as network is disabled

In HttpDownloader.php line 329:

  Network disabled, request canceled: https://api.github.com/repos/phpstan/ph
  pstan/zipball/9e800e6bee7d5bd02784d4c6069b48032d16224f

install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [&lt;packages&gt;...]
</pre>

kimai
<pre>Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - Root composer.json requires PHP extension ext-xsl * but it is missing from your system. Install or enable PHP&#x27;s xsl extension.
  Problem 2
    - lorenzo/pinky is locked to version 1.1.0 and an update of this package was not requested.
    - lorenzo/pinky 1.1.0 requires ext-xsl * -&gt; it is missing from your system. Install or enable PHP&#x27;s xsl extension.
  Problem 3
    - twig/inky-extra is locked to version v3.22.0 and an update of this package was not requested.
    - lorenzo/pinky 1.1.0 requires ext-xsl * -&gt; it is missing from your system. Install or enable PHP&#x27;s xsl extension.
    - twig/inky-extra v3.22.0 requires lorenzo/pinky ^1.0.5 -&gt; satisfiable by lorenzo/pinky[1.1.0].

To enable extensions, verify that they are enabled in your .ini files:
    - /nix/store/zc1v3c5sqbm9kazc0h9rzp17w4ihw2ih-php-with-extensions-8.4.16/lib/php.ini
You can also run `php --ini` in a terminal to see which files are used by PHP in CLI mode.
Alternatively, you can run Composer with `--ignore-platform-req=ext-xsl` to temporarily ignore these required extensions.</pre>

movim
<pre>Running phase: composerInstallConfigureHook
Setting COMPOSER_ROOT_VERSION to 0.32.1
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: composerInstallBuildHook
Setting some required environment variables for Composer...
Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - Root composer.json requires PHP extension ext-imagick * but it is missing from your system. Install or enable PHP&#x27;s imagick extension.

To enable extensions, verify that they are enabled in your .ini files:
    - /nix/store/zc1v3c5sqbm9kazc0h9rzp17w4ihw2ih-php-with-extensions-8.4.16/lib/php.ini
You can also run `php --ini` in a terminal to see which files are used by PHP in CLI mode.
Alternatively, you can run Composer with `--ignore-platform-req=ext-imagick` to temporarily ignore these required extensions.</pre>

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

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- firefly-iii
- kimai
- movim
- php82Packages.php-codesniffer
- php83Packages.php-codesniffer
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)

  :white_check_mark: 74 packages built:

- adminer
- agorakit
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- grocy
- laravel
- librenms
- n98-magerun2
- paratest
- part-db
- pdepend
- pest
- phel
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
- roave-backward-compatibility-check
- robo
- snipe-it
- vimPlugins.phpactor

---

Error logs: `aarch64-linux`

firefly-iii
<pre>Aborting git mirror sync of https://github.com/phpstan/phpstan-deprecation-rules.git as network is disabled
  - Downloading phpstan/phpstan-strict-rules (2.0.7)
    Failed to download phpstan/phpstan-strict-rules from dist: Network disabled, request canceled: https://api.github.com/repos/phpstan/phpstan-strict-rules/zipball/d6211c46213d4181054b3d77b10a5c5cb0d59538
    Now trying to download from source
  - Syncing phpstan/phpstan-strict-rules (2.0.7) into cache
Aborting git mirror sync of https://github.com/phpstan/phpstan-strict-rules.git as network is disabled
  - Downloading thecodingmachine/phpstan-safe-rule (v1.4.3)
    Failed to download thecodingmachine/phpstan-safe-rule from dist: Network disabled, request canceled: https://api.github.com/repos/thecodingmachine/phpstan-safe-rule/zipball/5c804889253ce9498ef185e108e9f94b6023208e
    Now trying to download from source
  - Syncing thecodingmachine/phpstan-safe-rule (v1.4.3) into cache
Aborting git mirror sync of https://github.com/thecodingmachine/phpstan-safe-rule.git as network is disabled

In HttpDownloader.php line 329:

  Network disabled, request canceled: https://api.github.com/repos/phpstan/ph
  pstan/zipball/9e800e6bee7d5bd02784d4c6069b48032d16224f

install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [&lt;packages&gt;...]
</pre>

kimai
<pre>Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - Root composer.json requires PHP extension ext-xsl * but it is missing from your system. Install or enable PHP&#x27;s xsl extension.
  Problem 2
    - lorenzo/pinky is locked to version 1.1.0 and an update of this package was not requested.
    - lorenzo/pinky 1.1.0 requires ext-xsl * -&gt; it is missing from your system. Install or enable PHP&#x27;s xsl extension.
  Problem 3
    - twig/inky-extra is locked to version v3.22.0 and an update of this package was not requested.
    - lorenzo/pinky 1.1.0 requires ext-xsl * -&gt; it is missing from your system. Install or enable PHP&#x27;s xsl extension.
    - twig/inky-extra v3.22.0 requires lorenzo/pinky ^1.0.5 -&gt; satisfiable by lorenzo/pinky[1.1.0].

To enable extensions, verify that they are enabled in your .ini files:
    - /nix/store/3bv66a3i6ccpmcxvs5in0vxkwfsj5nlr-php-with-extensions-8.4.16/lib/php.ini
You can also run `php --ini` in a terminal to see which files are used by PHP in CLI mode.
Alternatively, you can run Composer with `--ignore-platform-req=ext-xsl` to temporarily ignore these required extensions.</pre>

movim
<pre>Running phase: composerInstallConfigureHook
Setting COMPOSER_ROOT_VERSION to 0.32.1
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: composerInstallBuildHook
Setting some required environment variables for Composer...
Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - Root composer.json requires PHP extension ext-imagick * but it is missing from your system. Install or enable PHP&#x27;s imagick extension.

To enable extensions, verify that they are enabled in your .ini files:
    - /nix/store/3bv66a3i6ccpmcxvs5in0vxkwfsj5nlr-php-with-extensions-8.4.16/lib/php.ini
You can also run `php --ini` in a terminal to see which files are used by PHP in CLI mode.
Alternatively, you can run Composer with `--ignore-platform-req=ext-imagick` to temporarily ignore these required extensions.</pre>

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

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- kimai
- movim
- php82Packages.php-codesniffer
- php83Packages.php-codesniffer
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)

  :white_check_mark: 72 packages built:

- adminer
- agorakit
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- grocy
- laravel
- n98-magerun2
- paratest
- pdepend
- pest
- phel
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
- roave-backward-compatibility-check
- robo
- snipe-it
- vimPlugins.phpactor

---

Error logs: `x86_64-darwin`

kimai
<pre>Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - Root composer.json requires PHP extension ext-xsl * but it is missing from your system. Install or enable PHP&#x27;s xsl extension.
  Problem 2
    - lorenzo/pinky is locked to version 1.1.0 and an update of this package was not requested.
    - lorenzo/pinky 1.1.0 requires ext-xsl * -&gt; it is missing from your system. Install or enable PHP&#x27;s xsl extension.
  Problem 3
    - twig/inky-extra is locked to version v3.22.0 and an update of this package was not requested.
    - lorenzo/pinky 1.1.0 requires ext-xsl * -&gt; it is missing from your system. Install or enable PHP&#x27;s xsl extension.
    - twig/inky-extra v3.22.0 requires lorenzo/pinky ^1.0.5 -&gt; satisfiable by lorenzo/pinky[1.1.0].

To enable extensions, verify that they are enabled in your .ini files:
    - /nix/store/f8p067vigk85q5hfxwzq4nymzdvjljy0-php-with-extensions-8.4.16/lib/php.ini
You can also run `php --ini` in a terminal to see which files are used by PHP in CLI mode.
Alternatively, you can run Composer with `--ignore-platform-req=ext-xsl` to temporarily ignore these required extensions.</pre>

movim
<pre>Running phase: composerInstallConfigureHook
Setting COMPOSER_ROOT_VERSION to 0.32.1
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: composerInstallBuildHook
Setting some required environment variables for Composer...
Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - Root composer.json requires PHP extension ext-imagick * but it is missing from your system. Install or enable PHP&#x27;s imagick extension.

To enable extensions, verify that they are enabled in your .ini files:
    - /nix/store/f8p067vigk85q5hfxwzq4nymzdvjljy0-php-with-extensions-8.4.16/lib/php.ini
You can also run `php --ini` in a terminal to see which files are used by PHP in CLI mode.
Alternatively, you can run Composer with `--ignore-platform-req=ext-imagick` to temporarily ignore these required extensions.</pre>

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
Cannot create cache directory /homeless-shelter/Library/Caches/composer/repo/https---repo.packagist.org/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.

In HttpDownloader.php line 329:

  Network disabled, request canceled: https://repo.packagist.org/packages.jso
  n

install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [&lt;packages&gt;...]
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- kimai
- movim
- php82Packages.php-codesniffer
- php83Packages.php-codesniffer
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)

  :white_check_mark: 72 packages built:

- adminer
- agorakit
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- grocy
- laravel
- n98-magerun2
- paratest
- pdepend
- pest
- phel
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
- roave-backward-compatibility-check
- robo
- snipe-it
- vimPlugins.phpactor

---

Error logs: `aarch64-darwin`

kimai
<pre>Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - Root composer.json requires PHP extension ext-xsl * but it is missing from your system. Install or enable PHP&#x27;s xsl extension.
  Problem 2
    - lorenzo/pinky is locked to version 1.1.0 and an update of this package was not requested.
    - lorenzo/pinky 1.1.0 requires ext-xsl * -&gt; it is missing from your system. Install or enable PHP&#x27;s xsl extension.
  Problem 3
    - twig/inky-extra is locked to version v3.22.0 and an update of this package was not requested.
    - lorenzo/pinky 1.1.0 requires ext-xsl * -&gt; it is missing from your system. Install or enable PHP&#x27;s xsl extension.
    - twig/inky-extra v3.22.0 requires lorenzo/pinky ^1.0.5 -&gt; satisfiable by lorenzo/pinky[1.1.0].

To enable extensions, verify that they are enabled in your .ini files:
    - /nix/store/vcc1qgjma41h0gxsjjajiz1zgk3x7azf-php-with-extensions-8.4.16/lib/php.ini
You can also run `php --ini` in a terminal to see which files are used by PHP in CLI mode.
Alternatively, you can run Composer with `--ignore-platform-req=ext-xsl` to temporarily ignore these required extensions.</pre>

movim
<pre>Setting COMPOSER_ROOT_VERSION to 0.32.1
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: composerInstallBuildHook
Setting some required environment variables for Composer...
Cannot create cache directory /homeless-shelter/Library/Caches/composer/files/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.
Restoring Composer vendor directory to &#x27;vendor&#x27;...
Generating optimized autoloader and restoring &#x27;bin&#x27; directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Your lock file does not contain a compatible set of packages. Please run composer update.

  Problem 1
    - Root composer.json requires PHP extension ext-imagick * but it is missing from your system. Install or enable PHP&#x27;s imagick extension.

To enable extensions, verify that they are enabled in your .ini files:
    - /nix/store/vcc1qgjma41h0gxsjjajiz1zgk3x7azf-php-with-extensions-8.4.16/lib/php.ini
You can also run `php --ini` in a terminal to see which files are used by PHP in CLI mode.
Alternatively, you can run Composer with `--ignore-platform-req=ext-imagick` to temporarily ignore these required extensions.</pre>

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
Cannot create cache directory /homeless-shelter/Library/Caches/composer/repo/https---repo.packagist.org/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.

In HttpDownloader.php line 329:

  Network disabled, request canceled: https://repo.packagist.org/packages.jso
  n

install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [&lt;packages&gt;...]
</pre>
