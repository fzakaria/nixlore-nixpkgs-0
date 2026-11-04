From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_6_0: 6.0.9 -> 6.0.10
Date: Wed, 04 Nov 2026 09:18:01 +0000
Message-ID: <582891.c6627215842@nixpkgs.nixlore.dev>
In-Reply-To: <582891@nixpkgs.nixlore.dev>
References: <582891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582891#issuecomment-6627215842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582891-to-release-26.05 origin/release-26.05
cd .worktree/backport-582891-to-release-26.05
git switch --create backport-582891-to-release-26.05
git cherry-pick -x c392b9b14db54c85e49d92a0cf47650c4f7c1e6e
```
