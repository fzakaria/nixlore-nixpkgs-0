From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 3.0.5.1 -> 3.0.6.2
Date: Mon, 24 Nov 2025 18:54:25 +0000
Message-ID: <464034.c3572252441@nixpkgs.nixlore.dev>
In-Reply-To: <464034@nixpkgs.nixlore.dev>
References: <464034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464034#issuecomment-3572252441
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-464034-to-release-25.05 origin/release-25.05
cd .worktree/backport-464034-to-release-25.05
git switch --create backport-464034-to-release-25.05
git cherry-pick -x 40d3d95af1720371070d13e909e8a198c3523f27
```
