From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.90.0 -> 8.0.0
Date: Thu, 26 Feb 2026 19:05:44 +0000
Message-ID: <494253.c3968615976@nixpkgs.nixlore.dev>
In-Reply-To: <494253@nixpkgs.nixlore.dev>
References: <494253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494253#issuecomment-3968615976
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494253-to-release-25.11 origin/release-25.11
cd .worktree/backport-494253-to-release-25.11
git switch --create backport-494253-to-release-25.11
git cherry-pick -x 775bf22e7b59b1ed8c7d414e9c153cf570472a28
```
