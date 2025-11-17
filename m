From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netron: 8.3.9 -> 8.7.3
Date: Mon, 17 Nov 2025 12:20:12 +0000
Message-ID: <460405.c3541527679@nixpkgs.nixlore.dev>
In-Reply-To: <460405@nixpkgs.nixlore.dev>
References: <460405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460405#issuecomment-3541527679
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460405-to-release-25.05 origin/release-25.05
cd .worktree/backport-460405-to-release-25.05
git switch --create backport-460405-to-release-25.05
git cherry-pick -x 679ddd612e23ecde2e76f3db0a030631697ceb73
```
