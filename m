From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 1.3.1 -> 1.3.2
Date: Wed, 07 Oct 2026 17:58:36 +0000
Message-ID: <571395.c6043736842@nixpkgs.nixlore.dev>
In-Reply-To: <571395@nixpkgs.nixlore.dev>
References: <571395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571395#issuecomment-6043736842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-571395-to-release-26.05 origin/release-26.05
cd .worktree/backport-571395-to-release-26.05
git switch --create backport-571395-to-release-26.05
git cherry-pick -x 289b858e414d3f000bd1ef6430bc62ca94ca7e9d
```
