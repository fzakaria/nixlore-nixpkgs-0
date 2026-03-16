From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows: bump actions/create-github-app-token from 2.2.1 to 3.0.0
Date: Mon, 16 Mar 2026 11:37:52 +0000
Message-ID: <500376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500376
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/create-github-app-token](https://github.com/actions/create-github-app-token) from 2.2.1 to 3.0.0.

Release notes
*Sourced from actions/create-github-app-token's releases <https://github.com/actions/create-github-app-token/releases>.*
<blockquote>
<h2>v3.0.0</h2>
<h1>3.0.0 <https://github.com/actions/create-github-app-token/compare/v2.2.2...v3.0.0> (2026-03-14)</h1>

- feat!: node 24 support (#275 <https://redirect.github.com/actions/create-github-app-token/issues/275>) (2e564a0 <https://github.com/actions/create-github-app-token/commit/2e564a0bb8e7cc2b907b2401a2afe177882d4325>)
- fix!: require `NODE_USE_ENV_PROXY` for proxy support (#342 <https://redirect.github.com/actions/create-github-app-token/issues/342>) (4451bcb <https://github.com/actions/create-github-app-token/commit/4451bcbc139f8124b0bf04f968ea2586b17df458>)

<h3>Bug Fixes</h3>

- remove custom proxy handling (#143 <https://redirect.github.com/actions/create-github-app-token/issues/143>) (dce0ab0 <https://github.com/actions/create-github-app-token/commit/dce0ab05f36f30b22fd14289fd36655c618e4e8e>)

<h3>BREAKING CHANGES</h3>

- Custom proxy handling has been removed. If you use HTTP_PROXY or HTTPS_PROXY, you must now also set NODE_USE_ENV_PROXY=1 on the action step.
- Requires Actions Runner v2.327.1 <https://github.com/actions/runner/releases/tag/v2.327.1> or later if you are using a self-hosted runner.

<h2>v3.0.0-beta.6</h2>
<h1>3.0.0-beta.6 <https://github.com/actions/create-github-app-token/compare/v3.0.0-beta.5...v3.0.0-beta.6> (2026-03-13)</h1>
<h3>Bug Fixes</h3>

- **deps:** bump `@​actions/core` from 1.11.1 to 3.0.0 (#337 <https://redirect.github.com/actions/create-github-app-token/issues/337>) (b044133 <https://github.com/actions/create-github-app-token/commit/b04413352d4644ac2131b9a90c074f5e93ca18a1>)
- **deps:** bump minimatch from 9.0.5 to 9.0.9 (#335 <https://redirect.github.com/actions/create-github-app-token/issues/335>) (5cbc656 <https://github.com/actions/create-github-app-token/commit/5cbc65624c9ddc4589492bda7c8b146223e8c3e4>)
- **deps:** bump the production-dependencies group with 4 updates (#336 <https://redirect.github.com/actions/create-github-app-token/issues/336>) (6bda5bc <https://github.com/actions/create-github-app-token/commit/6bda5bc1410576b9a0879ce6076d53345485bba9>)
- **deps:** bump undici from 7.16.0 to 7.18.2 (#323 <https://redirect.github.com/actions/create-github-app-token/issues/323>) (b4f638f <https://github.com/actions/create-github-app-token/commit/b4f638f48ee0dcdbb0bc646c48e4cb2a2de847fe>)

<h2>v3.0.0-beta.5</h2>
<h1>3.0.0-beta.5 <https://github.com/actions/create-github-app-token/compare/v3.0.0-beta.4...v3.0.0-beta.5> (2026-03-13)</h1>

- fix!: require `NODE_USE_ENV_PROXY` for proxy support (#342 <https://redirect.github.com/actions/create-github-app-token/issues/342>) (d53a1cd <https://github.com/actions/create-github-app-token/commit/d53a1cdfde844c958786293adcaf739ecb8b5eb9>)

<h3>BREAKING CHANGES</h3>

- Custom proxy handling has been removed. If you use HTTP_PROXY or HTTPS_PROXY, you must now also set NODE_USE_ENV_PROXY=1 on the action step.

<h2>v3.0.0-beta.4</h2>
<h1>3.0.0-beta.4 <https://github.com/actions/create-github-app-token/compare/v3.0.0-beta.3...v3.0.0-beta.4> (2026-03-13)</h1>
<h3>Bug Fixes</h3>

- **deps:** bump `@​octokit/auth-app` from 7.2.1 to 8.0.1 (#257 <https://redirect.github.com/actions/create-github-app-token/issues/257>) (bef1eaf <https://github.com/actions/create-github-app-token/commit/bef1eaf1c0ac2b148ee2a0a74c65fbe6db0631f1>)
- **deps:** bump `@​octokit/request` from 9.2.3 to 10.0.2 (#256 <https://redirect.github.com/actions/create-github-app-token/issues/256>) (5d7307b <https://github.com/actions/create-github-app-token/commit/5d7307be63501c0070c634b0ae8fec74e8208130>)
- **deps:** bump glob from 10.4.5 to 10.5.0 (#305 <https://redirect.github.com/actions/create-github-app-token/issues/305>) (5480f43 <https://github.com/actions/create-github-app-token/commit/5480f4325a18c025ee16d7e081413854624e9edc>)
- **deps:** bump p-retry from 6.2.1 to 7.1.0 (#294 <https://redirect.github.com/actions/create-github-app-token/issues/294>) (dce3be8 <https://github.com/actions/create-github-app-token/commit/dce3be8b284f45e65caed11a610e2bef738d15b4>)

</blockquote>
... (truncated)

Commits

- `f8d387b` <https://github.com/actions/create-github-app-token/commit/f8d387b68d61c58ab83c6c016672934102569859> build(release): 3.0.0 [skip ci]
- `d2129bd` <https://github.com/actions/create-github-app-token/commit/d2129bd463d4feb8723edeea9437baa7db58e41e> style: remove extra blank line in release workflow
- `77b94ef` <https://github.com/actions/create-github-app-token/commit/77b94efc3e5f99a45abdd163fe04a4ebb95e98d6> build: refresh generated artifacts
- `3ab4c66` <https://github.com/actions/create-github-app-token/commit/3ab4c6689898955f913a485593b36b197c6dbbdc> chore: move undici to devDependencies
- `739cf66` <https://github.com/actions/create-github-app-token/commit/739cf66feb937a443e4b6b7626bedd98f9fef6df> docs: update README action versions
- `db40289` <https://github.com/actions/create-github-app-token/commit/db40289976a36527816d4f6f45765fdee71f134b> build(deps): bump actions versions in test.yml
- `496a7ac` <https://github.com/actions/create-github-app-token/commit/496a7ac4eb472eeac44d67818d1ce7f5e9e5fc97> test: migrate from AVA to Node.js native test runner (#346 <https://redirect.github.com/actions/create-github-app-token/issues/346>)
- `3870dc3` <https://github.com/actions/create-github-app-token/commit/3870dc3051e3f1fc3a2faa17bcbb00f31fe1dd6c> Rename end-to-end proxy job in test workflow
- `4451bcb` <https://github.com/actions/create-github-app-token/commit/4451bcbc139f8124b0bf04f968ea2586b17df458> fix!: require `NODE_USE_ENV_PROXY` for proxy support (#342 <https://redirect.github.com/actions/create-github-app-token/issues/342>)
- `dce0ab0` <https://github.com/actions/create-github-app-token/commit/dce0ab05f36f30b22fd14289fd36655c618e4e8e> fix: remove custom proxy handling (#143 <https://redirect.github.com/actions/create-github-app-token/issues/143>)
- Additional commits viewable in compare view <https://github.com/actions/create-github-app-token/compare/29824e69f54612133e76f7eaac726eef6c875baf...f8d387b68d61c58ab83c6c016672934102569859>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/create-github-app-token&package-manager=github_actions&previous-version=2.2.1&new-version=3.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500376
base-commit: 9dcdce2ddcdbcbd7b5cf42987f47914ed29642f5
