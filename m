From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud updates
Date: Fri, 13 Nov 2026 16:32:03 +0000
Message-ID: <587563.c6858875909@nixpkgs.nixlore.dev>
In-Reply-To: <587563@nixpkgs.nixlore.dev>
References: <587563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587563#issuecomment-6858875909
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-587563-to-release-26.05 origin/release-26.05
cd .worktree/backport-587563-to-release-26.05
git switch --create backport-587563-to-release-26.05
git cherry-pick -x ff640e5a344622b344882164d7b76057e4ff8305 30ccc78c5fbbfb18f694a514c33f208b59b7cb3c 05aba87c141ecd207ae270878f9bd20589a20f62 18c4a18f3f3e1f3bfbeed119d1d45e71c147ee73
```
