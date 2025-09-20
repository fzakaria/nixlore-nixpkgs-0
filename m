From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: 0.24.1 -> 0.25.0
Date: Sat, 20 Sep 2025 16:18:35 +0000
Message-ID: <444472.c3315083273@nixpkgs.nixlore.dev>
In-Reply-To: <444472@nixpkgs.nixlore.dev>
References: <444472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444472#issuecomment-3315083273
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444472-to-release-25.05 origin/release-25.05
cd .worktree/backport-444472-to-release-25.05
git switch --create backport-444472-to-release-25.05
git cherry-pick -x 8d9fb1bcc76e5d0986ce009b3cf05922a7c6da90
```
