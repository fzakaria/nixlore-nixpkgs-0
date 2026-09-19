From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.18.1 -> 2.20.0
Date: Sat, 19 Sep 2026 08:49:04 +0000
Message-ID: <562015.c5740584700@nixpkgs.nixlore.dev>
In-Reply-To: <562015@nixpkgs.nixlore.dev>
References: <562015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562015#issuecomment-5740584700
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562015-to-release-26.05 origin/release-26.05
cd .worktree/backport-562015-to-release-26.05
git switch --create backport-562015-to-release-26.05
git cherry-pick -x b67fe803f97214ac6bc21949ce750da12bd11831
```
