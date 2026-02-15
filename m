From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.7.4 -> 2.7.5
Date: Sun, 15 Feb 2026 15:31:50 +0000
Message-ID: <490660.c3904685543@nixpkgs.nixlore.dev>
In-Reply-To: <490660@nixpkgs.nixlore.dev>
References: <490660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490660#issuecomment-3904685543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490660-to-release-25.11 origin/release-25.11
cd .worktree/backport-490660-to-release-25.11
git switch --create backport-490660-to-release-25.11
git cherry-pick -x 50614d94b29fa3ea94ed3cebc009b503292e2bed
```
