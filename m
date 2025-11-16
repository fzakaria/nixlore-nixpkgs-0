From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Sun, 16 Nov 2025 07:19:28 +0000
Message-ID: <462034.c3538205641@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-3538205641
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462034`
Commit: [`5772760505eceee4c4d4c9b3d6491b033612834f`](https://github.com/NixOS/nixpkgs/commit/5772760505eceee4c4d4c9b3d6491b033612834f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5772760505eceee4c4d4c9b3d6491b033612834f..pull/462034/head))
Merge: [`7ea0c8bdbfed1972f75ec30cc9ca2e023012d700`](https://github.com/NixOS/nixpkgs/commit/7ea0c8bdbfed1972f75ec30cc9ca2e023012d700)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/19401978136

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep

  :white_check_mark: 44 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.overriding
- tests.testers.runCommand.bork

---

Error logs: `x86_64-linux`

tests.fetchFromGitHub.sparseCheckout
<pre>remote: Total 16 (delta 0), reused 6 (delta 0), pack-reused 0 (from 0)
Receiving objects:   6% (1/16)
Receiving objects:  12% (2/16)
Receiving objects:  18% (3/16)
Receiving objects:  25% (4/16)
Receiving objects:  31% (5/16)
Receiving objects:  37% (6/16)
Receiving objects:  43% (7/16)
Receiving objects:  50% (8/16)
Receiving objects:  56% (9/16)
Receiving objects:  62% (10/16)
Receiving objects:  68% (11/16)
Receiving objects:  75% (12/16)
Receiving objects:  81% (13/16)
Receiving objects:  87% (14/16)
Receiving objects:  93% (15/16)
Receiving objects: 100% (16/16)
Receiving objects: 100% (16/16), 21.78 KiB | 21.78 MiB/s, done.
Switched to a new branch &#x27;fetchgit&#x27;
removing `.git&#x27;...</pre>

tests.fetchFromGitHub.sparseCheckoutNonConeMode
<pre>Receiving objects:  77% (47/61)
Receiving objects:  78% (48/61)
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
Receiving objects: 100% (61/61), 23.94 KiB | 23.94 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -&gt; FETCH_HEAD
Switched to a new branch &#x27;fetchgit&#x27;
removing `.git&#x27;...</pre>

tests.fetchFromGitHub.submodule-deep
<pre>remote: Counting objects: 100% (9/9)
remote: Counting objects: 100% (9/9), done.
remote: Compressing objects:  33% (1/3)
remote: Compressing objects:  66% (2/3)
remote: Compressing objects: 100% (3/3)
remote: Compressing objects: 100% (3/3), done.
remote: Total 9 (delta 0), reused 9 (delta 0), pack-reused 0 (from 0)
Receiving objects:  11% (1/9)
Receiving objects:  22% (2/9)
Receiving objects:  33% (3/9)
Receiving objects:  44% (4/9)
Receiving objects:  55% (5/9)
Receiving objects:  66% (6/9)
Receiving objects:  77% (7/9)
Receiving objects:  88% (8/9)
Receiving objects: 100% (9/9)
Receiving objects: 100% (9/9), done.
Submodule path &#x27;nix-test-repo-submodule&#x27;: checked out &#x27;3223dfc5e18f5c15e0cb26ea7bdf5f12d215619b&#x27;
removing `.git&#x27;...
rm: cannot remove &#x27;/nix/store/hwax5svlr7zjsbcc542swvldxn547n2g-submodule-deep-source-salted-abpjfhcpsrmx/.git&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep

  :white_check_mark: 44 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.overriding
- tests.testers.runCommand.bork

---

Error logs: `aarch64-linux`

