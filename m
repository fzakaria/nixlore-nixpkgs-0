From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Sun, 16 Aug 2026 18:55:22 +0000
Message-ID: <462034.c5309119294@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-5309119294
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 462034`
Commit: [`ec87e96db2cd03ef8572184660172e3e1ef2f7da`](https://github.com/NixOS/nixpkgs/commit/ec87e96db2cd03ef8572184660172e3e1ef2f7da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec87e96db2cd03ef8572184660172e3e1ef2f7da..pull/462034/head))
Merge: [`04d529280b44a4028a92865b8a7af1c985377536`](https://github.com/NixOS/nixpkgs/commit/04d529280b44a4028a92865b8a7af1c985377536)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/31965361651/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- tests.testers.runCommand.bork
:white_check_mark: 55 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.simple-tag
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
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
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.lib-tests
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.prefer-remote-fetch.fetchFromGitHub
- tests.prefer-remote-fetch.fetchgit

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- tests.testers.runCommand.bork
:white_check_mark: 55 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.simple-tag
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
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
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.lib-tests
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.prefer-remote-fetch.fetchFromGitHub
- tests.prefer-remote-fetch.fetchgit

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- tests.testers.runCommand.bork
:white_check_mark: 79 packages built:

- nixpkgs-manual
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespace
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromBitbucket.withoutWhitespace
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.dumb-http-signed-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.simple
- tests.fetchFromGitHub.simple-tag
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchNextcloudApp.simple-sha256
- tests.fetchNextcloudApp.simple-sha512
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
- tests.fetchurl.showURLs-urls-mirrors
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
- tests.fetchzip.hiddenDir
- tests.fetchzip.postFetch
- tests.fetchzip.simple
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.lib-tests
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.prefer-remote-fetch.fetchFromGitHub
- tests.prefer-remote-fetch.fetchgit
- tests.prefer-remote-fetch.fetchurl
- tests.prefer-remote-fetch.fetchzip
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash
