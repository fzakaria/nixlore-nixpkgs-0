From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euro-office-desktopeditors: 9.3.1-dev.1 -> 9.3.5-2
Date: Sun, 25 Oct 2026 18:54:48 +0000
Message-ID: <573504.c6401761735@nixpkgs.nixlore.dev>
In-Reply-To: <573504@nixpkgs.nixlore.dev>
References: <573504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573504#issuecomment-6401761735
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573504-to-release-26.05 origin/release-26.05
cd .worktree/backport-573504-to-release-26.05
git switch --create backport-573504-to-release-26.05
git cherry-pick -x 02120f34df1d48d46d79ab790e600959a2bd610f
```
