From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fetchgit: give `leaveDotGit`, `nonConeMode`, and `sparseCheckout` a default value `null`
Date: Mon, 17 Nov 2025 13:46:27 +0000
Message-ID: <462032.c3541913087@nixpkgs.nixlore.dev>
In-Reply-To: <462032@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032#issuecomment-3541913087
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462032`
Commit: [`7ebb737813d3c84e8fc0ffafd115a67a0083eb85`](https://github.com/NixOS/nixpkgs/commit/7ebb737813d3c84e8fc0ffafd115a67a0083eb85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ebb737813d3c84e8fc0ffafd115a67a0083eb85..pull/462032/head))
Merge: [`13d00c41490fc996c81d48503eac51b844963b60`](https://github.com/NixOS/nixpkgs/commit/13d00c41490fc996c81d48503eac51b844963b60)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/19431459260

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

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
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---
### `aarch64-linux`

  :white_check_mark: 27 packages built:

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
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchurl.header
- tests.testers.runCommand.bork

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 27 packages built:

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
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchurl.header
- tests.testers.runCommand.bork

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 27 packages built:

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
- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchurl.header
- tests.testers.runCommand.bork
