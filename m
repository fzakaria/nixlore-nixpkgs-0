From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-store-frontend: 2.29.8 -> 2.29.10
Date: Fri, 07 Aug 2026 19:05:52 +0000
Message-ID: <550247.c5221007461@nixpkgs.nixlore.dev>
In-Reply-To: <550247@nixpkgs.nixlore.dev>
References: <550247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550247#issuecomment-5221007461
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550247-to-release-26.05 origin/release-26.05
cd .worktree/backport-550247-to-release-26.05
git switch --create backport-550247-to-release-26.05
git cherry-pick -x 6d5f210df1abcea3985f3591011c5ebdef789ef1
```
