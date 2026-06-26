From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Fri, 26 Jun 2026 21:53:05 +0000
Message-ID: <533376.c4813684327@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#issuecomment-4813684327
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533376-to-release-26.05 origin/release-26.05
cd .worktree/backport-533376-to-release-26.05
git switch --create backport-533376-to-release-26.05
git cherry-pick -x eba1d513522ab485ec21874498f72e8b011b576a 8fcbb3592984e1f364ec561f491790d854704264 7cc4d7dea8843ae0176e465f333587e0b657b042 19a31658dc39324c9acf8d81198cd7137bdc1e92 a90d993610ce555baedf4ef9b135a2eff941d868 8fa1b2e9795b14da56354bee48a0679a4fa15b28
```
