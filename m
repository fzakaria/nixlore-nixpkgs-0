From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.bcmath: fix Darwin build by setting `-std=gnu17`
Date: Mon, 20 Apr 2026 01:12:53 +0000
Message-ID: <511497.c4277294555@nixpkgs.nixlore.dev>
In-Reply-To: <511497@nixpkgs.nixlore.dev>
References: <511497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511497#issuecomment-4277294555
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511497`
Commit: [`8622694e99efaf7837ca15473f27ee90fe042af8`](https://github.com/NixOS/nixpkgs/commit/8622694e99efaf7837ca15473f27ee90fe042af8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8622694e99efaf7837ca15473f27ee90fe042af8..pull/511497/head))
Merge: [`10920af82c8ee190235d4e7bde5617be0f09c845`](https://github.com/NixOS/nixpkgs/commit/10920af82c8ee190235d4e7bde5617be0f09c845)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/24637843804

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 1 package failed to build:

- pulseeffects-legacy

  :white_check_mark: 138 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php, php84)
- baikal
- bellepoule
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
- php82
- php82Extensions.bcmath
- php82Extensions.bcmath.dev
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
- php83Extensions.bcmath
- php83Extensions.bcmath.dev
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
- phpExtensions.bcmath (php84Extensions.bcmath)
- phpExtensions.bcmath.dev (php84Extensions.bcmath.dev)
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
- php85Extensions.bcmath
- php85Extensions.bcmath.dev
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
- robo
- signaturepdf
- snipe-it
- speedtest-tracker
- strichliste
- unit
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- windmill
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli

---

Error logs: `x86_64-linux`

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

  :fast_forward: 1 package blacklisted:

- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 1 package failed to build:

- pulseeffects-legacy

  :white_check_mark: 138 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php, php84)
- baikal
- bellepoule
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
- php82
- php82Extensions.bcmath
- php82Extensions.bcmath.dev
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
- php83Extensions.bcmath
- php83Extensions.bcmath.dev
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
- phpExtensions.bcmath (php84Extensions.bcmath)
- phpExtensions.bcmath.dev (php84Extensions.bcmath.dev)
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
- php85Extensions.bcmath
- php85Extensions.bcmath.dev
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
- robo
- signaturepdf
- snipe-it
- speedtest-tracker
- strichliste
- unit
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- windmill
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli

---

Error logs: `aarch64-linux`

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

  :fast_forward: 1 package blacklisted:

- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 115 packages failed to build:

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
- roave-backward-compatibility-check
- robo
- signaturepdf
- snipe-it
- strichliste
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli

  :white_check_mark: 8 packages built:

- php82Extensions.bcmath
- php82Extensions.bcmath.dev
- php83Extensions.bcmath
- php83Extensions.bcmath.dev
- phpExtensions.bcmath (php84Extensions.bcmath)
- phpExtensions.bcmath.dev (php84Extensions.bcmath.dev)
- php85Extensions.bcmath
- php85Extensions.bcmath.dev

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package blacklisted:

- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 115 packages failed to build:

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
- roave-backward-compatibility-check
- robo
- signaturepdf
- snipe-it
- strichliste
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli

  :white_check_mark: 8 packages built:

- php82Extensions.bcmath
- php82Extensions.bcmath.dev
- php83Extensions.bcmath
- php83Extensions.bcmath.dev
- phpExtensions.bcmath (php84Extensions.bcmath)
- phpExtensions.bcmath.dev (php84Extensions.bcmath.dev)
- php85Extensions.bcmath
- php85Extensions.bcmath.dev
