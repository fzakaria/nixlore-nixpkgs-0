From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 4.0.0 to 4.0.1
Date: Mon, 22 Dec 2025 11:03:07 +0000
Message-ID: <473248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473248
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.0.0 to 4.0.1.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.0.1</h2>
<h2>What's Changed</h2>
This patch fixes a bug where environment variables were no longer passed to git since `v4.0.0`. For instance, this prevented the action to sign commits with GPG using variables like `GNUPGHOME`. With this fix, environment variables are provided to git again.

- fix: pass existing environment variables when executing git by `@​yafanasiev` <https://github.com/yafanasiev> in korthout/backport-action#527 <https://redirect.github.com/korthout/backport-action/pull/527>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.0.0...v4.0.1 <https://github.com/korthout/backport-action/compare/v4.0.0...v4.0.1>
</blockquote>

Commits

- `c656f5d` <https://github.com/korthout/backport-action/commit/c656f5d5851037b2b38fb5db2691a03fa229e3b2> dist: release 4.0.1
- `3202288` <https://github.com/korthout/backport-action/commit/32022884444d3c3be89a3199c50ecc9d774583f4> Merge pull request #527 <https://redirect.github.com/korthout/backport-action/issues/527> from yafanasiev/fix-git-command-env
- `386e43b` <https://github.com/korthout/backport-action/commit/386e43b2aac91cf1158be3aabdaa95f4922658cb> fix: pass existing environment variables when executing git
- `2e1ecda` <https://github.com/korthout/backport-action/commit/2e1ecda8b5ae3c85a2b7c5804a475d4e436a3c73> Merge pull request #525 <https://redirect.github.com/korthout/backport-action/issues/525> from korthout/renovate/korthout-backport-action-4.x
- `2c7404d` <https://github.com/korthout/backport-action/commit/2c7404dc6d504a8d7f75631861cc52ddd84fdeaf> Update korthout/backport-action action to v4
- `cb62ed3` <https://github.com/korthout/backport-action/commit/cb62ed352a633c5daf768676e9d53900d3768253> dist: release 4.1.0-SNAPSHOT
- See full diff in compare view <https://github.com/korthout/backport-action/compare/3634249d418881baa47fd6bae694506145f7a61b...c656f5d5851037b2b38fb5db2691a03fa229e3b2>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.0.0&new-version=4.0.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/473248
base-commit: 28dda07dfda7267532d2f17e6584f4cf35d834eb
