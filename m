From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: 3.0.2 -> 3.0.3
Date: Thu, 12 Feb 2026 12:48:16 +0000
Message-ID: <489645.c3890767519@nixpkgs.nixlore.dev>
In-Reply-To: <489645@nixpkgs.nixlore.dev>
References: <489645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489645#issuecomment-3890767519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489645-to-release-25.11 origin/release-25.11
cd .worktree/backport-489645-to-release-25.11
git switch --create backport-489645-to-release-25.11
git cherry-pick -x b85d69c79c07d711660ea558c61168e4979fb1de
```
