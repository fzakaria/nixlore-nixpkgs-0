From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daisydisk: 4.33.2 -> 4.33.3
Date: Sat, 25 Apr 2026 15:37:08 +0000
Message-ID: <496275.c4319966627@nixpkgs.nixlore.dev>
In-Reply-To: <496275@nixpkgs.nixlore.dev>
References: <496275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496275#issuecomment-4319966627
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-496275-to-release-25.11 origin/release-25.11
cd .worktree/backport-496275-to-release-25.11
git switch --create backport-496275-to-release-25.11
git cherry-pick -x e87f952274308f2dc6acfc5ee9453bd060f2641c
```
