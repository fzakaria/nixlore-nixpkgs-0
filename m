From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.56.0 -> 0.57.0
Date: Wed, 16 Sep 2026 12:14:25 +0000
Message-ID: <555501.c5697236538@nixpkgs.nixlore.dev>
In-Reply-To: <555501@nixpkgs.nixlore.dev>
References: <555501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555501#issuecomment-5697236538
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555501-to-release-26.05 origin/release-26.05
cd .worktree/backport-555501-to-release-26.05
git switch --create backport-555501-to-release-26.05
git cherry-pick -x d3bcb3ecaecd828ac6431a4c99a9bd2876a06269
```
