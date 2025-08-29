From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.1 -> 0.9.2
Date: Fri, 29 Aug 2025 07:54:10 +0000
Message-ID: <435584.c3236096151@nixpkgs.nixlore.dev>
In-Reply-To: <435584@nixpkgs.nixlore.dev>
References: <435584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435584#issuecomment-3236096151
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435584-to-release-25.05 origin/release-25.05
cd .worktree/backport-435584-to-release-25.05
git switch --create backport-435584-to-release-25.05
git cherry-pick -x 197757abe880654f623df25c567468582a6d97ea
```
