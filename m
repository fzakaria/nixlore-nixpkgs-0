From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umami: 3.0.3 -> 3.1.0
Date: Sun, 19 Apr 2026 19:00:30 +0000
Message-ID: <510928.c4276596571@nixpkgs.nixlore.dev>
In-Reply-To: <510928@nixpkgs.nixlore.dev>
References: <510928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510928#issuecomment-4276596571
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-510928-to-release-25.11 origin/release-25.11
cd .worktree/backport-510928-to-release-25.11
git switch --create backport-510928-to-release-25.11
git cherry-pick -x b5ee858018cfa1997d15927a6d670b31d68edcb0 6ab1cb2c2f163c581f7715c86f53695f5c1b1256 45ff8698441f6f1111d539f6ff17f7a30d9c742a
```
