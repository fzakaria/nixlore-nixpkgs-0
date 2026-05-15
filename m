From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 4.5.1 to 4.5.2
Date: Fri, 15 May 2026 11:25:53 +0000
Message-ID: <520406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520406
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.5.1 to 4.5.2.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.5.2</h2>
<h2>What's Changed</h2>
Bug fix for [Summary comment incorrectly reports success when no target branches are found #629 <https://redirect.github.com/korthout/backport-action/issues/629>](korthout/backport-action#629 <https://redirect.github.com/korthout/backport-action/issues/629>). When the action runs but finds no targets (no matching labels and no `target_branches` input), the summary comment now explicitly states this instead of the misleading &quot;backported this pull request&quot;. The comment also hints at filtering the trigger at the workflow level so the action runs only when there's work to do, and the README usage example <https://github.com/korthout/backport-action#usage> now demonstrates that pattern with a label-prefix filter.

- Report no-targets outcome and recommend a workflow filter by `@​korthout` <https://github.com/korthout> in korthout/backport-action#636 <https://redirect.github.com/korthout/backport-action/pull/636>

<h2>Documentation</h2>
The README grew a new section on computing `target_branches` dynamically <https://github.com/korthout/backport-action#determine-target-branches-dynamically> at workflow runtime. You may need this when targets come from a config file, an API call, or a parsed `/backport &lt;branch&gt;` comment rather than labels. We also made some further improvements to the README examples. We collapsed the signing example into a `&lt;details&gt;` block, tightened the comment-trigger example, and bumped the `actions/checkout` to `v6` across examples.

- Document dynamic target_branches and refresh README examples by `@​korthout` <https://github.com/korthout> in korthout/backport-action#641 <https://redirect.github.com/korthout/backport-action/pull/641>

<h2>Updated dependencies</h2>

- Update korthout/backport-action action to v4.5.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#635 <https://redirect.github.com/korthout/backport-action/pull/635>
- Update dependency `@​types/node` to v24.12.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#638 <https://redirect.github.com/korthout/backport-action/pull/638>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#639 <https://redirect.github.com/korthout/backport-action/pull/639>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.5.1...v4.5.2 <https://github.com/korthout/backport-action/compare/v4.5.1...v4.5.2>
</blockquote>

Commits

- `6606540` <https://github.com/korthout/backport-action/commit/66065406958f46e82238fd59546f5a99e69e22aa> dist: release 4.5.2
- `413d257` <https://github.com/korthout/backport-action/commit/413d257812bfccbc4d18cacb0d0b17bc66afc8e5> Merge pull request #641 <https://redirect.github.com/korthout/backport-action/issues/641> from korthout/docs/629-dynamic-target-branches-readme
- `dbf3d7e` <https://github.com/korthout/backport-action/commit/dbf3d7effd1bcf1414d285f1b79015ffd449d603> Bump actions/checkout to v6 in README examples
- `0035616` <https://github.com/korthout/backport-action/commit/0035616e8b7848c7d5e11286165590b62f7bbcfa> Tighten signing section prose
- `c3f172c` <https://github.com/korthout/backport-action/commit/c3f172c69aac2c24fd9a3e67e78521c5dca47862> Collapse signing example into a details block
- `fae10fd` <https://github.com/korthout/backport-action/commit/fae10fd68bc24868ebb0f3fb97a1f8c5516cf99e> Document computing target_branches dynamically at workflow runtime
- `6152bfa` <https://github.com/korthout/backport-action/commit/6152bfa87d953fd597d406252a9d74bd5afc74cf> Drop obsolete bot-id filter from README workflow example
- `299312a` <https://github.com/korthout/backport-action/commit/299312a06fa0aaa1d5d0c32d5b2cbd0f6e0b06e1> Clarify target_branches works standalone or with labels
- `0356078` <https://github.com/korthout/backport-action/commit/0356078755abbd50b52d4808decd908ce9ac71aa> Document README/action.yml input-doc sync rule in CLAUDE.md
- `20acf50` <https://github.com/korthout/backport-action/commit/20acf508c77dc52e4f7574be688a588389f262e2> Merge pull request #639 <https://redirect.github.com/korthout/backport-action/issues/639> from korthout/renovate/lock-file-maintenance
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/bf97bcfb53d5250af8b9a15fab0f56158a63b224...66065406958f46e82238fd59546f5a99e69e22aa>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.5.1&new-version=4.5.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/520406
base-commit: 08214edb996782d349db0715217553645acbb993
