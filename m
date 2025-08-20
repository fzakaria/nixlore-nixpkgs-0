From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager-receiver: 2025.8.6 -> 2025.8.20
Date: Wed, 20 Aug 2025 21:42:59 +0000
Message-ID: <435289.c3208172346@nixpkgs.nixlore.dev>
In-Reply-To: <435289@nixpkgs.nixlore.dev>
References: <435289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435289#issuecomment-3208172346
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435289-to-release-25.05 origin/release-25.05
cd .worktree/backport-435289-to-release-25.05
git switch --create backport-435289-to-release-25.05
git cherry-pick -x 2965fa9c9a4c489292f2c56c7af56443b8b6b552
```
