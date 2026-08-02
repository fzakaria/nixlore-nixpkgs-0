From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.4 -> 1.22.1
Date: Sun, 02 Aug 2026 15:43:53 +0000
Message-ID: <544674.c5158961273@nixpkgs.nixlore.dev>
In-Reply-To: <544674@nixpkgs.nixlore.dev>
References: <544674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544674#issuecomment-5158961273
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544674-to-release-26.05 origin/release-26.05
cd .worktree/backport-544674-to-release-26.05
git switch --create backport-544674-to-release-26.05
git cherry-pick -x b804fa464fe6b6a4b427c58ec9b57c1a12a11279
```
