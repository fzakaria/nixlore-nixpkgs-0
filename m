From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 3.4.1 to 4.0.0
Date: Mon, 15 Dec 2025 11:03:35 +0000
Message-ID: <470997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470997
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 3.4.1 to 4.0.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.0.0</h2>
<h2>What's Changed</h2>
The action now requires Node 24 to run, which is a breaking change. Runner version 2.327.1 <https://github.com/actions/runner/releases/tag/v2.327.1> or higher is required from now on.

- Use node 24 by `@​korthout` <https://github.com/korthout> in korthout/backport-action#523 <https://redirect.github.com/korthout/backport-action/pull/523>

<h2>Other changes</h2>

- refactor: use `@​actions/exec` instead of execa by `@​yafanasiev` <https://github.com/yafanasiev> in korthout/backport-action#510 <https://redirect.github.com/korthout/backport-action/pull/510>
- Prepare for v4 release by `@​korthout` <https://github.com/korthout> in korthout/backport-action#524 <https://redirect.github.com/korthout/backport-action/pull/524>

<h2>Updated dependencies</h2>

- Update dependency ts-jest to v29.4.5 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#511 <https://redirect.github.com/korthout/backport-action/pull/511>
- Update dependency ts-jest to v29.4.6 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#520 <https://redirect.github.com/korthout/backport-action/pull/520>
- Update dependency prettier to v3.7.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#517 <https://redirect.github.com/korthout/backport-action/pull/517>
- Update dependency `@​actions/core` to v2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#521 <https://redirect.github.com/korthout/backport-action/pull/521>
- Update dependency `@​actions/exec` to v2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#522 <https://redirect.github.com/korthout/backport-action/pull/522>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v3.4.1...v4.0.0 <https://github.com/korthout/backport-action/compare/v3.4.1...v4.0.0>
</blockquote>

Commits

- `3634249` <https://github.com/korthout/backport-action/commit/3634249d418881baa47fd6bae694506145f7a61b> dist: release 4.0.0
- `e2a0749` <https://github.com/korthout/backport-action/commit/e2a07492de18427732395a55efeafdb6f90a8caf> Merge pull request #524 <https://redirect.github.com/korthout/backport-action/issues/524> from korthout/korthout-release-v4
- `3781259` <https://github.com/korthout/backport-action/commit/378125976898979064cbb5535744d060120f34c8> docs: prepare for v4
- `d85d794` <https://github.com/korthout/backport-action/commit/d85d7942e4d56cf3710f2ef60ea195db9b53cca4> Merge pull request #523 <https://redirect.github.com/korthout/backport-action/issues/523> from korthout/korthout-501-node-24
- `b503286` <https://github.com/korthout/backport-action/commit/b503286eccbb5c717110b5373b3b8e5aa4c03fb6> build: switch to ES2024 as ts target
- `8e02fa8` <https://github.com/korthout/backport-action/commit/8e02fa84f6cc9369c01d14c8609036406fac0567> build: remove option comments from tsconfig
- `af132ca` <https://github.com/korthout/backport-action/commit/af132ca4235d0846a06d5fa3e8d0c48431194414> build: use node24 to run action
- `2e5f3e2` <https://github.com/korthout/backport-action/commit/2e5f3e2b6e609c3ae5f49add9d869eb454e7ce6f> dist: build new artifacts
- `75ae242` <https://github.com/korthout/backport-action/commit/75ae24267b1be664f1761a389863d6ca8acc94d4> Merge pull request #522 <https://redirect.github.com/korthout/backport-action/issues/522> from korthout/renovate/actions-exec-2.x
- `79f66cb` <https://github.com/korthout/backport-action/commit/79f66cb446b6ac21a74aacac5ac7da3180792d97> Update dependency `@​actions/exec` to v2
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/d07416681cab29bf2661702f925f020aaa962997...3634249d418881baa47fd6bae694506145f7a61b>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=3.4.1&new-version=4.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/470997
base-commit: c8ee283d51021d01b1007a554e26505d8d47c22d
