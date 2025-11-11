From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: pass down most custom arguments via `derivationArgs`
Date: Tue, 11 Nov 2025 13:50:05 +0000
Message-ID: <460420.c3517023635@nixpkgs.nixlore.dev>
In-Reply-To: <460420@nixpkgs.nixlore.dev>
References: <460420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460420#issuecomment-3517023635
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460420`
Commit: [`3204ef40923a38aabc2f013caf3d7897c65a9433`](https://github.com/NixOS/nixpkgs/commit/3204ef40923a38aabc2f013caf3d7897c65a9433) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3204ef40923a38aabc2f013caf3d7897c65a9433..pull/460420/head))
Merge: [`9521683c4157a9b6102697b0d6f8265157f4a803`](https://github.com/NixOS/nixpkgs/commit/9521683c4157a9b6102697b0d6f8265157f4a803)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/19243374498

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- envoy
- nzportable
- pomerium
- swh
- veridian

  :white_check_mark: 123 packages built:

- agorakit
- anytype
- anytype-heart
- apparmor-profiles
- apparmor-teardown
- apparmor-utils
- aws-workspaces
- bant
- bazel (bazel_7)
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
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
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
- phpPackages.box (php82Packages.box)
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
- phpPackages.castor (php84Packages.castor)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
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
- protoc-gen-js
- roave-backward-compatibility-check
- robo
- snipe-it
- steamtinkerlaunch
- steamtinkerlaunch.steamcompattool
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.writeShellApplication
- treecat
- treecat.man
- tusc-sh
- verible
- vimPlugins.phpactor
- winbox4
- xrsh

---

Error logs: `x86_64-linux`

veridian
<pre>
  --- stderr
  CMake Error at CMakeLists.txt:9 (find_package):
    Could not find a configuration file for package &quot;slang&quot; that is compatible
    with requested version &quot;7.0&quot;.

    The following configuration files were considered but not accepted:

      /nix/store/nhh2k3b575x1wc5ig2q3riydwyr7x9mv-sv-lang-9.1/lib/cmake/slang/slangConfig.cmake, version: 9.1.0

  thread &#x27;main&#x27; panicked at /build/veridian-0-unstable-2024-12-25-vendor/cmake-0.1.50/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
