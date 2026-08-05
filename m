From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.9.2 -> 2.9.3
Date: Wed, 05 Aug 2026 15:42:57 +0000
Message-ID: <545856.c5193951842@nixpkgs.nixlore.dev>
In-Reply-To: <545856@nixpkgs.nixlore.dev>
References: <545856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545856#issuecomment-5193951842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545856-to-release-26.05 origin/release-26.05
cd .worktree/backport-545856-to-release-26.05
git switch --create backport-545856-to-release-26.05
git cherry-pick -x 5b79c00d129017ed3fb636db1830cd5397939108
```
