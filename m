From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows: bump cachix/install-nix-action from 31.9.1 to 31.10.1
Date: Mon, 16 Mar 2026 11:38:02 +0000
Message-ID: <500377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500377
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.9.1 to 31.10.1.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v31.10.1</h2>
<h2>What's Changed</h2>

- nix: 2.34.0 -&gt; 2.34.1 by `@​github-actions` <https://github.com/github-actions>[bot] in cachix/install-nix-action#269 <https://redirect.github.com/cachix/install-nix-action/pull/269>
Fixes a bug introduced in 2.34.0 that made the Nix daemon fail to load authentication keys configured by `cachix-action`.

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.10.0...v31.10.1 <https://github.com/cachix/install-nix-action/compare/v31.10.0...v31.10.1>
<h2>v31.10.0</h2>
<h2>What's Changed</h2>

- nix: 2.33.3 -&gt; 2.34.0 by `@​github-actions` <https://github.com/github-actions>[bot] in cachix/install-nix-action#267 <https://redirect.github.com/cachix/install-nix-action/pull/267>
Release notes: https://discourse.nixos.org/t/nix-2-34-0-released/75818 <https://discourse.nixos.org/t/nix-2-34-0-released/75818>

⚠️ Nix 2.34.0 contains a regression that, under certain scenarios (a `trusted-user` + a client-side `netrc-file`), breaks authentication with private caches that rely on `netrc` files. This regression affects `cachix/cachix-action`.
**UPD: 2.34.1 has been released with a patch for the authentication issue**
**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.9.1...v31.10.0 <https://github.com/cachix/install-nix-action/compare/v31.9.1...v31.10.0>
</blockquote>

Commits

- `1ca7d21` <https://github.com/cachix/install-nix-action/commit/1ca7d21a94afc7c957383a2d217460d980de4934> Merge pull request #269 <https://redirect.github.com/cachix/install-nix-action/issues/269> from cachix/create-pull-request/patch
- `b613734` <https://github.com/cachix/install-nix-action/commit/b6137343272cafad497671822066f2a10ded6fef> nix: 2.34.0 -&gt; 2.34.1
- `19effe9` <https://github.com/cachix/install-nix-action/commit/19effe9fe722874e6d46dd7182e4b8b7a43c4a99> Merge pull request #267 <https://redirect.github.com/cachix/install-nix-action/issues/267> from cachix/create-pull-request/patch
- `d3f3b99` <https://github.com/cachix/install-nix-action/commit/d3f3b99dd19236cb244609944767f2864ec646ee> nix: 2.33.3 -&gt; 2.34.0
- See full diff in compare view <https://github.com/cachix/install-nix-action/compare/2126ae7fc54c9df00dd18f7f18754393182c73cd...1ca7d21a94afc7c957383a2d217460d980de4934>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=31.9.1&new-version=31.10.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500377
base-commit: 9dcdce2ddcdbcbd7b5cf42987f47914ed29642f5
