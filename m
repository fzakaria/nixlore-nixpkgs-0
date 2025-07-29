From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.8 -> 1.8.1
Date: Tue, 29 Jul 2025 03:34:35 +0000
Message-ID: <428966.c3130514563@nixpkgs.nixlore.dev>
In-Reply-To: <428966@nixpkgs.nixlore.dev>
References: <428966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428966#issuecomment-3130514563
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428966-to-release-25.05 origin/release-25.05
cd .worktree/backport-428966-to-release-25.05
git switch --create backport-428966-to-release-25.05
git cherry-pick -x ac9f0ff3818c906b657c7cc94c869f9ec677bd8c
```
