From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/checkout from 5.0.0 to 6.0.0
Date: Mon, 24 Nov 2025 12:17:06 +0000
Message-ID: <464562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464562
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 5.0.0 to 6.0.0.

Release notes
*Sourced from actions/checkout's releases <https://github.com/actions/checkout/releases>.*
<blockquote>
<h2>v6.0.0</h2>
<h2>What's Changed</h2>

- Update README to include Node.js 24 support details and requirements by `@​salmanmkc` <https://github.com/salmanmkc> in actions/checkout#2248 <https://redirect.github.com/actions/checkout/pull/2248>
- Persist creds to a separate file by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2286 <https://redirect.github.com/actions/checkout/pull/2286>
- v6-beta by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2298 <https://redirect.github.com/actions/checkout/pull/2298>
- update readme/changelog for v6 by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2311 <https://redirect.github.com/actions/checkout/pull/2311>

**Full Changelog**: https://github.com/actions/checkout/compare/v5.0.0...v6.0.0 <https://github.com/actions/checkout/compare/v5.0.0...v6.0.0>
<h2>v6-beta</h2>
<h2>What's Changed</h2>
Updated persist-credentials to store the credentials under `$RUNNER_TEMP` instead of directly in the local git config.
This requires a minimum Actions Runner version of v2.329.0 <https://github.com/actions/runner/releases/tag/v2.329.0> to access the persisted credentials for Docker container action <https://docs.github.com/en/actions/tutorials/use-containerized-services/create-a-docker-container-action> scenarios.
<h2>v5.0.1</h2>
<h2>What's Changed</h2>

- Port v6 cleanup to v5 by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2301 <https://redirect.github.com/actions/checkout/pull/2301>

**Full Changelog**: https://github.com/actions/checkout/compare/v5...v5.0.1 <https://github.com/actions/checkout/compare/v5...v5.0.1>
</blockquote>

Changelog
*Sourced from actions/checkout's changelog <https://github.com/actions/checkout/blob/main/CHANGELOG.md>.*
<blockquote>
<h1>Changelog</h1>
<h2>V6.0.0</h2>

- Persist creds to a separate file by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2286 <https://redirect.github.com/actions/checkout/pull/2286>
- Update README to include Node.js 24 support details and requirements by `@​salmanmkc` <https://github.com/salmanmkc> in actions/checkout#2248 <https://redirect.github.com/actions/checkout/pull/2248>

<h2>V5.0.1</h2>

- Port v6 cleanup to v5 by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2301 <https://redirect.github.com/actions/checkout/pull/2301>

<h2>V5.0.0</h2>

- Update actions checkout to use node 24 by `@​salmanmkc` <https://github.com/salmanmkc> in actions/checkout#2226 <https://redirect.github.com/actions/checkout/pull/2226>

<h2>V4.3.1</h2>

- Port v6 cleanup to v4 by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2305 <https://redirect.github.com/actions/checkout/pull/2305>

<h2>V4.3.0</h2>

- docs: update README.md by `@​motss` <https://github.com/motss> in actions/checkout#1971 <https://redirect.github.com/actions/checkout/pull/1971>
- Add internal repos for checking out multiple repositories by `@​mouismail` <https://github.com/mouismail> in actions/checkout#1977 <https://redirect.github.com/actions/checkout/pull/1977>
- Documentation update - add recommended permissions to Readme by `@​benwells` <https://github.com/benwells> in actions/checkout#2043 <https://redirect.github.com/actions/checkout/pull/2043>
- Adjust positioning of user email note and permissions heading by `@​joshmgross` <https://github.com/joshmgross> in actions/checkout#2044 <https://redirect.github.com/actions/checkout/pull/2044>
- Update README.md by `@​nebuk89` <https://github.com/nebuk89> in actions/checkout#2194 <https://redirect.github.com/actions/checkout/pull/2194>
- Update CODEOWNERS for actions by `@​TingluoHuang` <https://github.com/TingluoHuang> in actions/checkout#2224 <https://redirect.github.com/actions/checkout/pull/2224>
- Update package dependencies by `@​salmanmkc` <https://github.com/salmanmkc> in actions/checkout#2236 <https://redirect.github.com/actions/checkout/pull/2236>

