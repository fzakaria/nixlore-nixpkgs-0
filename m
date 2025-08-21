From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty_12: 12.0.23 -> 12.0.25
Date: Thu, 21 Aug 2025 12:19:36 +0000
Message-ID: <435536.c3210369558@nixpkgs.nixlore.dev>
In-Reply-To: <435536@nixpkgs.nixlore.dev>
References: <435536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435536#issuecomment-3210369558
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435536-to-release-25.05 origin/release-25.05
cd .worktree/backport-435536-to-release-25.05
git switch --create backport-435536-to-release-25.05
git cherry-pick -x 30ba49942104a8e9b791f6f7ede53e551c8d066b
```
