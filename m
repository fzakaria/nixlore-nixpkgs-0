From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river-classic: update license to GPL-3.0-only
Date: Thu, 01 Jan 2026 13:02:54 +0000
Message-ID: <475785.c3703669985@nixpkgs.nixlore.dev>
In-Reply-To: <475785@nixpkgs.nixlore.dev>
References: <475785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475785#issuecomment-3703669985
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-475785-to-release-25.05 origin/release-25.05
cd .worktree/backport-475785-to-release-25.05
git switch --create backport-475785-to-release-25.05
git cherry-pick -x 2d98e3319fde601527254d1a4acdcdceb5680e9e
```
