From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 150.0.7871.124 -> 150.0.7871.128
Date: Fri, 17 Jul 2026 00:12:31 +0000
Message-ID: <542734.c4997675596@nixpkgs.nixlore.dev>
In-Reply-To: <542734@nixpkgs.nixlore.dev>
References: <542734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542734#issuecomment-4997675596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542734-to-release-26.05 origin/release-26.05
cd .worktree/backport-542734-to-release-26.05
git switch --create backport-542734-to-release-26.05
git cherry-pick -x 86292d1b1adce9c4daf2959c661b1d2d106ed3f4
```
