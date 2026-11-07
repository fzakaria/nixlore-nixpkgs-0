From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyasn1: 0.6.4 -> 0.6.5
Date: Sat, 07 Nov 2026 14:06:51 +0000
Message-ID: <584237.c6707954048@nixpkgs.nixlore.dev>
In-Reply-To: <584237@nixpkgs.nixlore.dev>
References: <584237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584237#issuecomment-6707954048
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-584237-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-584237-to-staging-26.05
git switch --create backport-584237-to-staging-26.05
git cherry-pick -x 1d341012356db23b3af6dfaaaa84496c4c759108
```
