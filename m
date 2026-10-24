From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: default withLdns to false
Date: Sat, 24 Oct 2026 13:49:37 +0000
Message-ID: <571725.c6385004601@nixpkgs.nixlore.dev>
In-Reply-To: <571725@nixpkgs.nixlore.dev>
References: <571725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571725#issuecomment-6385004601
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-571725-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-571725-to-staging-26.05
git switch --create backport-571725-to-staging-26.05
git cherry-pick -x 0e0e7648c15bdfe55bd8eb11291b8cffd55c8cfa
```
