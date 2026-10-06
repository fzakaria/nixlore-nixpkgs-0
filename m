From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_5: 5.2.17 -> 5.2.18
Date: Tue, 06 Oct 2026 20:20:10 +0000
Message-ID: <571005.c6024709923@nixpkgs.nixlore.dev>
In-Reply-To: <571005@nixpkgs.nixlore.dev>
References: <571005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571005#issuecomment-6024709923
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-571005-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-571005-to-staging-26.05
git switch --create backport-571005-to-staging-26.05
git cherry-pick -x a36f4b0d96ffe223885cedd3b8804062d5c4309a
```
