From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 4.6.1 to 4.7.0
Date: Fri, 02 Oct 2026 11:25:26 +0000
Message-ID: <569409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569409
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.6.1 to 4.7.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.7.0</h2>
<h2>What's Changed</h2>
Thanks to a great contribution by `@​lexfrei` <https://github.com/lexfrei>, backports no longer fail when the target branch already contains some of the changes, for example if a specific commit was already manually cherry-picked, or on a re-run. Previously, git reported the empty cherry-pick as a conflict, so the backport failed (or opened a draft PR with `conflict_resolution: draft_commit_conflicts`).
Now the action skips those commits:

- **Some commits already on the target:** the backport PR is created as usual. The comment on the original pull request mentions the skipped commits, and a comment on the backport PR lists them.
- **All commits already on the target:** there's nothing to backport, so no PR is created. The target is skipped, just like when its backport PR already exists, and doesn't count as a failure in `was_successful`.

With `comment_style: summary`, that looks like this:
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
<td>:white_check_mark: Created #612 <https://redirect.github.com/korthout/backport-action/issues/612> — 1 commit skipped (target already contains changes)</td>
</tr>
<tr>
<td>`stable/8.6`</td>
<td>:heavy_minus_sign: Skipped (target already contains changes)</td>
</tr>
</tbody>
</table>
</blockquote>
No configuration needed to enable this. This is a bug fix released in a new minor version to avoid surprising users with new behavior.

- Skip commits the target branch already contains by `@​lexfrei` <https://github.com/lexfrei> in korthout/backport-action#705 <https://redirect.github.com/korthout/backport-action/pull/705>

<h2>New Contributors</h2>

- `@​lexfrei` <https://github.com/lexfrei> made their first contribution in korthout/backport-action#705 <https://redirect.github.com/korthout/backport-action/pull/705>

<h2>Updated dependencies</h2>

- Update korthout/backport-action action to v4.6.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#718 <https://redirect.github.com/korthout/backport-action/pull/718>
- Update dependency prettier to v3.9.9 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#720 <https://redirect.github.com/korthout/backport-action/pull/720>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#721 <https://redirect.github.com/korthout/backport-action/pull/721>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.6.1...v4.7.0 <https://github.com/korthout/backport-action/compare/v4.6.1...v4.7.0>
</blockquote>

Commits

- `8560fb5` <https://github.com/korthout/backport-action/commit/8560fb503c275d433c56f05a2f64850093baa9f7> dist: release 4.7.0
- `ed61f3e` <https://github.com/korthout/backport-action/commit/ed61f3ea25edc33b6754e20b6c4f57006969e1f6> dist: build new artifacts
- `ab5a1f2` <https://github.com/korthout/backport-action/commit/ab5a1f2a39c245a62e40d2e86b4b2301a5c6bd2f> Merge pull request #721 <https://redirect.github.com/korthout/backport-action/issues/721> from korthout/renovate/lock-file-maintenance
- `589f023` <https://github.com/korthout/backport-action/commit/589f023502874231aaf8b003fdcfea6c3a1e7e5e> Lock file maintenance
- `0bf77c7` <https://github.com/korthout/backport-action/commit/0bf77c70e9039c38f47a62f51982e74889af1bc3> Merge pull request #720 <https://redirect.github.com/korthout/backport-action/issues/720> from korthout/renovate/prettier-3.x
- `07bacb3` <https://github.com/korthout/backport-action/commit/07bacb35a2baf42f915a729df36d309e954aa336> Update dependency prettier to v3.9.9
- `04a4bac` <https://github.com/korthout/backport-action/commit/04a4bac6305d7ced7ae11f6f58020729c6fca175> dist: build new artifacts
- `09d3c41` <https://github.com/korthout/backport-action/commit/09d3c41ab439c68e1e09052ab8d8fc9155126aaa> Merge pull request #705 <https://redirect.github.com/korthout/backport-action/issues/705> from lexfrei/fix/empty-cherry-pick
- `15cff37` <https://github.com/korthout/backport-action/commit/15cff3767215191cbdf3b36f3ecfe4ec1dbea952> Add skipped commit to the glossary
- `54c8afc` <https://github.com/korthout/backport-action/commit/54c8afc92c80ac90b978546acbd3556992eb7ec3> Reword the skipped-commits comment on the backport PR
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/6b65649031ac6d18ffdfd0c0820e9436f3fde22b...8560fb503c275d433c56f05a2f64850093baa9f7>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.6.1&new-version=4.7.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569409
base-commit: af0493cbefc620a5c7b8468ede547003290b595b
