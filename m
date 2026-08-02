From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: 1.92.144 -> 1.93.129
Date: Sun, 02 Aug 2026 16:00:55 +0000
Message-ID: <548128.c5159063020@nixpkgs.nixlore.dev>
In-Reply-To: <548128@nixpkgs.nixlore.dev>
References: <548128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548128#issuecomment-5159063020
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548128-to-release-26.05 origin/release-26.05
cd .worktree/backport-548128-to-release-26.05
git switch --create backport-548128-to-release-26.05
git cherry-pick -x 2341bac55174264ce72f661504ea88c3c6af5f62
```
