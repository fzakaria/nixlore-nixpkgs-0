From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.19 -> 7.0
Date: Thu, 30 Apr 2026 10:58:13 +0000
Message-ID: <513963.c4351862558@nixpkgs.nixlore.dev>
In-Reply-To: <513963@nixpkgs.nixlore.dev>
References: <513963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513963#issuecomment-4351862558
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-513963-to-release-25.11 origin/release-25.11
cd .worktree/backport-513963-to-release-25.11
git switch --create backport-513963-to-release-25.11
git cherry-pick -x 018287dfea7130629fc00fd92f4b270903e198ba
```
