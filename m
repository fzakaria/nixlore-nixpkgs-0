From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mdbook: 0.4.52 -> 0.5.1
Date: Thu, 18 Dec 2025 01:15:34 +0000
Message-ID: <467009.c3667873031@nixpkgs.nixlore.dev>
In-Reply-To: <467009@nixpkgs.nixlore.dev>
References: <467009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467009#issuecomment-3667873031
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467009 --additional-package nixVersions.nix_2_28.tests --additional-package nixVersions.nix_2_31.tests --additional-package nixVersions.nix_2_32.tests --additional-package nixVersions.nix_2_29.tests --additional-package nixVersions.nix_2_30.tests`
Commit: `0768ca2fd9b01eafe30ffff9b066b24db4083f55`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 15 packages failed to build:

- engage
- engage.doc
- evil-helix
- helix
- helix.doc
- mdbook-cmdrun
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixVersions.nix_2_28.tests.upgrade (nixVersions.nix_2_29.tests.upgrade, nixVersions.nix_2_30.tests.upgrade, nixVersions.nix_2_31.tests.upgrade, nixVersions.nix_2_32.tests.upgrade)
- nixVersions.nix_2_29.tests.srcVersion
- nixVersions.nix_2_30.tests.srcVersion
- nixVersions.nix_2_31.tests.srcVersion
- nixVersions.nix_2_32.tests.srcVersion

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 412 packages built:

- aba
- appvm
- attic-client
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin)
- catppuccin-cursors
- catppuccin-cursors.frappeBlue
- catppuccin-cursors.frappeDark
- catppuccin-cursors.frappeFlamingo
- catppuccin-cursors.frappeGreen
- catppuccin-cursors.frappeLavender
- catppuccin-cursors.frappeLight
- catppuccin-cursors.frappeMaroon
- catppuccin-cursors.frappeMauve
- catppuccin-cursors.frappePeach
- catppuccin-cursors.frappePink
- catppuccin-cursors.frappeRed
- catppuccin-cursors.frappeRosewater
- catppuccin-cursors.frappeSapphire
- catppuccin-cursors.frappeSky
- catppuccin-cursors.frappeTeal
- catppuccin-cursors.frappeYellow
- catppuccin-cursors.latteBlue
- catppuccin-cursors.latteDark
- catppuccin-cursors.latteFlamingo
- catppuccin-cursors.latteGreen
- catppuccin-cursors.latteLavender
- catppuccin-cursors.latteLight
- catppuccin-cursors.latteMaroon
- catppuccin-cursors.latteMauve
- catppuccin-cursors.lattePeach
- catppuccin-cursors.lattePink
- catppuccin-cursors.latteRed
- catppuccin-cursors.latteRosewater
- catppuccin-cursors.latteSapphire
- catppuccin-cursors.latteSky
- catppuccin-cursors.latteTeal
- catppuccin-cursors.latteYellow
- catppuccin-cursors.macchiatoBlue
- catppuccin-cursors.macchiatoDark
- catppuccin-cursors.macchiatoFlamingo
- catppuccin-cursors.macchiatoGreen
- catppuccin-cursors.macchiatoLavender
- catppuccin-cursors.macchiatoLight
- catppuccin-cursors.macchiatoMaroon
- catppuccin-cursors.macchiatoMauve
- catppuccin-cursors.macchiatoPeach
- catppuccin-cursors.macchiatoPink
- catppuccin-cursors.macchiatoRed
- catppuccin-cursors.macchiatoRosewater
- catppuccin-cursors.macchiatoSapphire
- catppuccin-cursors.macchiatoSky
- catppuccin-cursors.macchiatoTeal
- catppuccin-cursors.macchiatoYellow
- catppuccin-cursors.mochaBlue
- catppuccin-cursors.mochaDark
- catppuccin-cursors.mochaFlamingo
- catppuccin-cursors.mochaGreen
- catppuccin-cursors.mochaLavender
- catppuccin-cursors.mochaLight
- catppuccin-cursors.mochaMaroon
- catppuccin-cursors.mochaMauve
- catppuccin-cursors.mochaPeach
- catppuccin-cursors.mochaPink
- catppuccin-cursors.mochaRed
- catppuccin-cursors.mochaRosewater
- catppuccin-cursors.mochaSapphire
- catppuccin-cursors.mochaSky
- catppuccin-cursors.mochaTeal
- catppuccin-cursors.mochaYellow
- catppuccin-sddm
- celeste
- chirpstack-concentratord
- colmena
- comma
- common-updater-scripts
- corto
- cosmic-applets
- cosmic-applibrary
- cosmic-bg
- cosmic-comp
- cosmic-comp.debug
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-store
- cosmic-term
- cosmic-workspaces-epoch
- cosmic-workspaces-epoch.debug
- crate2nix
- crush
- devenv
- dhall-nix
- dhall-nixpkgs
- disko
- dogdns
- dogdns.man
- dub-to-nix
- dydisnix
- examine
- find-billy
- forecast
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.dhall-nix
- haskellPackages.dhall-nix.doc
- haskellPackages.dhall-nixpkgs
- haskellPackages.dhall-nixpkgs.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.hnix
- haskellPackages.hnix.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hercules-ci-agent
- home-manager
- hydra
- hydra.doc
- just
- just.doc
- just.man
- kabeljau
- kcl
- libcosmicAppHook
- libnixxml
- lix (lixPackageSets.lix_2_93.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.lix_2_93.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.lix_2_93.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_93.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_93.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_93.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_94.lix)
- lixPackageSets.latest.lix.debug (lixPackageSets.lix_2_94.lix.debug)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_94.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_94.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_94.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_94.lix.man)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_93.colmena)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_93.nix-direnv)
- lixPackageSets.stable.nix-eval-jobs (lixPackageSets.lix_2_93.nix-eval-jobs)
- lixPackageSets.stable.nix-fast-build (lixPackageSets.lix_2_93.nix-fast-build)
- lixPackageSets.stable.nix-fast-build.dist (lixPackageSets.lix_2_93.nix-fast-build.dist)
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_93.nix-init)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist)
- lixStatic
- lixStatic.dev
- localtunnel
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdbook
- mdwatch
- meshlab
- mlv-app
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_31, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-eval-jobs.dev
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-heuristic-gc
- nix-heuristic-gc.dist
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve
- nix-serve-ng
- nix-template
- nix-unit
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_31.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_31.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_31.man, nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_32)
- nixVersions.latest.dev (nixVersions.nix_2_32.dev)
- nixVersions.latest.doc (nixVersions.nix_2_32.doc)
- nixVersions.latest.man (nixVersions.nix_2_32.man)
- nixVersions.nix_2_28
- nixVersions.nix_2_28.debug
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
- nixVersions.nix_2_28.tests.misc (nixVersions.nix_2_29.tests.misc, nixVersions.nix_2_30.tests.misc, nixVersions.nix_2_31.tests.misc, nixVersions.nix_2_32.tests.misc)
- nixVersions.nix_2_28.tests.nixi686
- nixVersions.nix_2_28.tests.nixi686.debug
- nixVersions.nix_2_28.tests.nixi686.dev
- nixVersions.nix_2_28.tests.nixi686.doc
- nixVersions.nix_2_28.tests.nixi686.man
- nixVersions.nix_2_28.tests.nixpkgs-lib
- nixVersions.nix_2_28.tests.simpleUefiSystemdBoot (nixVersions.nix_2_29.tests.simpleUefiSystemdBoot, nixVersions.nix_2_30.tests.simpleUefiSystemdBoot, nixVersions.nix_2_31.tests.simpleUefiSystemdBoot, nixVersions.nix_2_32.tests.simpleUefiSystemdBoot)
- nixVersions.nix_2_28.tests.srcVersion
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
- nixVersions.nix_2_29.tests.nixi686
- nixVersions.nix_2_29.tests.nixi686.dev
- nixVersions.nix_2_29.tests.nixi686.doc
- nixVersions.nix_2_29.tests.nixi686.man
- nixVersions.nix_2_29.tests.nixpkgs-lib
- nixVersions.nix_2_29.tests.pkg-config
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixVersions.nix_2_30.tests.nixi686
- nixVersions.nix_2_30.tests.nixi686.dev
- nixVersions.nix_2_30.tests.nixi686.doc
- nixVersions.nix_2_30.tests.nixi686.man
- nixVersions.nix_2_30.tests.nixpkgs-lib
- nixVersions.nix_2_30.tests.pkg-config
- nixVersions.nix_2_31.tests.nixi686
- nixVersions.nix_2_31.tests.nixi686.dev
- nixVersions.nix_2_31.tests.nixi686.doc
- nixVersions.nix_2_31.tests.nixi686.man
- nixVersions.nix_2_31.tests.nixpkgs-lib
- nixVersions.nix_2_31.tests.pkg-config
- nixVersions.nix_2_32.tests.nixi686
- nixVersions.nix_2_32.tests.nixi686.dev
- nixVersions.nix_2_32.tests.nixi686.doc
- nixVersions.nix_2_32.tests.nixi686.man
- nixVersions.nix_2_32.tests.nixpkgs-lib
- nixVersions.nix_2_32.tests.pkg-config
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- nixseparatedebuginfod2
- nixt
- nixt.dev
- nixtract
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- oboete
- omnix
- onagre
- pop-launcher
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python312Packages.pymeshlab
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- quick-webapps
- ragenix
- rofi-games
- sbomnix
- sbomnix.dist
- ssh-openpgp-auth
- sshd-openpgp-auth
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- tasks
- terranix
- tests.devShellTools.nixos
- tests.dhall.generateDhallDirectoryPackage
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- turnon
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- xdg-desktop-portal-cosmic
- xdg-desktop-portal-cosmic.debug
- xosd-xft
- zon2nix

---

Error logs: `x86_64-linux`

engage
<pre>test try_nonexistent_both ... ok
test tasks_dependency_cycle_self_loop_dot ... ok
test serial_tasks ... ok
test try_nonexistent_group ... ok
test report_all_errors ... ok
test try_nonexistent_task ... ok

test result: ok. 37 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.24s

Finished cargoCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
ERROR Invalid configuration file
	Caused by: TOML parse error at line 3, column 1
  |
3 | multilingual = false
  | ^^^^^^^^^^^^
unknown field `multilingual`, expected one of `title`, `authors`, `description`, `src`, `language`, `text-direction`
</pre>

helix
<pre>   |               |
   |               the lifetime is elided here
   |
   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
   |
16 |     fn format(&amp;self, data: &amp;Self::Data) -&gt; Row&lt;&#x27;_&gt;;
   |                                               ++++

warning: `helix-term` (lib) generated 5 warnings (run `cargo fix --lib -p helix-term` to apply 5 suggestions)
    Finished `release` profile [optimized] target(s) in 1m 45s
 INFO Book building has started
 INFO Running the html backend
 WARN unclosed HTML tag `&lt;n&gt;` found in `commands.md` while exiting TableCell
HTML tags must be closed before exiting a markdown element.
 WARN unclosed HTML tag `&lt;n&gt;` found in `commands.md` while exiting TableCell
HTML tags must be closed before exiting a markdown element.
ERROR Rendering failed
	Caused by: Error rendering &quot;index&quot; line 200, col 25: Helper not found previous
	Caused by: Helper not found previous</pre>

mdbook-cmdrun
<pre> right: 0
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- build_test_book stdout ----

thread &#x27;build_test_book&#x27; (3954) panicked at tests/book.rs:14:9:
mdbook build failed:  INFO Book building has started
ERROR The command `../../target/debug/mdbook-cmdrun` wasn&#x27;t found, is the `cmdrun` preprocessor installed? If you want to ignore this error when the `cmdrun` preprocessor is not installed, set `optional = true` in the `[preprocessor.cmdrun]` section of the book.toml configuration file.
ERROR Unable to run the preprocessor `cmdrun`
	Caused by: No such file or directory (os error 2)

failures:
    build_test_book
    build_test_book_with_dynamic_src

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.15s

error: test failed, to rerun pass `--test book`</pre>

nixVersions.nix_2_28.tests.upgrade
<pre>vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/985mv7hq66ar404sxfzzjgpkmixk444b-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/985mv7hq66ar404sxfzzjgpkmixk444b-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py&quot;, line 162, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/985mv7hq66ar404sxfzzjgpkmixk444b-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 246, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/985mv7hq66ar404sxfzzjgpkmixk444b-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 204, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 17, in &lt;module&gt;
Exception: Couldn&#x27;t find new version in output: nix (Nix) 2.32.4+1
</pre>

nixVersions.nix_2_29.tests.srcVersion
<pre>Version in nix nix expression: 2.29.2+1
Version in nix.src: 2.29.2
Version mismatch!</pre>

nixVersions.nix_2_30.tests.srcVersion
<pre>Version in nix nix expression: 2.30.3+1
Version in nix.src: 2.30.3
Version mismatch!</pre>

nixVersions.nix_2_31.tests.srcVersion
<pre>Version in nix nix expression: 2.31.2+2
Version in nix.src: 2.31.2
Version mismatch!</pre>

nixVersions.nix_2_32.tests.srcVersion
<pre>Version in nix nix expression: 2.32.4+1
Version in nix.src: 2.32.4
Version mismatch!</pre>
