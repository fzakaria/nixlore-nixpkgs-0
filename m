From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 09:24:44 +0000
Message-ID: <471851.c3669297806@nixpkgs.nixlore.dev>
In-Reply-To: <471851@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#issuecomment-3669297806
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471851`
Commit: [`13af71d89e2bf4ba541c9f980d6a6143701e80af`](https://github.com/NixOS/nixpkgs/commit/13af71d89e2bf4ba541c9f980d6a6143701e80af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13af71d89e2bf4ba541c9f980d6a6143701e80af..pull/471851/head))
Merge: [`8790994175e222cade2ec90ce94cd109cc92786f`](https://github.com/NixOS/nixpkgs/commit/8790994175e222cade2ec90ce94cd109cc92786f)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/20331707980

---
### `x86_64-linux`

  :white_check_mark: 67 packages built:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchPypiLegacy.fetchSimple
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
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.hunks
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-curlOpts
- tests.fetchurl.flag-appending-curlOptsList
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.hashedMirrors
- tests.fetchurl.header
- tests.fetchurl.no-skipPostFetch
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- tests.testers.runCommand.dns-resolution

---
### `aarch64-linux`

  :white_check_mark: 67 packages built:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchPypiLegacy.fetchSimple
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
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.hunks
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-curlOpts
- tests.fetchurl.flag-appending-curlOptsList
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.hashedMirrors
- tests.fetchurl.header
- tests.fetchurl.no-skipPostFetch
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- tests.testers.runCommand.dns-resolution

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchgit.simple
- tests.testers.runCommand.bork

  :white_check_mark: 64 packages built:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.collect-rev
- tests.fetchgit.describe-tag
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.hunks
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-curlOpts
- tests.fetchurl.flag-appending-curlOptsList
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.hashedMirrors
- tests.fetchurl.header
- tests.fetchurl.no-skipPostFetch
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash

---

Error logs: `x86_64-darwin`

tests.fetchFromGitHub.rootDir
<pre>Receiving objects:  78% (48/61)
Receiving objects:  80% (49/61)
Receiving objects:  81% (50/61)
Receiving objects:  83% (51/61)
Receiving objects:  85% (52/61)
Receiving objects:  86% (53/61)
Receiving objects:  88% (54/61)
Receiving objects:  90% (55/61)
Receiving objects:  91% (56/61)
Receiving objects:  93% (57/61)
Receiving objects:  95% (58/61)
Receiving objects:  96% (59/61)
Receiving objects:  98% (60/61)
Receiving objects: 100% (61/61)
Receiving objects: 100% (61/61), 23.94 KiB | 1.99 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -&gt; FETCH_HEAD
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Failed to connect to github.com port 443 after 19526 ms: Could not connect to server
fatal: could not fetch 004549fd2776d164c9f44bad6ea5217cffe98ac0 from promisor remote
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.sparseCheckout
<pre>Receiving objects:  78% (48/61)
Receiving objects:  80% (49/61)
Receiving objects:  81% (50/61)
Receiving objects:  83% (51/61)
Receiving objects:  85% (52/61)
Receiving objects:  86% (53/61)
Receiving objects:  88% (54/61)
Receiving objects:  90% (55/61)
Receiving objects:  91% (56/61)
Receiving objects:  93% (57/61)
Receiving objects:  95% (58/61)
Receiving objects:  96% (59/61)
Receiving objects:  98% (60/61)
Receiving objects: 100% (61/61)
Receiving objects: 100% (61/61), 23.94 KiB | 2.39 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -&gt; FETCH_HEAD
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Failed to connect to github.com port 443 after 75006 ms: Could not connect to server
fatal: could not fetch 2d1117f4bda6833507bdeadb2391886f98c34c6f from promisor remote
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchgit.simple
<pre>structuredAttrs is enabled
exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/q0qy8aj5h4wqwaz8n07z7dvfl8bya2ra-simple-nix-source-salted-bgpbysybz8l1
Initialized empty Git repository in /nix/store/q0qy8aj5h4wqwaz8n07z7dvfl8bya2ra-simple-nix-source-salted-bgpbysybz8l1/.git/
fatal: invalid refspec &#x27;+refs/tags/2.3.15^{}&#x27;
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Failed to connect to github.com port 443 after 19511 ms: Could not connect to server
ERROR: `git fetch&#x27; failed.
This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags&#x27; and without `--depth=1&#x27;...
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Failed to connect to github.com port 443 after 19548 ms: Could not connect to server
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.testers.runCommand.bork
<pre>                else:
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
ERROR bork/tests/test_repos.py::test_repo[ppb-mutant] - subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;clone&#x27;, &#x27;--depth&#x27;, &#x27;1&#x27;, &#x27;h...
============= 1 failed, 2 passed, 5 deselected, 1 error in 55.89s ==============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 68 packages built:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchPypiLegacy.fetchSimple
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
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.hunks
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-curlOpts
- tests.fetchurl.flag-appending-curlOptsList
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.hashedMirrors
- tests.fetchurl.header
- tests.fetchurl.no-skipPostFetch
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash
