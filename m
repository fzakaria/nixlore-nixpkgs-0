From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/cachix-action from 1eb2ef646ac0255473d23a5907ad7b04ce94065c to 5f2d7c5294214f71b873db4b969586b980625e71
Date: Fri, 15 May 2026 11:25:50 +0000
Message-ID: <520405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520405
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from 1eb2ef646ac0255473d23a5907ad7b04ce94065c to 5f2d7c5294214f71b873db4b969586b980625e71.

Changelog
*Sourced from cachix/cachix-action's changelog <https://github.com/cachix/cachix-action/blob/master/RELEASE.md>.*
<blockquote>
<h1>Release</h1>

- Create and push a new tag:
<pre lang="console">`git tag v17
git push origin v17
`</pre>
- Wait for CI to pass.
- Create a release <https://github.com/cachix/cachix-action/releases/new> for the new tag.
- Move the major version tag to the latest release:
<pre lang="console">`git tag -fa v17
git push origin v17 --force
`</pre>

</blockquote>

Commits

- `5f2d7c5` <https://github.com/cachix/cachix-action/commit/5f2d7c5294214f71b873db4b969586b980625e71> fix: await main functions
- `4ee5453` <https://github.com/cachix/cachix-action/commit/4ee54539d70638c5ce6c547ec6765bea7af27c00> rebuilt dist
- `9f82c7e` <https://github.com/cachix/cachix-action/commit/9f82c7e3322d9b4c3a65cb2cef2eea15c41ba3e6> fix: ensure that the post-build hook never fails
- `a593539` <https://github.com/cachix/cachix-action/commit/a593539ec5b1ba1eb95f89a396efd45ca2cdaf5d> ci: add a workflow to auto-bump version in README
- `8d6d4b9` <https://github.com/cachix/cachix-action/commit/8d6d4b9006df1043eb58997a65c1eb7ae12056fb> docs: add release and contributing docs
- `6505427` <https://github.com/cachix/cachix-action/commit/6505427c13f0fc890ba714848703523a78ac3ce2> Merge pull request #213 <https://redirect.github.com/cachix/cachix-action/issues/213> from jleroux98/update-readme
- `5941c26` <https://github.com/cachix/cachix-action/commit/5941c261999ff0868bced8a2261b624a5f839338> use regular tags
- `80a630b` <https://github.com/cachix/cachix-action/commit/80a630b9fcc17e3d3afad8ff9a4f4c7b155f9957> update tags
- See full diff in compare view <https://github.com/cachix/cachix-action/compare/1eb2ef646ac0255473d23a5907ad7b04ce94065c...5f2d7c5294214f71b873db4b969586b980625e71>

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
GitHub: https://github.com/NixOS/nixpkgs/pull/520405
base-commit: 08214edb996782d349db0715217553645acbb993
