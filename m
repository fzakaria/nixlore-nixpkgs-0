From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: add `runShellCheck` argument
Date: Sat, 13 Dec 2025 17:43:24 +0000
Message-ID: <470445.c3649657854@nixpkgs.nixlore.dev>
In-Reply-To: <470445@nixpkgs.nixlore.dev>
References: <470445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470445#issuecomment-3649657854
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked on master; no regressions)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `e31cf844dd7c267970e4f42eb727b484a1a42b0d`

---
### `aarch64-linux`

  :fast_forward: 70 packages marked as broken and skipped:

- baikal
- haskellPackages.tensorflow
- haskellPackages.tensorflow-core-ops
- haskellPackages.tensorflow-core-ops.doc
- haskellPackages.tensorflow-logging
- haskellPackages.tensorflow-logging.doc
- haskellPackages.tensorflow-mnist
- haskellPackages.tensorflow-mnist.data
- haskellPackages.tensorflow-mnist.doc
- haskellPackages.tensorflow-ops
- haskellPackages.tensorflow-ops.doc
- haskellPackages.tensorflow.doc
- libtensorflow
- libtensorflow.python
- psysh
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.jaxlib-build
- python312Packages.jaxlib-build.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.tensorflow-build
- python312Packages.tensorflow-build.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.jaxlib-build
- python313Packages.jaxlib-build.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.oryx
- python313Packages.oryx.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- tensorflow-lite

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- envoy
- nzportable
- pomerium
- veridian

  :white_check_mark: 123 packages built:

- agorakit
- anytype
- anytype-heart
- apparmor-profiles
- apparmor-teardown
- apparmor-utils
- bant
- bazel
- bazel_8
- bonsai
- bookstack
- composer-require-checker
- davis
- deployer
- devmode
- drupal
- edido
- edopro
- engelsystem
- fcitx5-mozc
- fcitx5-mozc-ut
- firefly-iii
- firefly-iii-data-importer
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- flarum
- grocy
- hareHook
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- hareThirdParty.hare-png
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- haredo
- haredo.man
- haredoc
- haredoc.man
- himitsu
- ibus-engines.mozc
- ibus-engines.mozc-ut
- immichframe
- keen4
- kimai
- klipper-flash
- klipper-genconf
- kubo-fs-repo-migrations
- kubo-migrator
- laravel
- librenms
- linuxhw-edid-fetcher
- movim
- muvm
- n98-magerun2
- paratest
- part-db
- pdepend
- perf_data_converter
- pest
- phel
- php82Packages.box (php83Packages.box, php84Packages.box)
- php82Packages.castor
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php83Packages.castor
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- php84Packages.castor
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-cs-fixer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- protoc-gen-js
- roave-backward-compatibility-check
- robo
- snipe-it
- steamtinkerlaunch
- steamtinkerlaunch.steamcompattool
- swh
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.writeShellApplication
- treecat
- treecat.man
- tusc-sh
- verible
- vimPlugins.phpactor
- xrsh
