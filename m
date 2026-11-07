From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphql-core: 3.2.7 -> 3.2.13
Date: Sat, 07 Nov 2026 14:12:20 +0000
Message-ID: <582423.c6708011577@nixpkgs.nixlore.dev>
In-Reply-To: <582423@nixpkgs.nixlore.dev>
References: <582423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582423#issuecomment-6708011577
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-582423-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-582423-to-staging-26.05
git switch --create backport-582423-to-staging-26.05
git cherry-pick -x 43fbe36c868abac76efe3b90bfaf7f43167b09d5
```
