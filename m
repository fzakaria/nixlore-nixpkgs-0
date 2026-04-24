From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 4.3.0 to 4.4.0
Date: Fri, 24 Apr 2026 11:23:20 +0000
Message-ID: <513060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513060
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.3.0 to 4.4.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.4.0</h2>
<h2>What's Changed</h2>
The new `add_reviewers` <https://github.com/korthout/backport-action#add_reviewers> and `add_team_reviewers` <https://github.com/korthout/backport-action#add_team_reviewers> inputs allow backport-action to request a review on the created backport pull request from the users and teams specified. These inputs can be used in simple setups where you want a particular user to always review, as well as in advanced setups where reviewers are determined in a separate workflow step. You can use these inputs in addition to any of the other reviewer inputs. Thanks for another great contribution `@​mvlassis` <https://github.com/mvlassis>!

- feat: Add add_reviewers and add_team_reviewers inputs by `@​mvlassis` <https://github.com/mvlassis> in korthout/backport-action#588 <https://redirect.github.com/korthout/backport-action/pull/588>

Backport-action no longer instructs users to force-push (with a lease) in the manual instructions for conflicts when using the `draft_commit_conflicts` option for the experimental `conflict_resolution` <https://github.com/korthout/backport-action/#conflict_resolution> input. When running these instructions locally, the cherry-pick would fail due to conflicts, and the force push could push back the branch to its base, effectively closing the PR. This was confusing and added to the manual effort needed. Instead, users should resolve conflicts locally and push changes only when they are ready. Thanks for the fix `@​ChrisKujawa` <https://github.com/ChrisKujawa>!

- refactor: rm force push mentioning by `@​ChrisKujawa` <https://github.com/ChrisKujawa> in korthout/backport-action#594 <https://redirect.github.com/korthout/backport-action/pull/594>

<h2>Updated dependencies</h2>

- Update korthout/backport-action action to v4.3.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#583 <https://redirect.github.com/korthout/backport-action/pull/583>
- Update dependency vitest to v4.1.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#584 <https://redirect.github.com/korthout/backport-action/pull/584>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#587 <https://redirect.github.com/korthout/backport-action/pull/587>
- Update dependency vitest to v4.1.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#586 <https://redirect.github.com/korthout/backport-action/pull/586>
- Update dependency esbuild to v0.28.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#589 <https://redirect.github.com/korthout/backport-action/pull/589>
- Update dependency `@​types/node` to v24.12.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#590 <https://redirect.github.com/korthout/backport-action/pull/590>
- Update dependency typescript to v6 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#585 <https://redirect.github.com/korthout/backport-action/pull/585>
- Update dependency `@​actions/github` to v9.1.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#596 <https://redirect.github.com/korthout/backport-action/pull/596>
- Update dependency vitest to v4.1.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#597 <https://redirect.github.com/korthout/backport-action/pull/597>
- Update dependency prettier to v3.8.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#598 <https://redirect.github.com/korthout/backport-action/pull/598>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#601 <https://redirect.github.com/korthout/backport-action/pull/601>
- Update actions/setup-node action to v6.4.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#602 <https://redirect.github.com/korthout/backport-action/pull/602>
- Update dependency typescript to v6.0.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#600 <https://redirect.github.com/korthout/backport-action/pull/600>
- Update dependency prettier to v3.8.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#599 <https://redirect.github.com/korthout/backport-action/pull/599>

<h2>Maintenance changes</h2>

- Add integration test suite with FakeGithub and real-git tests by `@​korthout` <https://github.com/korthout> in korthout/backport-action#592 <https://redirect.github.com/korthout/backport-action/pull/592>
- fix: convert test helpers from execSync to async exec by `@​korthout` <https://github.com/korthout> in korthout/backport-action#595 <https://redirect.github.com/korthout/backport-action/pull/595>
- ci: replace gha-find-replace with sed by `@​korthout` <https://github.com/korthout> in korthout/backport-action#603 <https://redirect.github.com/korthout/backport-action/pull/603>
- Add merge queue support and Renovate automerge by `@​korthout` <https://github.com/korthout> in korthout/backport-action#604 <https://redirect.github.com/korthout/backport-action/pull/604>
- Remove merge queue support by `@​korthout` <https://github.com/korthout> in korthout/backport-action#605 <https://redirect.github.com/korthout/backport-action/pull/605>

<h2>New Contributors</h2>

- `@​ChrisKujawa` <https://github.com/ChrisKujawa> made their first contribution in korthout/backport-action#594 <https://redirect.github.com/korthout/backport-action/pull/594>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.3.0...v4.4.0 <https://github.com/korthout/backport-action/compare/v4.3.0...v4.4.0>
</blockquote>

Commits

- `ad30f01` <https://github.com/korthout/backport-action/commit/ad30f01dbe543be4a24431001c38f3617af8c745> dist: release 4.4.0
- `8aca42f` <https://github.com/korthout/backport-action/commit/8aca42f8335bcafe707f9706788eb95f96d2f3da> Merge pull request #603 <https://redirect.github.com/korthout/backport-action/issues/603> from korthout/korthout-replace-unmaintained-dep
- `ddc4af9` <https://github.com/korthout/backport-action/commit/ddc4af9709c9248053d70c6abdd1b7b18e9bfe3c> Merge pull request #605 <https://redirect.github.com/korthout/backport-action/issues/605> from korthout/korthout-remove-merge-queue-mentions
- `5f68283` <https://github.com/korthout/backport-action/commit/5f682831911be5e929e11b35a5f15f9a1cfe4b40> Remove merge_group trigger from CI
- `d66fa8b` <https://github.com/korthout/backport-action/commit/d66fa8be0b65058ffc29818588686a92e6e422ff> Remove merge queue references from CI.md
- `5a2adb9` <https://github.com/korthout/backport-action/commit/5a2adb9588f961f5abc8760c0d31bdd44d1eebed> Merge pull request #604 <https://redirect.github.com/korthout/backport-action/issues/604> from korthout/korthout-merge-queue-support
- `ecd9f91` <https://github.com/korthout/backport-action/commit/ecd9f9190bdd0b4e0d04ddb41f8c2980aa98be9c> Enable platformAutomerge for Renovate
- `1dd801a` <https://github.com/korthout/backport-action/commit/1dd801a7b32f90c4f0b0394ad937a5b384c70f8c> Add CI design documentation
- `69d066b` <https://github.com/korthout/backport-action/commit/69d066b01004d85f981469184f9d0b4ac3e98c68> ci: validate version inputs are semver
- `96be5aa` <https://github.com/korthout/backport-action/commit/96be5aa30fe33ad809088fa19baa20ff6d7b2ab1> ci: verify version replacement in release workflow
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/3c06f323a58619da1e8522229ebc8d5de2633e46...ad30f01dbe543be4a24431001c38f3617af8c745>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.3.0&new-version=4.4.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/513060
base-commit: 8ed5b172d322934dc514507b7c9ab3ad16c4a6d7
