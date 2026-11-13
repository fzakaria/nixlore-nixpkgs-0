From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 4.7.0 to 4.7.1
Date: Fri, 13 Nov 2026 11:24:28 +0000
Message-ID: <587617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587617
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.7.0 to 4.7.1.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.7.1</h2>
<h2>What's Changed</h2>
Thanks to a contribution by `@​jrasm91` <https://github.com/jrasm91>, backports no longer fail when you combine `auto_merge_enabled: true` with `experimental.conflict_resolution: draft_commit_conflicts`. Previously, when a cherry-pick conflicted, the action created the draft backport pull request and then tried to enable auto-merge on it. GitHub doesn't allow auto-merging of drafts, so the backport was reported as an unexpected failure, `was_successful` was false, and the draft backport pull request didn't receive instructions on how to resolve the conflict.
Now the action doesn't attempt auto-merge on a draft backport pull request and logs it. The backport is reported as drafted with conflicts, and the draft receives the conflict-resolution instructions as usual. With `comment_style: summary`, that looks like this:
<blockquote>
<table>
<thead>
<tr>
<th>Target</th>
<th>Status</th>
</tr>
</thead>
<tbody>
<tr>
<td>`stable/8.7`</td>
<td>:warning: Drafted with conflicts #612 <https://redirect.github.com/korthout/backport-action/issues/612></td>
</tr>
</tbody>
</table>
</blockquote>
Auto-merge stays off for the draft. You can enable it once you've resolved the conflicts.

- Skip auto-merge for draft backport pull requests by `@​jrasm91` <https://github.com/jrasm91> in korthout/backport-action#793 <https://redirect.github.com/korthout/backport-action/pull/793>, backported in korthout/backport-action#797 <https://redirect.github.com/korthout/backport-action/pull/797>

<h2>New Contributors</h2>

- `@​jrasm91` <https://github.com/jrasm91> made their first contribution in korthout/backport-action#793 <https://redirect.github.com/korthout/backport-action/pull/793>

<h2>Updated dependencies</h2>

- Update dependency vitest to v5.0.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#722 <https://redirect.github.com/korthout/backport-action/pull/722>
- Update korthout/backport-action action to v4.7.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#723 <https://redirect.github.com/korthout/backport-action/pull/723>
- Update dependency `@​types/node` to v24.19.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#724 <https://redirect.github.com/korthout/backport-action/pull/724>
- Update dependency vitest to v5.0.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#728 <https://redirect.github.com/korthout/backport-action/pull/728>
- Update dependency `@​types/node` to v24.19.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#729 <https://redirect.github.com/korthout/backport-action/pull/729>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#730 <https://redirect.github.com/korthout/backport-action/pull/730>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#733 <https://redirect.github.com/korthout/backport-action/pull/733>
- Update dependency `@​types/node` to v24.19.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#734 <https://redirect.github.com/korthout/backport-action/pull/734>
- Update dependency prettier to v3.9.10 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#736 <https://redirect.github.com/korthout/backport-action/pull/736>
- Update dependency vitest to v5.0.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#737 <https://redirect.github.com/korthout/backport-action/pull/737>
- Update dependency vitest to v5.0.5 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#738 <https://redirect.github.com/korthout/backport-action/pull/738>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#739 <https://redirect.github.com/korthout/backport-action/pull/739>
- Update actions/setup-node action to v7.1.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#732 <https://redirect.github.com/korthout/backport-action/pull/732>
- Update madhead/semver-utils action to v5.1.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#741 <https://redirect.github.com/korthout/backport-action/pull/741>
- Remove unused `@​types/dedent` by `@​korthout` <https://github.com/korthout> in korthout/backport-action#744 <https://redirect.github.com/korthout/backport-action/pull/744>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#745 <https://redirect.github.com/korthout/backport-action/pull/745>

<h2>Maintenance changes</h2>

