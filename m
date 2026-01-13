From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.28.1 -> 1.28.2
Date: Tue, 13 Jan 2026 11:21:11 +0000
Message-ID: <479418.c3743797857@nixpkgs.nixlore.dev>
In-Reply-To: <479418@nixpkgs.nixlore.dev>
References: <479418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479418#issuecomment-3743797857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479418-to-release-25.11 origin/release-25.11
cd .worktree/backport-479418-to-release-25.11
git switch --create backport-479418-to-release-25.11
git cherry-pick -x e65a068732321e12fed03252668a66caac52586c
```
