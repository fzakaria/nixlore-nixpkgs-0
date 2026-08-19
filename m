From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.9.3 -> 2.9.4
Date: Wed, 19 Aug 2026 14:26:27 +0000
Message-ID: <552029.c5343533101@nixpkgs.nixlore.dev>
In-Reply-To: <552029@nixpkgs.nixlore.dev>
References: <552029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552029#issuecomment-5343533101
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-552029-to-release-26.05 origin/release-26.05
cd .worktree/backport-552029-to-release-26.05
git switch --create backport-552029-to-release-26.05
git cherry-pick -x f7003d522005dccc18c3e77a69c55e7350bc20aa
```
