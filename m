From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/download-artifact from 6.0.0 to 7.0.0
Date: Mon, 15 Dec 2025 11:03:30 +0000
Message-ID: <470996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470996
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/download-artifact](https://github.com/actions/download-artifact) from 6.0.0 to 7.0.0.

Release notes
*Sourced from actions/download-artifact's releases <https://github.com/actions/download-artifact/releases>.*
<blockquote>
<h2>v7.0.0</h2>
<h2>v7 - What's new</h2>
<blockquote>
[!IMPORTANT]
actions/download-artifact@v7 now runs on Node.js 24 (`runs.using: node24`) and requires a minimum Actions Runner version of 2.327.1. If you are using self-hosted runners, ensure they are updated before upgrading.
</blockquote>
<h3>Node.js 24</h3>
This release updates the runtime to Node.js 24. v6 had preliminary support for Node 24, however this action was by default still running on Node.js 20. Now this action by default will run on Node.js 24.
<h2>What's Changed</h2>

- Update GHES guidance to include reference to Node 20 version by `@​patrikpolyak` <https://github.com/patrikpolyak> in actions/download-artifact#440 <https://redirect.github.com/actions/download-artifact/pull/440>
- Download Artifact Node24 support by `@​salmanmkc` <https://github.com/salmanmkc> in actions/download-artifact#415 <https://redirect.github.com/actions/download-artifact/pull/415>
- fix: update `@​actions/artifact` to fix Node.js 24 punycode deprecation by `@​salmanmkc` <https://github.com/salmanmkc> in actions/download-artifact#451 <https://redirect.github.com/actions/download-artifact/pull/451>
- prepare release v7.0.0 for Node.js 24 support by `@​salmanmkc` <https://github.com/salmanmkc> in actions/download-artifact#452 <https://redirect.github.com/actions/download-artifact/pull/452>

<h2>New Contributors</h2>

- `@​patrikpolyak` <https://github.com/patrikpolyak> made their first contribution in actions/download-artifact#440 <https://redirect.github.com/actions/download-artifact/pull/440>
- `@​salmanmkc` <https://github.com/salmanmkc> made their first contribution in actions/download-artifact#415 <https://redirect.github.com/actions/download-artifact/pull/415>

**Full Changelog**: https://github.com/actions/download-artifact/compare/v6.0.0...v7.0.0 <https://github.com/actions/download-artifact/compare/v6.0.0...v7.0.0>
</blockquote>

Commits

- `37930b1` <https://github.com/actions/download-artifact/commit/37930b1c2abaa49bbe596cd826c3c89aef350131> Merge pull request #452 <https://redirect.github.com/actions/download-artifact/issues/452> from actions/download-artifact-v7-release
- `72582b9` <https://github.com/actions/download-artifact/commit/72582b9e0acd370909e83fa4a1fd0fca3ad452d8> doc: update readme
- `0d2ec9d` <https://github.com/actions/download-artifact/commit/0d2ec9d4cbcefe257d822f108de2a1f15f8da9f6> chore: release v7.0.0 for Node.js 24 support
- `fd7ae8f` <https://github.com/actions/download-artifact/commit/fd7ae8fda6dc16277a9ffbc91cdb0eedf156e912> Merge pull request #451 <https://redirect.github.com/actions/download-artifact/issues/451> from actions/fix-storage-blob
- `d484700` <https://github.com/actions/download-artifact/commit/d484700543354b15886d6a52910cf61b7f1d2b27> chore: restore minimatch.dep.yml license file
- `03a8080` <https://github.com/actions/download-artifact/commit/03a808050efe42bb6ad85281890afd4e4546672c> chore: remove obsolete dependency license files
- `56fe6d9` <https://github.com/actions/download-artifact/commit/56fe6d904b0968950f8b68ea17774c54973ed5e2> chore: update `@​actions/artifact` license file to 5.0.1
- `8e3ebc4` <https://github.com/actions/download-artifact/commit/8e3ebc4ab4d2e095e5eb44ba1a4a53b6b03976ad> chore: update package-lock.json with `@​actions/artifact``@​5` <https://github.com/5>.0.1
- `1e3c4b4` <https://github.com/actions/download-artifact/commit/1e3c4b4d4906c98ab57453c24efefdf16c078044> fix: update `@​actions/artifact` to ^5.0.0 for Node.js 24 punycode fix
- `458627d` <https://github.com/actions/download-artifact/commit/458627d354794c71bc386c8d5839d20b5885fe2a> chore: use local `@​actions/artifact` package for Node.js 24 testing
- Additional commits viewable in compare view <https://github.com/actions/download-artifact/compare/018cc2cf5baa6db3ef3c5f8a56943fffe632ef53...37930b1c2abaa49bbe596cd826c3c89aef350131>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/download-artifact&package-manager=github_actions&previous-version=6.0.0&new-version=7.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/470996
base-commit: c8ee283d51021d01b1007a554e26505d8d47c22d
