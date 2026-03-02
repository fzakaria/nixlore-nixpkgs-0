From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/download-artifact from 7.0.0 to 8.0.0
Date: Mon, 02 Mar 2026 12:10:30 +0000
Message-ID: <495812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495812
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/download-artifact](https://github.com/actions/download-artifact) from 7.0.0 to 8.0.0.

Release notes
*Sourced from actions/download-artifact's releases <https://github.com/actions/download-artifact/releases>.*
<blockquote>
<h2>v8.0.0</h2>
<h2>v8 - What's new</h2>
<h3>Direct downloads</h3>
To support direct uploads in `actions/upload-artifact`, the action will no longer attempt to unzip all downloaded files. Instead, the action checks the `Content-Type` header ahead of unzipping and skips non-zipped files. Callers wishing to download a zipped file as-is can also set the new `skip-decompress` parameter to `false`.
<h3>Enforced checks (breaking)</h3>
A previous release introduced digest checks on the download. If a download hash didn't match the expected hash from the server, the action would log a warning. Callers can now configure the behavior on mismatch with the `digest-mismatch` parameter. To be secure by default, we are now defaulting the behavior to `error` which will fail the workflow run.
<h3>ESM</h3>
To support new versions of the @actions/* packages, we've upgraded the package to ESM.
<h2>What's Changed</h2>

- Don't attempt to un-zip non-zipped downloads by `@​danwkennedy` <https://github.com/danwkennedy> in actions/download-artifact#460 <https://redirect.github.com/actions/download-artifact/pull/460>
- Add a setting to specify what to do on hash mismatch and default it to `error` by `@​danwkennedy` <https://github.com/danwkennedy> in actions/download-artifact#461 <https://redirect.github.com/actions/download-artifact/pull/461>

**Full Changelog**: https://github.com/actions/download-artifact/compare/v7...v8.0.0 <https://github.com/actions/download-artifact/compare/v7...v8.0.0>
</blockquote>

Commits

- `70fc10c` <https://github.com/actions/download-artifact/commit/70fc10c6e5e1ce46ad2ea6f2b72d43f7d47b13c3> Merge pull request #461 <https://redirect.github.com/actions/download-artifact/issues/461> from actions/danwkennedy/digest-mismatch-behavior
- `f258da9` <https://github.com/actions/download-artifact/commit/f258da9a506b755b84a09a531814700b86ccfc62> Add change docs
- `ccc058e` <https://github.com/actions/download-artifact/commit/ccc058e5fbb0bb2352213eaec3491e117cbc4a5c> Fix linting issues
- `bd7976b` <https://github.com/actions/download-artifact/commit/bd7976ba57ecea96e6f3df575eb922d11a12a9fd> Add a setting to specify what to do on hash mismatch and default it to `error`
- `ac21fcf` <https://github.com/actions/download-artifact/commit/ac21fcf45e0aaee541c0f7030558bdad38d77d6c> Merge pull request #460 <https://redirect.github.com/actions/download-artifact/issues/460> from actions/danwkennedy/download-no-unzip
- `15999bf` <https://github.com/actions/download-artifact/commit/15999bff51058bc7c19b50ebbba518eaef7c26c0> Add note about package bumps
- `974686e` <https://github.com/actions/download-artifact/commit/974686ed5098c7f9c9289ec946b9058e496a2561> Bump the version to `v8` and add release notes
- `fbe48b1` <https://github.com/actions/download-artifact/commit/fbe48b1d2756394be4cd4358ed3bc1343b330e75> Update test names to make it clearer what they do
- `96bf374` <https://github.com/actions/download-artifact/commit/96bf374a614d4360e225874c3efd6893a3f285e7> One more test fix
- `b8c4819` <https://github.com/actions/download-artifact/commit/b8c4819ef592cbe04fd93534534b38f853864332> Fix skip decompress test
- Additional commits viewable in compare view <https://github.com/actions/download-artifact/compare/37930b1c2abaa49bbe596cd826c3c89aef350131...70fc10c6e5e1ce46ad2ea6f2b72d43f7d47b13c3>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/download-artifact&package-manager=github_actions&previous-version=7.0.0&new-version=8.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495812
base-commit: 4e88a2abe84cf88c18ac500ca7b4e0b0e07ada8a
