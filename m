From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: 15.3 -> 15.3.1
Date: Wed, 17 Dec 2025 13:50:49 +0000
Message-ID: <471539.c3665447645@nixpkgs.nixlore.dev>
In-Reply-To: <471539@nixpkgs.nixlore.dev>
References: <471539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471539#issuecomment-3665447645
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471539-to-release-25.11 origin/release-25.11
cd .worktree/backport-471539-to-release-25.11
git switch --create backport-471539-to-release-25.11
git cherry-pick -x 4818f01febeb41bfa3b0c444aaab65705e8aedaf
```
