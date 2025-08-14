From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aide: 0.19.1 -> 0.19.2
Date: Thu, 14 Aug 2025 20:51:54 +0000
Message-ID: <433706.c3189840888@nixpkgs.nixlore.dev>
In-Reply-To: <433706@nixpkgs.nixlore.dev>
References: <433706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433706#issuecomment-3189840888
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433706-to-release-25.05 origin/release-25.05
cd .worktree/backport-433706-to-release-25.05
git switch --create backport-433706-to-release-25.05
git cherry-pick -x df17dbdc57a091430f70b05d615716ff34d51089
```
