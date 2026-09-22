From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Tue, 22 Sep 2026 12:56:34 +0000
Message-ID: <532071.c5776910797@nixpkgs.nixlore.dev>
In-Reply-To: <532071@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#issuecomment-5776910797
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-532071-to-release-26.05 origin/release-26.05
cd .worktree/backport-532071-to-release-26.05
git switch --create backport-532071-to-release-26.05
git cherry-pick -x 9f6ba542cae5ef4580c3e8d87f9198727632296d cdb300c9a34d5f24b9cf2c2a582b92d42c1f5daf
```
