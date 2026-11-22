From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: 3.3.1 -> 3.3.2
Date: Sun, 22 Nov 2026 22:29:24 +0000
Message-ID: <591857.c7086854290@nixpkgs.nixlore.dev>
In-Reply-To: <591857@nixpkgs.nixlore.dev>
References: <591857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591857#issuecomment-7086854290
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-591857-to-release-26.05 origin/release-26.05
cd .worktree/backport-591857-to-release-26.05
git switch --create backport-591857-to-release-26.05
git cherry-pick -x 2618db5a87898af9631fbed9e18e6dfe2c7cdc6b
```
