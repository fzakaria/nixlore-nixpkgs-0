From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/upload-artifact from 6.0.0 to 7.0.0
Date: Mon, 02 Mar 2026 12:10:38 +0000
Message-ID: <495813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495813
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/upload-artifact](https://github.com/actions/upload-artifact) from 6.0.0 to 7.0.0.

Release notes
*Sourced from actions/upload-artifact's releases <https://github.com/actions/upload-artifact/releases>.*
<blockquote>
<h2>v7.0.0</h2>
<h2>v7 What's new</h2>
<h3>Direct Uploads</h3>
Adds support for uploading single files directly (unzipped). Callers can set the new `archive` parameter to `false` to skip zipping the file during upload. Right now, we only support single files. The action will fail if the glob passed resolves to multiple files. The `name` parameter is also ignored with this setting. Instead, the name of the artifact will be the name of the uploaded file.
<h3>ESM</h3>
To support new versions of the `@actions/*` packages, we've upgraded the package to ESM.
<h2>What's Changed</h2>

- Add proxy integration test by `@​Link` <https://github.com/Link>- in actions/upload-artifact#754 <https://redirect.github.com/actions/upload-artifact/pull/754>
- Upgrade the module to ESM and bump dependencies by `@​danwkennedy` <https://github.com/danwkennedy> in actions/upload-artifact#762 <https://redirect.github.com/actions/upload-artifact/pull/762>
- Support direct file uploads by `@​danwkennedy` <https://github.com/danwkennedy> in actions/upload-artifact#764 <https://redirect.github.com/actions/upload-artifact/pull/764>

<h2>New Contributors</h2>

- `@​Link` <https://github.com/Link>- made their first contribution in actions/upload-artifact#754 <https://redirect.github.com/actions/upload-artifact/pull/754>

**Full Changelog**: https://github.com/actions/upload-artifact/compare/v6...v7.0.0 <https://github.com/actions/upload-artifact/compare/v6...v7.0.0>
</blockquote>

Commits

- `bbbca2d` <https://github.com/actions/upload-artifact/commit/bbbca2ddaa5d8feaa63e36b76fdaad77386f024f> Support direct file uploads (#764 <https://redirect.github.com/actions/upload-artifact/issues/764>)
- `589182c` <https://github.com/actions/upload-artifact/commit/589182c5a4cec8920b8c1bce3e2fab1c97a02296> Upgrade the module to ESM and bump dependencies (#762 <https://redirect.github.com/actions/upload-artifact/issues/762>)
- `47309c9` <https://github.com/actions/upload-artifact/commit/47309c993abb98030a35d55ef7ff34b7fa1074b5> Merge pull request #754 <https://redirect.github.com/actions/upload-artifact/issues/754> from actions/Link-/add-proxy-integration-tests
- `02a8460` <https://github.com/actions/upload-artifact/commit/02a8460834e70dab0ce194c64360c59dc1475ef0> Add proxy integration test
- See full diff in compare view <https://github.com/actions/upload-artifact/compare/b7c566a772e6b6bfb58ed0dc250532a479d7789f...bbbca2ddaa5d8feaa63e36b76fdaad77386f024f>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/upload-artifact&package-manager=github_actions&previous-version=6.0.0&new-version=7.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495813
base-commit: 4e88a2abe84cf88c18ac500ca7b4e0b0e07ada8a
