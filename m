From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 4.2.0 to 4.3.0
Date: Fri, 27 Mar 2026 11:23:12 +0000
Message-ID: <504024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504024
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.2.0 to 4.3.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.3.0</h2>
<h2>What's Changed</h2>
The new `copy_all_reviewers` <https://github.com/korthout/backport-action#copy_all_reviewers> input allows backport-action to request a review on the backport pull request from all reviewers of the original pull request. When enabled, it requests reviews from both those who have already completed their review and those with pending review requests. You can use it in addition to any of the other reviewer inputs. Thanks for the great contribution `@​mvlassis` <https://github.com/mvlassis>!

- feat: Add `copy_all_reviewers`  input by `@​mvlassis` <https://github.com/mvlassis> in korthout/backport-action#578 <https://redirect.github.com/korthout/backport-action/pull/578>

<h2>Updated dependencies</h2>

- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#568 <https://redirect.github.com/korthout/backport-action/pull/568>
- Update dependency jest to v30.3.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#569 <https://redirect.github.com/korthout/backport-action/pull/569>
- Update dependency esbuild to v0.27.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#572 <https://redirect.github.com/korthout/backport-action/pull/572>
- Migrate jest to vitest by `@​korthout` <https://github.com/korthout> in korthout/backport-action#573 <https://redirect.github.com/korthout/backport-action/pull/573>
- Update dependency vitest to v3.2.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#574 <https://redirect.github.com/korthout/backport-action/pull/574>
- Update dependency `@​types/node` to v24.12.0 - autoclosed by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#575 <https://redirect.github.com/korthout/backport-action/pull/575>
- Update dependency vitest to v4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#576 <https://redirect.github.com/korthout/backport-action/pull/576>
- Update EndBug/add-and-commit action to v10 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#580 <https://redirect.github.com/korthout/backport-action/pull/580>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#581 <https://redirect.github.com/korthout/backport-action/pull/581>

<h2>New Contributors</h2>

- `@​mvlassis` <https://github.com/mvlassis> made their first contribution in korthout/backport-action#578 <https://redirect.github.com/korthout/backport-action/pull/578>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.2.0...v4.3.0 <https://github.com/korthout/backport-action/compare/v4.2.0...v4.3.0>
</blockquote>

Commits

- `3c06f32` <https://github.com/korthout/backport-action/commit/3c06f323a58619da1e8522229ebc8d5de2633e46> dist: release 4.3.0
- `b283760` <https://github.com/korthout/backport-action/commit/b2837605250319ed2c6dc123d5a1968ada17d013> dist: build new artifacts
- `e0f03cd` <https://github.com/korthout/backport-action/commit/e0f03cd86dc2b9e4a90c7385d12f5a4c8fafd635> Merge pull request #581 <https://redirect.github.com/korthout/backport-action/issues/581> from korthout/renovate/lock-file-maintenance
- `d88a701` <https://github.com/korthout/backport-action/commit/d88a701bb0012376501e3222cb560b2e9f9a4968> Lock file maintenance
- `3516fc6` <https://github.com/korthout/backport-action/commit/3516fc64469a8fde25657ce2b5329670db5ece1b> Merge pull request #580 <https://redirect.github.com/korthout/backport-action/issues/580> from korthout/renovate/endbug-add-and-commit-10.x
- `786fa47` <https://github.com/korthout/backport-action/commit/786fa478ace7cb766961d20d65dc8a35d6acae2c> Merge pull request #578 <https://redirect.github.com/korthout/backport-action/issues/578> from mvlassis/add-all-reviewers-input
- `2b7c4f1` <https://github.com/korthout/backport-action/commit/2b7c4f14a8822cea3c39feb58897e9d96545fd94> dist: build new version
- `e89d387` <https://github.com/korthout/backport-action/commit/e89d38722145aab389508b88da0e55ee88f9eae1> docs: reference alternative copy reviewers input
- `17b7854` <https://github.com/korthout/backport-action/commit/17b78543e1f55f452d2b5468ba5c07f6ca629c50> docs: sort inputs
- `a99a758` <https://github.com/korthout/backport-action/commit/a99a75847c186b1f6506bdabb44a9e4c486be17c> fix: list reviews from workflow repo
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/4aaf0e03a94ff0a619c9a511b61aeb42adea5b02...3c06f323a58619da1e8522229ebc8d5de2633e46>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.2.0&new-version=4.3.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/504024
base-commit: 832efc09b4caf6b4569fbf9dc01bec3082a00611
