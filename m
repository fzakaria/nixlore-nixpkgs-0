From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rolldown: 1.2.9 -> 1.2.15
Date: Tue, 27 Oct 2026 21:22:11 +0000
Message-ID: <578384.c6453883128@nixpkgs.nixlore.dev>
In-Reply-To: <578384@nixpkgs.nixlore.dev>
References: <578384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578384#issuecomment-6453883128
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578384-to-release-26.05 origin/release-26.05
cd .worktree/backport-578384-to-release-26.05
git switch --create backport-578384-to-release-26.05
git cherry-pick -x 3cab2c27311cc7e8aba60bdf4a0441ec59fc5f62
```
