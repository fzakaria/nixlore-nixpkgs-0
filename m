From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.62.0 -> 7.64.0
Date: Sun, 03 Aug 2025 13:04:34 +0000
Message-ID: <429982.c3148411216@nixpkgs.nixlore.dev>
In-Reply-To: <429982@nixpkgs.nixlore.dev>
References: <429982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429982#issuecomment-3148411216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429982-to-release-25.05 origin/release-25.05
cd .worktree/backport-429982-to-release-25.05
git switch --create backport-429982-to-release-25.05
git cherry-pick -x fa7974487e51793455714e2369e1702bc9a13275
```
