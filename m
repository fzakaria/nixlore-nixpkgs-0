From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 8.5 -> 8.6
Date: Sat, 30 Aug 2025 18:50:22 +0000
Message-ID: <435653.c3239455026@nixpkgs.nixlore.dev>
In-Reply-To: <435653@nixpkgs.nixlore.dev>
References: <435653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435653#issuecomment-3239455026
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435653-to-release-25.05 origin/release-25.05
cd .worktree/backport-435653-to-release-25.05
git switch --create backport-435653-to-release-25.05
git cherry-pick -x 33bdbd0579ac551ffa18d763e3993bc190336ca8
```
