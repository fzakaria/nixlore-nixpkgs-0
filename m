From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2025.08.27 -> 2025.09.05
Date: Sat, 06 Sep 2025 11:51:39 +0000
Message-ID: <440618.c3261940780@nixpkgs.nixlore.dev>
In-Reply-To: <440618@nixpkgs.nixlore.dev>
References: <440618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440618#issuecomment-3261940780
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-440618-to-release-25.05 origin/release-25.05
cd .worktree/backport-440618-to-release-25.05
git switch --create backport-440618-to-release-25.05
git cherry-pick -x b78fbae8c0ef8bbb193c8ab3d0a6ab7f19fce113
```
