From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 4.0.1 to 4.1.0
Date: Mon, 16 Feb 2026 12:27:16 +0000
Message-ID: <491018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491018
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.0.1 to 4.1.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.1.0</h2>
<h2>What's Changed</h2>
`@​lenaschoenburg` <https://github.com/lenaschoenburg> fixed a bug where backport-action thought that `[#0](https://github.com/korthout/backport-action/issues/0)` was a valid issue ref and used it in `${issue_refs}` <https://github.com/korthout/backport-action?tab=readme-ov-file#placeholders>

- fix: disallow issue numbers with a leading zero by `@​lenaschoenburg` <https://github.com/lenaschoenburg> in korthout/backport-action#552 <https://redirect.github.com/korthout/backport-action/pull/552>

The project is now bundled with esbuild, uses ESM, and is minified, resulting in a much smaller github action (from ~2MB to ~550kB)

- Minify build artifact with esbuild by `@​korthout` <https://github.com/korthout> in korthout/backport-action#555 <https://redirect.github.com/korthout/backport-action/pull/555>
- Convert project to ESM by `@​korthout` <https://github.com/korthout> in korthout/backport-action#557 <https://redirect.github.com/korthout/backport-action/pull/557>
- Auto update licenses txt by `@​korthout` <https://github.com/korthout> in korthout/backport-action#559 <https://redirect.github.com/korthout/backport-action/pull/559>
- Cleanup leftover sourcemap files by `@​korthout` <https://github.com/korthout> in korthout/backport-action#560 <https://redirect.github.com/korthout/backport-action/pull/560>

<h2>Updated dependencies</h2>

- Update dependency `@​actions/core` to v2.0.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#526 <https://redirect.github.com/korthout/backport-action/pull/526>
- Update korthout/backport-action action to v4.0.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#528 <https://redirect.github.com/korthout/backport-action/pull/528>
- Update dependency dedent to v1.7.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#530 <https://redirect.github.com/korthout/backport-action/pull/530>
- Update dependency `@​actions/github` to v7 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#536 <https://redirect.github.com/korthout/backport-action/pull/536>
- Update dependency `@​actions/core` to v2.0.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#535 <https://redirect.github.com/korthout/backport-action/pull/535>
- ci: pin GitHub Action digests to SemVer by `@​korthout` <https://github.com/korthout> in korthout/backport-action#539 <https://redirect.github.com/korthout/backport-action/pull/539>
- Update actions/setup-node action to v6.2.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#541 <https://redirect.github.com/korthout/backport-action/pull/541>
- Update jacobtomlinson/gha-find-replace action to v3.0.5 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#540 <https://redirect.github.com/korthout/backport-action/pull/540>
- Update dependency prettier to v3.8.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#538 <https://redirect.github.com/korthout/backport-action/pull/538>
- Update EndBug/add-and-commit action to v9.1.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#542 <https://redirect.github.com/korthout/backport-action/pull/542>
- Update madhead/semver-utils action to v4.3.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#543 <https://redirect.github.com/korthout/backport-action/pull/543>
- Update actions/checkout action to v6.0.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#544 <https://redirect.github.com/korthout/backport-action/pull/544>
- Update dependency prettier to v3.8.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#545 <https://redirect.github.com/korthout/backport-action/pull/545>
- Update dependency `@​actions/core` to v2.0.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#548 <https://redirect.github.com/korthout/backport-action/pull/548>
- Pin dependency esbuild to 0.27.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#556 <https://redirect.github.com/korthout/backport-action/pull/556>
- Update dependency `@​actions/github` to v9 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#549 <https://redirect.github.com/korthout/backport-action/pull/549>
- Update dependency `@​actions/exec` to v3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#550 <https://redirect.github.com/korthout/backport-action/pull/550>
- Pin dependency `@​octokit/request-error` to 7.1.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#558 <https://redirect.github.com/korthout/backport-action/pull/558>
- Update dependency `@​actions/core` to v3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#551 <https://redirect.github.com/korthout/backport-action/pull/551>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.0.1...v4.1.0 <https://github.com/korthout/backport-action/compare/v4.0.1...v4.1.0>
</blockquote>

Commits

- `01619eb` <https://github.com/korthout/backport-action/commit/01619ebc9a6e3f6820274221b9956b3e7365000a> dist: release 4.1.0
- `d3fdb6d` <https://github.com/korthout/backport-action/commit/d3fdb6dcc75e72e562daeaa3aa862fa482c11ddf> Merge pull request #560 <https://redirect.github.com/korthout/backport-action/issues/560> from korthout/korthout-clean-up-sourcemap-files
- `8d0f84d` <https://github.com/korthout/backport-action/commit/8d0f84d55b8d49398a47acde3d9c6795e73caf3c> dist: remove leftover sourcemap files
- `d7a50fb` <https://github.com/korthout/backport-action/commit/d7a50fba4055c5d1c82d442a948fde577c7654ce> Merge pull request #559 <https://redirect.github.com/korthout/backport-action/issues/559> from korthout/korthout-auto-update-licenses-txt
- `13771dc` <https://github.com/korthout/backport-action/commit/13771dc475c5ef402f0aa43cb0d7f88b2427fb29> dist: build new licenses.txt
- `7a3c8b0` <https://github.com/korthout/backport-action/commit/7a3c8b00ddd23a4f0b3857d3f31c09d0adac6089> build: update dist/licenses.txt automatically
- `06a6b57` <https://github.com/korthout/backport-action/commit/06a6b57e36fc04c4805b2337a76a54feea3ab483> build: move esbuild to a separate file
- `669791a` <https://github.com/korthout/backport-action/commit/669791ab007af8984ce1264946807738da2a1df0> dist: build new artifacts
- `74946b7` <https://github.com/korthout/backport-action/commit/74946b7102ddd5ab8806c0a5bc5cd6624275a3b8> Merge pull request #551 <https://redirect.github.com/korthout/backport-action/issues/551> from korthout/renovate/actions-core-3.x
- `8b1a415` <https://github.com/korthout/backport-action/commit/8b1a415ca5d7650c1d12df5a16427d9692e32a09> Merge pull request #558 <https://redirect.github.com/korthout/backport-action/issues/558> from korthout/renovate/pin-dependencies
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/c656f5d5851037b2b38fb5db2691a03fa229e3b2...01619ebc9a6e3f6820274221b9956b3e7365000a>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.0.1&new-version=4.1.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491018
base-commit: 014fd0065b0613e87ca7b80f38fb075464a262e0
