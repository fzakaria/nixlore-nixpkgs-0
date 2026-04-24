From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.11.1 -> 0.11.2
Date: Fri, 24 Apr 2026 13:58:31 +0000
Message-ID: <512918.c4313743843@nixpkgs.nixlore.dev>
In-Reply-To: <512918@nixpkgs.nixlore.dev>
References: <512918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512918#issuecomment-4313743843
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-512918-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-512918-to-staging-25.11
git switch --create backport-512918-to-staging-25.11
git cherry-pick -x 82d41811a596b74461f9bdeeb3d131dadf1e5011
```