tests.fetchFromGitHub.sparseCheckout
<pre>Receiving objects:   6% (1/16)
Receiving objects:  12% (2/16)
Receiving objects:  18% (3/16)
Receiving objects:  25% (4/16)
Receiving objects:  31% (5/16)
Receiving objects:  37% (6/16)
Receiving objects:  43% (7/16)
Receiving objects:  50% (8/16)
Receiving objects:  56% (9/16)
Receiving objects:  62% (10/16)
remote: Total 16 (delta 0), reused 6 (delta 0), pack-reused 0 (from 0)
Receiving objects:  68% (11/16)
Receiving objects:  75% (12/16)
Receiving objects:  81% (13/16)
Receiving objects:  87% (14/16)
Receiving objects:  93% (15/16)
Receiving objects: 100% (16/16)
Receiving objects: 100% (16/16), 21.78 KiB | 2.18 MiB/s, done.
Switched to a new branch &#x27;fetchgit&#x27;
removing `.git&#x27;...</pre>

tests.fetchFromGitHub.sparseCheckoutNonConeMode
<pre>Receiving objects:  77% (47/61)
Receiving objects:  78% (48/61)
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
Receiving objects: 100% (61/61), 23.94 KiB | 23.94 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -&gt; FETCH_HEAD
Switched to a new branch &#x27;fetchgit&#x27;
removing `.git&#x27;...</pre>

tests.fetchFromGitHub.submodule-deep
<pre>remote: Counting objects: 100% (9/9)
remote: Counting objects: 100% (9/9), done.
remote: Compressing objects:  33% (1/3)
remote: Compressing objects:  66% (2/3)
remote: Compressing objects: 100% (3/3)
remote: Compressing objects: 100% (3/3), done.
Receiving objects:  11% (1/9)
Receiving objects:  22% (2/9)
Receiving objects:  33% (3/9)
Receiving objects:  44% (4/9)
Receiving objects:  55% (5/9)
Receiving objects:  66% (6/9)
Receiving objects:  77% (7/9)
Receiving objects:  88% (8/9)
Receiving objects: 100% (9/9)
Receiving objects: 100% (9/9), done.
remote: Total 9 (delta 0), reused 9 (delta 0), pack-reused 0 (from 0)
Submodule path &#x27;nix-test-repo-submodule&#x27;: checked out &#x27;3223dfc5e18f5c15e0cb26ea7bdf5f12d215619b&#x27;
removing `.git&#x27;...
rm: cannot remove &#x27;/nix/store/bpq50zzdryzc1fb9bxkrad9ql41c5gxq-submodule-deep-source-salted-gbi0gr5mfd0g/.git&#x27;: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep

  :white_check_mark: 63 packages built:

- nixpkgs-manual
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
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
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
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.fetchurl.hashedMirrors
- tests.fetchurl.header
- tests.fetchurl.no-skipPostFetch
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.overriding
- tests.testers.runCommand.bork
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash

---

Error logs: `x86_64-darwin`

tests.fetchFromGitHub.sparseCheckout
<pre>remote: Total 16 (delta 0), reused 6 (delta 0), pack-reused 0 (from 0)
Receiving objects:   6% (1/16)
Receiving objects:  12% (2/16)
Receiving objects:  18% (3/16)
Receiving objects:  25% (4/16)
Receiving objects:  31% (5/16)
Receiving objects:  37% (6/16)
Receiving objects:  43% (7/16)
Receiving objects:  50% (8/16)
Receiving objects:  56% (9/16)
Receiving objects:  62% (10/16)
Receiving objects:  68% (11/16)
Receiving objects:  75% (12/16)
Receiving objects:  81% (13/16)
Receiving objects:  87% (14/16)
Receiving objects:  93% (15/16)
Receiving objects: 100% (16/16)
Receiving objects: 100% (16/16), 21.78 KiB | 2.72 MiB/s, done.
Switched to a new branch &#x27;fetchgit&#x27;
removing `.git&#x27;...</pre>