- Add decision-brief skill for product decisions by `@​korthout` <https://github.com/korthout> in korthout/backport-action#742 <https://redirect.github.com/korthout/backport-action/pull/742>
- Record past product decisions as ADRs by `@​korthout` <https://github.com/korthout> in korthout/backport-action#746 <https://redirect.github.com/korthout/backport-action/pull/746>
- Define the contract that breaking changes are judged by by `@​korthout` <https://github.com/korthout> in korthout/backport-action#748 <https://redirect.github.com/korthout/backport-action/pull/748>
- Group breaking fixes by contract element in a milestone by `@​korthout` <https://github.com/korthout> in korthout/backport-action#751 <https://redirect.github.com/korthout/backport-action/pull/751>
- Run backport workflow on merged pull requests by `@​korthout` <https://github.com/korthout> in korthout/backport-action#761 <https://redirect.github.com/korthout/backport-action/pull/761>, backported in korthout/backport-action#763 <https://redirect.github.com/korthout/backport-action/pull/763>
- Move the next-preview tag of the branch's major by `@​korthout` <https://github.com/korthout> in korthout/backport-action#764 <https://redirect.github.com/korthout/backport-action/pull/764>, backported in korthout/backport-action#766 <https://redirect.github.com/korthout/backport-action/pull/766>
- Only run our Backport workflow for pull requests to backport by `@​korthout` <https://github.com/korthout> in korthout/backport-action#779 <https://redirect.github.com/korthout/backport-action/pull/779>, backported in korthout/backport-action#781 <https://redirect.github.com/korthout/backport-action/pull/781>
- Keep Node.js versions in line with the action runtime by `@​korthout` <https://github.com/korthout> in korthout/backport-action#786 <https://redirect.github.com/korthout/backport-action/pull/786>, backported in korthout/backport-action#787 <https://redirect.github.com/korthout/backport-action/pull/787>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.7.0...v4.7.1 <https://github.com/korthout/backport-action/compare/v4.7.0...v4.7.1>
</blockquote>

Commits

- `0ebd44f` <https://github.com/korthout/backport-action/commit/0ebd44f9c79a4a0a171200dcdcceec3ed9ca732f> dist: release 4.7.1
- `a4743eb` <https://github.com/korthout/backport-action/commit/a4743eb573124bbfcb93cfe448782776927546ca> dist: build new artifacts
- `f3f9f88` <https://github.com/korthout/backport-action/commit/f3f9f885773f3bfbc3dc48cfef2e9dc1f3296a43> Merge pull request #797 <https://redirect.github.com/korthout/backport-action/issues/797> from korthout/backport-793-to-release-v4
- `029c104` <https://github.com/korthout/backport-action/commit/029c10461fc66b2d04e024c4910b8933128cd687> Assert auto-merge on the created draft pull request
- `909abe7` <https://github.com/korthout/backport-action/commit/909abe7514066c4a28cdbd354ca2201ae5dee9c0> Document skipped auto-merge under draft_commit_conflicts
- `3a3b0ef` <https://github.com/korthout/backport-action/commit/3a3b0efa3587cc8fd23e6757b991e855ad1226ec> Log when auto-merge is skipped for a draft pull request
- `b5e4f7d` <https://github.com/korthout/backport-action/commit/b5e4f7d827f36f466e18e8a2069ffa9d22f4d8af> Use GitHub's draft state to decide on auto-merge
- `35c3295` <https://github.com/korthout/backport-action/commit/35c3295819bba431efe03d9f1e5c72955826c266> Reject auto-merge on draft pull requests in FakeGithub
- `114b28a` <https://github.com/korthout/backport-action/commit/114b28acd259d0ffc40e1f937f4007b73b05c80f> fix: skip auto merge on draft prs
- `77f37c7` <https://github.com/korthout/backport-action/commit/77f37c7773e32c453a5c3e75635759a67b01c247> Merge pull request #787 <https://redirect.github.com/korthout/backport-action/issues/787> from korthout/backport-786-to-release-v4
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/8560fb503c275d433c56f05a2f64850093baa9f7...0ebd44f9c79a4a0a171200dcdcceec3ed9ca732f>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.7.0&new-version=4.7.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587617
base-commit: d5155d37c47bf51a14080ece85c4b53c68d30518
