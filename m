From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-git: fix tag fetching and restore .git hash compatibility for `postCheckout` PR
Date: Wed, 24 Dec 2025 02:44:14 +0000
Message-ID: <473411.c3688471488@nixpkgs.nixlore.dev>
In-Reply-To: <473411@nixpkgs.nixlore.dev>
References: <473411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473411#issuecomment-3688471488
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473411`
Commit: [`d87c7638ebefcc808d36d104cd57abd153cb2c65`](https://github.com/NixOS/nixpkgs/commit/d87c7638ebefcc808d36d104cd57abd153cb2c65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d87c7638ebefcc808d36d104cd57abd153cb2c65..pull/473411/head))
Merge: [`9e7921ce23b1e4d02867b62e2be6f23ed2fa7607`](https://github.com/NixOS/nixpkgs/commit/9e7921ce23b1e4d02867b62e2be6f23ed2fa7607)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/20474959510

---
### `x86_64-linux`

  :white_check_mark: 92 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- meshlab
- mlv-app
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- prowlarr
- python312Packages.pymeshlab
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- radarr
- sonarr
- sus-compiler
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- xosd-xft
- yarn2nix

---
### `aarch64-linux`

  :white_check_mark: 89 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- meshlab
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- prowlarr
- python312Packages.pymeshlab
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- radarr
- sonarr
- sus-compiler
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- xosd-xft
- yarn2nix

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- radarr
- sonarr
- tests.testers.runCommand.bork

  :white_check_mark: 83 packages built:

- bundix
- cabal2nix
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- meshlab
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python312Packages.pymeshlab
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- sus-compiler
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- yarn2nix

---

Error logs: `x86_64-darwin`

radarr
<pre>        modules by path ./frontend/src/Styles/Variables/*.js 1.52 KiB 2 modules
      + 5 modules
    + 7 modules
  css modules 230 KiB 420 modules
webpack 5.95.0 compiled successfully in 224024 ms
✨  Done in 233.44s.
Finished dotnetBuildHook
buildPhase completed in 11 minutes 20 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-32473-2822629894/source-patched/_tests/net8.0/osx-x64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

sonarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 212 KiB 400 modules
webpack 5.95.0 compiled successfully in 419033 ms
✨  Done in 432.95s.
Finished dotnetBuildHook
buildPhase completed in 14 minutes 6 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-32473-2822629897/source-patched/_tests/net8.0/osx-x64/Sonarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

tests.testers.runCommand.bork
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don&#x27;t call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
&gt;               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;bork&#x27;, &#x27;download&#x27;, &#x27;gh:duckinator/emanate&#x27;, &#x27;v7.0.0&#x27;]&#x27; returned non-zero exit status 1.

/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/84s01mzl74vh69aphpl3rf...
============ 1 failed, 3 passed, 5 deselected in 101.03s (0:01:41) =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- radarr
- sonarr
- tests.testers.runCommand.bork

  :white_check_mark: 83 packages built:

- bundix
- cabal2nix
- corto
- crate2nix
- crush
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mdwatch
- meshlab
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python312Packages.pymeshlab
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pymeshlab
- sus-compiler
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- yarn2nix

---

Error logs: `aarch64-darwin`

radarr
<pre>        modules by path ./frontend/src/Styles/Variables/*.js 1.52 KiB 2 modules
      + 5 modules
    + 7 modules
  css modules 230 KiB 420 modules
webpack 5.95.0 compiled successfully in 171398 ms
✨  Done in 178.02s.
Finished dotnetBuildHook
buildPhase completed in 5 minutes 10 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-5041-732687960/source-patched/_tests/net8.0/osx-arm64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

sonarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 212 KiB 400 modules
webpack 5.95.0 compiled successfully in 122220 ms
✨  Done in 128.81s.
Finished dotnetBuildHook
buildPhase completed in 4 minutes 43 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/build/nix-5041-732687962/source-patched/_tests/net8.0/osx-arm64/Sonarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

tests.testers.runCommand.bork
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don&#x27;t call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
&gt;               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;bork&#x27;, &#x27;download&#x27;, &#x27;gh:duckinator/emanate&#x27;, &#x27;v7.0.0&#x27;]&#x27; returned non-zero exit status 1.

/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/xcjk9ill54kjk8mzgq6yyd...
================== 1 failed, 3 passed, 5 deselected in 50.05s ==================</pre>
