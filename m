From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.79.0 -> 7.80.0
Date: Mon, 24 Nov 2025 10:04:23 +0000
Message-ID: <463404.c3569886047@nixpkgs.nixlore.dev>
In-Reply-To: <463404@nixpkgs.nixlore.dev>
References: <463404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463404#issuecomment-3569886047
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463404-to-release-25.05 origin/release-25.05
cd .worktree/backport-463404-to-release-25.05
git switch --create backport-463404-to-release-25.05
git cherry-pick -x 381a3fc7ee89f97ea5d9f927cfd21256b9bc6066
```
