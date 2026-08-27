From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picgo: 3.0.1 -> 3.0.2
Date: Thu, 27 Aug 2026 14:03:31 +0000
Message-ID: <556659.c5440272692@nixpkgs.nixlore.dev>
In-Reply-To: <556659@nixpkgs.nixlore.dev>
References: <556659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556659#issuecomment-5440272692
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556659-to-release-26.05 origin/release-26.05
cd .worktree/backport-556659-to-release-26.05
git switch --create backport-556659-to-release-26.05
git cherry-pick -x 2023145ba3bc0826f41efae58052bf145e51f7dd
```
