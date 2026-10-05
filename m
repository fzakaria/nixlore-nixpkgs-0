From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable strictDeps and __structuredAttrs
Date: Mon, 05 Oct 2026 11:10:02 +0000
Message-ID: <570443.c5993247852@nixpkgs.nixlore.dev>
In-Reply-To: <570443@nixpkgs.nixlore.dev>
References: <570443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570443#issuecomment-5993247852
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#570443](https://github.com/NixOS/nixpkgs/pull/570443)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 570443`
Commit: [`712b2179cf908511d078257c7a790f1303c4d62d`](https://github.com/NixOS/nixpkgs/commit/712b2179cf908511d078257c7a790f1303c4d62d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/712b2179cf908511d078257c7a790f1303c4d62d..pull/570443/head))
Merge: [`6b515911c31dad1a7f87db9c97779cf65d52fa57`](https://github.com/NixOS/nixpkgs/commit/6b515911c31dad1a7f87db9c97779cf65d52fa57)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/37288031978

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 2 packages failed to build:

- reaper-reapack-extension
- reaper-sws-extension

  :white_check_mark: 135 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php, php84)
- arcanist
- baikal
- bellepoule
- bookstack
- civicrm
- composer-require-checker
- cv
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
- pulseeffects-legacy
- roave-backward-compatibility-check
- robo
- rss-bridge-cli
- sculpin
- signaturepdf
- snipe-it
- speedtest-tracker
- strichliste
- terminus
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

reaper-reapack-extension
<pre>/build/source/src/browser.cpp:72:25: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
   72 |   m_list-&gt;onActivate &gt;&gt; [=] { aboutPackage(m_list-&gt;itemUnderMouse()); };
      |                         ^
/build/source/src/browser.cpp:72:25: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
/build/source/src/archive_tasks.cpp: In lambda function:
/build/source/src/archive_tasks.cpp:85:27: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
   85 |     job-&gt;onFinishAsync &gt;&gt; [=] {
      |                           ^
/build/source/src/archive_tasks.cpp:85:27: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
/build/source/src/browser.cpp: In lambda function:
/build/source/src/browser.cpp:459:21: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
  459 |     tx-&gt;onFinish &gt;&gt; [=] {
      |                     ^
/build/source/src/browser.cpp:459:21: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
cc1plus: all warnings being treated as errors
make[2]: *** [src/CMakeFiles/reapack.dir/build.make:186: src/CMakeFiles/reapack.dir/archive_tasks.cpp.o] Error 1
cc1plus: all warnings being treated as errors
make[2]: *** [src/CMakeFiles/reapack.dir/build.make:200: src/CMakeFiles/reapack.dir/browser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:340: src/CMakeFiles/reapack.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

reaper-sws-extension
<pre>/build/source/Breeder/BR_ContextualToolbars.cpp:161:1: error: could not convert &#x27;{49, ContextAction::MIDI, 42782, 42750}&#x27; from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;const ContextAction&#x27;
  161 | };
      | ^
      | |
      | &lt;brace-enclosed initializer list&gt;
/build/source/Breeder/BR_ContextualToolbars.cpp:161:1: error: could not convert &#x27;{50, ContextAction::MIDI, 42783, 42751}&#x27; from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;const ContextAction&#x27;
  161 | };
      | ^
      | |
      | &lt;brace-enclosed initializer list&gt;
/build/source/Breeder/BR_ContextualToolbars.cpp:161:1: error: could not convert &#x27;{51, ContextAction::MIDI, 42784, 42752}&#x27; from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;const ContextAction&#x27;
  161 | };
      | ^
      | |
      | &lt;brace-enclosed initializer list&gt;
[ 54%] Building CXX object CMakeFiles/sws.dir/Breeder/BR_Loudness.cpp.o
make[2]: *** [CMakeFiles/sws.dir/build.make:303: CMakeFiles/sws.dir/Breeder/BR_ContextualToolbars.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:716: CMakeFiles/sws.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :x: 2 packages failed to build:

- reaper-reapack-extension
- reaper-sws-extension

  :white_check_mark: 135 packages built:

- adminer
- adminerevo
- adminneo
- agorakit
- php (apacheHttpdPackages.php, php84)
- arcanist
- baikal
- bellepoule
- bookstack
- civicrm
- composer-require-checker
- cv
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
- pulseeffects-legacy
- roave-backward-compatibility-check
- robo
- rss-bridge-cli
- sculpin
- signaturepdf
- snipe-it
- speedtest-tracker
- strichliste
- terminus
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

reaper-reapack-extension
<pre>/build/source/src/archive_tasks.cpp:85:27: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
   85 |     job-&gt;onFinishAsync &gt;&gt; [=] {
      |                           ^
/build/source/src/archive_tasks.cpp:85:27: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
cc1plus: all warnings being treated as errors
make[2]: *** [src/CMakeFiles/reapack.dir/build.make:186: src/CMakeFiles/reapack.dir/archive_tasks.cpp.o] Error 1
/build/source/src/browser.cpp: In lambda function:
/build/source/src/browser.cpp:72:25: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
   72 |   m_list-&gt;onActivate &gt;&gt; [=] { aboutPackage(m_list-&gt;itemUnderMouse()); };
      |                         ^
/build/source/src/browser.cpp:72:25: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
/build/source/src/browser.cpp: In lambda function:
/build/source/src/browser.cpp:459:21: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
  459 |     tx-&gt;onFinish &gt;&gt; [=] {
      |                     ^
/build/source/src/browser.cpp:459:21: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
cc1plus: all warnings being treated as errors
make[2]: *** [src/CMakeFiles/reapack.dir/build.make:200: src/CMakeFiles/reapack.dir/browser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:340: src/CMakeFiles/reapack.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

reaper-sws-extension
<pre>      | |
      | &lt;brace-enclosed initializer list&gt;
[ 54%] Building CXX object CMakeFiles/sws.dir/Breeder/BR_Loudness.cpp.o
make[2]: *** [CMakeFiles/sws.dir/build.make:303: CMakeFiles/sws.dir/Breeder/BR_ContextualToolbars.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/stl_algobase.h:63,
                 from /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/specfun.h:44,
                 from /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/cmath:3913,
                 from /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/math.h:36,
                 from /build/source/stdafx.h:48,
                 from /build/source/Breeder/BR_Envelope.cpp:28:
/nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/stl_pair.h: In instantiation of &#x27;constexpr std::pair&lt;typename std::__strip_reference_wrapper&lt;typename std::decay&lt;_Tp&gt;::type&gt;::__type, typename std::__strip_reference_wrapper&lt;typename std::decay&lt;_Tp2&gt;::type&gt;::__type&gt; std::make_pair(_T1&amp;&amp;, _T2&amp;&amp;) [with _T1 = double&amp;; _T2 = double; typename __strip_reference_wrapper&lt;typename decay&lt;_Tp&gt;::type&gt;::__type = double; typename decay&lt;_Tp&gt;::type = double; typename __strip_reference_wrapper&lt;typename decay&lt;_Tp2&gt;::type&gt;::__type = double; typename decay&lt;_Tp2&gt;::type = double]&#x27;:
/build/source/Breeder/BR_Envelope.cpp:343:39:   required from here
  343 |                                         savedGridDivs.push_back(make_pair(prevGridDivPos, TimeMap_timeToQN_abs(NULL, prevGridDivPos)));
      |                                                                 ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/stl_pair.h:1169:5: note: parameter passing for argument of type &#x27;std::pair&lt;double, double&gt;&#x27; when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
 1169 |     make_pair(_T1&amp;&amp; __x, _T2&amp;&amp; __y)
      |     ^~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:716: CMakeFiles/sws.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages blacklisted:

- tests.php.overrideAttrs-preserves-enabled-extensions
- tests.php.withExtensions-enables-previously-disabled-extensions

  :white_check_mark: 119 packages built:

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
- rss-bridge-cli
- sculpin
- signaturepdf
- strichliste
- terminus
- vimPlugins.phpactor
- wapiti
- wapiti.dist
- wordpressPackages.languages.de_DE
- wordpressPackages.languages.fr_FR
- wordpressPackages.languages.ro_RO
- wordpressPackages.languages.ru_RU
- wp-cli