tests.fetchFromGitHub.sparseCheckoutNonConeMode
<pre>Receiving objects:  77% (47/61)
Receiving objects:  78% (48/61)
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
Switched to a new branch &#x27;fetchgit&#x27;
removing `.git&#x27;...</pre>

tests.fetchFromGitHub.submodule-deep
<pre>remote: Counting objects: 100% (9/9)
remote: Counting objects: 100% (9/9), done.
remote: Compressing objects:  33% (1/3)
remote: Compressing objects:  66% (2/3)
remote: Compressing objects: 100% (3/3)
remote: Compressing objects: 100% (3/3), done.
remote: Total 9 (delta 0), reused 9 (delta 0), pack-reused 0 (from 0)
Receiving objects:  11% (1/9)
Receiving objects:  22% (2/9)
Receiving objects:  33% (3/9)
Receiving objects:  44% (4/9)
Receiving objects:  55% (5/9)
Receiving objects:  66% (6/9)
Receiving objects:  77% (7/9)
Receiving objects:  88% (8/9)
Receiving objects: 100% (9/9)
Receiving objects: 100% (9/9), done.
Submodule path &#x27;nix-test-repo-submodule&#x27;: checked out &#x27;3223dfc5e18f5c15e0cb26ea7bdf5f12d215619b&#x27;
removing `.git&#x27;...
rm: cannot remove &#x27;/nix/store/jji986w1lxkmgcnz1pq7k1cknfz29w38-submodule-deep-source-salted-pz5agxb56mic/.git&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.testers.runCommand.bork

  :white_check_mark: 62 packages built:

- nixpkgs-manual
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
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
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
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.fetchurl.hashedMirrors
- tests.fetchurl.header
- tests.fetchurl.no-skipPostFetch
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.overriding
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash

---

Error logs: `aarch64-darwin`

tests.fetchFromGitHub.sparseCheckout
<pre>Receiving objects:   6% (1/16)
Receiving objects:  12% (2/16)
Receiving objects:  18% (3/16)
Receiving objects:  25% (4/16)
remote: Total 16 (delta 0), reused 6 (delta 0), pack-reused 0 (from 0)
Receiving objects:  31% (5/16)
Receiving objects:  37% (6/16)
Receiving objects:  43% (7/16)
Receiving objects:  50% (8/16)
Receiving objects:  56% (9/16)
Receiving objects:  62% (10/16)
Receiving objects:  68% (11/16)
Receiving objects:  75% (12/16)
Receiving objects:  81% (13/16)
Receiving objects:  87% (14/16)
Receiving objects:  93% (15/16)
Receiving objects: 100% (16/16)
Receiving objects: 100% (16/16), 21.78 KiB | 384.00 KiB/s, done.
Switched to a new branch &#x27;fetchgit&#x27;
removing `.git&#x27;...</pre>

tests.fetchFromGitHub.sparseCheckoutNonConeMode
<pre>Receiving objects:  77% (47/61)
Receiving objects:  78% (48/61)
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
Receiving objects: 100% (61/61), 23.94 KiB | 4.79 MiB/s, done.
From https://github.com/NixOS/nix
 * branch            9d9dbe6ed05854e03811c361a3380e09183f4f4a -&gt; FETCH_HEAD
Switched to a new branch &#x27;fetchgit&#x27;
removing `.git&#x27;...</pre>

tests.fetchFromGitHub.submodule-deep
<pre>remote: Counting objects: 100% (9/9)
remote: Counting objects: 100% (9/9), done.
remote: Compressing objects:  33% (1/3)
remote: Compressing objects:  66% (2/3)
remote: Compressing objects: 100% (3/3)
remote: Compressing objects: 100% (3/3), done.
remote: Total 9 (delta 0), reused 9 (delta 0), pack-reused 0 (from 0)
Receiving objects:  11% (1/9)
Receiving objects:  22% (2/9)
Receiving objects:  33% (3/9)
Receiving objects:  44% (4/9)
Receiving objects:  55% (5/9)
Receiving objects:  66% (6/9)
Receiving objects:  77% (7/9)
Receiving objects:  88% (8/9)
Receiving objects: 100% (9/9)
Receiving objects: 100% (9/9), done.
Submodule path &#x27;nix-test-repo-submodule&#x27;: checked out &#x27;3223dfc5e18f5c15e0cb26ea7bdf5f12d215619b&#x27;
removing `.git&#x27;...
rm: cannot remove &#x27;/nix/store/65rm49id4sd7ligkwxd2g41c90sna02l-submodule-deep-source-salted-hq4ipkfqik7f/.git&#x27;: No such file or directory</pre>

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
E               subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;bork&#x27;, &#x27;download&#x27;, &#x27;gh:duckinator/emanate&#x27;, &#x27;v7.0.0&#x27;]&#x27; returned non-zero exit status 1.

/nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/hv7qldswrqvg1sjys1lmgj...
================== 1 failed, 3 passed, 5 deselected in 32.76s ==================</pre>
