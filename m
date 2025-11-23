From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: converge hash attributes and reference from `finalAttrs.hash`
Date: Sun, 23 Nov 2025 21:00:32 +0000
Message-ID: <463871.c3568331079@nixpkgs.nixlore.dev>
In-Reply-To: <463871@nixpkgs.nixlore.dev>
References: <463871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463871#issuecomment-3568331079
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463871`
Commit: [`61f8006f2bdc3aba575f72bc76a1620c52cb4893`](https://github.com/NixOS/nixpkgs/commit/61f8006f2bdc3aba575f72bc76a1620c52cb4893) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61f8006f2bdc3aba575f72bc76a1620c52cb4893..pull/463871/head))
Merge: [`99c0cc1ecd3b6cd5015f91f05d20f6c31df200e1`](https://github.com/NixOS/nixpkgs/commit/99c0cc1ecd3b6cd5015f91f05d20f6c31df200e1)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/19617097757

---
### `x86_64-linux`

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

---
### `aarch64-linux`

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

---
### `x86_64-darwin` (sandbox = true)

  :x: 24 packages failed to build:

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
- tests.testers.runCommand.bork

  :white_check_mark: 41 packages built:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchPypiLegacy.fetchSimple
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

Error logs: `x86_64-darwin`

tests.fetchFromBitbucket.withEncodedWhitespaceGit
<pre>exporting https://bitbucket.org/tetov/fetchbitbucket_tester.git (rev refs/tags/tag%20with%20encoded%20spaces) into /nix/store/565l3m2cajixlragv82ck2s2yy3g9xqn-withWhitespaceGit-salted-l8fvjpmnl74j
Initialized empty Git repository in /nix/store/565l3m2cajixlragv82ck2s2yy3g9xqn-withWhitespaceGit-salted-l8fvjpmnl74j/.git/
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: Could not resolve host: bitbucket.org (Could not contact DNS servers)
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: Could not resolve host: bitbucket.org (Could not contact DNS servers)
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: Could not resolve host: bitbucket.org (Could not contact DNS servers)
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: Could not resolve host: bitbucket.org (Could not contact DNS servers)
Unable to checkout refs/tags/tag%20with%20encoded%20spaces from https://bitbucket.org/tetov/fetchbitbucket_tester.git.</pre>

tests.fetchFromGitHub.fetchTags
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/kswnhw82zdn835ax4bkfnykf0a93j0dq-fetchFromGitHub-fetch-tags-test-salted-sadf4q1xhgm1
Initialized empty Git repository in /nix/store/kswnhw82zdn835ax4bkfnykf0a93j0dq-fetchFromGitHub-fetch-tags-test-salted-sadf4q1xhgm1/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.leave-git
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/6sv3jm50xwbz16pb9zpf74jq3zyflndh-leave-git-nix-source-salted-jad4k5lzw3pi
Initialized empty Git repository in /nix/store/6sv3jm50xwbz16pb9zpf74jq3zyflndh-leave-git-nix-source-salted-jad4k5lzw3pi/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.rootDir
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/s1ag33qxv1ynib6fh1hqc2yapdzalmkf-fetchFromGitHub-with-rootdir-salted-f1hz9yp21nxv
Initialized empty Git repository in /nix/build/nix-7666-3616434477/git-checkout-tmp-Wt2VwPtk/clone/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.sparseCheckout
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/imn0aqzmx71b8xfyijnaf9lksxd4yq8i-sparse-checkout-nix-source-salted-y8xz81p32pbq
Initialized empty Git repository in /nix/store/imn0aqzmx71b8xfyijnaf9lksxd4yq8i-sparse-checkout-nix-source-salted-y8xz81p32pbq/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.sparseCheckoutNonConeMode
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/8cgpdjgzzfyya04r3jkiprdgwyaw5pk4-sparse-checkout-non-cone-nix-source-salted-sm8vq5fy1k65
Initialized empty Git repository in /nix/store/8cgpdjgzzfyya04r3jkiprdgwyaw5pk4-sparse-checkout-non-cone-nix-source-salted-sm8vq5fy1k65/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.submodule-deep
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule.git (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/kchd7a171gmgl03h8inmrznwz01jqi52-submodule-deep-source-salted-pj61m8hg4ja7
Initialized empty Git repository in /nix/store/kchd7a171gmgl03h8inmrznwz01jqi52-submodule-deep-source-salted-pj61m8hg4ja7/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.git.</pre>

tests.fetchFromGitHub.submodule-leave-git
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule.git (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/180s4782g2lj589zd3q6kd68z7lw72q4-submodule-leave-git-source-salted-w3591wkhq5sv
Initialized empty Git repository in /nix/store/180s4782g2lj589zd3q6kd68z7lw72q4-submodule-leave-git-source-salted-w3591wkhq5sv/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.git.</pre>

tests.fetchFromGitHub.submodule-leave-git-deep
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule.git (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/vs399n8m7d8225xg4j9x4c7cqrvfz4r6-submodule-leave-git-deep-source-salted-jzyrmy6kh2kh
Initialized empty Git repository in /nix/store/vs399n8m7d8225xg4j9x4c7cqrvfz4r6-submodule-leave-git-deep-source-salted-jzyrmy6kh2kh/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.git.</pre>

tests.fetchFromGitHub.submodule-simple
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule.git (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/9w351jiabp2vybcfri73dv2ff52295k5-submodule-simple-source-salted-7xi0vwxn7n2v
Initialized empty Git repository in /nix/store/9w351jiabp2vybcfri73dv2ff52295k5-submodule-simple-source-salted-7xi0vwxn7n2v/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.git.</pre>

tests.fetchgit.dumb-http-signed-tag
<pre>exporting https://git.scottworley.com/pub/git/pinch (rev v3.0.14) into /nix/store/mp6wnbiggkngiqbraqszya5dqca1m4ry-dumb-http-signed-tag-source-salted-7r955pi6fhbv
Initialized empty Git repository in /nix/store/mp6wnbiggkngiqbraqszya5dqca1m4ry-dumb-http-signed-tag-source-salted-7r955pi6fhbv/.git/
fatal: unable to access &#x27;https://git.scottworley.com/pub/git/pinch/&#x27;: Could not resolve host: git.scottworley.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://git.scottworley.com/pub/git/pinch/&#x27;: Could not resolve host: git.scottworley.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://git.scottworley.com/pub/git/pinch/&#x27;: Could not resolve host: git.scottworley.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://git.scottworley.com/pub/git/pinch/&#x27;: Could not resolve host: git.scottworley.com (Could not contact DNS servers)
Unable to checkout refs/tags/v3.0.14 from https://git.scottworley.com/pub/git/pinch.</pre>

tests.fetchgit.fetchTags
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/xjjv3pqj8xw9hpyfssg9izyiwq4d0n8d-fetchgit-fetch-tags-test-salted-s5qydi70a0qa
Initialized empty Git repository in /nix/store/xjjv3pqj8xw9hpyfssg9izyiwq4d0n8d-fetchgit-fetch-tags-test-salted-s5qydi70a0qa/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.leave-git
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/zycbknllpv0ha6icb1k37hjpza2mhrh3-leave-git-nix-source-salted-lhlxx3w9jsxq
Initialized empty Git repository in /nix/store/zycbknllpv0ha6icb1k37hjpza2mhrh3-leave-git-nix-source-salted-lhlxx3w9jsxq/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.prefetch-git-no-add-path
<pre>Initialized empty Git repository in /nix/build/nix-7666-3616434484/git-checkout-tmp-42ThrF2s/clone/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.rootDir
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/7vcmlp7pxcpydgajg07f1hc7p3i7nx86-fetchgit-with-rootdir-salted-nyyynv3jjgyg
Initialized empty Git repository in /nix/build/nix-7666-3616434480/git-checkout-tmp-quKLD7kG/clone/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.simple
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/riaxq2x65s4agb531jj7zpbjy42gx91i-simple-nix-source-salted-5ak8kci3z0m4
Initialized empty Git repository in /nix/store/riaxq2x65s4agb531jj7zpbjy42gx91i-simple-nix-source-salted-5ak8kci3z0m4/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.sparseCheckout
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/qmvcwixrwzawfvghhxqg8jz1scb74nk7-sparse-checkout-nix-source-salted-x15w9an7azmv
Initialized empty Git repository in /nix/store/qmvcwixrwzawfvghhxqg8jz1scb74nk7-sparse-checkout-nix-source-salted-x15w9an7azmv/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.sparseCheckoutNonConeMode
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/07qvzx6k0rzlzdgzxybvrqccjfhxw2sf-sparse-checkout-non-cone-nix-source-salted-8x9z8acpax37
Initialized empty Git repository in /nix/store/07qvzx6k0rzlzdgzxybvrqccjfhxw2sf-sparse-checkout-non-cone-nix-source-salted-8x9z8acpax37/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.submodule-deep
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/8b6syixb071pwh2rid5sc7pn848bwcc1-submodule-deep-source-salted-357cipi8v5w7
Initialized empty Git repository in /nix/store/8b6syixb071pwh2rid5sc7pn848bwcc1-submodule-deep-source-salted-357cipi8v5w7/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.</pre>

tests.fetchgit.submodule-leave-git
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/alj5m6322m4wkyxc9wcpi768043cdzdk-submodule-leave-git-source-salted-9nqaf6lackx4
Initialized empty Git repository in /nix/store/alj5m6322m4wkyxc9wcpi768043cdzdk-submodule-leave-git-source-salted-9nqaf6lackx4/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.</pre>

tests.fetchgit.submodule-leave-git-deep
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/m8n754iy654xxr09pczyav5fsjsz0nc4-submodule-leave-git-deep-source-salted-ncawwrbx5ygb
Initialized empty Git repository in /nix/store/m8n754iy654xxr09pczyav5fsjsz0nc4-submodule-leave-git-deep-source-salted-ncawwrbx5ygb/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.</pre>

tests.fetchgit.submodule-simple
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/rv8ksh9hfgvaxwvlf54v5wac2wbg04y1-submodule-simple-source-salted-xbhz24ya3p2j
Initialized empty Git repository in /nix/store/rv8ksh9hfgvaxwvlf54v5wac2wbg04y1-submodule-simple-source-salted-xbhz24ya3p2j/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.</pre>

tests.fetchgit.withGitConfig
<pre>exporting https://doesntexist.forsure/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/cgf2znljmdfqkg0an3azyi70w6ji9m57-fetchgit-with-config-salted-3910kginh3qy
using GIT_CONFIG_GLOBAL=/nix/store/scn9fqr3ksn0gqnyf810n5lbk7m1fxf7-gitconfig
Initialized empty Git repository in /nix/store/cgf2znljmdfqkg0an3azyi70w6ji9m57-fetchgit-with-config-salted-3910kginh3qy/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://doesntexist.forsure/NixOS/nix.</pre>

tests.testers.runCommand.bork
<pre>                    # POSIX _communicate already populated the output so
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
E               subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;clone&#x27;, &#x27;--depth&#x27;, &#x27;1&#x27;, &#x27;https://github.com/ppb/ppb-vector.git&#x27;, PosixPath(&#x27;/nix/build/nix-7666-3616434475/pytest-of-_nixbld3/pytest-0/ppb-vector0&#x27;)]&#x27; returned non-zero exit status 128.

/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
ERROR bork/tests/test_repos.py::test_repo[ppb-mutant] - subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;clone&#x27;, &#x27;--depth&#x27;, &#x27;1&#x27;, &#x27;h...
ERROR bork/tests/test_repos.py::test_repo[emanate] - subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;clone&#x27;, &#x27;--depth&#x27;, &#x27;1&#x27;, &#x27;h...
ERROR bork/tests/test_repos.py::test_repo[ppb-vector] - subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;clone&#x27;, &#x27;--depth&#x27;, &#x27;1&#x27;, &#x27;h...
================== 1 passed, 5 deselected, 3 errors in 11.14s ==================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 24 packages failed to build:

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
- tests.testers.runCommand.bork

  :white_check_mark: 41 packages built:

- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
- tests.fetchPypiLegacy.fetchSimple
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

tests.fetchFromBitbucket.withEncodedWhitespaceGit
<pre>exporting https://bitbucket.org/tetov/fetchbitbucket_tester.git (rev refs/tags/tag%20with%20encoded%20spaces) into /nix/store/m4ja59c4r40667mdx24n2pm68w9w8r5m-withWhitespaceGit-salted-1zmqfqi8a2gv
Initialized empty Git repository in /nix/store/m4ja59c4r40667mdx24n2pm68w9w8r5m-withWhitespaceGit-salted-1zmqfqi8a2gv/.git/
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: Could not resolve host: bitbucket.org (Could not contact DNS servers)
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: Could not resolve host: bitbucket.org (Could not contact DNS servers)
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: Could not resolve host: bitbucket.org (Could not contact DNS servers)
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: Could not resolve host: bitbucket.org (Could not contact DNS servers)
Unable to checkout refs/tags/tag%20with%20encoded%20spaces from https://bitbucket.org/tetov/fetchbitbucket_tester.git.</pre>

tests.fetchFromGitHub.fetchTags
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/g0gfwmvg17681yv4z5lgkqwb5nxl8299-fetchFromGitHub-fetch-tags-test-salted-cwpjpmdbkcii
Initialized empty Git repository in /nix/store/g0gfwmvg17681yv4z5lgkqwb5nxl8299-fetchFromGitHub-fetch-tags-test-salted-cwpjpmdbkcii/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.leave-git
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/frq8l5y3601g5fpzyc0mxfdbpz0kd933-leave-git-nix-source-salted-sfg1n3ph3ki4
Initialized empty Git repository in /nix/store/frq8l5y3601g5fpzyc0mxfdbpz0kd933-leave-git-nix-source-salted-sfg1n3ph3ki4/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.rootDir
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/5znzdkr8idhdg8r8szv5dvvlglgmgc5s-fetchFromGitHub-with-rootdir-salted-51wg8mhn8651
Initialized empty Git repository in /nix/build/nix-5608-304460985/git-checkout-tmp-NgiwPkWy/clone/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.sparseCheckout
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/5njqvk61prw8dj9ba17mlynk3rzvp9qd-sparse-checkout-nix-source-salted-sbi5fsjmp3id
Initialized empty Git repository in /nix/store/5njqvk61prw8dj9ba17mlynk3rzvp9qd-sparse-checkout-nix-source-salted-sbi5fsjmp3id/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.sparseCheckoutNonConeMode
<pre>exporting https://github.com/NixOS/nix.git (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/p5xfk6qd8cy6lsra49wahmhi8hljn8gr-sparse-checkout-non-cone-nix-source-salted-vrr7gwg8ww7f
Initialized empty Git repository in /nix/store/p5xfk6qd8cy6lsra49wahmhi8hljn8gr-sparse-checkout-non-cone-nix-source-salted-vrr7gwg8ww7f/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.git.</pre>

tests.fetchFromGitHub.submodule-deep
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule.git (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/pgsf9zk771hkh73dcw6p0k0k7yd2m3rp-submodule-deep-source-salted-ybkw7smpq52w
Initialized empty Git repository in /nix/store/pgsf9zk771hkh73dcw6p0k0k7yd2m3rp-submodule-deep-source-salted-ybkw7smpq52w/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.git.</pre>

tests.fetchFromGitHub.submodule-leave-git
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule.git (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/06w88pn43d3svif9pg52nxdaj5m0nlbn-submodule-leave-git-source-salted-mqcmc0fv282x
Initialized empty Git repository in /nix/store/06w88pn43d3svif9pg52nxdaj5m0nlbn-submodule-leave-git-source-salted-mqcmc0fv282x/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.git.</pre>

tests.fetchFromGitHub.submodule-leave-git-deep
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule.git (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/irq2f05xw3dg9q12kpxfjhgkmpnx61cy-submodule-leave-git-deep-source-salted-rvbaw106ns05
Initialized empty Git repository in /nix/store/irq2f05xw3dg9q12kpxfjhgkmpnx61cy-submodule-leave-git-deep-source-salted-rvbaw106ns05/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.git.</pre>

tests.fetchFromGitHub.submodule-simple
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule.git (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/3j0dpdmjc1bi2nzbfq2g0j4a48vvl6rq-submodule-simple-source-salted-7v510n4c9cgv
Initialized empty Git repository in /nix/store/3j0dpdmjc1bi2nzbfq2g0j4a48vvl6rq-submodule-simple-source-salted-7v510n4c9cgv/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule.git/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.git.</pre>

tests.fetchgit.dumb-http-signed-tag
<pre>exporting https://git.scottworley.com/pub/git/pinch (rev v3.0.14) into /nix/store/cnxay0vn8h1l13znqnvw5xcq5l977hkj-dumb-http-signed-tag-source-salted-n68gddxif2wm
Initialized empty Git repository in /nix/store/cnxay0vn8h1l13znqnvw5xcq5l977hkj-dumb-http-signed-tag-source-salted-n68gddxif2wm/.git/
fatal: unable to access &#x27;https://git.scottworley.com/pub/git/pinch/&#x27;: Could not resolve host: git.scottworley.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://git.scottworley.com/pub/git/pinch/&#x27;: Could not resolve host: git.scottworley.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://git.scottworley.com/pub/git/pinch/&#x27;: Could not resolve host: git.scottworley.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://git.scottworley.com/pub/git/pinch/&#x27;: Could not resolve host: git.scottworley.com (Could not contact DNS servers)
Unable to checkout refs/tags/v3.0.14 from https://git.scottworley.com/pub/git/pinch.</pre>

tests.fetchgit.fetchTags
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/vm9i27jdns5xm0vcn4xsh43zlbxkdvyq-fetchgit-fetch-tags-test-salted-qm465am9drvg
Initialized empty Git repository in /nix/store/vm9i27jdns5xm0vcn4xsh43zlbxkdvyq-fetchgit-fetch-tags-test-salted-qm465am9drvg/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.leave-git
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/jdkknaq7qfa5i4bm8z4myg6hhn08wp3k-leave-git-nix-source-salted-qrdpqxwjsvqq
Initialized empty Git repository in /nix/store/jdkknaq7qfa5i4bm8z4myg6hhn08wp3k-leave-git-nix-source-salted-qrdpqxwjsvqq/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.prefetch-git-no-add-path
<pre>Initialized empty Git repository in /nix/build/nix-5608-304460994/git-checkout-tmp-PIbOZX32/clone/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.rootDir
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/xpw2pg6jl5ch94yqapaf4rbsjfi34s8d-fetchgit-with-rootdir-salted-ak0jc08c29p4
Initialized empty Git repository in /nix/build/nix-5608-304460989/git-checkout-tmp-SK63nmYH/clone/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.simple
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/gpvx96bgpxnqcb0vxskkq9xv3ip101w3-simple-nix-source-salted-35za3ms7ddj9
Initialized empty Git repository in /nix/store/gpvx96bgpxnqcb0vxskkq9xv3ip101w3-simple-nix-source-salted-35za3ms7ddj9/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.sparseCheckout
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/9a6nx3vy6g7555bm9h51gganpwpibvi2-sparse-checkout-nix-source-salted-2280y4ahcsrm
Initialized empty Git repository in /nix/store/9a6nx3vy6g7555bm9h51gganpwpibvi2-sparse-checkout-nix-source-salted-2280y4ahcsrm/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.sparseCheckoutNonConeMode
<pre>exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/wy67yrab1423zlrridim3srh7s6y8pl3-sparse-checkout-non-cone-nix-source-salted-l8lrfxk4ahiy
Initialized empty Git repository in /nix/store/wy67yrab1423zlrridim3srh7s6y8pl3-sparse-checkout-non-cone-nix-source-salted-l8lrfxk4ahiy/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://github.com/NixOS/nix.</pre>

tests.fetchgit.submodule-deep
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/n3bs0r0s4s2m5abhhj9a52vhy7c5kxpv-submodule-deep-source-salted-g0c3h9gkxap9
Initialized empty Git repository in /nix/store/n3bs0r0s4s2m5abhhj9a52vhy7c5kxpv-submodule-deep-source-salted-g0c3h9gkxap9/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.</pre>

tests.fetchgit.submodule-leave-git
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/kyyjzdrp8ikccfqmswigkqsqy0l3079c-submodule-leave-git-source-salted-9qii0dnbfq3z
Initialized empty Git repository in /nix/store/kyyjzdrp8ikccfqmswigkqsqy0l3079c-submodule-leave-git-source-salted-9qii0dnbfq3z/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.</pre>

tests.fetchgit.submodule-leave-git-deep
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/a357yznvjcysydlvf2ax7b6lagwih8vw-submodule-leave-git-deep-source-salted-kxra7w70j0zj
Initialized empty Git repository in /nix/store/a357yznvjcysydlvf2ax7b6lagwih8vw-submodule-leave-git-deep-source-salted-kxra7w70j0zj/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.</pre>

tests.fetchgit.submodule-simple
<pre>exporting https://github.com/pineapplehunter/nix-test-repo-with-submodule (rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a) into /nix/store/izs88fpnbaw3y7lya0l6wmin3x5i6ymg-submodule-simple-source-salted-l9hn893jpd0d
Initialized empty Git repository in /nix/store/izs88fpnbaw3y7lya0l6wmin3x5i6ymg-submodule-simple-source-salted-l9hn893jpd0d/.git/
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/pineapplehunter/nix-test-repo-with-submodule/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a from https://github.com/pineapplehunter/nix-test-repo-with-submodule.</pre>

tests.fetchgit.withGitConfig
<pre>exporting https://doesntexist.forsure/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/3ay54r23yxjpf80k0gymanymas6xqnm9-fetchgit-with-config-salted-90jdq7bmigq7
using GIT_CONFIG_GLOBAL=/nix/store/scn9fqr3ksn0gqnyf810n5lbk7m1fxf7-gitconfig
Initialized empty Git repository in /nix/store/3ay54r23yxjpf80k0gymanymas6xqnm9-fetchgit-with-config-salted-90jdq7bmigq7/.git/
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
fatal: unable to access &#x27;https://github.com/NixOS/nix/&#x27;: Could not resolve host: github.com (Could not contact DNS servers)
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://doesntexist.forsure/NixOS/nix.</pre>

tests.testers.runCommand.bork
<pre>                    # far into the TimeoutExpired exception.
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
E               subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;bork&#x27;, &#x27;download&#x27;, &#x27;gh:ppb/pursuedpybear&#x27;, &#x27;v0.6.0&#x27;, &#x27;--files&#x27;, &#x27;*.tar.gz&#x27;, &#x27;--directory&#x27;, &#x27;downloads&#x27;]&#x27; returned non-zero exit status 1.

/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED bork/tests/test_cmd_download.py::test_download - subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/xcjk9ill54kjk8mzgq6yyd...
ERROR bork/tests/test_repos.py::test_repo[ppb-mutant] - subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;clone&#x27;, &#x27;--depth&#x27;, &#x27;1&#x27;, &#x27;h...
ERROR bork/tests/test_repos.py::test_repo[emanate] - subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;clone&#x27;, &#x27;--depth&#x27;, &#x27;1&#x27;, &#x27;h...
ERROR bork/tests/test_repos.py::test_repo[ppb-vector] - subprocess.CalledProcessError: Command &#x27;[&#x27;git&#x27;, &#x27;clone&#x27;, &#x27;--depth&#x27;, &#x27;1&#x27;, &#x27;h...
================== 1 failed, 5 deselected, 3 errors in 3.38s ===================</pre>
