From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kew: 3.7.2 -> 3.7.3
Date: Fri, 02 Jan 2026 13:34:29 +0000
Message-ID: <475095.c3705335611@nixpkgs.nixlore.dev>
In-Reply-To: <475095@nixpkgs.nixlore.dev>
References: <475095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475095#issuecomment-3705335611
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475095-to-release-25.11 origin/release-25.11
cd .worktree/backport-475095-to-release-25.11
git switch --create backport-475095-to-release-25.11
git cherry-pick -x 2573a479301109e8c6f4cc9a8604ab860343d586
```
