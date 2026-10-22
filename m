From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 19.4.3 -> 19.5.1
Date: Thu, 22 Oct 2026 08:29:55 +0000
Message-ID: <575955.c6336344551@nixpkgs.nixlore.dev>
In-Reply-To: <575955@nixpkgs.nixlore.dev>
References: <575955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575955#issuecomment-6336344551
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-575955-to-release-26.05 origin/release-26.05
cd .worktree/backport-575955-to-release-26.05
git switch --create backport-575955-to-release-26.05
git cherry-pick -x 17c14f0a15e6eae05ab1d88c08fde1e68ef229f0
```
