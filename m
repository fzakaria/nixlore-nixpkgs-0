From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 31.6.2 to 31.7.0
Date: Mon, 29 Sep 2025 14:03:49 +0000
Message-ID: <447183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447183
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.6.2 to 31.7.0.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v31.7.0</h2>
<h2>What's Changed</h2>

- feat: set up the environment based on the installer shell scripts by `@​sandydoo` <https://github.com/sandydoo> in cachix/install-nix-action#251 <https://redirect.github.com/cachix/install-nix-action/pull/251>
Configures the following environment variables:

- `NIX_PROFILES`
- `NIX_SSL_CERT_FILE` (if not set)

Adds the bin directory from the user's profile to `$PATH`.

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.6.2...v31.7.0 <https://github.com/cachix/install-nix-action/compare/v31.6.2...v31.7.0>
</blockquote>

Commits

- `9280e7a` <https://github.com/cachix/install-nix-action/commit/9280e7aca88deada44c930f1e2c78e21c3ae3edd> fix: use -e to check for certs
- `effa594` <https://github.com/cachix/install-nix-action/commit/effa594a17fc9b99b2ab4a94ebb246b976327414> fix: simplify setting the user profile
- `eb0f6c7` <https://github.com/cachix/install-nix-action/commit/eb0f6c7357f23dc03126e4986b2329b13f86d1cf> ci: document where to find available images to test against
- `6676c23` <https://github.com/cachix/install-nix-action/commit/6676c23a719464ea6737a19b762b349adfb6b96c> ci: add ubuntu-22.04-arm
- `cbf4b16` <https://github.com/cachix/install-nix-action/commit/cbf4b16d119d83a5889c36ca7a3cc3b48db30e9a> Merge pull request #251 <https://redirect.github.com/cachix/install-nix-action/issues/251> from cachix/fix-env
- `29a4dac` <https://github.com/cachix/install-nix-action/commit/29a4dac2fa2041667aa7a202fdce30a92a77376e> tests: refactor tests to run under a single matrix
- `7449e89` <https://github.com/cachix/install-nix-action/commit/7449e8905b0560e816fd9eb0bfc53b6d0d73bc73> tests: improve env tests and move to tests dir
- `d487f94` <https://github.com/cachix/install-nix-action/commit/d487f94a7aabbac81bdda3a3209fc9b018a80e6c> lint
- `581a134` <https://github.com/cachix/install-nix-action/commit/581a1341225b995dc4f3ee8b15657b1cd31a1146> refactor: document ssl-cert-file vs NIX_SSL_CERT_FILE
- `d914f6d` <https://github.com/cachix/install-nix-action/commit/d914f6d9e8f0954b55d937bfcf393d65f212f331> refactor: drop ssl handling for unsupported platforms
- Additional commits viewable in compare view <https://github.com/cachix/install-nix-action/compare/a809471b5c7c913aa67bec8f459a11a0decc3fce...9280e7aca88deada44c930f1e2c78e21c3ae3edd>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=31.6.2&new-version=31.7.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot merge` will merge this PR after your CI passes on it
- `@dependabot squash and merge` will squash and merge this PR after your CI passes on it
- `@dependabot cancel merge` will cancel a previously requested merge and block automerging
- `@dependabot reopen` will reopen this PR if it is closed
- `@dependabot close` will close this PR and stop Dependabot recreating it. You can achieve the same result by closing it manually
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447183
base-commit: 1e1399f494e75ffba3f1378604272fde5cedc4c5
