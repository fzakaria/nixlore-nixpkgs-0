From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyroute2: 0.9.4 -> 0.9.5
Date: Fri, 21 Nov 2025 21:15:53 +0000
Message-ID: <460103.c3564613418@nixpkgs.nixlore.dev>
In-Reply-To: <460103@nixpkgs.nixlore.dev>
References: <460103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460103#issuecomment-3564613418
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-460103-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-460103-to-staging-25.05
git switch --create backport-460103-to-staging-25.05
git cherry-pick -x 20dcfcaa82e44595454828028c4d2039531962e6
```
