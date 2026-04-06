From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin{,-web}: 10.11.7 -> 10.11.8
Date: Mon, 06 Apr 2026 08:45:29 +0000
Message-ID: <507129.c4191210886@nixpkgs.nixlore.dev>
In-Reply-To: <507129@nixpkgs.nixlore.dev>
References: <507129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507129#issuecomment-4191210886
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507129-to-release-25.11 origin/release-25.11
cd .worktree/backport-507129-to-release-25.11
git switch --create backport-507129-to-release-25.11
git cherry-pick -x 2cb104fae115fd2bb3976d9fc69bf23bd3c53555
```
