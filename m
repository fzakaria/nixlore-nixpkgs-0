From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: 2.12.0 -> 2.12.1
Date: Mon, 23 Feb 2026 03:36:29 +0000
Message-ID: <491751.c3942415472@nixpkgs.nixlore.dev>
In-Reply-To: <491751@nixpkgs.nixlore.dev>
References: <491751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491751#issuecomment-3942415472
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491751-to-release-25.11 origin/release-25.11
cd .worktree/backport-491751-to-release-25.11
git switch --create backport-491751-to-release-25.11
git cherry-pick -x 4bf014fa34c5bbe47983ab4f69717d8ba883273c
```
