From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/labeler: do not auto-tag backports for backport
Date: Fri, 19 Dec 2025 17:33:08 +0000
Message-ID: <472196.c3675936662@nixpkgs.nixlore.dev>
In-Reply-To: <472196@nixpkgs.nixlore.dev>
References: <472196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472196#issuecomment-3675936662
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-472196-to-release-25.05 origin/release-25.05
cd .worktree/backport-472196-to-release-25.05
git switch --create backport-472196-to-release-25.05
git cherry-pick -x e30855a4d4bdd17e496f3d375064a181bc42d822
```
