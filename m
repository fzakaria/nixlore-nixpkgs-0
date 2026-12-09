From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: move attribute assertions to `meta.problems`
Date: Wed, 09 Dec 2026 20:11:15 +0000
Message-ID: <599529.c7564307610@nixpkgs.nixlore.dev>
In-Reply-To: <599529@nixpkgs.nixlore.dev>
References: <599529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599529#issuecomment-7564307610
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 599529`
Commit: [`c777cb942924e65f65357238e5374218fd955e15`](https://github.com/NixOS/nixpkgs/commit/c777cb942924e65f65357238e5374218fd955e15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c777cb942924e65f65357238e5374218fd955e15..pull/599529/head))
Merge: [`b4ecb372ff7d9e22b2e45dfa200d5cb08b6bd076`](https://github.com/NixOS/nixpkgs/commit/b4ecb372ff7d9e22b2e45dfa200d5cb08b6bd076)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/48134681739/attempts/2

---
### `x86_64-linux`
:x: 1 package failed to build:

- tests.fetchFromBitbucket.withEncodedWhitespaceGit
:white_check_mark: 53 packages built:

- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.overrideAttrs-owner-fetchgit
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.collect-rev
- tests.fetchgit.deep-describe-tag
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-and-parent-rev
- tests.fetchgit.describe-tag-from-rev
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.parent-rev
- tests.fetchgit.parent-rev-nogit
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-deep
- tests.fetchgit.simple-deep-nogit
- tests.fetchgit.simple-deep-tag
- tests.fetchgit.simple-deep-tag-nogit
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
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork

---
### `aarch64-linux`
:x: 1 package failed to build:

- tests.fetchFromBitbucket.withEncodedWhitespaceGit
:white_check_mark: 51 packages built:

- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.overrideAttrs-owner-fetchgit
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.collect-rev
- tests.fetchgit.deep-describe-tag
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-and-parent-rev
- tests.fetchgit.describe-tag-from-rev
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.parent-rev
- tests.fetchgit.parent-rev-nogit
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-deep
- tests.fetchgit.simple-deep-nogit
- tests.fetchgit.simple-deep-tag
- tests.fetchgit.simple-deep-tag-nogit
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
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_12_v4
:white_check_mark: 48 packages built:

- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.overrideAttrs-owner-fetchgit
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.collect-rev
- tests.fetchgit.deep-describe-tag
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-and-parent-rev
- tests.fetchgit.describe-tag-from-rev
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.parent-rev
- tests.fetchgit.parent-rev-nogit
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-deep
- tests.fetchgit.simple-deep-nogit
- tests.fetchgit.simple-deep-tag
- tests.fetchgit.simple-deep-tag-nogit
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
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
