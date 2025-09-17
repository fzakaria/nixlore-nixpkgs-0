From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite3-to-mysql: 2.4.2 -> 2.4.5
Date: Wed, 17 Sep 2025 21:02:28 +0000
Message-ID: <443202.c3304553810@nixpkgs.nixlore.dev>
In-Reply-To: <443202@nixpkgs.nixlore.dev>
References: <443202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443202#issuecomment-3304553810
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-443202-to-release-25.05 origin/release-25.05
cd .worktree/backport-443202-to-release-25.05
git switch --create backport-443202-to-release-25.05
git cherry-pick -x 709e9c4de274d9e5a359a5c093915f9ce8402974
```
