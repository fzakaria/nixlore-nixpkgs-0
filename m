From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncssh: 2.24.0 -> 2.24.1
Date: Sat, 14 Nov 2026 19:40:59 +0000
Message-ID: <580933.c6883159402@nixpkgs.nixlore.dev>
In-Reply-To: <580933@nixpkgs.nixlore.dev>
References: <580933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580933#issuecomment-6883159402
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-580933-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-580933-to-staging-26.05
git switch --create backport-580933-to-staging-26.05
git cherry-pick -x 13cf4476ae097c93141dec7f6a81f609310e394c
```
