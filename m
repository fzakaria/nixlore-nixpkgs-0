From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: bump electron to v40
Date: Thu, 29 Jan 2026 08:59:13 +0000
Message-ID: <484701.c3816365057@nixpkgs.nixlore.dev>
In-Reply-To: <484701@nixpkgs.nixlore.dev>
References: <484701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484701#issuecomment-3816365057
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484701-to-release-25.11 origin/release-25.11
cd .worktree/backport-484701-to-release-25.11
git switch --create backport-484701-to-release-25.11
git cherry-pick -x 8a915120babb9fcd3d18cd4a537692937047f04d ad3d53860616404baab8d54358e013153c293fea
```
