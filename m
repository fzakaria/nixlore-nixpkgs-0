From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/install-nix-action from 31.11.0 to 31.11.1
Date: Fri, 21 Aug 2026 11:24:23 +0000
Message-ID: <555027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555027
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.11.0 to 31.11.1.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v31.11.1</h2>
<h2>What's Changed</h2>

- nix: 2.35.1 -&gt; 2.35.2 by `@​github-actions` <https://github.com/github-actions>[bot] in cachix/install-nix-action#281 <https://redirect.github.com/cachix/install-nix-action/pull/281>
Fixes a crash (`Assertion '!awake.empty()' failed` <https://redirect.github.com/NixOS/nix/issues/16005>) that could abort builds.

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.11.0...v31.11.1 <https://github.com/cachix/install-nix-action/compare/v31.11.0...v31.11.1>
</blockquote>

Commits

- `13d8dd5` <https://github.com/cachix/install-nix-action/commit/13d8dd58da0234aa297dedd986986ccb8e7f3e24> fix(ci): skip latest installer on x86_64-darwin
- `875018f` <https://github.com/cachix/install-nix-action/commit/875018fe555aee647c21ea81888659240cd8e27b> Merge pull request #281 <https://redirect.github.com/cachix/install-nix-action/issues/281> from cachix/create-pull-request/patch
- `6624a11` <https://github.com/cachix/install-nix-action/commit/6624a11f6c07674a3ff71d2431865aecf3587190> nix: 2.35.1 -&gt; 2.35.2
- See full diff in compare view <https://github.com/cachix/install-nix-action/compare/630ae543ea3a38a9a4166f03376c02c50f408342...13d8dd58da0234aa297dedd986986ccb8e7f3e24>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=31.11.0&new-version=31.11.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/555027
base-commit: a20ddbc1c43f9765ba44de028d9f3ab2599a3573
