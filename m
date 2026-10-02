From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: 4.75.1 -> 4.76.0
Date: Fri, 02 Oct 2026 14:04:34 +0000
Message-ID: <568708.c5954191589@nixpkgs.nixlore.dev>
In-Reply-To: <568708@nixpkgs.nixlore.dev>
References: <568708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568708#issuecomment-5954191589
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568708-to-release-26.05 origin/release-26.05
cd .worktree/backport-568708-to-release-26.05
git switch --create backport-568708-to-release-26.05
git cherry-pick -x 4e208c063fc8cd54b369cbcce1006005dcfd1844
```
