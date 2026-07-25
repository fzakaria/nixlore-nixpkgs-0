From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: 26.1.1 -> 26.1.3
Date: Sat, 25 Jul 2026 12:00:46 +0000
Message-ID: <544907.c5078405340@nixpkgs.nixlore.dev>
In-Reply-To: <544907@nixpkgs.nixlore.dev>
References: <544907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544907#issuecomment-5078405340
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544907-to-release-26.05 origin/release-26.05
cd .worktree/backport-544907-to-release-26.05
git switch --create backport-544907-to-release-26.05
git cherry-pick -x 17f903b426fcc13161d4cf340fd85e820a89d3d3
```
