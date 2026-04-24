From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-dotenv: 1.2.1 -> 1.2.2
Date: Fri, 24 Apr 2026 21:15:12 +0000
Message-ID: <512555.c4316456169@nixpkgs.nixlore.dev>
In-Reply-To: <512555@nixpkgs.nixlore.dev>
References: <512555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512555#issuecomment-4316456169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-512555-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-512555-to-staging-25.11
git switch --create backport-512555-to-staging-25.11
git cherry-pick -x c4d4f2099fc7c594e4eecb9061631895432d66aa
```
