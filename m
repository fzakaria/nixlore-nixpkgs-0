From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai-{core,cli}: 1.15.10 -> 1.15.14
Date: Tue, 11 Aug 2026 12:48:03 +0000
Message-ID: <551382.c5253375842@nixpkgs.nixlore.dev>
In-Reply-To: <551382@nixpkgs.nixlore.dev>
References: <551382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551382#issuecomment-5253375842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551382-to-release-26.05 origin/release-26.05
cd .worktree/backport-551382-to-release-26.05
git switch --create backport-551382-to-release-26.05
git cherry-pick -x fc15d47ee0b734757e718bb6330fb2b190cb1397
```
