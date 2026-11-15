From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: 127 -> 128
Date: Sun, 15 Nov 2026 18:23:11 +0000
Message-ID: <584614.c6899119873@nixpkgs.nixlore.dev>
In-Reply-To: <584614@nixpkgs.nixlore.dev>
References: <584614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584614#issuecomment-6899119873
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-584614-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-584614-to-staging-26.05
git switch --create backport-584614-to-staging-26.05
git cherry-pick -x 85fd76071a8f97bf0ba27a4d5488a3a79e793c41
```
