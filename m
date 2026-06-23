From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-docs{,-frontend,-collaboration-server}: 5.2.1 -> 5.3.0
Date: Tue, 23 Jun 2026 15:36:21 +0000
Message-ID: <534566.c4780833151@nixpkgs.nixlore.dev>
In-Reply-To: <534566@nixpkgs.nixlore.dev>
References: <534566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534566#issuecomment-4780833151
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534566-to-release-26.05 origin/release-26.05
cd .worktree/backport-534566-to-release-26.05
git switch --create backport-534566-to-release-26.05
git cherry-pick -x 445965aad65566e65a45d269ddd115044450cc36
```
