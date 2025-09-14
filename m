From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: 0.8.0 -> 0.8.1
Date: Sun, 14 Sep 2025 02:59:07 +0000
Message-ID: <435108.c3289131700@nixpkgs.nixlore.dev>
In-Reply-To: <435108@nixpkgs.nixlore.dev>
References: <435108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435108#issuecomment-3289131700
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435108`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/17702438940

---
### `x86_64-linux`

  :fast_forward: 21 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.colmena
- lixPackageSets.lix_2_90.lix
- lixPackageSets.lix_2_90.nix-direnv
- lixPackageSets.lix_2_90.nix-eval-jobs
- lixPackageSets.lix_2_90.nix-fast-build
- lixPackageSets.lix_2_90.nixpkgs-review
- lixPackageSets.lix_2_91.colmena
- lixPackageSets.lix_2_91.lix
- lixPackageSets.lix_2_91.nix-direnv
- lixPackageSets.lix_2_91.nix-eval-jobs
- lixPackageSets.lix_2_91.nix-fast-build
- lixPackageSets.lix_2_91.nixpkgs-review
- lixPackageSets.lix_2_92.colmena
- lixPackageSets.lix_2_92.lix
- lixPackageSets.lix_2_92.nix-direnv
- lixPackageSets.lix_2_92.nix-eval-jobs
- lixPackageSets.lix_2_92.nix-fast-build
- lixPackageSets.lix_2_92.nixpkgs-review
- nixVersions.nix_2_24
- nuget-to-nix
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 29 packages failed to build:

- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_93.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.latest.lix.debug, lixPackageSets.lix_2_93.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_93.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.latest.lix.devdoc, lixPackageSets.lix_2_93.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.latest.lix.doc, lixPackageSets.lix_2_93.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.latest.lix.man, lixPackageSets.lix_2_93.lix.man, lixPackageSets.stable.lix.man)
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
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_93.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_93.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_93.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_93.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_93.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_93.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_93.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixStatic
- lixStatic.dev
- tests.devShellTools.nixos

  :white_check_mark: 191 packages built:

- appvm
- attic-client
- boca
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc)
- chirpstack-concentratord
- colmena
- comma
- common-updater-scripts
- cpu-x
- crate2nix
- crush
- devenv
- disko
- dub-to-nix
- dydisnix
- freac
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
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
- kcl
- libcpuid
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdwatch
- mlv-app
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_28, nixVersions.stable)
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
- nix.debug (nixVersions.nix_2_28.debug, nixVersions.stable.debug)
- nix.dev (nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest
- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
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
- node2nix
- npins
- nps
- nuget-to-json
- nurl
- nvfetcher
- omnix
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- smooth
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

---

Error logs: `x86_64-linux`

lix
<pre>165/167 lix:installcheck / functional-plugins                                          OK               1.35s
[166-167/167] 🌗 lix:installcheck / functional2                                                         0/300s
[166-167/167] 🌘 lix:installcheck / repl-characterization-tests                                         1/ 30s
[166-167/167] 🌑 lix:installcheck / functional2                                                         2/300s
[166-167/167] 🌒 lix:installcheck / repl-characterization-tests                                         3/ 30s
166/167 lix:installcheck / repl-characterization-tests                                 OK               4.14s
[167/167] 🌓 lix:installcheck / functional2                                                             3/300s
[167/167] 🌔 lix:installcheck / functional2                                                             4/300s
[167/167] 🌕 lix:installcheck / functional2                                                             5/300s
[167/167] 🌖 lix:installcheck / functional2                                                             6/300s
[167/167] 🌗 lix:installcheck / functional2                                                             7/300s
[167/167] 🌘 lix:installcheck / functional2                                                             8/300s
[167/167] 🌑 lix:installcheck / functional2                                                             9/300s
167/167 lix:installcheck / functional2                                                 OK              10.05s

Ok:                151
Fail:              12
Skipped:           4

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.git.lix
<pre>[146/146] 🌕 lix:installcheck / functional2                                                         37/300s
[146/146] 🌖 lix:installcheck / functional2                                                         38/300s
[146/146] 🌗 lix:installcheck / functional2                                                         39/300s
[146/146] 🌘 lix:installcheck / functional2                                                         40/300s
[146/146] 🌑 lix:installcheck / functional2                                                         41/300s
[146/146] 🌒 lix:installcheck / functional2                                                         42/300s
[146/146] 🌓 lix:installcheck / functional2                                                         43/300s
[146/146] 🌔 lix:installcheck / functional2                                                         44/300s
[146/146] 🌕 lix:installcheck / functional2                                                         45/300s
[146/146] 🌖 lix:installcheck / functional2                                                         46/300s
[146/146] 🌗 lix:installcheck / functional2                                                         47/300s
[146/146] 🌘 lix:installcheck / functional2                                                         48/300s
[146/146] 🌑 lix:installcheck / functional2                                                         49/300s
146/146 lix:installcheck / functional2                                              OK              50.17s

Ok:                131
Fail:              13
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

lixStatic
<pre>[164-166/166] 🌘 lix:installcheck / functional2                                                         0/300s
[164-166/166] 🌑 lix:installcheck / repl-characterization-tests                                         1/ 30s
164/166 lix:installcheck / functional-regression-reference-checks                      OK               2.03s
[165-166/166] 🌒 lix:installcheck / repl-characterization-tests                                         1/ 30s
[165-166/166] 🌓 lix:installcheck / functional2                                                         2/300s
165/166 lix:installcheck / repl-characterization-tests                                 OK               2.81s
[166/166] 🌔 lix:installcheck / functional2                                                             2/300s
[166/166] 🌕 lix:installcheck / functional2                                                             3/300s
[166/166] 🌖 lix:installcheck / functional2                                                             4/300s
[166/166] 🌗 lix:installcheck / functional2                                                             5/300s
[166/166] 🌘 lix:installcheck / functional2                                                             6/300s
[166/166] 🌑 lix:installcheck / functional2                                                             7/300s
[166/166] 🌒 lix:installcheck / functional2                                                             8/300s
166/166 lix:installcheck / functional2                                                 OK               8.95s

Ok:                150
Fail:              12
Skipped:           4

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

tests.devShellTools.nixos
<pre>docker # Adding manifests...
docker # Done.
docker # [  754.454822] dockerd[873]: time=&quot;2025-09-14T02:54:02.569650388Z&quot; level=info msg=&quot;Layer sha256:ceaac85cb0837ebe01ba634c9d6a06f9f876e012b3ea61535336d56937edeec2 cleaned up&quot;
docker # [  754.488901] dockerd[873]: time=&quot;2025-09-14T02:54:02.605566684Z&quot; level=info msg=&quot;Layer sha256:263c5a91d76cbe06ff38b36fa34afbafb8be02f8694a3d1c35a213c96abd1e94 cleaned up&quot;
docker # [  754.512186] dockerd[873]: time=&quot;2025-09-14T02:54:02.628411487Z&quot; level=info msg=&quot;Layer sha256:8dae808e589e787d98ff31a8f224aeb465ffb8461b062f9de79d930abb308b47 cleaned up&quot;
docker # [  754.533957] dockerd[873]: time=&quot;2025-09-14T02:54:02.650571845Z&quot; level=info msg=&quot;Layer sha256:2a44d47985b76bb6efb11a4b858967cefff20e246cae5b06d5b7eca11e78fe30 cleaned up&quot;
docker # [  754.544161] dockerd[873]: time=&quot;2025-09-14T02:54:02.660134793Z&quot; level=info msg=&quot;Layer sha256:2806b059b19eda00ba02bbe284c246777808c6865a8fb4811943238fb9372d30 cleaned up&quot;
docker # write /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)</pre>
