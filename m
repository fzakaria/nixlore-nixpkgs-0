From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/upload-artifact from 5.0.0 to 6.0.0
Date: Mon, 15 Dec 2025 11:03:25 +0000
Message-ID: <470995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470995
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/upload-artifact](https://github.com/actions/upload-artifact) from 5.0.0 to 6.0.0.

Release notes
*Sourced from actions/upload-artifact's releases <https://github.com/actions/upload-artifact/releases>.*
<blockquote>
<h2>v6.0.0</h2>
<h2>v6 - What's new</h2>
<blockquote>
[!IMPORTANT]
actions/upload-artifact@v6 now runs on Node.js 24 (`runs.using: node24`) and requires a minimum Actions Runner version of 2.327.1. If you are using self-hosted runners, ensure they are updated before upgrading.
</blockquote>
<h3>Node.js 24</h3>
This release updates the runtime to Node.js 24. v5 had preliminary support for Node.js 24, however this action was by default still running on Node.js 20. Now this action by default will run on Node.js 24.
<h2>What's Changed</h2>

- Upload Artifact Node 24 support by `@​salmanmkc` <https://github.com/salmanmkc> in actions/upload-artifact#719 <https://redirect.github.com/actions/upload-artifact/pull/719>
- fix: update `@​actions/artifact` for Node.js 24 punycode deprecation by `@​salmanmkc` <https://github.com/salmanmkc> in actions/upload-artifact#744 <https://redirect.github.com/actions/upload-artifact/pull/744>
- prepare release v6.0.0 for Node.js 24 support by `@​salmanmkc` <https://github.com/salmanmkc> in actions/upload-artifact#745 <https://redirect.github.com/actions/upload-artifact/pull/745>

**Full Changelog**: https://github.com/actions/upload-artifact/compare/v5.0.0...v6.0.0 <https://github.com/actions/upload-artifact/compare/v5.0.0...v6.0.0>
</blockquote>

Commits

- `b7c566a` <https://github.com/actions/upload-artifact/commit/b7c566a772e6b6bfb58ed0dc250532a479d7789f> Merge pull request #745 <https://redirect.github.com/actions/upload-artifact/issues/745> from actions/upload-artifact-v6-release
- `e516bc8` <https://github.com/actions/upload-artifact/commit/e516bc8500aaf3d07d591fcd4ae6ab5f9c391d5b> docs: correct description of Node.js 24 support in README
- `ddc45ed` <https://github.com/actions/upload-artifact/commit/ddc45ed9bca9b38dbd643978d88e3981cdc91415> docs: update README to correct action name for Node.js 24 support
- `615b319` <https://github.com/actions/upload-artifact/commit/615b319bd27bb32c3d64dca6b6ed6974d5fbe653> chore: release v6.0.0 for Node.js 24 support
- `017748b` <https://github.com/actions/upload-artifact/commit/017748b48f8610ca8e6af1222f4a618e84a9c703> Merge pull request #744 <https://redirect.github.com/actions/upload-artifact/issues/744> from actions/fix-storage-blob
- `38d4c79` <https://github.com/actions/upload-artifact/commit/38d4c7997f5510fcc41fc4aae2a6b97becdbe7fc> chore: rebuild dist
- `7d27270` <https://github.com/actions/upload-artifact/commit/7d27270e0cfd253e666c44abac0711308d2d042f> chore: add missing license cache files for `@​actions/core`, `@​actions/io`, and mi...
- `5f643d3` <https://github.com/actions/upload-artifact/commit/5f643d3c9475505ccaf26d686ffbfb71a8387261> chore: update license files for `@​actions/artifact``@​5` <https://github.com/5>.0.1 dependencies
- `1df1684` <https://github.com/actions/upload-artifact/commit/1df1684032c88614064493e1a0478fcb3583e1d0> chore: update package-lock.json with `@​actions/artifact``@​5` <https://github.com/5>.0.1
- `b5b1a91` <https://github.com/actions/upload-artifact/commit/b5b1a918401ee270935b6b1d857ae66c85f3be6f> fix: update `@​actions/artifact` to ^5.0.0 for Node.js 24 punycode fix
- Additional commits viewable in compare view <https://github.com/actions/upload-artifact/compare/330a01c490aca151604b8cf639adc76d48f6c5d4...b7c566a772e6b6bfb58ed0dc250532a479d7789f>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/upload-artifact&package-manager=github_actions&previous-version=5.0.0&new-version=6.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/470995
base-commit: c8ee283d51021d01b1007a554e26505d8d47c22d