<h2>v4.2.2</h2>

- `url-helper.ts` now leverages well-known environment variables by `@​jww3` <https://github.com/jww3> in actions/checkout#1941 <https://redirect.github.com/actions/checkout/pull/1941>
- Expand unit test coverage for `isGhes` by `@​jww3` <https://github.com/jww3> in actions/checkout#1946 <https://redirect.github.com/actions/checkout/pull/1946>

<h2>v4.2.1</h2>

- Check out other refs/* by commit if provided, fall back to ref by `@​orhantoy` <https://github.com/orhantoy> in actions/checkout#1924 <https://redirect.github.com/actions/checkout/pull/1924>

<h2>v4.2.0</h2>

- Add Ref and Commit outputs by `@​lucacome` <https://github.com/lucacome> in actions/checkout#1180 <https://redirect.github.com/actions/checkout/pull/1180>
- Dependency updates by `@​dependabot` <https://github.com/dependabot>- actions/checkout#1777 <https://redirect.github.com/actions/checkout/pull/1777>, actions/checkout#1872 <https://redirect.github.com/actions/checkout/pull/1872>

<h2>v4.1.7</h2>

- Bump the minor-npm-dependencies group across 1 directory with 4 updates by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1739 <https://redirect.github.com/actions/checkout/pull/1739>
- Bump actions/checkout from 3 to 4 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1697 <https://redirect.github.com/actions/checkout/pull/1697>
- Check out other refs/* by commit by `@​orhantoy` <https://github.com/orhantoy> in actions/checkout#1774 <https://redirect.github.com/actions/checkout/pull/1774>
- Pin actions/checkout's own workflows to a known, good, stable version. by `@​jww3` <https://github.com/jww3> in actions/checkout#1776 <https://redirect.github.com/actions/checkout/pull/1776>

<h2>v4.1.6</h2>

- Check platform to set archive extension appropriately by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1732 <https://redirect.github.com/actions/checkout/pull/1732>

<h2>v4.1.5</h2>

- Update NPM dependencies by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1703 <https://redirect.github.com/actions/checkout/pull/1703>
- Bump github/codeql-action from 2 to 3 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1694 <https://redirect.github.com/actions/checkout/pull/1694>
- Bump actions/setup-node from 1 to 4 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1696 <https://redirect.github.com/actions/checkout/pull/1696>
- Bump actions/upload-artifact from 2 to 4 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1695 <https://redirect.github.com/actions/checkout/pull/1695>

</blockquote>
... (truncated)

Commits

- `1af3b93` <https://github.com/actions/checkout/commit/1af3b93b6815bc44a9784bd300feb67ff0d1eeb3> update readme/changelog for v6 (#2311 <https://redirect.github.com/actions/checkout/issues/2311>)
- `71cf226` <https://github.com/actions/checkout/commit/71cf2267d89c5cb81562390fa70a37fa40b1305e> v6-beta (#2298 <https://redirect.github.com/actions/checkout/issues/2298>)
- `069c695` <https://github.com/actions/checkout/commit/069c6959146423d11cd0184e6accf28f9d45f06e> Persist creds to a separate file (#2286 <https://redirect.github.com/actions/checkout/issues/2286>)
- `ff7abcd` <https://github.com/actions/checkout/commit/ff7abcd0c3c05ccf6adc123a8cd1fd4fb30fb493> Update README to include Node.js 24 support details and requirements (#2248 <https://redirect.github.com/actions/checkout/issues/2248>)
- See full diff in compare view <https://github.com/actions/checkout/compare/08c6903cd8c0fde910a37f88322edcfb5dd907a8...1af3b93b6815bc44a9784bd300feb67ff0d1eeb3>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/checkout&package-manager=github_actions&previous-version=5.0.0&new-version=6.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/464562
base-commit: c206c289b87765750419fcf00781fe0867f0c85c
