From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frictionless: switch to pytest 9.0
Date: Thu, 23 Jul 2026 04:48:55 +0000
Message-ID: <544748.c5054528804@nixpkgs.nixlore.dev>
In-Reply-To: <544748@nixpkgs.nixlore.dev>
References: <544748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544748#issuecomment-5054528804
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544748-to-release-26.05 origin/release-26.05
cd .worktree/backport-544748-to-release-26.05
git switch --create backport-544748-to-release-26.05
git cherry-pick -x 9fc2979d56200ce947789aea6663b1f265ad9ffe
```
