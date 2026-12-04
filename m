From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asyncssh: 2.24.1 -> 2.24.2
Date: Fri, 04 Dec 2026 17:28:50 +0000
Message-ID: <596748.c7419001508@nixpkgs.nixlore.dev>
In-Reply-To: <596748@nixpkgs.nixlore.dev>
References: <596748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596748#issuecomment-7419001508
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-596748-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-596748-to-staging-26.05
git switch --create backport-596748-to-staging-26.05
git cherry-pick -x 3fcfe5090127afb16890d33acdc6a9f7690cb5d7 e282f2f2789b4e371c869def0a6446fbff8ad3f5
```
