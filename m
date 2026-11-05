From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: 1.0.17 -> 1.0.18
Date: Thu, 05 Nov 2026 10:48:17 +0000
Message-ID: <580767.c6656053755@nixpkgs.nixlore.dev>
In-Reply-To: <580767@nixpkgs.nixlore.dev>
References: <580767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580767#issuecomment-6656053755
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-580767-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-580767-to-staging-26.05
git switch --create backport-580767-to-staging-26.05
git cherry-pick -x 128f8281699d7cf6f08f2f9c6aaa9a28f7b0832c
```
