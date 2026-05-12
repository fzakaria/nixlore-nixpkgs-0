From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 147.0.3912.98 -> 148.0.3967.54
Date: Tue, 12 May 2026 19:21:35 +0000
Message-ID: <518847.c4433947225@nixpkgs.nixlore.dev>
In-Reply-To: <518847@nixpkgs.nixlore.dev>
References: <518847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518847#issuecomment-4433947225
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518847-to-release-25.11 origin/release-25.11
cd .worktree/backport-518847-to-release-25.11
git switch --create backport-518847-to-release-25.11
git cherry-pick -x eaa2fd12c04b43b1c0e5255c1c033f4ca25b09a1
```
