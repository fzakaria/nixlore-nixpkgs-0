From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify bump
Date: Sat, 29 Aug 2026 21:11:11 +0000
Message-ID: <554303.c5464907945@nixpkgs.nixlore.dev>
In-Reply-To: <554303@nixpkgs.nixlore.dev>
References: <554303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554303#issuecomment-5464907945
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-554303-to-release-26.05 origin/release-26.05
cd .worktree/backport-554303-to-release-26.05
git switch --create backport-554303-to-release-26.05
git cherry-pick -x 429c4e9600b834d988fa820618670cc9177b7631 eb723b7c3dbd86b7511dc6dc286337db0fe430a3
```
