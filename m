From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gale: 1.19.2 -> 1.20.0
Date: Sat, 22 Aug 2026 00:26:29 +0000
Message-ID: <551797.c5376761616@nixpkgs.nixlore.dev>
In-Reply-To: <551797@nixpkgs.nixlore.dev>
References: <551797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551797#issuecomment-5376761616
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551797-to-release-26.05 origin/release-26.05
cd .worktree/backport-551797-to-release-26.05
git switch --create backport-551797-to-release-26.05
git cherry-pick -x fdf4ffe25c55b0c75c2c5af0f9a1c24d25e95647
```
