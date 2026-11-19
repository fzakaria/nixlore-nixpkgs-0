From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiki-js: 2.5.314 -> 2.5.317
Date: Thu, 19 Nov 2026 11:41:16 +0000
Message-ID: <580009.c7008062554@nixpkgs.nixlore.dev>
In-Reply-To: <580009@nixpkgs.nixlore.dev>
References: <580009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580009#issuecomment-7008062554
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580009-to-release-26.05 origin/release-26.05
cd .worktree/backport-580009-to-release-26.05
git switch --create backport-580009-to-release-26.05
git cherry-pick -x 37d5b794c320fffd56b1801f230e1c206390acc1
```
