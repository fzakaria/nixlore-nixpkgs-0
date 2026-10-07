From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convertx: 0.18.0 -> 0.19.0
Date: Wed, 07 Oct 2026 10:11:29 +0000
Message-ID: <567142.c6035760244@nixpkgs.nixlore.dev>
In-Reply-To: <567142@nixpkgs.nixlore.dev>
References: <567142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567142#issuecomment-6035760244
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567142-to-release-26.05 origin/release-26.05
cd .worktree/backport-567142-to-release-26.05
git switch --create backport-567142-to-release-26.05
git cherry-pick -x 8f423b7a837eba72b892894cdef54e73c92eccb0
```
