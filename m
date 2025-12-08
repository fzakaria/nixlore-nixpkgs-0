From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0.2.13 -> 0.3.0
Date: Mon, 08 Dec 2025 09:00:51 +0000
Message-ID: <468368.c3625774324@nixpkgs.nixlore.dev>
In-Reply-To: <468368@nixpkgs.nixlore.dev>
References: <468368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468368#issuecomment-3625774324
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-468368-to-release-25.11 origin/release-25.11
cd .worktree/backport-468368-to-release-25.11
git switch --create backport-468368-to-release-25.11
git cherry-pick -x d75859a667501e5a671eb72f794619e068b1faa3
```
