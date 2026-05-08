From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 4.5.0 to 4.5.1
Date: Fri, 08 May 2026 11:27:36 +0000
Message-ID: <518034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518034
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.5.0 to 4.5.1.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.5.1</h2>
<h2>What's Changed</h2>
Bug fix for [`comment_style: summary` drops conflict-resolution instructions #633 <https://redirect.github.com/korthout/backport-action/issues/633>](korthout/backport-action#633 <https://redirect.github.com/korthout/backport-action/issues/633>)

- Post resolve-conflicts comment on draft PR in summary mode by `@​korthout` <https://github.com/korthout> in korthout/backport-action#634 <https://redirect.github.com/korthout/backport-action/pull/634>

<h2>Updated dependencies</h2>

- Update korthout/backport-action action to v4.5.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#627 <https://redirect.github.com/korthout/backport-action/pull/627>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#632 <https://redirect.github.com/korthout/backport-action/pull/632>

<h2>Maintenance changes</h2>

- Enable summary comment style for our own backport workflow by `@​korthout` <https://github.com/korthout> in korthout/backport-action#628 <https://redirect.github.com/korthout/backport-action/pull/628>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.5.0...v4.5.1 <https://github.com/korthout/backport-action/compare/v4.5.0...v4.5.1>
</blockquote>

Commits

- `bf97bcf` <https://github.com/korthout/backport-action/commit/bf97bcfb53d5250af8b9a15fab0f56158a63b224> dist: release 4.5.1
- `5751715` <https://github.com/korthout/backport-action/commit/5751715e0b58371d5f8f2abee1be25a9301020f5> dist: build new artifacts
- `d7640ad` <https://github.com/korthout/backport-action/commit/d7640ad5989654c79f4b7d037428570f6588a901> Merge pull request #634 <https://redirect.github.com/korthout/backport-action/issues/634> from korthout/summary-conflict-resolution-instructions
- `4da98db` <https://github.com/korthout/backport-action/commit/4da98dbf692cc76e37f29668b775d4513875690d> fix: post resolve-conflicts comment on draft PR in summary mode
- `0b636e5` <https://github.com/korthout/backport-action/commit/0b636e5db0e0c10fdb30276f1d0e65fc73be97e6> refactor: extract draft-PR conflict comment helper
- `9ec6a2d` <https://github.com/korthout/backport-action/commit/9ec6a2dff86d54a8756cbd9a4087226dae4f6aba> test: cover draft-PR conflict comment in summary mode
- `ce302ba` <https://github.com/korthout/backport-action/commit/ce302ba13bd4c6acb0fb50dd76580f87ad3c4807> Merge pull request #632 <https://redirect.github.com/korthout/backport-action/issues/632> from korthout/renovate/lock-file-maintenance
- `5cc454f` <https://github.com/korthout/backport-action/commit/5cc454f5a818297f66cda856fd2c31fce41ed427> Lock file maintenance
- `2315a7c` <https://github.com/korthout/backport-action/commit/2315a7cca1e8bae3e8344ac04b67093e4409ca66> Merge pull request #628 <https://redirect.github.com/korthout/backport-action/issues/628> from korthout/enable-summary-comment-style
- `cdc3b59` <https://github.com/korthout/backport-action/commit/cdc3b59816561e438eb87e0339b70ea932cf8e94> ci: opt the backport workflow into summary comment style
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/7c3f6cd5843cac11bc59a04a1b7699af93261670...bf97bcfb53d5250af8b9a15fab0f56158a63b224>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.5.0&new-version=4.5.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518034
base-commit: 8554fb1b7455107dda8184fff913e601254ab527
