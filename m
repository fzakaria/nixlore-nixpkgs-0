From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentence-transformers: 5.4.1 -> 5.6.1
Date: Tue, 04 Aug 2026 23:02:49 +0000
Message-ID: <544940.c5185561755@nixpkgs.nixlore.dev>
In-Reply-To: <544940@nixpkgs.nixlore.dev>
References: <544940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544940#issuecomment-5185561755
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544940-to-release-26.05 origin/release-26.05
cd .worktree/backport-544940-to-release-26.05
git switch --create backport-544940-to-release-26.05
git cherry-pick -x 0bab11e5982fc2d79e0464198c7af87342bb5006 9bee9265dea67c6b6f762183044b1b70b5ab191a
```
